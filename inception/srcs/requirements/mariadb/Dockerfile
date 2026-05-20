FROM debian:bookworm

RUN apt update && apt upgrade -y

RUN apt install mariadb-server mariadb-client -y \
    sudo apt install php8.2-fpm php8.2-mysql php8.2-cli php8.2-curl php8.2-zip php8.2-xml -y

RUN chmod +x monitoreMariadb.sh

CMD bash monitoreNginx.sh

