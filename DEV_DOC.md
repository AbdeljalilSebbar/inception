# Developer Documentation

## Project Structure

```
.
├── Makefile
├── docker-compose.yml
├── secrets/
├── srcs/
│   ├── requirements/
│   │   ├── nginx/
│   │   ├── wordpress/
│   │   └── mariadb/
│   └── ...
├── README.md
├── USER_DOC.md
└── DEV_DOC.md
```

---

# Prerequisites

Required software:

* Docker
* Docker Compose
* GNU Make

Verify installation:

```
docker --version
docker compose version
make --version
```

---

# Configuration

Before starting the project:

1. Create the required secret files.
2. Configure environment variables if used.
3. Update `/etc/hosts` with your domain if necessary.

Example:

```
127.0.0.1 login.42.fr
```

---

# Building the Project

```
make
```

This command:

* Builds every Docker image
* Creates networks
* Creates volumes
* Creates containers
* Starts the stack

---

# Rebuilding

```
make re
```

or

```
docker compose up --build
```

---

# Stopping

```
make down
```

---

# Removing Everything

```
make fclean
```

---

# Managing Containers

Show running containers:

```
docker ps
```

Open a shell:

```
docker exec -it nginx bash
```

```
docker exec -it wordpress bash
```

```
docker exec -it mariadb bash
```

Restart one service:

```
docker compose restart wordpress
```

---

# Managing Volumes

List:

```
docker volume ls
```

Inspect:

```
docker volume inspect wordpress_data
```

Remove:

```
docker volume rm <volume_name>
```

---

# Managing Networks

List:

```
docker network ls
```

Inspect:

```
docker network inspect inception_network
```

---

# Persistent Data

Database files are stored inside the MariaDB Docker volume.

WordPress files are stored inside the WordPress Docker volume.

Because named Docker volumes are used, deleting containers does not delete the stored data.

---

# Secrets

Sensitive credentials are provided through Docker secrets.

Typical secret files include:

* db_password
* db_root_password
* wp_admin_password
* wp_user_password

Containers read these files during initialization.

---

# Docker Compose

Docker Compose defines:

* Services
* Networks
* Volumes
* Secrets
* Dependencies

Running a single command recreates the complete infrastructure.

---

# Troubleshooting

View logs:

```
docker compose logs
```

Inspect containers:

```
docker inspect <container_name>
```

Inspect volumes:

```
docker volume inspect <volume_name>
```

Inspect networks:

```
docker network inspect <network_name>
```

Check resource usage:

```
docker stats
```
