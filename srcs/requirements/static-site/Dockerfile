FROM debian:bookworm

RUN apt-get update -y && \
    apt-get install -y python3 && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /var/www/static

COPY conf/index.html /var/www/static/index.html
COPY tools/static-init.sh /usr/local/bin/static-init.sh
RUN chmod +x /usr/local/bin/static-init.sh

EXPOSE 8090

ENTRYPOINT ["/usr/local/bin/static-init.sh"]
