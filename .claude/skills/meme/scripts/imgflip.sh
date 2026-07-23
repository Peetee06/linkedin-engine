#!/bin/bash
# Call the Imgflip API with credentials from the macOS Keychain (service "imgflip",
# username in the account field). Credentials never touch stdout.
# Usage: imgflip.sh <endpoint> [curl args...]
#   imgflip.sh get_memes
#   imgflip.sh caption_image --data-urlencode "template_id=..." --data-urlencode "boxes[0][text]=..."
set -euo pipefail

endpoint=${1:?usage: imgflip.sh <endpoint> [curl args...]}
shift

# get_memes is a public GET; everything else needs credentials via POST
if [[ $endpoint == get_memes ]]; then
  exec curl -sf "https://api.imgflip.com/$endpoint" "$@"
fi

user=$(security find-generic-password -s imgflip 2>/dev/null | awk -F'"' '/acct/{print $4}')
pass=$(security find-generic-password -s imgflip -w 2>/dev/null)
if [[ -z ${user} || -z ${pass} ]]; then
  echo "imgflip Keychain item missing or empty. Add it: security add-generic-password -s imgflip -a <username> -w" >&2
  exit 1
fi

exec curl -sf "https://api.imgflip.com/$endpoint" \
  --data-urlencode "username=$user" \
  --data-urlencode "password=$pass" \
  "$@"
