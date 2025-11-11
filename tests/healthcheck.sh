#!/bin/sh
set -e
WP_URL="${1:-http://localhost:30080}"

echo "Tester  WordPress sur $WP_URL..."
wp_code=$(curl -o /dev/null -s -w "%{http_code}" "$WP_URL")

if [ "$wp_code" -ge 200 ] && [ "$wp_code" -lt 400 ] ; then
  echo " Tests effectué avec succès : OK"
else
  echo " Tests échoués:  KO"
  exit 1
fi
