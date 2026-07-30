#!/bin/bash


# le contenu des fichiers secrets injectés par Docker dans /run/secrets/

if [ -f /run/secrets/db_password ]; then
    SQL_PASSWORD=$(cat /run/secrets/db_password)
fi

if [ -f /run/secrets/db_root_password ]; then
    SQL_ROOT_PASSWORD=$(cat /run/secrets/db_root_password)
fi

# les dossiers ont les bons droits Linux
mkdir -p /run/mysqld
chown -R mysql:mysql /run/mysqld
chown -R mysql:mysql /var/lib/mysql

# Si la base n'est pas initialisée, on crée les fichiers
if [ ! -d "/var/lib/mysql/mysql" ]; then
    mysql_install_db --user=mysql --datadir=/var/lib/mysql
fi

# base personnalisée existe pas, on la configure
if [ ! -d "/var/lib/mysql/${SQL_DATABASE}" ]; then

    # crée un fichier SQL temporaire
    cat << EOF > /tmp/init.sql
FLUSH PRIVILEGES;
CREATE DATABASE IF NOT EXISTS \`${SQL_DATABASE}\`;
CREATE USER IF NOT EXISTS \`${SQL_USER}\`@'%' IDENTIFIED BY '${SQL_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${SQL_DATABASE}\`.* TO \`${SQL_USER}\`@'%';
ALTER USER 'root'@'localhost' IDENTIFIED BY '${SQL_ROOT_PASSWORD}';
FLUSH PRIVILEGES;
EOF

    mariadbd --user=mysql --bootstrap < /tmp/init.sql
    rm -f /tmp/init.sql
fi

# exec remplace le process PID 1
exec mysqld_safe --datadir=/var/lib/mysql