FROM debian:bullseye

RUN apt-get update -y && \
    apt-get upgrade -y && \
    apt-get install -y \
    php8.2-fpm \
    php8.2-mysql \
    wget \
    curl \
    mariadb-client

# PHP-FPM a besoin de ce dossier pour son socket/pid
RUN mkdir -p /run/php

# WP-CLI permet de gérer WordPress en ligne de commande
RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x wp-cli.phar && \
    mv wp-cli.phar /usr/local/bin/wp

# Configuration du pool PHP-FPM (écoute sur 0.0.0.0:9000)
COPY conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf

# Script de démarrage : attend MariaDB, installe WP, lance php-fpm
COPY tools/wp-init.sh /usr/local/bin/wp-init.sh
RUN chmod +x /usr/local/bin/wp-init.sh

EXPOSE 9000

ENTRYPOINT ["/usr/local/bin/init.sh"]