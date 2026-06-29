FROM debian:bookworm

RUN apt-get update && \
    apt-get install -y wget php8.2-fpm php8.2-mysql

RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x wp-cli.phar \
    && mv wp-cli.phar /usr/local/bin/wp

WORKDIR /var/www/html/
    
COPY monitorePress.sh /monitorePress.sh

RUN chmod +x /monitorePress.sh

ENTRYPOINT [ "/monitorePress.sh" ]
