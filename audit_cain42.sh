#!/usr/bin/env bash
# Audit CAIN-42's public evidence on your own machine.
#   ./audit_cain42.sh          60-second audit: hash every file in all 698 sealed bundles, check each
#                              Merkle root against its OMEGA seal, re-run every fast verifier, then a
#                              random sample of slow verifiers chosen by YOUR seed (CAIN_AUDIT_SEED)
#   ./audit_cain42.sh --full   re-run every bundle's own verifier (longer; see VERIFY_TIMING.json)
# Exit code: 0 everything checked, 1 failure, 3 a repository could not be downloaded.
# On 24 December 2026 cain-42-rsi-evidence is not public, so the result is INCOMPLETE (3).
# Needs: git, python3 >= 3.9, `pip install cryptography`. Imports no CAIN code.
set -euo pipefail
MODE="${1:-}"
REPOS="cain-42-rsi-evidence cain-42-trust-fabric-evidence"
mkdir -p cain42-audit && cd cain42-audit
python3 -c "import cryptography" 2>/dev/null || { echo "pip install cryptography first"; exit 1; }
for r in $REPOS; do
  [ -d "$r" ] || GIT_TERMINAL_PROMPT=0 git -c credential.helper= clone -q --depth 1 "https://github.com/cainstudio/$r.git" 2>/dev/null || true
done
start=$(date +%s); rc=0; missing=""; explained=0
export CAIN_AUDIT_SEED="${CAIN_AUDIT_SEED:-$(python3 -c 'import os;print(os.urandom(8).hex())')}"
echo "== audit seed: $CAIN_AUDIT_SEED (keep it: anyone can replay your exact sample)"
check() {  # repository, seconds
  echo "== $1"
  if [ ! -d "$1" ]; then echo "NOT AVAILABLE: this repository is not public, so its bundles were NOT CHECKED"; missing="$missing $1"; return; fi
  local out="$PWD/$1.txt" e=0; (cd "$1" && CAIN_AUDIT_BUDGET=$2 python3 verify_all.py $MODE) > "$out" || e=$?
  grep -E '^(FAIL|BLOCKED)' "$out" || true; tail -1 "$out"
  # A failure with a published reason is still a failure; it is listed and counted apart from an unknown one.
  explained=$((explained + $(grep -E '^FAIL' "$out" | grep -c '\[published:' || true)))
  if grep -E '^FAIL' "$out" | grep -qv '\[published:' || { [ $e -ne 0 ] && ! grep -qE '^FAIL' "$out"; }; then rc=1; fi
}
check cain-42-rsi-evidence 40
check cain-42-trust-fabric-evidence 18
echo "== total wall time: $(( $(date +%s) - start ))s (clone time excluded)"
if [ $rc -ne 0 ]; then echo "== RESULT: UNEXPLAINED FAILURE - see output above"
elif [ -n "$missing" ]; then echo "== RESULT: INCOMPLETE - $explained bundle(s) FAILED with a published reason, none without one; NOT CHECKED:$missing"; rc=3
elif [ $explained -gt 0 ]; then echo "== RESULT: $explained FAILED with a published reason, listed above"; rc=1
else echo "== RESULT: no unexplained failure in 698 sealed bundles"; fi
exit $rc
