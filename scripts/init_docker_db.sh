#!/bin/bash
# This script runs inside the MySQL container during first startup
# It imports base Cosmic schema + Account Customizer migrations

echo "Initializing CosmicMS database with base schema and account customizer..."

# Base tables (001-024)
for f in /docker-entrypoint-initdb.d/tables/*.sql; do
  echo "Importing $(basename $f)..."
  mysql -u root -p${MYSQL_ROOT_PASSWORD} ${MYSQL_DATABASE} < "$f"
done

# Base data (101-161)
for f in /docker-entrypoint-initdb.d/data/*.sql; do
  echo "Importing $(basename $f)..."
  mysql -u root -p${MYSQL_ROOT_PASSWORD} ${MYSQL_DATABASE} < "$f"
done

# Account Customizer migrations
if [ -d "/migrations" ]; then
  for f in /migrations/V*.sql; do
    if [ -f "$f" ]; then
      echo "Applying $(basename $f)..."
      mysql -u root -p${MYSQL_ROOT_PASSWORD} ${MYSQL_DATABASE} < "$f"
    fi
  done
fi

echo "Database initialization complete!"
