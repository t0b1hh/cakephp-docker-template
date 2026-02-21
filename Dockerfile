FROM php:8.2-cli

RUN apt-get update && apt-get install -y \
    libicu-dev \
    libonig-dev \
    libzip-dev \
    unzip \
    && docker-php-ext-install intl mbstring pdo pdo_mysql \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

WORKDIR /app
#COPY my_app/ .
#RUN composer install --no-interaction

EXPOSE 8765
CMD ["php", "-S", "0.0.0.0:8765", "-t", "webroot"]
