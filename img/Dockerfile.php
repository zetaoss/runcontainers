FROM composer:2.11.2 AS composer

# Composer runs on the runtime PHP, so dependencies are resolved for the PHP that runs them.
FROM php:8.6-cli AS builder
COPY --from=composer /usr/bin/composer /usr/bin/composer
WORKDIR /app
RUN set -eux \
    && apt-get update && apt-get install -y --no-install-recommends \
    unzip \
    && rm -rf /var/lib/apt/lists/* \
    && composer require \
    simplehtmldom/simplehtmldom:2.0-RC2 \
    laravel/framework:^12.0

FROM php:8.6-cli
RUN set -eux \
    && useradd -m -d /home/user01 user01 \
    && apt-get update && apt-get install -y --no-install-recommends \
    libpng-dev \
    time \
    zlib1g-dev \
    && rm -rf /var/lib/apt/lists/* \
    && docker-php-ext-install gd
COPY --from=builder /app/vendor /home/user01/vendor

USER user01
WORKDIR /home/user01/
