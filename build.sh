#!/usr/bin/env bash
set -euo pipefail
MACHIN="${MACHIN:-machin}"
"$MACHIN" encode noise.src > noise.mfl
"$MACHIN" build noise.mfl -o machin-noise
echo "built ./machin-noise"
