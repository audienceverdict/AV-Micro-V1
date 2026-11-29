#!/bin/sh
# Provision only SocialMedia-owned storage; safe for populated AV MySQL volumes.
set -eu
: "${MYSQL_HOST:=mysql}"
: "${MYSQL_ROOT_PASSWORD:?MySQL administrative credential is required}"
: "${IDENTITY_DB_PASSWORD:=local-identity-password}"
: "${BUSINESS_DB_PASSWORD:=local-business-password}"
: "${SOCIAL_MEDIA_DB_PASSWORD_FILE:=/run/secrets/social_media_db_password}"
sync_password=$(tr -d '\r\n' < "$SOCIAL_MEDIA_DB_PASSWORD_FILE")
# setup-local.sh generates 32-byte hex secrets. Validate before SQL interpolation.
case "$sync_password" in
  ''|*[!a-fA-F0-9]*) echo "SocialMedia database secret must be 64 hexadecimal characters" >&2; exit 1 ;;
esac
if [ "${#sync_password}" -ne 64 ]; then
  echo "SocialMedia database secret must be 64 hexadecimal characters" >&2
  exit 1
fi
# Passwords are interpolated into SQL below; permit only SQL-safe generated/default characters.
case "$IDENTITY_DB_PASSWORD" in ''|*[!a-zA-Z0-9_.-]*) echo "IDENTITY_DB_PASSWORD contains unsupported characters" >&2; exit 1 ;; esac
case "$BUSINESS_DB_PASSWORD" in ''|*[!a-zA-Z0-9_.-]*) echo "BUSINESS_DB_PASSWORD contains unsupported characters" >&2; exit 1 ;; esac
export MYSQL_PWD="$MYSQL_ROOT_PASSWORD"
mysql --protocol=tcp --host="$MYSQL_HOST" --user=root <<SQL
CREATE DATABASE IF NOT EXISTS av_identity;
CREATE DATABASE IF NOT EXISTS av_business;
CREATE USER IF NOT EXISTS 'av_identity'@'%' IDENTIFIED BY '$IDENTITY_DB_PASSWORD';
ALTER USER 'av_identity'@'%' IDENTIFIED BY '$IDENTITY_DB_PASSWORD';
GRANT ALL PRIVILEGES ON av_identity.* TO 'av_identity'@'%';
CREATE USER IF NOT EXISTS 'av_business'@'%' IDENTIFIED BY '$BUSINESS_DB_PASSWORD';
ALTER USER 'av_business'@'%' IDENTIFIED BY '$BUSINESS_DB_PASSWORD';
GRANT ALL PRIVILEGES ON av_business.* TO 'av_business'@'%';
CREATE DATABASE IF NOT EXISTS social_media CHARACTER SET utf8mb4 COLLATE utf8mb4_bin;
CREATE USER IF NOT EXISTS 'social_media'@'%' IDENTIFIED BY '$sync_password';
ALTER USER 'social_media'@'%' IDENTIFIED BY '$sync_password';
GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, ALTER, INDEX, REFERENCES, DROP ON social_media.* TO 'social_media'@'%';
SQL
unset MYSQL_PWD sync_password IDENTITY_DB_PASSWORD BUSINESS_DB_PASSWORD
echo "Application databases, users, and grants are ready"
