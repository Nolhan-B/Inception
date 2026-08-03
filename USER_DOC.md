# User Documentation

## Services overview

This stack provides a WordPress website accessible via HTTPS on port 443. It is composed of the following services:

| Service | Role |
|---------|------|
| **NGINX** | Serves the website over HTTPS (TLSv1.2/TLSv1.3) |
| **WordPress** | Runs the CMS with php-fpm |
| **MariaDB** | Stores the WordPress database |
| **Redis** | Object cache for WordPress (improves performance) |
| **Adminer** | Web-based database management tool |

## Starting and stopping

Start all services:

```bash
make
```

Stop all services (data is preserved):

```bash
make down
```

Stop and delete all data:

```bash
make clean
```

## Accessing the website

Open your browser and go to:

```
https://nbilyj.42.fr
```

The browser will show a certificate warning because the SSL certificate is self-signed. Accept the warning to proceed.

## Administration panel

Access the WordPress admin panel at:

```
https://nbilyj.42.fr/wp-admin
```

Log in with the administrator credentials defined in `secrets/credentials.txt`.

## Credentials

Passwords are stored in the `secrets/` directory at the project root:

| File | Content |
|------|---------|
| `secrets/db_password.txt` | MariaDB user password |
| `secrets/db_root_password.txt` | MariaDB root password |
| `secrets/wp_admin_password.txt` | WordPress admin password |
| `secrets/wp_user_password.txt` | WordPress user password |
| `secrets/ftp_password.txt` | FTP user password |

These files are not tracked by git. Keep them safe and do not share them.

## Checking service status

List running containers:

```bash
docker compose -f srcs/docker-compose.yml ps
```

View logs for a specific service:

```bash
docker compose -f srcs/docker-compose.yml logs nginx
docker compose -f srcs/docker-compose.yml logs wordpress
docker compose -f srcs/docker-compose.yml logs mariadb
```

Check that all containers show `Up` status and are healthy.

## Bonus services

### Adminer

Access the database management interface at:

```
http://<server-ip>:7000
```

Log in with the MariaDB credentials (server: `mariadb`, username and password from `secrets/db_password.txt`).

### Redis cache

Redis is configured automatically as the WordPress object cache. No action is needed. You can verify it is active from the WordPress admin panel under Settings > Redis.

### Static site

A simple portfolio page is available at:

```
http://<server-ip>:8090
```

### FTP server

Connect to the WordPress files via FTP:

```
Host: <server-ip>
Port: 21
User: ftpuser
Password: (see secrets/ftp_password.txt)
Mode: Passive
```

### Monitoring

A service health dashboard is available at:

```
http://<server-ip>:8888
```

It shows the real-time status of MariaDB, Redis, WordPress, and NGINX.
