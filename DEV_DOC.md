# Developer Documentation

## Prerequisites

- Docker Engine 24+
- Docker Compose v2
- `make`
- A Linux VM (Debian recommended)

## Setting up from scratch

### 1. Clone the repository

```bash
git clone <repo-url>
cd inception
```

### 2. Create secrets

Create the `secrets/` directory and populate it:

```bash
mkdir -p secrets
echo "your_db_password" > secrets/db_password.txt
echo "your_db_root_password" > secrets/db_root_password.txt
echo "your_wp_admin_password" > secrets/wp_admin_password.txt
echo "your_wp_user_password" > secrets/wp_user_password.txt
echo "your_ftp_password" > secrets/ftp_password.txt
```

### 3. Configure environment

Edit `srcs/.env` to set your domain name and WordPress configuration:

```
DOMAIN_NAME=login.42.fr
MYSQL_DATABASE=wordpress
MYSQL_USER=wpuser
WP_TITLE=Inception
WP_ADMIN_USER=login
WP_ADMIN_EMAIL=login@student.42.fr
WP_USER=user42
WP_USER_EMAIL=user42@student.42.fr
```

### 4. Configure DNS

Add your domain to the hosts file:

```bash
echo "127.0.0.1 login.42.fr" >> /etc/hosts
```

### 5. Build and launch

```bash
make
```

## Project structure

```
.
├── Makefile
├── README.md
├── USER_DOC.md
├── DEV_DOC.md
├── secrets/
│   ├── db_password.txt
│   ├── db_root_password.txt
│   ├── wp_admin_password.txt
│   └── wp_user_password.txt
└── srcs/
    ├── .env
    ├── docker-compose.yml
    └── requirements/
        ├── mariadb/
        │   ├── Dockerfile
        │   ├── conf/50-server.cnf
        │   └── tools/mdb-init.sh
        ├── nginx/
        │   ├── Dockerfile
        │   └── conf/nginx.conf
        ├── wordpress/
        │   ├── Dockerfile
        │   ├── conf/www.conf
        │   └── tools/wp-init.sh
        ├── redis/
        │   ├── Dockerfile
        │   └── tools/redis-init.sh
        ├── adminer/
        │   ├── Dockerfile
        │   └── tools/adminer-init.sh
        ├── static-site/
        │   ├── Dockerfile
        │   ├── conf/index.html
        │   └── tools/static-init.sh
        ├── ftp/
        │   ├── Dockerfile
        │   ├── conf/vsftpd.conf
        │   └── tools/ftp-init.sh
        └── monitoring/
            ├── Dockerfile
            ├── conf/index.html
            └── tools/healthcheck.py
```

## Managing containers and volumes

Rebuild a single service:

```bash
docker compose -f srcs/docker-compose.yml build nginx
```

Enter a running container:

```bash
docker compose -f srcs/docker-compose.yml exec mariadb bash
```

List volumes:

```bash
docker volume ls
```

Inspect a volume:

```bash
docker volume inspect srcs_db_data
docker volume inspect srcs_wp_data
```

## Data persistence

Data is stored in two named volumes that map to the host filesystem:

| Volume | Container path | Host path |
|--------|---------------|-----------|
| `db_data` | `/var/lib/mysql` | `/home/nbilyj/data/mariadb` |
| `wp_data` | `/var/www/html` | `/home/nbilyj/data/wordpress` |

Running `make clean` removes the Docker volumes. Running `make fclean` also deletes the host directories.

Data survives `make down` (containers stop, volumes remain). A fresh `make` restarts from the persisted data without reinstalling WordPress or recreating the database.
