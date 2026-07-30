FROM debian:bullseye

RUN apt-get update -y && \
    apt-get install -y curl wget lsb-release gnupg2 ca-certificates && \
    curl -sSLo /tmp/debsuryorg-archive-keyring.gpg https://packages.sury.org/php/apt.gpg && \
    install -o root -g root -m 644 /tmp/debsuryorg-archive-keyring.gpg /usr/share/keyrings/ && \
    echo "deb [signed-by=/usr/share/keyrings/debsuryorg-archive-keyring.gpg] https://packages.sury.org/php/ bullseye main" > /etc/apt/sources.list.d/php.list && \
    apt-get update -y && \
    apt-get install -y \
    php8.2-fpm \
    php8.2-mysql \
    php8.2-redis \
    mariadb-client \
    redis-tools && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /run/php

RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x wp-cli.phar && \
    mv wp-cli.phar /usr/local/bin/wp

COPY conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf
COPY tools/wp-init.sh /usr/local/bin/wp-init.sh
RUN chmod +x /usr/local/bin/wp-init.sh

EXPOSE 9000

ENTRYPOINT ["/usr/local/bin/wp-init.sh"]
