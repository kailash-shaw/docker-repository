#!/bin/bash

DIR=./backup/$1

echo "MYSQL RESTORE..."
gunzip < $DIR/mysql.sql.gz | \
mysql -h 127.0.0.1 -u root -proot123 testdb

echo "POSTGRES RESTORE..."
PGPASSWORD=postgres123 pg_restore \
  -h localhost -U postgres \
  -d testdb -c \
  $DIR/postgres.dump

echo "MONGO RESTORE..."
mongorestore --username root --password mongo123 \
  --authenticationDatabase admin \
  --drop \
  --db testdb \
  $DIR/mongo/testdb

echo "Restore Completed!"