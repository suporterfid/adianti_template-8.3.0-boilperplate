# Adianti Template 8.3.0 Boilerplate

## Docker Setup

This project includes Docker configuration for easy development and deployment.

### Prerequisites
- Docker
- Docker Compose

### Quick Start

1. Clone the repository
2. Run the containers:
   ```bash
   docker-compose up -d
   ```

3. Access the application:
   - **Application**: http://localhost:8080
   - **pgAdmin**: http://localhost:5050
     - Email: admin@admin.com
     - Password: admin

### Services

| Service | Port | Description |
|---------|------|-------------|
| app | 8080 | PHP 8.4 + Apache (Adianti Application) |
| db | 5432 | PostgreSQL 17 |
| pgadmin | 5050 | pgAdmin 4 (Database Management) |

### Environment Variables

The following environment variables are configured in `docker-compose.yml`:

- `DATABASE_HOST`: adianti_db
- `DATABASE_NAME`: adianti
- `DATABASE_USER`: admin
- `DATABASE_PASSWORD`: admin

**⚠️ Security Note**: The default credentials (admin/admin) are intended for development only. Change these values in `docker-compose.yml` for production deployments.

### Useful Commands

```bash
# Start containers
docker-compose up -d

# Stop containers
docker-compose down

# View logs
docker-compose logs -f

# Rebuild containers
docker-compose up -d --build

# Access PHP container shell
docker exec -it adianti_app bash

# Access PostgreSQL
docker exec -it adianti_db psql -U admin -d adianti
```

### Scheduled Tasks

The Adianti scheduler runs automatically every 5 minutes via cron job inside the container.

