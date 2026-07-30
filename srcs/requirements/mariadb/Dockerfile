FROM debian:bullseye

RUN apt-get update -y && \
	apt-get upgrade -y && \
	apt-get install -y mariadb-server

# COPY <chemin_sur_ton_Mac> <chemin_dans_le_conteneur>
COPY conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf

COPY tools/mdb-init.sh /usr/local/bin/mdb-init.sh
# Donne le droit d'exec
RUN chmod +x /usr/local/bin/mdb-init.sh
# port d'ecoute
EXPOSE 3306
# script qui se lance au lancement
ENTRYPOINT ["/usr/local/bin/mdb-init.sh"]
 