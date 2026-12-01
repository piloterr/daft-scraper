#!/usr/bin/env bash
# Daft Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/daft/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.daft.ie/for-sale/150-an-fiodan-doughiska-co-galway/6649101
