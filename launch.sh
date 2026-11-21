#!/usr/bin/env bash
# ==============================================================================
# launch.sh - Launcher & Test Runner for cgroup Process Sandbox
# ==============================================================================
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=================================================================="
echo " 📦  cgroup-process-sandbox (cgroup v2 & PID 1 Namespace Runner)"
echo "=================================================================="

if [ "${1:-}" = "test" ] || [ "${1:-}" = "--test" ]; then
    echo "[*] Running Test Suite..."
    exec python3 "${DIR}/scripts/test_ethan_capped_run.py" -v
fi

if [ "$#" -gt 0 ]; then
    exec "${DIR}/scripts/ethan_capped_run.sh" "$@"
else
    echo "Usage: ./launch.sh [COMMAND...] | ./launch.sh --test"
    echo ""
    echo "Runs commands bounded by cgroup v2 memory limits and PID namespace isolation."
fi
