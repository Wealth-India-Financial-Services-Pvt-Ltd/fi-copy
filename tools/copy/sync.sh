#!/usr/bin/env bash
# tools/copy/sync.sh — keep FiCopy's home repo (fi-copy) and its mirror inside fi-onboarding
# identical, and ship each batch of changes to GitHub as one signed commit and one pull request.
#
#   sync.sh status            what differs, what would be shipped; changes nothing
#   sync.sh pull              fetch fi-copy main, reconcile the mirror both ways, rebuild the xlsx
#   sync.sh push [-m "msg"]   pull, then commit + push + PR + squash-merge whatever is pending
#   sync.sh hook-start        quiet pull for a Claude Code SessionStart hook; reports a failed last push
#   sync.sh hook-end          quiet push for a Claude Code SessionEnd hook; never fails the session
#
# Works from either repo. From fi-onboarding it finds fi-copy at ../fi-copy (or $FI_COPY_DIR).
# From fi-copy it finds the mirror at ../fi-onboarding (or $FI_ONBOARDING_DIR); with no mirror
# it just ships fi-copy's own changes.
#
# Reconciling is three-way: each mirrored file is compared with its copy in the last synced
# commit of fi-copy. Changed on one side → copied across. Changed on both → git merge-file;
# a conflict stops the run and touches nothing. Nothing here ever force-pushes or bypasses
# the signing rule.
#
# Batching is the caller's job: run `push` once a piece of copy work is finished, not after
# every edit. The hooks are the backstop, so nothing is left unshipped when a session ends.
set -u

# The whole run lives in one function, so bash parses the entire file before anything executes:
# the script may overwrite its own file while reconciling the mirror.
main() {

MODE="${1:-status}"; shift || true
MSG=""; DRY=0; QUIET=0
while [ $# -gt 0 ]; do
  case "$1" in
    -m) MSG="${2:-}"; shift 2 ;;
    --dry-run) DRY=1; shift ;;
    --quiet) QUIET=1; shift ;;
    *) echo "sync.sh: unknown argument $1" >&2; exit 2 ;;
  esac
done
case "$MODE" in
  status) DRY=1 ;;
  pull|push) ;;
  hook-start|hook-end) QUIET=1 ;;
  *) echo "usage: sync.sh status|pull|push [-m msg] [--dry-run] | hook-start | hook-end" >&2; exit 2 ;;
esac

say() { [ "$QUIET" = 1 ] || echo "$*"; }
die() { echo "sync.sh: $*" >&2; exit 1; }

# ---------- locate home (fi-copy) and mirror (fi-onboarding) ----------
SELF_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO="$(git -C "$SELF_DIR" rev-parse --show-toplevel 2>/dev/null)" || REPO="$(cd "$SELF_DIR/../.." && pwd)"
if git -C "$REPO" remote get-url origin 2>/dev/null | grep -q '/fi-copy'; then
  HOME_DIR="$REPO"
  MIRROR_DIR="${FI_ONBOARDING_DIR:-$REPO/../fi-onboarding}"
  [ -f "$MIRROR_DIR/copy/04-touchpoint-register.md" ] || MIRROR_DIR=""
else
  MIRROR_DIR="$REPO"
  HOME_DIR="${FI_COPY_DIR:-$REPO/../fi-copy}"
  [ -d "$HOME_DIR/.git" ] || die "fi-copy is not at $HOME_DIR; clone it there or set FI_COPY_DIR"
  git -C "$HOME_DIR" remote get-url origin 2>/dev/null | grep -q '/fi-copy' || die "$HOME_DIR is not the fi-copy repo"
fi
HOME_DIR="$(cd "$HOME_DIR" && pwd)"
git -C "$HOME_DIR" remote get-url origin | grep -q 'github\.com' || die "fi-copy's origin is not GitHub; refusing (a test clone must never ship into the real repo)"
[ -n "$MIRROR_DIR" ] && MIRROR_DIR="$(cd "$MIRROR_DIR" && pwd)"
BASE_DIR="$HOME_DIR/.git/ficopy-sync-base.d"   # per file: the content both sides last agreed on
STATUS_FILE="$HOME_DIR/.git/ficopy-sync-status"
record() { printf '%s %s: %s\n' "$1" "$(date '+%Y-%m-%d %H:%M')" "$2" > "$STATUS_FILE"; }
fail() { record FAILED "$*"; die "$*"; }

# home path : mirror path (same unless stated)
PAIRS="
copy/01-voice-and-rules.md
copy/02-the-investor.md
copy/03-states-and-scenarios.md
copy/04-touchpoint-register.md
copy/05-glossary-and-fixed-strings.md
copy/project-instructions.md
copy/README.md
tools/copy/build_register_xlsx.py
tools/copy/sync.sh
.claude/skills/FiCopy/SKILL.md
.claude/agents/ficopy-writer.md
docs/team-guide.html:docs/51-ficopy-team-guide.html
"
XLSX="copy/Touchpoint-Register.xlsx"

