#!/bin/bash
set -euo pipefail

mysql --protocol=socket --user=root --password="$MYSQL_ROOT_PASSWORD" <<SQL
CREATE DATABASE IF NOT EXISTS av_identity;
CREATE DATABASE IF NOT EXISTS av_business;
CREATE USER IF NOT EXISTS 'av_identity'@'%' IDENTIFIED BY '${IDENTITY_DB_PASSWORD}';
ALTER USER 'av_identity'@'%' IDENTIFIED BY '${IDENTITY_DB_PASSWORD}';
CREATE USER IF NOT EXISTS 'av_business'@'%' IDENTIFIED BY '${BUSINESS_DB_PASSWORD}';
ALTER USER 'av_business'@'%' IDENTIFIED BY '${BUSINESS_DB_PASSWORD}';
GRANT ALL PRIVILEGES ON av_identity.* TO 'av_identity'@'%';
GRANT ALL PRIVILEGES ON av_business.* TO 'av_business'@'%';
SQL
