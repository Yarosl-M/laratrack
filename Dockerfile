FROM php:8.1-cli

RUN apt-get update \
    && apt-get install -y --no-install-recommends git libonig-dev libpq-dev libzip-dev unzip \
    && docker-php-ext-install bcmath mbstring pdo_pgsql zip \
    && rm -rf /var/lib/apt/lists/*

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html
