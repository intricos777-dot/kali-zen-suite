#!/bin/bash
set -euo pipefail
bash ~/Projects/kali-zen-suite/testbed/codeset-scan.sh >/tmp/codeset-scan-latest.txt 2>&1 || true
if grep -qiE "secret|AKIA|ghp_|sk_live|BEGIN.*PRIVATE KEY|f\"SELECT|shell=True" /tmp/codeset-scan-latest.txt; then
  echo "codeset-scan: issues detected in /tmp/codeset-scan-latest.txt"
else
  echo "codeset-scan: clean"
fi
