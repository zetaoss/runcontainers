FROM composer:2.11.2 AS composer

# Composer installs composer.lock on the runtime PHP. Dependabot (composer) updates composer.lock.
# composer.json turns off Composer's advisory blocking: some Packagist advisories have ranges that cover every
# version (PKSA-4hy6-m98j-dz9f ">=12.45.0|<13.27.0"), which would refuse the fixed releases too.
FROM php:8.6-cli AS builder
COPY --from=composer /usr/bin/composer /usr/bin/composer
WORKDIR /app
COPY composer.json composer.lock ./
RUN set -eux \
    && apt-get update && apt-get install -y --no-install-recommends \
    unzip \
    && rm -rf /var/lib/apt/lists/* \
    && composer install --no-dev --no-interaction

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
