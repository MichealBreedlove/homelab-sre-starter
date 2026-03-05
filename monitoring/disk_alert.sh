#!/usr/bin/env bash
# Alert when disk usage exceeds threshold
# Usage: ./disk_alert.sh [threshold_percent]
# Default threshold: 85%

set -euo pipefail

THRESHOLD=${1:-85}
ALERT=0

echo "=== Disk Usage Check $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="
echo "Threshold: ${THRESHOLD}%"
echo ""

df -h --output=target,pcent,size,avail | tail -n +2 | while read -r mount pct size avail; do
    usage=${pct%%%}
    if [ "$usage" -ge "$THRESHOLD" ]; then
        echo "  ⚠ $mount — ${pct} used (${avail} free of ${size})"
        ALERT=1
    else
        echo "  ✓ $mount — ${pct} used"
    fi
done

if [ "$ALERT" -gt 0 ]; then
    echo ""
    echo "RESULT: Disk usage exceeds ${THRESHOLD}% on one or more mounts"
    exit 1
fi
