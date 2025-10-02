#!/bin/bash

echo "=== N8N with Nginx Setup Helper ==="
echo ""

# Get the server's IP address
echo "Detecting your server's IP address..."
IP=$(curl -s ifconfig.me 2>/dev/null || curl -s ipinfo.io/ip 2>/dev/null || curl -s icanhazip.com 2>/dev/null)

if [ -z "$IP" ]; then
    echo "Could not automatically detect your public IP address."
    echo "Please manually find your server's public IP address and update the docker-compose.yml file."
    echo ""
    echo "You need to replace 'YOUR_SERVER_IP' in the WEBHOOK_URL environment variable with your actual IP address."
    echo "Example: WEBHOOK_URL=http://123.456.789.012/"
else
    echo "Your public IP address is: $IP"
    echo ""
    echo "Updating docker-compose.yml with your IP address..."
    
    # Update the docker-compose.yml file
    sed -i.bak "s/YOUR_SERVER_IP/$IP/g" docker-compose.yml
    
    echo "✅ Updated WEBHOOK_URL to: http://$IP/"
    echo ""
fi

echo "=== Setup Instructions ==="
echo "1. Make sure Docker and Docker Compose are installed"
echo "2. Run: docker-compose up -d"
echo "3. Access n8n at: http://$IP (or your server's IP)"
echo "4. Default login: admin / admin123"
echo ""
echo "=== Port Information ==="
echo "- HTTP: Port 80 (nginx proxy)"
echo "- HTTPS: Port 443 (nginx proxy, ready for SSL)"
echo "- PostgreSQL: Port 5439 (external access)"
echo ""
echo "=== Security Notes ==="
echo "- Change default passwords in production"
echo "- Consider setting up SSL/TLS certificates"
echo "- Configure firewall rules as needed"
echo ""
