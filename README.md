# PostgreSQL Backup Automation

Проект для автоматизации backup и restore PostgreSQL базы данных.

## Структура

```text
postgres-backup-automation
├── backups
├── backup.sh
├── docker-compose.yml
├── README.md
└── restore.sh
```

## Запуск базы

```bash
docker compose up -d
```

## Создание backup

```bash
./backup.sh
```

Backup сохраняется в папку:

```text
backups/
```

## Restore базы

```bash
./restore.sh backups/
backup_YYYY-MM-DD_HH-MM-SS.sql
```
