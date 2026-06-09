#!/bin/sh

# Exit immediately if a command exits with a non-zero status
set -e

# CRITICAL FIX: Update PHP-FPM configuration to listen on port 9000 instead of a Unix socket
# This allows Nginx to communicate with WordPress over the Docker bridge network
if [ -f /etc/php/8.2/fpm/pool.d/www.conf ]; then
    sed -i 's|listen = /run/php/php8.2-fpm.sock|listen = 0.0.0.0:9000|g' /etc/php/8.2/fpm/pool.d/www.conf
    sed -i 's|listen = 127.0.0.1:9000|listen = 0.0.0.0:9000|g' /etc/php/8.2/fpm/pool.d/www.conf
fi

# Check if WordPress is already present
if [ ! -f /var/www/html/wp-config.php ] && [ ! -f /var/www/html/index.php ]; then
    
    # 1. Move directly into your web root
    cd /var/www/html/
    
    # 2. Download the archive right here
    wget https://wordpress.org/latest.tar.gz
    
    # 3. Extract the contents directly, stripping away the outer 'wordpress' folder layer
    tar -xzvf latest.tar.gz --strip-components=1

    # 4. Remove the downloaded archive immediately
    rm -rf latest.tar.gz
fi

# Always ensure correct permissions on every startup
chown -R www-data:www-data /var/www/html
chmod -R 755 /var/www/html

# Execute the main PHP-FPM process
exec php-fpm8.2 -F