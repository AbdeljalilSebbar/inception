FROM debian:bookworm

RUN apt-get update && apt-get install -y nginx openssl

# Create the folder and generate the self-signed key/cert matching your config paths
RUN mkdir -p /etc/ssl/certs /etc/ssl/private && \
    openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout /etc/ssl/private/ssl-cert-snakeoil.key \
    -out /etc/ssl/certs/ssl-cert-snakeoil.pem \
    -subj "/C=MA/ST=Khouribga/L=Khouribga/O=42/OU=1337/CN=abdsebba.42.fr"

COPY conf/nginx.conf /etc/nginx/nginx.conf

CMD ["nginx", "-g", "daemon off;"]