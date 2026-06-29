#!/bin/sh

set -e

mkdir -p /run/mysqld
chown -R mysql:mysql /run/mysqld

if [ ! -d "/var/lib/mysql/mysql" ]; then
    bin/mysql_install_db --user=mysql --datadir=/var/lib/mysql
fi

mariadbd --user=mysql --bootstrap << EOF
FLUSH PRIVILEGES;
CREATE DATABASE IF NOT EXISTS \`${DATABASE_NAME}\`;
CREATE USER IF NOT EXISTS '${USER_NAME}'@'%' IDENTIFIED BY '${PASSWORD_USER}';
GRANT ALL PRIVILEGES ON \`${DATABASE_NAME}\`.* TO '${USER_NAME}'@'%';
ALTER USER 'root'@'localhost' IDENTIFIED BY '${PASSWORD_ROOT}';
FLUSH PRIVILEGES;
EOF

exec mariadbd --user=mysql --datadir=/var/lib/mysql