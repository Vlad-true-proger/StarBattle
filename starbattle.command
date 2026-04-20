#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

echo "Starting StarBattle..."

if [[ -x "$SCRIPT_DIR/starbattle.sh" ]]; then
  exec "$SCRIPT_DIR/starbattle.sh" "$@"
fi

if [[ -f "$SCRIPT_DIR/starbattle.py" ]]; then
  exec /usr/bin/env python3 "$SCRIPT_DIR/starbattle.py" "$@"
fi

echo "No StarBattle entrypoint found."
echo "Add one of the following files in this directory:"
echo "  - starbattle.sh (must be executable)"
echo "  - starbattle.py"
exit 1
