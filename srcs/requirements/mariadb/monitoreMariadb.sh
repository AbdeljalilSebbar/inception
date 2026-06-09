#!/bin/sh

set -e

# Ensure runtime directory exists
mkdir -p /run/mysqld
chown -R mysql:mysql /run/mysqld

# Initialize system tables if they don't exist
if [ ! -d "/var/lib/mysql/mysql" ]; then
    mysql_install_db --user=mysql --datadir=/var/lib/mysql
fi

# CRITICAL FIX 1: Add the --bootstrap flag so mariadbd processes commands without starting the engine network
# CRITICAL FIX 2: Use the exact variable names from your compose file (MYSQL_DATABASE, MYSQL_USER, etc.)
mariadbd --user=mysql --bootstrap << EOF
FLUSH PRIVILEGES;
CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO '${MYSQL_USER}'@'%';
ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
FLUSH PRIVILEGES;
EOF

echo "MariaDB initialization configuration completed successfully."

# Start MariaDB in foreground
exec mariadbd --user=mysql