# ---------- hook-start: report a failed last push, then a quiet pull ----------
if [ "$MODE" = hook-start ]; then
  if [ -f "$STATUS_FILE" ] && grep -q '^FAILED' "$STATUS_FILE"; then
    msg="$(tr '\n' ' ' < "$STATUS_FILE" | sed 's/"/\\"/g; s/[[:space:]]*$//')"
    printf '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"FiCopy sync: the last automatic push to fi-copy failed (%s). Tell the user in one line, and once the cause is fixed run tools/copy/sync.sh push."}}\n' "$msg"
  fi
  MODE=pull
fi
[ "$MODE" = hook-end ] && MODE=push

# ---------- one run at a time: several Claude sessions may call this together ----------
LOCK="$HOME_DIR/.git/ficopy-sync.lock"
waited=0
while ! mkdir "$LOCK" 2>/dev/null; do
  if [ -d "$LOCK" ] && [ -n "$(find "$LOCK" -maxdepth 0 -mmin +10 2>/dev/null)" ]; then rmdir "$LOCK" 2>/dev/null; continue; fi
  [ "$waited" -ge 90 ] && die "another sync has held the lock for 90 s; try again shortly"
  sleep 3; waited=$((waited+3))
done
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"; rmdir "$LOCK" 2>/dev/null' EXIT

