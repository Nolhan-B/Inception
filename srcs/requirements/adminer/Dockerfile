FROM debian:bookworm

RUN apt-get update -y && \
    apt-get install -y php-cli php-mysql wget && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /var/www/adminer && \
    wget -q https://github.com/vrana/adminer/releases/download/v4.8.1/adminer-4.8.1.php \
    -O /var/www/adminer/index.php

COPY tools/adminer-init.sh /usr/local/bin/adminer-init.sh
RUN chmod +x /usr/local/bin/adminer-init.sh

EXPOSE 7000

ENTRYPOINT ["/usr/local/bin/adminer-init.sh"]
