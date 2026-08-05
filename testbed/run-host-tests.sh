#!/bin/bash
set -euo pipefail
cd ~/Projects/kali-zen-suite/testbed

if ! docker compose ps | grep -q "kali-target.*running"; then
  docker compose up -d --build kali-target
fi

sleep 5
docker exec -i kali-target bash /workspace/test-runner.sh || true

cp report.txt reports/report-$(date -u +"%Y%m%dT%H%M%SZ").txt 2>/dev/null || true

# Failure threshold alert
if grep -qE "SQLi|FLAG|root|disabled|error|Traceback" report.txt 2>/dev/null; then
  echo "vuln-test: findings detected in $(pwd)/report.txt"
else
  echo "vuln-test: clean"
fi
