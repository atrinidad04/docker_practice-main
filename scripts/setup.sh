#!/bin/bash

echo "🚀 Configurando infraestructura completa..."

# Crear directorios necesarios
echo "📁 Creando directorios..."
mkdir -p httpd1/html httpd2/html nginx nginx-proxy-manager/data nginx-proxy-manager/letsencrypt
mkdir -p wordpress1 wordpress2 wp1-db wp2-db npm-db

# Establecer permisos
echo "🔐 Configurando permisos..."
chmod -R 755 httpd1 httpd2 nginx
chmod -R 777 nginx-proxy-manager wordpress1 wordpress2 wp1-db wp2-db npm-db

# Iniciar servicios
echo "🐳 Iniciando contenedores Docker..."
docker-compose up -d

# Esperar a que los servicios estén listos
echo "⏳ Esperando a que los servicios estén listos..."
sleep 30

# Verificar estado de los servicios
echo "✅ Verificando servicios..."
echo "HTTPD 1: http://localhost:8081"
echo "HTTPD 2: http://localhost:8082"
echo "Load Balancer HTTPD: http://localhost:8080"
echo "WordPress Load Balancer: http://localhost:3000"
echo "WordPress 1: http://localhost:3001"
echo "WordPress 2: http://localhost:3002"
echo "Nginx Proxy Manager: http://localhost:81"

echo ""
echo "🔑 Credenciales Nginx Proxy Manager:"
echo "Email: alexandertrinidadfranco@gmail.com"
echo "Password: 12345678"
echo ""
echo "📋 Para configurar SSL en Nginx Proxy Manager:"
echo "1. Accede a http://localhost:81"
echo "2. Inicia sesión con las credenciales proporcionadas"
echo "3. Ve a 'Proxy Hosts' y añade tus dominios"
echo "4. Habilita SSL con certificados autogenerados"
echo ""
echo "✨ ¡Infraestructura lista!"
