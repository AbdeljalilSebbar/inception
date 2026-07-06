*This project has been created as part of the 42 curriculum by abdsebba.*

# Inception

## Description

Inception is a system administration project from the 42 curriculum that introduces Docker, containerization, networking, and service orchestration.

The goal of the project is to build a complete web infrastructure using Docker Compose. Each service runs inside its own container and communicates with the others through a dedicated Docker network.

The mandatory stack includes:

* NGINX with TLS
* WordPress with PHP-FPM
* MariaDB
* Docker volumes for persistent data
* Docker secrets for sensitive information
* A custom Docker network

The project demonstrates how modern applications can be deployed as isolated services instead of installing everything directly on the operating system.

---

# Project Architecture

```
                HTTPS
                  │
                  ▼
             +-----------+
             |   NGINX   |
             +-----------+
                  │
          FastCGI │
                  ▼
          +---------------+
          | PHP-FPM       |
          | WordPress     |
          +---------------+
                  │
            SQL Queries
                  ▼
           +-------------+
           |  MariaDB    |
           +-------------+

Persistent Data
----------------
WordPress Volume
MariaDB Volume

Docker Secrets
----------------
Database password
Root password
WordPress credentials
```

---

# Docker in this Project

Docker is used to package every service into its own isolated environment.

Instead of installing NGINX, PHP, and MariaDB directly on the host machine, each one runs inside an independent container built from its own Dockerfile.

Docker Compose is responsible for creating:

* Containers
* Networks
* Volumes
* Secrets

with a single command.

---

# Project Sources

The project is composed of:

* Dockerfiles for every service
* docker-compose.yml
* Makefile
* NGINX configuration
* PHP configuration
* MariaDB initialization scripts
* WordPress installation script
* Docker secrets
* Persistent Docker volumes

---

# Main Design Choices

## Separate Containers

Each service runs independently.

Advantages:

* Better isolation
* Easier debugging
* Easier replacement of services
* Follows Docker best practices

---

## Custom Bridge Network

All containers communicate through a user-defined bridge network.

This provides:

* Automatic DNS resolution
* Network isolation
* Easy service discovery

For example:

```
fastcgi_pass wordpress:9000;
```

NGINX can reach the WordPress container simply by using its service name.

---

## Docker Secrets

Passwords are stored as Docker secrets instead of hardcoding them inside images or environment variables.

Advantages:

* Better security
* Not visible through `docker inspect`
* Easier credential management

---

## Named Volumes

MariaDB and WordPress data are stored inside Docker named volumes.

This guarantees that data survives container recreation.

---

# Comparisons

## Virtual Machines vs Docker

| Virtual Machines                 | Docker                  |
| -------------------------------- | ----------------------- |
| Includes a full operating system | Shares the host kernel  |
| Heavy                            | Lightweight             |
| Slower startup                   | Starts in seconds       |
| Uses more RAM and disk           | Uses fewer resources    |
| Strong hardware virtualization   | Process-level isolation |

Docker is faster and more resource-efficient because containers share the host kernel instead of running separate operating systems.

---

## Secrets vs Environment Variables

### Environment Variables

* Easy to configure
* Visible through `docker inspect`
* Suitable for non-sensitive configuration

### Docker Secrets

* Intended for sensitive data
* Mounted as files inside the container
* Better security

Passwords should always be stored as secrets whenever possible.

---

## Docker Network vs Host Network

### Bridge Network

* Containers are isolated
* Internal DNS
* Containers communicate by service name
* More secure

### Host Network

* Shares the host network directly
* No isolation
* Better performance
* Mainly used for special networking cases

This project uses a custom bridge network.

---

## Docker Volumes vs Bind Mounts

### Docker Volumes

* Managed by Docker
* Portable
* Recommended for databases
* Better performance

### Bind Mounts

* Maps a host directory directly
* Easy to edit files
* Depends on host filesystem

The project uses named Docker volumes for persistent application data.

---

# Instructions

## Clone

```
git clone <repository>
cd inception
```

---

## Build

```
make
```

---

## Stop

```
make down
```

---

## Remove everything

```
make fclean
```

---

## Rebuild

```
make re
```

---

# Resources

## Docker

* https://docs.docker.com/
* https://docs.docker.com/compose/
* https://docs.docker.com/engine/

## NGINX

* https://labex.io/questions/what-is-the-purpose-of-the-nginx-g-daemon-off-command-in--871954
* https://trac.nginx.org/nginx/ticket/2394?cversion=0&cnum_hist=3
* https://www.digitalocean.com/community/tutorials/understanding-and-implementing-fastcgi-proxying-in-nginx
* https://blog.everpuredata.com/purely-technical/what-is-the-etc-hosts-file-in-linux/

## MariaDB

* https://mariadb.com/docs/server/clients-and-utilities/deployment-tools/mariadb-install-db
* https://dev.mysql.com/doc/refman/5.7/en/mysql-install-db.html
* https://serverfault.com/questions/279366/what-should-mysqld-sock-contain-why-dont-i-have-it
* https://serverfault.com/questions/279366/what-should-mysqld-sock-contain-why-dont-i-have-it
* https://mariadb.com/docs/server/mariadb-quickstart-guides/mariadb-remote-connection-guide

## WordPress

* https://developer.wordpress.org/
* https://developer.wordpress.org/cli/commands/

## PHP-FPM

* https://medium.com/@jayprakash01/understanding-cgi-fastcgi-and-php-fpm-in-nginx-with-php-applications-a6a6c0b7b91d

## AI Usage

AI was used as a learning assistant throughout the project.

It was mainly used for:

* Understanding Docker concepts
* Learning Docker networking
* Understanding Docker volumes and secrets
* Understanding NGINX configuration
* Learning PHP-FPM communication with NGINX
* Reviewing shell scripts
* Improving project documentation

All implementation, debugging, testing, and final validation were completed manually after understanding the concepts provided by AI.
