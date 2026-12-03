#!/usr/bin/env bash
# Audit CAIN-42's public evidence on your own machine.
#   ./audit_cain42.sh          quick: hash every file in every sealed bundle, check each Merkle root
#                              against its OMEGA seal, and re-run every fast verifier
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
for r in $REPOS; do
  echo "== $r"; (cd "$r" && python3 verify_all.py $MODE | tail -1) || rc=1
done
echo "== total wall time: $(( $(date +%s) - start ))s (clone time excluded)"
exit $rc
