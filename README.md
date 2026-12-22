*This project has been created as part of the 42 curriculum by nbilyj.*

# Inception

## Description

Inception is a system administration project that sets up a small infrastructure composed of different services running inside Docker containers, orchestrated with Docker Compose. The stack includes:

- **NGINX** — reverse proxy with TLS (TLSv1.2/TLSv1.3), the only entrypoint on port 443
- **WordPress + php-fpm** — the CMS, configured with two users
- **MariaDB** — the database backend

All containers are built from custom Dockerfiles based on Debian bullseye. No ready-made images are used.

### Design choices

**Virtual Machines vs Docker**
A VM emulates an entire OS with its own kernel, consuming more resources. Docker containers share the host kernel and isolate processes using namespaces and cgroups, making them lighter and faster to start. This project uses Docker for its efficiency while keeping service isolation.

**Secrets vs Environment Variables**
Environment variables are convenient but visible in process listings and container inspection. Docker secrets are mounted as files in `/run/secrets/` inside containers and are only accessible to the services that need them. This project uses secrets for passwords and env variables for non-sensitive configuration.

**Docker Network vs Host Network**
Host networking removes isolation between containers and the host, exposing all ports directly. A bridge network (used here) creates an isolated network where containers communicate by service name through DNS resolution, and only explicitly published ports are accessible from outside.

**Docker Volumes vs Bind Mounts**
Bind mounts map a host directory directly into the container, tightly coupling the container to the host filesystem. Named volumes are managed by Docker, providing better portability and lifecycle management. This project uses named volumes with a local driver configured to store data in `/home/nbilyj/data/`.

## Instructions

### Prerequisites

- A virtual machine running Debian or similar Linux distribution
- Docker and Docker Compose installed
- Ports 443 available on the host

### Setup

1. Clone the repository
2. Create the secrets files in `secrets/`:
   - `db_password.txt` — MariaDB user password
   - `db_root_password.txt` — MariaDB root password
   - `wp_admin_password.txt` — WordPress admin password
   - `wp_user_password.txt` — WordPress user password
   - `ftp_password.txt` — FTP user password
3. Configure `srcs/.env` with your domain name and user details
4. Add your domain to `/etc/hosts`: `127.0.0.1 nbilyj.42.fr`
5. Run `make`

### Usage

| Command | Description |
|---------|-------------|
| `make` | Build and start all services |
| `make down` | Stop all services |
| `make clean` | Stop services and remove volumes |
| `make fclean` | Full cleanup (volumes, images, data) |
| `make re` | Full rebuild |

## Resources

- [Docker documentation](https://docs.docker.com/)
- [Docker Compose documentation](https://docs.docker.com/compose/)
- [NGINX documentation](https://nginx.org/en/docs/)
- [WordPress CLI handbook](https://make.wordpress.org/cli/handbook/)
- [MariaDB knowledge base](https://mariadb.com/kb/en/)
- [Dockerfile best practices](https://docs.docker.com/develop/develop-images/dockerfile_best-practices/)

AI tools (Claude) were used to assist with structuring configuration files and documentation. All generated content was reviewed, tested, and adapted to meet the project requirements.
