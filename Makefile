all: up

up:
	@mkdir -p /home/nbilyj/data/mariadb
	@mkdir -p /home/nbilyj/data/wordpress
	docker compose -f srcs/docker-compose.yml up -d --build

down:
	docker compose -f srcs/docker-compose.yml down

clean:
	docker compose -f srcs/docker-compose.yml down -v

fclean: clean
	docker system prune -af
	sudo rm -rf /home/nbilyj/data

re: fclean all

.PHONY: all up down clean fclean re
