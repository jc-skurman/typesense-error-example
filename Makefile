
CURDIR_BASENAME = $(notdir ${CURDIR})

SHELL = /bin/bash
DOTENV = $(shell cat .env )
HOST_DB_PORT = $(shell cat .env | grep "^HOST_DB_PORT=" | sed 's/HOST_DB_PORT=//')
DB_DATABASE = $(shell cat .env | grep "^DB_DATABASE=" | sed 's/DB_DATABASE=//')
DB_USERNAME = $(shell cat .env | grep "^DB_USERNAME=" | sed 's/DB_USERNAME=//')
DB_PASSWORD = $(shell cat .env | grep "^DB_PASSWORD=" | sed 's/DB_PASSWORD=//')
DB_DOCKER_CONTAINER = $(shell [[ `${DC} images` =~ "mysql" ]] && echo '1' || echo '0')
MYSQL_MAX_WAIT='120'

USERID = $(shell id -u $$USER)

chown:
	sudo chown -R $$(whoami) docker-compose.* src/

