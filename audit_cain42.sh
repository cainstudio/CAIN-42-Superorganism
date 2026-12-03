#!/usr/bin/env bash
# Audit CAIN-42's public evidence on your own machine.
#   ./audit_cain42.sh          60-second audit: hash every file in all 698 sealed bundles, check each
#                              Merkle root against its OMEGA seal, re-run every fast verifier, then a
#                              random sample of slow verifiers chosen by YOUR seed (CAIN_AUDIT_SEED)
#   ./audit_cain42.sh --full   re-run every bundle's own verifier (longer; see VERIFY_TIMING.json)
# Needs: git, python3 >= 3.9, `pip install cryptography`. Imports no CAIN code.
set -euo pipefail
MODE="${1:-}"
REPOS="cain-42-rsi-evidence cain-42-trust-fabric-evidence"
mkdir -p cain42-audit && cd cain42-audit
python3 -c "import cryptography" 2>/dev/null || { echo "pip install cryptography first"; exit 1; }
for r in $REPOS; do
  [ -d "$r" ] || git clone -q --depth 1 "https://github.com/cainstudio/$r.git"
done
start=$(date +%s); rc=0
export CAIN_AUDIT_SEED="${CAIN_AUDIT_SEED:-$(python3 -c 'import os;print(os.urandom(8).hex())')}"
echo "== audit seed: $CAIN_AUDIT_SEED (keep it: anyone can replay your exact sample)"
echo "== cain-42-rsi-evidence";          (cd cain-42-rsi-evidence && CAIN_AUDIT_BUDGET=40 python3 verify_all.py $MODE | tail -3) || rc=1
echo "== cain-42-trust-fabric-evidence"; (cd cain-42-trust-fabric-evidence && CAIN_AUDIT_BUDGET=18 python3 verify_all.py $MODE | tail -3) || rc=1
echo "== total wall time: $(( $(date +%s) - start ))s (clone time excluded)"
[ $rc -eq 0 ] && echo "== RESULT: no unexplained failure in 698 sealed bundles" || echo "== RESULT: UNEXPLAINED FAILURE - see output above"
exit $rc
