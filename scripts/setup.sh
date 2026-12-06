#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")/.."

sudo systemctl start mysql

MYSQL=(sudo mysql -u root)

if ! "${MYSQL[@]}" -e "SELECT 1" >/dev/null 2>&1; then
    MYSQL+=( -p )
fi

cat sql/01_create_database.sql \
    sql/02_create_tables.sql \
    sql/03_constraints.sql \
    sql/04_seed_data.sql \
    sql/06_views.sql \
    sql/07_indexes.sql \
    sql/08_security.sql | "${MYSQL[@]}"

echo "Database setup completed successfully."
