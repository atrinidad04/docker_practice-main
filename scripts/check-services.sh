#!/bin/bash

echo "🔍 Verificando estado de todos los servicios..."
echo ""

# Función para verificar servicio
check_service() {
    local url=$1
    local name=$2
    
    if curl -s -o /dev/null -w "%{http_code}" "$url" | grep -q "200\|301\|302"; then
        echo "✅ $name: ACTIVO ($url)"
    else
        echo "❌ $name: INACTIVO ($url)"
    fi
}

# Verificar servicios HTTPD
check_service "http://localhost:8081" "HTTPD Server 1"
check_service "http://localhost:8082" "HTTPD Server 2"
check_service "http://localhost:8080" "Nginx Load Balancer (HTTPD)"

# Verificar WordPress
check_service "http://localhost:3001" "WordPress 1"
check_service "http://localhost:3002" "WordPress 2"
check_service "http://localhost:3000" "WordPress Load Balancer"

# Verificar Nginx Proxy Manager
check_service "http://localhost:81" "Nginx Proxy Manager"

echo ""
echo "🐳 Estado de contenedores Docker:"
docker-compose ps

echo ""
echo "📊 Uso de recursos:"
docker stats --no-stream --format "table {{.Container}}\t{{.CPUPerc}}\t{{.MemUsage}}"
