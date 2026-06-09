FROM debian:bookworm

RUN apt-get update && apt-get upgrade -y &&\
    apt-get install mariadb-server mariadb-client -y 

COPY /conf/maria.cnf /etc/mysql/mariadb.conf.d/maria.cnf

COPY monitoreMariadb.sh /monitoreMariadb.sh

RUN mkdir -p /run/mysqld && chown -R mysql:mysql /run/mysqld &&\
    chmod +x /monitoreMariadb.sh

ENTRYPOINT [ "/monitoreMariadb.sh" ]
