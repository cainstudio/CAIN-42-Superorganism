#!/usr/bin/env bash
# Audit CAIN-42's public evidence on your own machine.
#   ./audit_cain42.sh          60-second audit: hash every file in the 259 public sealed bundles, check each
#                              Merkle root against its OMEGA seal, re-run every fast verifier, then a
#                              random sample of slow verifiers chosen by YOUR seed (CAIN_AUDIT_SEED)
#   ./audit_cain42.sh --full   re-run every bundle's own verifier (longer; see VERIFY_TIMING.json)
# Scope: the public archive, cain-42-trust-fabric-evidence. Another 439 bundles (cain-42-rsi-evidence) are withheld. They are
# not checked here and nothing is claimed for them.
# Exit code: 0 all public bundles passed, 1 one or more failed, 3 the public archive could not be downloaded.
# Needs: git, python3 >= 3.9, `pip install cryptography`. Imports no CAIN code.
set -euo pipefail
MODE="${1:-}"
REPOS="cain-42-trust-fabric-evidence"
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
  if [ ! -d "$1" ]; then echo "NOT AVAILABLE: the repository could not be downloaded, so its bundles were NOT CHECKED"; missing="$missing $1"; return; fi
  local out="$PWD/$1.txt" e=0; (cd "$1" && CAIN_AUDIT_BUDGET=$2 python3 verify_all.py $MODE) > "$out" || e=$?
  grep -E '^(FAIL|BLOCKED)' "$out" || true; tail -1 "$out"
  # A failure with a published reason is still a failure; it is listed and counted apart from an unknown one.
  explained=$((explained + $(grep -E '^FAIL' "$out" | grep -c '\[published:' || true)))
  if grep -E '^FAIL' "$out" | grep -qv '\[published:' || { [ $e -ne 0 ] && ! grep -qE '^FAIL' "$out"; }; then rc=1; fi
}
check cain-42-trust-fabric-evidence 45
echo "== total wall time: $(( $(date +%s) - start ))s (clone time excluded)"
if [ $rc -ne 0 ]; then echo "== RESULT: UNEXPLAINED FAILURE - see output above"
elif [ -n "$missing" ]; then echo "== RESULT: INCOMPLETE - $explained bundle(s) FAILED with a published reason, none without one; NOT CHECKED:$missing"; rc=3
elif [ $explained -gt 0 ]; then echo "== RESULT: $explained FAILED with a published reason, listed above"; rc=1
else echo "== RESULT: no failure in the public bundles"; fi
echo "== SCOPE: the 259 public bundles. 439 more are withheld: NOT CHECKED, and nothing is claimed for them"
exit $rc
