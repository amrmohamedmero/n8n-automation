# N8N with Nginx Reverse Proxy Setup

This setup includes n8n with PostgreSQL database and Nginx as a reverse proxy for public access via IP address.

## Architecture

```
Internet → Nginx (Port 80/443) → N8N (Port 5678) → PostgreSQL (Port 5432)
```

## Quick Start

1. **Setup IP Address Configuration**
   ```bash
   ./setup-ip.sh
   ```
   This script will automatically detect your public IP and update the configuration.

2. **Start the Services**
   ```bash
   docker-compose up -d
   ```

3. **Access N8N**
   - URL: `http://YOUR_SERVER_IP`
   - Username: `admin`
   - Password: `admin123`

## Manual IP Configuration

If the automatic setup doesn't work, manually edit `docker-compose.yml`:

```yaml
environment:
  - WEBHOOK_URL=http://YOUR_ACTUAL_IP_ADDRESS/
```

Replace `YOUR_ACTUAL_IP_ADDRESS` with your server's public IP address.

## Services Overview

### Nginx (Port 80/443)
- Acts as reverse proxy
- Handles SSL termination (ready for certificates)
- Provides security headers
- Supports WebSocket connections for n8n

### N8N (Internal Port 5678)
- Workflow automation platform
- Connected to PostgreSQL database
- Accessible via nginx proxy only

### PostgreSQL (Port 5439)
- Database for n8n workflows and data
- External access available on port 5439

## Configuration Files

- `nginx/nginx.conf` - Main nginx configuration
- `nginx/conf.d/n8n.conf` - N8N-specific proxy configuration
- `docker-compose.yml` - Docker services configuration

## Security Considerations

### Production Recommendations

1. **Change Default Passwords**
   ```yaml
   # In docker-compose.yml
   - N8N_BASIC_AUTH_PASSWORD=your_secure_password
   - POSTGRES_PASSWORD=your_secure_db_password
   ```

2. **Enable HTTPS**
   - Add SSL certificates to nginx configuration
   - Update `N8N_PROTOCOL=https` in docker-compose.yml
   - Update `WEBHOOK_URL` to use https://

3. **Firewall Configuration**
   ```bash
   # Allow only necessary ports
   ufw allow 80/tcp
   ufw allow 443/tcp
   ufw deny 5678/tcp  # Block direct access to n8n
   ```

4. **Environment Variables**
   - Use `.env` file for sensitive data
   - Never commit passwords to version control

## SSL/HTTPS Setup

To enable HTTPS, you'll need to:

1. **Obtain SSL Certificates** (Let's Encrypt recommended)
2. **Update nginx configuration** to include SSL settings
3. **Update docker-compose.yml** environment variables:
   ```yaml
   - N8N_PROTOCOL=https
   - WEBHOOK_URL=https://YOUR_DOMAIN_OR_IP/
   ```

## Troubleshooting

### Check Service Status
```bash
docker-compose ps
docker-compose logs nginx
docker-compose logs n8n
```

### Test Nginx Configuration
```bash
docker-compose exec nginx nginx -t
```

### Access Logs
```bash
docker-compose logs -f nginx
docker-compose logs -f n8n
```

### Common Issues

1. **502 Bad Gateway**: N8N service might not be ready
   - Wait a few minutes for n8n to fully start
   - Check n8n logs: `docker-compose logs n8n`

2. **Connection Refused**: Check if ports are open
   - Verify firewall settings
   - Ensure Docker services are running

3. **Database Connection Issues**: 
   - Check PostgreSQL logs: `docker-compose logs postgres`
   - Verify database credentials match between services

## Monitoring

### Health Checks
- Nginx health: `http://YOUR_IP/health`
- N8N status: Check docker-compose logs

### Resource Usage
```bash
docker stats
```

## Backup

### Database Backup
```bash
docker-compose exec postgres pg_dump -U n8n n8n > backup.sql
```

### N8N Data Backup
```bash
docker-compose exec n8n tar -czf /tmp/n8n-backup.tar.gz /home/node/.n8n
docker cp n8n-app:/tmp/n8n-backup.tar.gz ./n8n-backup.tar.gz
```

## Scaling

For production use, consider:
- Load balancing multiple n8n instances
- Database clustering
- Redis for session storage
- Container orchestration (Kubernetes)
