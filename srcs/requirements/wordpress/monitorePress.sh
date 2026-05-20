#!/bin/sh

cd /tmp

wget https://wordpress.org/latest.tar.gz
tar -xzvf latest.tar.gz

mv wordpress /var/www/html/wordpress

chown -R www-data:www-data /var/www/html/wordpress
chmod -R 755 /var/www/html/wordpress
