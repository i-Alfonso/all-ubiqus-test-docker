FROM php:8.1-apache as build-base

RUN export DEBIAN_FRONTEND=noninteractive \
		&& apt-get update --fix-missing \ 
		&& apt-get install -y --no-install-recommends apt-utils \
        libfreetype6-dev \
        libjpeg62-turbo-dev \
        libmcrypt-dev \
        libpng-dev \
        libbz2-dev \
        libicu-dev \
        libzip-dev \
        build-essential \
        libssl-dev \
        unzip \
        zlib1g-dev \
        libjpeg-dev \
        curl \
        iputils-ping \
        dialog \
        pv \
        git \
        gzip \
        libpq-dev \
        mariadb-client \
        imagemagick \
        libmagickwand-dev \
        libpcre3-dev \
        ca-certificates \
    && docker-php-ext-configure gd \
    && docker-php-ext-install gd bcmath opcache pdo_mysql zip bz2 \
    && yes | pecl install imagick \
    && docker-php-ext-enable imagick \
    && curl -sS https://getcomposer.org/installer | php && mv composer.phar /usr/local/bin/composer \
    && a2enmod headers && a2enmod rewrite

RUN apt-get clean && rm -rf /tmp/*

# Create user and set ownership and permissions as required
ENV USR="app" GRP="www-data"
RUN adduser --system --disabled-password "${USR}" && usermod -a -G "${GRP}" "${USR}"

COPY php/scripts /opt/drupal-scripts
ADD php/devops.dev.conf /etc/apache2/sites-available/000-default.conf
ADD php/php.ini /usr/local/etc/php/

## Dev Base
FROM build-base as build-dev

RUN yes | pecl install xdebug \
    && echo "zend_extension=$(find /usr/local/lib/php/extensions/ -name xdebug.so)" > /usr/local/etc/php/conf.d/xdebug.ini \
    && echo "xdebug.remote_enable=on" >> /usr/local/etc/php/conf.d/xdebug.ini \
    && echo "xdebug.remote_autostart=off" >> /usr/local/etc/php/conf.d/xdebug.ini \
		&& rm -rf /tmp/*

ADD ./php/dev/php.ini /usr/local/etc/php/

USER "$USR"

# ## Basic example of implementation for Prod
# ## Composer Base
# FROM build-base as build-composer

# ARG APP_FOLDER=. CONTAINER_APACHE_HTML=/var/www/html
# USER "$USR"

# COPY $APP_FOLDER $CONTAINER_APACHE_HTML
# WORKDIR $CONTAINER_APACHE_HTML

# RUN composer install

# ## Prod Base
# FROM build-base as build-prod

# COPY --from=build-composer --chown=$USR:$GRP $CONTAINER_APACHE_HTML $CONTAINER_APACHE_HTML

# USER "$USR"
