#!/usr/bin/env bash
# Simple HTTP health checker for homelab services
# Usage: ./health_check.sh
# Configure services below

set -euo pipefail

# Define services to check: "name url"
SERVICES=(
    "plex http://localhost:32400/web"
    "nas http://localhost/api/v2.0/system/state"
    "proxmox https://localhost:8006"
)

TIMEOUT=5
FAILURES=0

echo "=== Health Check $(date -u +%Y-%m-%dT%H:%M:%SZ) ==="

for entry in "${SERVICES[@]}"; do
    name=$(echo "$entry" | awk '{print $1}')
    url=$(echo "$entry" | awk '{print $2}')

    if curl -sf -o /dev/null --max-time "$TIMEOUT" "$url" 2>/dev/null; then
        echo "  ✓ $name — UP"
    else
        echo "  ✗ $name — DOWN ($url)"
        FAILURES=$((FAILURES + 1))
    fi
done

echo ""
if [ "$FAILURES" -gt 0 ]; then
    echo "RESULT: $FAILURES service(s) DOWN"
    exit 1
else
    echo "RESULT: All services healthy"
    exit 0
fi
