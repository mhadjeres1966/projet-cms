#!/bin/sh
set -e
WP_URL="${1:-http://localhost:8080}"
PS_URL="${2:-http://localhost:8081}"

echo "Testing WordPress at $WP_URL..."
wp_code=$(curl -o /dev/null -s -w "%{http_code}" "$WP_URL")

echo "Testing Prestashop at $PS_URL..."
ps_code=$(curl -o /dev/null -s -w "%{http_code}" "$PS_URL")

if [ "$wp_code" -ge 200 ] && [ "$wp_code" -lt 400 ] && [ "$ps_code" -ge 200 ] && [ "$ps_code" -lt 400 ]; then
  echo "✅ Tests OK"
else
  echo "❌ Tests KO"
  exit 1
fi
