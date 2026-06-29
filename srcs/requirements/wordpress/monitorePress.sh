#!/bin/sh
set -e

if [ -f /etc/php/8.2/fpm/pool.d/www.conf ]; then
    sed -i 's|listen = /run/php/php8.2-fpm.sock|listen = 0.0.0.0:9000|g' /etc/php/8.2/fpm/pool.d/www.conf
    sed -i 's|listen = 127.0.0.1:9000|listen = 0.0.0.0:9000|g' /etc/php/8.2/fpm/pool.d/www.conf
fi

if [ ! -f /var/www/html/wp-config.php ]; then
    cd /var/www/html/

    wget https://wordpress.org/latest.tar.gz

    tar -xzvf latest.tar.gz --strip-components=1

    rm -rf latest.tar.gz
fi

chown -R www-data:www-data /var/www/html
chmod -R 755 /var/www/html

if [ ! -f /var/www/html/wp-config.php ]; then
    rm -f /var/www/html/wp-config-sample.php

    wp config create --dbname="$DATABASE_NAME" \
                     --dbuser="$USER_NAME" \
                     --dbpass="$PASSWORD_USER" \
                     --dbhost="$DATABASE_HOST" \
                     --allow-root

    wp core install --url="$ADMIN_URL" \
                    --title="42 Page for Inception" \
                    --admin_user="$USER_ADMIN" \
                    --admin_password="$ADMIN_PASSWORD" \
                    --admin_email="$EMAIL_ADMIN" \
                    --allow-root
    
    wp user create "$USER_LOGIN" "$USER_EMAIL" \
                    --role="$USER_ROLE" \
                    --user_pass="$USER_PASSWORD" \
                    --nickname="$USER_NICENAME" \
                    --first_name="$USER_FIRSTNAME" \
                    --last_name="$USER_LASTNAME" \
                    --allow-root

fi

exec php-fpm8.2 -F