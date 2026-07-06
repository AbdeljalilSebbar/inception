NAME        = inception

COMPOSE     = docker compose -f srcs/docker-compose.yml --env-file srcs/.env

DB_DATA     = /home/abdsebba/data/mariadb_backup
WP_DATA     = /home/abdsebba/data/wordpress_backup

all: up

up:
	@mkdir -p $(WP_DATA)
	@mkdir -p $(DB_DATA)
	@$(COMPOSE) up -d --build

build:
	@mkdir -p $(WP_DATA)
	@mkdir -p $(DB_DATA)
	@$(COMPOSE) build

down:
	@$(COMPOSE) down

restart: down up

images:
	@docker images

volumes:
	@docker volume ls

networks:
	@docker network ls

clean:
	@$(COMPOSE) down -v --remove-orphans

fclean: clean
	@docker image prune -af
	@docker builder prune -af
	@docker volume prune -f
	@docker network prune -f

re: fclean all

.PHONY: all up build down restart images volumes networks clean fclean re