FROM debian:bookworm

RUN apt-get update -y && \
    apt-get install -y python3 curl redis-tools mariadb-client && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /var/www/monitoring

COPY conf/index.html /var/www/monitoring/index.html
COPY tools/monitor-init.sh /usr/local/bin/monitor-init.sh
COPY tools/healthcheck.py /usr/local/bin/healthcheck.py
RUN chmod +x /usr/local/bin/monitor-init.sh

EXPOSE 8888

ENTRYPOINT ["/usr/local/bin/monitor-init.sh"]
