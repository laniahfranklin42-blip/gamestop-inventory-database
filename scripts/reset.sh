#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")/.."

echo "WARNING: This deletes and rebuilds gamestop_db."
read -r -p "Type YES to continue: " answer

if [ "$answer" != "YES" ]; then
    echo "Reset cancelled."
    exit 0
fi

MYSQL=(sudo mysql -u root)

if ! "${MYSQL[@]}" -e "SELECT 1" >/dev/null 2>&1; then
    MYSQL+=(-p)
fi

"${MYSQL[@]}" -e "DROP DATABASE IF EXISTS gamestop_db;"

bash scripts/setup.sh
