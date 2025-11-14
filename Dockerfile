FROM php:8.3-fpm

# Приймаємо UID/GID локального юзера
ARG UID=1000
ARG GID=1000

# Системні пакети
RUN apt-get update && apt-get install -y \
    zip unzip git curl libpng-dev libonig-dev libxml2-dev libzip-dev libpq-dev \
    && docker-php-ext-install pdo pdo_pgsql pgsql zip gd

# Створення юзера з UID/GID хоста
RUN usermod -u $UID www-data && groupmod -g $GID www-data

# Встановлення Composer
RUN curl -sS https://getcomposer.org/installer \
    | php -- --install-dir=/usr/local/bin --filename=composer

WORKDIR /var/www
