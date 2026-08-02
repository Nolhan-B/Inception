FROM debian:bookworm

RUN apt-get update -y && \
    apt-get install -y redis-server && \
    rm -rf /var/lib/apt/lists/*

COPY tools/redis-init.sh /usr/local/bin/redis-init.sh
RUN chmod +x /usr/local/bin/redis-init.sh

EXPOSE 6379

ENTRYPOINT ["/usr/local/bin/redis-init.sh"]
