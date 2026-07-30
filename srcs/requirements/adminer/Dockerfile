FROM debian:bullseye

RUN apt-get update -y && \
    apt-get install -y php7.4-fpm php7.4-mysql wget nginx && \
    rm -rf /var/lib/apt/lists/*

RUN wget -q https://github.com/vrana/adminer/releases/download/v4.8.1/adminer-4.8.1.php \
    -O /var/www/html/adminer.php

COPY conf/nginx.conf /etc/nginx/sites-enabled/default
COPY tools/adminer-init.sh /usr/local/bin/adminer-init.sh
RUN chmod +x /usr/local/bin/adminer-init.sh

EXPOSE 7000

ENTRYPOINT ["/usr/local/bin/adminer-init.sh"]
