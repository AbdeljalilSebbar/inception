FROM debian:bookworm

RUN apt update && apt upgrade -y

WORKDIR /var/www/html/

RUN chmod +x monitorePress.sh

CMD bash monitorePress.sh
