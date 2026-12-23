# Koda Infrastructure

Centralized infrastructure configuration for managing
application dependencies using Docker Engine and Docker Compose.

## Requirements

- Ubuntu 24.04 LTS / WSL 2
- Docker Engine
- Docker Compose Plugin
- Git

## Infrastructure Services

| Service    | Status  |
|------------|---------|
| PostgreSQL | Ready   |
| Redis      | Planned |
| Backend    | Planned |
| Frontend   | Planned |
| Nginx      | Planned |
| Monitoring | Planned |

## Getting Started

Initialize the infrastructure network:

```bash
./scripts/bootstrap.sh
```

Navigate to PostgreSQL:

```bash
cd postgresql
```

Create environment configuration:

```bash
cp .env.example .env
chmod 600 .env
```

Create database credentials:

```bash
mkdir -p secrets backups
chmod 700 secrets

(
  umask 077
  openssl rand -hex 32 > secrets/postgres_password.txt
)

chmod 600 secrets/postgres_password.txt
```

Start PostgreSQL:

```bash
docker compose -f compose.yaml -f compose.local.yaml up -d --wait
```

Check container status:

```bash
docker compose ps
```

## Security

- Never commit environment credentials.
- Never commit database backup files.
- Never expose PostgreSQL publicly without proper security.
- Use dedicated database users for each application.
- Use persistent volumes for database storage.

## Deployment

Infrastructure configuration is managed using Git.

Future improvements include Redis, application deployment,
reverse proxy, monitoring, automated backup, and CI/CD.
