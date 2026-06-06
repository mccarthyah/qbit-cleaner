#!/bin/sh

QBIT="http://10.10.10.81:8080"

CATEGORIES="tv|movies"

while true; do
  echo "[qbit-cleaner] running check..."

  curl -s "$QBIT/api/v2/torrents/info" \
  | jq -r '
    .[]
    | select(.category=="tv" or .category=="movies")
    | select(.state=="uploading" or .state=="seeding" or .completed==true)
    | .hash
  ' \
  | while read -r hash; do
      [ -z "$hash" ] && continue
      echo "Deleting $hash"

      curl -s -X POST "$QBIT/api/v2/torrents/delete" \
        --data "hashes=$hash&deleteFiles=true"
    done

  sleep 900
done
