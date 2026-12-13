# =============================================================================
# Bagisto Application Image
# Bagisto 2.4.7
#
# Contains:
#   - Ubuntu 24.04
#   - PHP 8.3
#   - PHP-FPM
#   - Nginx
#   - Supervisor
#   - Bagisto application
#
# Does NOT contain:
#   - MySQL
#   - Redis
#   - Elasticsearch
#
# Database is provided externally through:
#   DB_HOST=mysql
# =============================================================================

FROM ubuntu:24.04

ARG PHP_VERSION=8.3

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=UTC

# -----------------------------------------------------------------------------
# System packages
# -----------------------------------------------------------------------------

RUN apt-get update && apt-get install -y \
        apt-transport-https \
        ca-certificates \
        curl \
        git \
        gnupg \
        nano \
        software-properties-common \
        unzip \
        nginx \
        supervisor \
    && add-apt-repository ppa:ondrej/php -y \
    && apt-get update \
    && apt-get install -y \
        php${PHP_VERSION}-bcmath \
        php${PHP_VERSION}-calendar \
        php${PHP_VERSION}-cli \
        php${PHP_VERSION}-curl \
        php${PHP_VERSION}-exif \
        php${PHP_VERSION}-fpm \
        php${PHP_VERSION}-gd \
        php${PHP_VERSION}-gmp \
        php${PHP_VERSION}-imagick \
        php${PHP_VERSION}-intl \
        php${PHP_VERSION}-mbstring \
        php${PHP_VERSION}-mysql \
        php${PHP_VERSION}-redis \
        php${PHP_VERSION}-soap \
        php${PHP_VERSION}-sockets \
        php${PHP_VERSION}-xml \
        php${PHP_VERSION}-zip \
    && rm -rf /var/lib/apt/lists/*


# -----------------------------------------------------------------------------
# Composer
# -----------------------------------------------------------------------------

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer


# -----------------------------------------------------------------------------
# Application
# -----------------------------------------------------------------------------

WORKDIR /var/www/bagisto

COPY bagisto/ /var/www/bagisto/


# -----------------------------------------------------------------------------
# PHP dependencies
# -----------------------------------------------------------------------------

RUN composer install \
        --no-dev \
        --no-interaction \
        --prefer-dist \
        --optimize-autoloader \
        --no-scripts \
    && composer dump-autoload \
        --optimize \
        --no-dev \
    && rm -rf /root/.composer/cache


# -----------------------------------------------------------------------------
# Environment
# -----------------------------------------------------------------------------

RUN cp .env.example .env \
    && sed -i 's/^APP_DEBUG=.*/APP_DEBUG=false/' .env \
    && sed -i 's/^APP_URL=.*/APP_URL=http:\/\/localhost:8082/' .env \
    && sed -i 's/^DB_HOST=.*/DB_HOST=mysql/' .env \
    && sed -i 's/^DB_PORT=.*/DB_PORT=3306/' .env \
    && sed -i 's/^DB_DATABASE=.*/DB_DATABASE=bagisto/' .env \
    && sed -i 's/^DB_USERNAME=.*/DB_USERNAME=bagisto/' .env \
    && sed -i 's/^DB_PASSWORD=.*/DB_PASSWORD=bagisto/' .env


# -----------------------------------------------------------------------------
# PHP configuration
# -----------------------------------------------------------------------------

COPY bagisto/docker/production/shared/php.ini \
    /etc/php/${PHP_VERSION}/fpm/conf.d/99-production.ini

COPY bagisto/docker/production/shared/php.ini \
    /etc/php/${PHP_VERSION}/cli/conf.d/99-production.ini


# -----------------------------------------------------------------------------
# PHP-FPM configuration
# -----------------------------------------------------------------------------

COPY bagisto/docker/production/nginx/config/php-fpm.conf \
    /etc/php/${PHP_VERSION}/fpm/pool.d/www.conf


# -----------------------------------------------------------------------------
# Nginx configuration
# -----------------------------------------------------------------------------

RUN rm -f /etc/nginx/sites-enabled/default \
           /etc/nginx/sites-available/default

