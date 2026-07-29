#!/bin/bash

DB_PASSWORD=$(cat /run/secrets/db_password)
DB_ROOT_PASSWORD=$(cat /run/secrets/db_root_password)

if [ ! -d "/var/lib/mysql/mysql" ]; then
	mariadb-install-db --user=mysql --datadir=/var/lib/mysql

	mysqld --user=mysql &
	pid=$!

	count=0
	until mysqladmin ping --silent 2>/dev/null; do
		count=$((count + 1))
		if [ $count -ge 30 ]; then
			echo "Error: MariaDB failed to start" >&2
			exit 1
		fi
		sleep 1
	done

	mysql <<-EOF
		CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;
		CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';
		GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO '${MYSQL_USER}'@'%';
		ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWORD}';
		FLUSH PRIVILEGES;
	EOF

	mysqladmin -u root -p"${DB_ROOT_PASSWORD}" shutdown
	wait $pid
fi

exec mysqld --user=mysql
