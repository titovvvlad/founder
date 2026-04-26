#!/bin/bash
set -e

echo "Creating databases..."
docker compose up -d postgres
sleep 10

source .env
docker exec founder-postgres psql -U founder -d founder_os -c "CREATE DATABASE n8n;" 2>/dev/null || echo "n8n db exists"
docker exec founder-postgres psql -U founder -d founder_os -c "CREATE DATABASE nocodb;" 2>/dev/null || echo "nocodb db exists"
docker exec founder-postgres psql -U founder -d founder_os -c "CREATE DATABASE umami;" 2>/dev/null || echo "umami db exists"

echo "Starting all services..."
docker compose up -d

echo ""
echo "=== ALL SERVICES STARTED ==="
echo "Nginx Proxy Manager: http://155.212.210.225:8443"
echo "  Default login: admin@example.com / changeme"
echo "n8n: http://155.212.210.225:5678"
echo "NocoDB: http://155.212.210.225:8080"
echo "Umami: http://155.212.210.225:3000"
echo "  Default login: admin / umami"
echo ""
echo "NEXT: Point DNS for dashiq.ru subdomains to 155.212.210.225"
