# N8N with PostgreSQL Docker Setup

This project sets up n8n (workflow automation tool) with PostgreSQL database using Docker containers.

## Project Structure

```
n8n/
├── Dockerfile              # Custom n8n Docker image
├── docker-compose.yml      # Docker services configuration
├── init-data.sh           # PostgreSQL initialization script
├── .env.example           # Environment variables template
└── README.md              # This file
```

## Prerequisites

- Docker
- Docker Compose

## Quick Start

1. **Clone/Navigate to the project directory:**
   ```bash
   cd /Users/amr/CascadeProjects/n8n
   ```

2. **Create environment file (optional):**
   ```bash
   cp .env.example .env
   # Edit .env file with your preferred settings
   ```

3. **Make the init script executable:**
   ```bash
   chmod +x init-data.sh
   ```

4. **Start the services:**
   ```bash
   docker-compose up -d
   ```

5. **Access n8n:**
   - Open your browser and go to: http://localhost:5678
   - Login with:
     - Username: `admin`
     - Password: `admin123`

## Services

### N8N
- **Port:** 5678
- **Username:** admin
- **Password:** admin123
- **Data persistence:** Docker volume `n8n_data`

### PostgreSQL
- **Port:** 5432
- **Database:** n8n
- **Username:** n8n
- **Password:** n8n123
- **Data persistence:** Docker volume `postgres_data`

## Useful Commands

```bash
# Start services
docker-compose up -d

# Stop services
docker-compose down

# View logs
docker-compose logs -f

# View n8n logs only
docker-compose logs -f n8n

# View PostgreSQL logs only
docker-compose logs -f postgres

# Restart services
docker-compose restart

# Remove everything (including volumes)
docker-compose down -v
```

## Database Connection

The n8n instance is automatically configured to connect to the PostgreSQL database. The connection details are:

- Host: `postgres` (container name)
- Port: `5432`
- Database: `n8n`
- Username: `n8n`
- Password: `n8n123`

## Security Notes

⚠️ **Important for Production:**

1. Change the default passwords in `.env` file
2. Update the `N8N_ENCRYPTION_KEY` with a secure random string
3. Consider using Docker secrets for sensitive data
4. Enable HTTPS in production
5. Restrict database access

## Troubleshooting

### Service won't start
```bash
# Check service status
docker-compose ps

# Check logs for errors
docker-compose logs
```

### Database connection issues
```bash
# Check if PostgreSQL is healthy
docker-compose exec postgres pg_isready -U n8n -d n8n

# Connect to database manually
docker-compose exec postgres psql -U n8n -d n8n
```

### Reset everything
```bash
# Stop and remove all containers and volumes
docker-compose down -v

# Remove custom images
docker rmi n8n_n8n

# Start fresh
docker-compose up -d
```

## Customization

- Modify `Dockerfile` to add custom n8n configurations
- Update `docker-compose.yml` to change ports or add more services
- Edit environment variables in `.env` file
- Customize PostgreSQL settings in the postgres service configuration
# n8n-automation
