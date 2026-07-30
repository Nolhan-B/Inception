FROM debian:bullseye

# Installer Nginx et OpenSSL pour les certificats SSL
RUN apt-get update -y && \
    apt-get upgrade -y && \
    apt-get install -y nginx openssl

# Créer le dossier pour stocker les certificats SSL
RUN mkdir -p /etc/nginx/ssl

# Générer le certificat SSL auto-signé
#-x509: spécifie qu'on veut un certificat auto-signé
#-nodes: (no DES) ne pas chiffrer la clé privee
#-days 365: valable un an
#-newkey rsa:2048: génère une clé RSA de 2048 bits
RUN openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -out /etc/nginx/ssl/inception.crt \
    -keyout /etc/nginx/ssl/inception.key \
    -subj "/C=FR/ST=IDF/L=Paris/O=42/OU=42Paris/CN=nbarbosa.42.fr"

# Copier notre fichier de configuration Nginx
COPY conf/nginx.conf /etc/nginx/nginx.conf

# le dossier pour les fichiers de run de nginx
RUN mkdir -p /var/run/nginx

# Exposer uniquement le port HTTPS obligatoire
EXPOSE 443

# Lancer Nginx au premier plan (daemon off) pour que le conteneur ne se coupe pas
CMD ["nginx", "-g", "daemon off;"]