# ---------- home repo must be on main, and fast-forwarded ----------
cd "$HOME_DIR"
BRANCH="$(git rev-parse --abbrev-ref HEAD)"
if [ "$BRANCH" != main ]; then
  case "$BRANCH" in
    copy-sync/*) say "home is on leftover branch $BRANCH; moving back to main"; git checkout -q main || fail "cannot check out main" ;;
    *) fail "fi-copy is on branch $BRANCH, not main; switch back before syncing" ;;
  esac
fi
PREV_HEAD="$(git rev-parse HEAD)"

if [ "$DRY" = 0 ]; then
  git fetch -q origin main || fail "fetch failed (offline?)"
  if ! git merge -q --ff-only origin/main 2>/dev/null; then
    # local uncommitted changes overlap the upstream change: park them, fast-forward, restore
    git stash push -q -u -m ficopy-sync || fail "cannot fast-forward main and cannot stash"
    git merge -q --ff-only origin/main || { git stash pop -q; fail "main has diverged from origin; fix by hand"; }
    if ! git stash pop -q 2>/dev/null; then
      # The restore conflicted: both the team and this clone touched the same lines. Two people appending
      # to the register is the everyday case, so resolve pure additions with a union; anything else stops.
      for f in $(git diff --name-only --diff-filter=U); do
        git show "stash@{0}^:$f" > "$TMP/sb" 2>/dev/null; git show "HEAD:$f" > "$TMP/so"; git show "stash@{0}:$f" > "$TMP/st"
        if [ "$f" = copy/04-touchpoint-register.md ] && ! diff "$TMP/sb" "$TMP/so" | grep -q '^<' \
           && ! diff "$TMP/sb" "$TMP/st" | grep -q '^<' && git merge-file --union -p "$TMP/so" "$TMP/sb" "$TMP/st" > "$TMP/sm"; then
          git reset -q -- "$f"; cp "$TMP/sm" "$f"; say "team and local additions to $f combined"
        else
          git checkout -q -- . 2>/dev/null; git reset -q
          fail "the team changed lines you also changed in $f; your version is in 'git stash' in fi-copy (and still in the mirror). Resolve by hand, then run sync.sh push"
        fi
      done
      git stash drop -q
    fi
  fi
else
  git fetch -q origin main 2>/dev/null || true
fi

# ---------- ship any leftover copy-sync branches from a run that failed half-way ----------
ship_branch() {   # <branch> ; on main with a clean tree afterwards
  b="$1"
  git push -q -u origin "$b" || return 1
  n="$(gh pr list --head "$b" --state open --json number --jq '.[0].number' 2>/dev/null)"
  if [ -z "$n" ]; then
    gh pr create --base main --head "$b" --fill >/dev/null || return 1
  fi
  gh pr merge "$b" --squash --delete-branch >/dev/null 2>&1 || return 1
  git checkout -q main 2>/dev/null || true
  git pull -q --ff-only origin main || return 1
  git branch -D "$b" >/dev/null 2>&1 || true
  return 0
}
if [ "$MODE" = push ] && [ "$DRY" = 0 ]; then
  for b in $(git for-each-ref --format='%(refname:short)' refs/heads/copy-sync/); do
    if git merge-base --is-ancestor "$b" main; then git branch -q -D "$b"; continue; fi
    say "shipping leftover branch $b"
    ship_branch "$b" || fail "could not ship leftover branch $b (push, PR or merge refused)"
  done
fi

# ---------- reconcile the mirror, three-way against the base commit ----------
CONFLICTS=""; CHANGED_ANY=0
same() { cmp -s "$1" "$2"; }
put() {  # copy $1 -> $2, making the folder
  [ "$DRY" = 1 ] && return 0
  mkdir -p "$(dirname "$2")"; cp "$1" "$2"
}
agree() {  # both sides now hold $1 for home path $2: remember it as the base, at once
  [ "$DRY" = 1 ] && return 0
  mkdir -p "$BASE_DIR/$(dirname "$2")"; cp "$1" "$BASE_DIR/$2"
}
if [ -n "$MIRROR_DIR" ]; then
  for pair in $PAIRS; do
    hp="${pair%%:*}"; mp="${pair##*:}"
    H="$HOME_DIR/$hp"; M="$MIRROR_DIR/$mp"; B="$BASE_DIR/$hp"
    if [ -f "$H" ] && [ -f "$M" ] && same "$H" "$M"; then agree "$H" "$hp"; continue; fi
    CHANGED_ANY=1
    if [ ! -f "$M" ]; then say "new in home   → mirror  $hp"; put "$H" "$M"; agree "$H" "$hp"; continue; fi
    if [ ! -f "$H" ]; then say "new in mirror → home    $mp"; put "$M" "$H"; agree "$M" "$hp"; continue; fi
    if [ ! -f "$B" ]; then
      # no record of the last agreed content (fresh clone, newly mapped file). If the mirror is simply an
      # older committed version, home wins; otherwise nobody can tell which side is right, so stop.
      stale=0
      for sha in $(git log --format=%H -n 50 -- "$hp"); do
        git show "$sha:$hp" > "$TMP/old" 2>/dev/null && same "$M" "$TMP/old" && { stale=1; break; }
      done
      if [ "$stale" = 1 ]; then say "mirror is an older version → mirror  $hp"; put "$H" "$M"; agree "$H" "$hp"; continue; fi
      say "CONFLICT: no record of the last sync for $hp and both sides differ; left untouched"
      CONFLICTS="$CONFLICTS $hp"; continue
    fi
    if same "$M" "$B"; then say "home changed  → mirror  $hp"; put "$H" "$M"; agree "$H" "$hp"; continue; fi
    if same "$H" "$B"; then say "mirror changed → home   $mp"; put "$M" "$H"; agree "$M" "$hp"; continue; fi
    # both changed: three-way merge. The register may take a union, but only when both sides purely
    # added lines; an edit on one side next to an addition on the other would otherwise be duplicated.
    UNION=""
    if [ "$hp" = copy/04-touchpoint-register.md ] \
       && ! diff "$B" "$H" | grep -q '^<' && ! diff "$B" "$M" | grep -q '^<'; then UNION="--union"; fi
    if git merge-file $UNION -p "$M" "$B" "$H" > "$TMP/merged" 2>/dev/null; then
      say "both changed, merged cleanly        $hp"
      put "$TMP/merged" "$H"; put "$TMP/merged" "$M"; agree "$TMP/merged" "$hp"
    else
      say "CONFLICT: both sides changed $hp; left untouched"
      CONFLICTS="$CONFLICTS $hp"
    fi
  done
  [ -n "$CONFLICTS" ] && fail "conflicting edits in:$CONFLICTS. Reconcile $HOME_DIR and $MIRROR_DIR by hand, then run sync.sh push"
fi

# ---------- the xlsx is a view of the register: rebuild when the register moved ----------
if [ "$DRY" = 0 ]; then
  if ! git diff --quiet HEAD -- copy/04-touchpoint-register.md; then
    python3 tools/copy/build_register_xlsx.py >/dev/null 2>&1 || say "warning: xlsx rebuild failed (openpyxl missing?); shipping without it"
  fi
  if [ -n "$MIRROR_DIR" ] && ! same "$HOME_DIR/$XLSX" "$MIRROR_DIR/$XLSX" 2>/dev/null; then
    put "$HOME_DIR/$XLSX" "$MIRROR_DIR/$XLSX"
  fi
fi

# ---------- anything to ship? ----------
PENDING="$(git status --porcelain)"
if [ "$DRY" = 1 ] && [ "$(git rev-parse HEAD)" != "$(git rev-parse origin/main 2>/dev/null || git rev-parse HEAD)" ]; then
  say "GitHub main is ahead of this clone; run tools/copy/sync.sh pull"
fi
if [ -z "$PENDING" ]; then
  if [ "$PREV_HEAD" != "$(git rev-parse HEAD)" ]; then say "pulled team changes into fi-copy and the mirror; nothing of ours to ship"
  else say "fi-copy, the mirror and GitHub are all the same; nothing to do"; fi
  [ "$MODE" = push ] && [ "$DRY" = 0 ] && record ok "nothing pending"
  exit 0
fi
say "pending in fi-copy:"; say "$PENDING"
if [ "$MODE" != push ] || [ "$DRY" = 1 ]; then
  say "(not shipped: run tools/copy/sync.sh push when this batch of copy work is done)"
  exit 0
fi

# ---------- secret and privacy scan on what is about to be committed (the repo is public) ----------
git add -u
for pair in $PAIRS; do p="${pair%%:*}"; [ -e "$p" ] && git add -- "$p"; done
[ -e "$XLSX" ] && git add -- "$XLSX"
STRAY="$(git status --porcelain | grep '^??' || true)"
[ -n "$STRAY" ] && say "not shipping unmapped new files (add them by hand if they belong):" && say "$STRAY"
ADDED="$(git diff --cached | grep '^+' | grep -v '^+++' || true)"
SCAN="$(printf '%s\n' "$ADDED" | grep -nE \
  'BEGIN [A-Z ]*PRIVATE KEY|AKIA[0-9A-Z]{16}|gh[pousr]_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}|xox[baprs]-[A-Za-z0-9-]{10,}|eyJ[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{10,}|(api[_-]?key|client[_-]?secret|password|passwd|secret|token)[[:space:]]*[:=][[:space:]]*["'"'"']?[A-Za-z0-9/+_-]{12,}|(docs|drive)\.google\.com/[^ )>"]*[A-Za-z0-9_-]{25,}|(^|[^A-Za-z0-9_-])1[A-Za-z0-9_-]{32,43}([^A-Za-z0-9_-]|$)|(^|[^A-Z])[A-Z]{5}[0-9]{4}[A-Z]([^A-Z]|$)' \
  | grep -vE 'ABCDE1234F|AAAAA0000A' || true)"
if [ -n "$SCAN" ]; then
  git reset -q
  fail "refusing to commit: the diff looks like it carries a secret, a full Google Doc/Drive id or a PAN (the repo is public):
$SCAN"
fi

# ---------- commit on a branch, push, PR, squash-merge ----------
NEW_IDS="$(git diff --cached -U0 -- copy/04-touchpoint-register.md | grep -E '^\+### ' | sed -E 's/^\+### ([^ ]+).*/\1/' | sort -u | tr '\n' ' ' | sed 's/ $//')"
FILES="$(git diff --cached --name-only)"
if [ -z "$MSG" ]; then
  parts=""
  [ -n "$NEW_IDS" ] && parts="register +$NEW_IDS"
  echo "$FILES" | grep -q '^copy/04' && [ -z "$NEW_IDS" ] && parts="${parts:+$parts; }register"
  echo "$FILES" | grep -q '^copy/01' && parts="${parts:+$parts; }rules"
  echo "$FILES" | grep -q '^copy/02' && parts="${parts:+$parts; }investor"
  echo "$FILES" | grep -q '^copy/03' && parts="${parts:+$parts; }states"
  echo "$FILES" | grep -q '^copy/05' && parts="${parts:+$parts; }glossary"
  echo "$FILES" | grep -q '^copy/project-instructions' && parts="${parts:+$parts; }project instructions"
  echo "$FILES" | grep -q '^\.claude/' && parts="${parts:+$parts; }skill"
  echo "$FILES" | grep -qE '^(docs/|README|CLAUDE)' && parts="${parts:+$parts; }guide"
  echo "$FILES" | grep -q '^tools/' && parts="${parts:+$parts; }tools"
  MSG="Copy sync: ${parts:-$(echo "$FILES" | wc -l | tr -d ' ') files}"
fi
{
  echo "$MSG"; echo
  echo "Shipped by tools/copy/sync.sh on $(date '+%d %b %Y %H:%M')."; echo
  git diff --cached --stat | sed 's/^/    /'
  if [ -n "${CLAUDECODE:-}" ]; then echo; echo "Co-Authored-By: Claude Fable 5.1 <noreply@anthropic.com>"; fi
} > "$TMP/msg"

B="copy-sync/$(date '+%Y%m%d-%H%M%S')"
git checkout -q -b "$B" || fail "cannot create branch $B"
if ! git commit -q -F "$TMP/msg"; then
  git checkout -q main; git branch -q -D "$B"
  fail "commit refused; usually signing. In fi-copy set gpg.format ssh, user.signingkey, commit.gpgsign true, and user.name/email to your GitHub identity"
fi
if ! ship_branch "$B"; then
  git checkout -q main 2>/dev/null
  fail "commit $B is on a local branch but push, PR or merge was refused (signature rule, team access or network). The next push run retries it"
fi
record ok "$MSG ($(git rev-parse --short HEAD))"
say "shipped to fi-copy main as $(git rev-parse --short HEAD): $MSG"
}
main "$@"
