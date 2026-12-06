# Backup and Restore

## Backup

sudo mysqldump --databases gamestop_db > backup.sql

## Restore

sudo mysql < backup.sql

## Verification

sudo mysql -e "USE gamestop_db; SHOW TABLES;"

Backups should be stored securely.
Database roles must be recreated separately using 08_security.sql.
