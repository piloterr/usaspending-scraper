#!/usr/bin/env bash
# USAspending Award API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./award.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/usaspending/award" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=CONT_AWD_GSFC0198106DNAS526555_8000_-NONE-_-NONE-.
