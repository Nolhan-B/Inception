#!/bin/bash

# On lit le contenu des fichiers secrets injectes par Docker
if [ -f /run/secrets/db_password ]; then
    SQL_PASSWORD=$(cat /run/secrets/db_password)
fi

if [ -f /run/secrets/wp_admin_password ]; then
    WP_ADMIN_PASSWORD=$(cat /run/secrets/wp_admin_password)
fi

if [ -f /run/secrets/wp_user_password ]; then
    WP_USER_PASSWORD=$(cat /run/secrets/wp_user_password)
fi

# Attendre que MariaDB soit prêt à recevoir des connexions
echo "Waiting MariaDB..."
until mariadb-admin ping -h mariadb -u "${SQL_USER}" -p"${SQL_PASSWORD}" --silent; do
    sleep 1
done
echo "MariaDB ready !"

echo "Waiting Redis..."
until redis-cli -h redis ping 2>/dev/null | grep -q PONG; do
    sleep 1
done
echo "Redis ready!"

# deplace dans le dossier où doit être installe wordPress
mkdir -p /var/www/html
cd /var/www/html

# dl wordpress
if [ ! -f "wp-config.php" ]; then
    echo "Downloading WordPress..."
    wp core download --allow-root

    # creer le fichier wp-config.php avec les variables du .env
    echo "Config of file wp-config.php..."
    wp config create \
        --dbname="${SQL_DATABASE}" \
        --dbuser="${SQL_USER}" \
        --dbpass="${SQL_PASSWORD}" \
        --dbhost="mariadb:3306" \
        --allow-root

    # installer le site WordPress et configurer les comptes
    echo "Downloading WordPress..."
    wp core install \
        --url="https://${WP_URL}" \
        --title="${WP_TITLE}" \
        --admin_user="${WP_ADMIN_USER}" \
        --admin_password="${WP_ADMIN_PASSWORD}" \
        --admin_email="${WP_ADMIN_EMAIL}" \
        --allow-root

    # creer le deuxième utilisateur
    echo "Create users"
    wp user create \
        "${WP_USER}" \
        "${WP_USER_EMAIL}" \
        --user_pass="${WP_USER_PASSWORD}" \
        --role=author \
        --allow-root
    

    wp plugin install redis-cache --activate --allow-root
    wp config set WP_REDIS_HOST redis --allow-root
    wp config set WP_REDIS_PORT 6379 --raw --allow-root
    wp redis enable --allow-root

    # donner la propriété de tous les fichiers à l'utilisateur web
    chown -R www-data:www-data /var/www/html
fi

echo "Lancement de PHP-FPM..."
# Lancer PHP-FPM au premier plan (Foreground) pour bloquer le conteneur ouvert
exec php-fpm8.2 -F