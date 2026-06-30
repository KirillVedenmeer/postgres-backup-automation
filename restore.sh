#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: ./restore.sh backup_file.sql"
    exit 1
fi

FILE=$1

echo "Restoring database from $FILE..."

cat $FILE | docker exec -i postgres_db psql -U user devopsdb

echo "Restore completed"