#!/bin/bash

DATE=$(date +"%Y-%m-%d_%H-%M-%S")
DIR=./backup/$DATE
mkdir -p $DIR

echo "MYSQL BACKUP..."
mysqldump -h 127.0.0.1 -u root -proot123 \
  --single-transaction \
  --routines \
  --triggers \
  --events \
  testdb | gzip > $DIR/mysql.sql.gz

echo "POSTGRES BACKUP..."
PGPASSWORD=postgres123 pg_dump -h localhost \
  -U postgres -F c -d testdb \
  -f $DIR/postgres.dump

echo "MONGO BACKUP..."
mongodump --username root --password mongo123 \
  --authenticationDatabase admin \
  --db testdb \
  --out $DIR/mongo

echo "Backup Completed!"