COPY bagisto/docker/production/nginx/config/nginx.conf \
    /etc/nginx/conf.d/bagisto.conf



RUN sed -i \
    -e '/^[[:space:]]*user[[:space:]]\+www-data;/d' \
    -e 's|/run/nginx.pid|/tmp/nginx.pid|g' \
    -e 's|error_log /var/log/nginx/error.log;|error_log /dev/stderr;|g' \
    -e 's|access_log /var/log/nginx/access.log;|access_log /dev/stdout;|g' \
    -e 's|/var/cache/nginx/client_temp|/tmp/nginx/client_temp|g' \
    -e 's|/var/cache/nginx/proxy_temp|/tmp/nginx/proxy_temp|g' \
    -e 's|/var/cache/nginx/fastcgi_temp|/tmp/nginx/fastcgi_temp|g' \
    -e 's|/var/cache/nginx/uwsgi_temp|/tmp/nginx/uwsgi_temp|g' \
    -e 's|/var/cache/nginx/scgi_temp|/tmp/nginx/scgi_temp|g' \
    /etc/nginx/nginx.conf

RUN sed -i '/^http[[:space:]]*{/a\
    client_body_temp_path /tmp/nginx/client_body;\
    proxy_temp_path /tmp/nginx/proxy;\
    fastcgi_temp_path /tmp/nginx/fastcgi;\
    uwsgi_temp_path /tmp/nginx/uwsgi;\
    scgi_temp_path /tmp/nginx/scgi;' /etc/nginx/nginx.conf

RUN sed -i \
    's|^error_log = .*|error_log = /proc/self/fd/2|' \
    /etc/php/${PHP_VERSION}/fpm/php-fpm.conf


# -----------------------------------------------------------------------------
# Supervisor configuration
# -----------------------------------------------------------------------------

COPY infrastructure/docker/bagisto-headless/supervisord.conf \
    /etc/supervisor/conf.d/bagisto.conf

# Configure Ubuntu's default Supervisor settings for non-root execution
RUN sed -i \
    -e 's|file=/var/run/supervisor.sock|file=/tmp/supervisor.sock|' \
    -e 's|serverurl=unix:///var/run/supervisor.sock|serverurl=unix:///tmp/supervisor.sock|' \
    -e 's|logfile=/var/log/supervisor/supervisord.log|logfile=/dev/null|' \
    -e 's|pidfile=/var/run/supervisord.pid|pidfile=/tmp/supervisord.pid|' \
    /etc/supervisor/supervisord.conf


# -----------------------------------------------------------------------------
# Entrypoint
# -----------------------------------------------------------------------------

COPY infrastructure/docker/bagisto-headless/entrypoint.sh \
    /usr/local/bin/entrypoint.sh

RUN chmod +x /usr/local/bin/entrypoint.sh



# -----------------------------------------------------------------------------
# Runtime user, directories and permissions
# -----------------------------------------------------------------------------

RUN groupadd --gid 1001 app \
    && useradd --uid 1001 --gid 1001 \
        --no-create-home \
        --shell /usr/sbin/nologin app \
    && mkdir -p \
        /var/log/supervisor \
        /var/log/bagisto \
        /var/log/nginx \
        /run/php \
        /var/cache/nginx \
        /var/lib/nginx \
        /tmp/nginx/client_body \
        /tmp/nginx/proxy \
        /tmp/nginx/fastcgi \
        /tmp/nginx/uwsgi \
        /tmp/nginx/scgi \
    && chown -R 1001:1001 \
        /var/www/bagisto \
        /var/log/supervisor \
        /var/log/bagisto \
        /var/log/nginx \
        /run/php \
        /var/cache/nginx \
        /var/lib/nginx \
        /tmp/nginx \
    && chmod -R 775 \
        /var/www/bagisto/storage \
        /var/www/bagisto/bootstrap/cache

# -----------------------------------------------------------------------------
# Nginx runs in foreground
# -----------------------------------------------------------------------------

EXPOSE 8080
USER 1001:1001

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

CMD ["/usr/bin/supervisord", "-n", "-c", "/etc/supervisor/supervisord.conf"]