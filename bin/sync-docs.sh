#!/usr/bin/env bash
# vol-manifest-fetch (corilson9): Run tests locally before making changes.
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
