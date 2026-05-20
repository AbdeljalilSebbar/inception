FROM debian:bookworm

RUN apt update && apt upgrade -y && apt install -y nginx

COPY conf/nginx.conf /etc/nginx/nginx.conf

COPY monitoreNginx.sh /monitoreNginx.sh

RUN chmod +x monitoreNginx.sh

CMD bash monitoreNginx.sh
