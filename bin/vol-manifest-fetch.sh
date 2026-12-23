#!/usr/bin/env sh
trap 'exit 0' PIPE
url="${1:?usage: vol-manifest-fetch <url>}"
curl -fsSL "$url" | while IFS= read -r line; do
  case "$line" in
    ""|\#*) continue ;;
    *) printf "%s\n" "$line" ;;
  esac
done