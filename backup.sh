#!/bin/bash

DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_DIR="./backups"
FILE="backup_$DATE.sql"

mkdir -p $BACKUP_DIR

echo "Creating backup..."

docker exec postgres_db pg_dump -U user devopsdb > $BACKUP_DIR/$FILE

echo "Backup saved to $BACKUP_DIR/$FILE"
