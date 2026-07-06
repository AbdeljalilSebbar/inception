# User Documentation

## Overview

This project provides a complete Docker-based web stack composed of:

* NGINX (HTTPS reverse proxy)
* WordPress (PHP application)
* MariaDB (database)

The services communicate through Docker networking and store their data inside Docker volumes.

---

# Starting the Project

Build and start the entire stack:

```
make
```

or

```
docker compose up --build -d
```

---

# Stopping the Project

```
make down
```

or

```
docker compose down
```

---

# Removing Everything

```
make fclean
```

This removes:

* Containers
* Images
* Networks
* Volumes

Warning: removing volumes permanently deletes the database and website data.

---

# Accessing the Website

Open:

```
https://abdsebba.42.fr
```

Example:

```
https://abdsebba.42.fr
```

Because HTTPS is enabled, your browser may warn about the self-signed certificate.

This is expected during development.

---

# Accessing the WordPress Administration Panel

Visit:

```
https://abdsebba.42.fr/wp-admin
```

Login using the administrator credentials configured during installation.

---

# Credentials

Sensitive information is stored as Docker secrets.

Typical credentials include:

* MariaDB root password
* Database user password
* WordPress administrator password

The secret files are located inside the project's secrets directory.

---

# Checking Services

List running containers:

```
docker ps
```

View logs:

```
docker compose logs
```

View logs for one service:

```
docker compose logs nginx
```

```
docker compose logs wordpress
```

```
docker compose logs mariadb
```

---

# Checking Volumes

```
docker volume ls
```

Inspect a volume:

```
docker volume inspect <volume_name>
```

---

# Restarting Services

Restart every service:

```
docker compose restart
```

Restart only NGINX:

```
docker compose restart nginx
```

---

# Useful Commands

Show containers:

```
docker ps
```

Show images:

```
docker images
```

Show networks:

```
docker network ls
```

Show volumes:

```
docker volume ls
```
