FROM debian:bookworm

# Installer PHP-FPM, l'extension PHP pour MySQL, et wget/curl pour télécharger WordPress
RUN apt-get update -y && \
    apt-get upgrade -y && \
    apt-get install -y \
    php8.2-fpm \
    php8.2-mysql \
    wget \
    curl \
    mariadb-client

# Créer le dossier pour que PHP-FPM puisse mettre son fichier de lock/pid
RUN mkdir -p /run/php

# Télécharger l'outil WP-CLI
RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x wp-cli.phar && \
    mv wp-cli.phar /usr/local/bin/wp

# Copier notre configuration personnalisée de PHP-FPM
COPY conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf

# Copier le script d'initialisation
COPY tools/wp-init.sh /usr/local/bin/wp-init.sh
RUN chmod +x /usr/local/bin/wp-init.sh

# Le port d'écoute officiel pour PHP-FPM
EXPOSE 9000

# On lance le script au démarrage
ENTRYPOINT ["/usr/local/bin/wp-init.sh"]