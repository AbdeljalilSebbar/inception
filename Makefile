all: up

up:
	mkdir -p /home/abdsebba/Desktop/mariadb_backup
	mkdir -p /home/abdsebba/Desktop/wordpress_backup
	docker compose -f srcs/docker-compose.yml --env-file srcs/.env up -d --build

down:
	docker compose -f srcs/docker-compose.yml down

restart: down up

clean:
	docker compose -f srcs/docker-compose.yml down -v


.PHONY: up down restart build clean


#docker compose -f srcs/docker-compose.yml build --no-cache

#docker compose -f srcs/docker-compose.yml --env-file srcs/.env build --no-cache && mkdir -p /home/abdsebba/Desktop/mariadb_backup && mkdir -p /home/abdsebba/Desktop/wordpress_backup && docker compose -f srcs/docker-compose.yml --env-file srcs/.env up -d

# clean cache
#		docker builder prune -a
# list cache
#		docker buildx du
# delete volumes
#		docker system prune -a --volumes