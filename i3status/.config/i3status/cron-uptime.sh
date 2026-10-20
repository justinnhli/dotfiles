#!/bin/bash

set -euo pipefail

SCRIPT_DIR="$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
uptime -p | sed 's/^up //; s/\([0-9]\+\) \([a-z]\)[a-z]*/\1\2/g; s/, //g;' > "$SCRIPT_DIR/uptime"
