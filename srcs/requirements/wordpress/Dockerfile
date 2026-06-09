FROM debian:bookworm

RUN apt-get update && apt-get upgrade -y &&\
    apt-get install wget php8.2-fpm php8.2-mysql php8.2-cli php8.2-curl php8.2-zip php8.2-xml -y

WORKDIR /var/www/html/
    
COPY monitorePress.sh ./monitorePress.sh

RUN chmod +x monitorePress.sh

ENTRYPOINT [ "./monitorePress.sh" ]
