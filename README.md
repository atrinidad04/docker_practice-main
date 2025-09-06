# Infraestructura Completa con Load Balancing y SSL

## 🏗️ Arquitectura

Esta infraestructura incluye:

1. **2 Servicios HTTPD** (Apache) con páginas funcionales
2. **Balanceador de Carga Nginx** para servicios HTTPD
3. **Nginx Proxy Manager** para gestión de proxies y SSL
4. **2 Servicios WordPress** con bases de datos MySQL
5. **Balanceador de Carga** para WordPress (puerto 3000)
6. **Certificados SSL** autogenerados

## 🚀 Inicio Rápido

\`\`\`bash
# Dar permisos de ejecución
chmod +x scripts/*.sh

# Configurar y iniciar toda la infraestructura
./scripts/setup.sh

# Verificar estado de servicios
./scripts/check-services.sh
\`\`\`

## 🌐 Servicios Disponibles

| Servicio | URL | Puerto | Descripción |
|----------|-----|--------|-------------|
| HTTPD Server 1 | http://localhost:8081 | 8081 | Servidor Apache 1 |
| HTTPD Server 2 | http://localhost:8082 | 8082 | Servidor Apache 2 |
| Load Balancer HTTPD | http://localhost:8080 | 8080 | Nginx LB para HTTPD |
| WordPress 1 | http://localhost:3001 | 3001 | WordPress Instance 1 |
| WordPress 2 | http://localhost:3002 | 3002 | WordPress Instance 2 |
| WordPress LB | http://localhost:3000 | 3000 | Nginx LB para WordPress |
| Nginx Proxy Manager | http://localhost:81 | 81 | Panel de administración |


## 🔒 Configuración SSL

1. Accede a Nginx Proxy Manager: http://localhost:81
2. Inicia sesión con las credenciales proporcionadas
3. Ve a "Proxy Hosts" → "Add Proxy Host"
4. Configura:
   - **Domain Names:** tu-dominio.local
   - **Forward Hostname/IP:** nginx-lb (para HTTPD) o wordpress-lb (para WordPress)
   - **Forward Port:** 80
5. En la pestaña SSL:
   - Selecciona "Request a new SSL Certificate"
   - Marca "Force SSL" y "HTTP/2 Support"

### Generar Certificados Autofirmados

\`\`\`bash
# Generar certificados SSL locales
docker-compose -f scripts/generate-ssl.yml up --rm ssl-generator
\`\`\`

## 📊 Monitoreo

\`\`\`bash
# Ver logs de todos los servicios
docker-compose logs -f

# Ver logs de un servicio específico
docker-compose logs -f nginx-proxy-manager

# Verificar estado de contenedores
docker-compose ps

# Ver uso de recursos
docker stats
\`\`\`

## 🛠️ Comandos Útiles

\`\`\`bash
# Reiniciar todos los servicios
docker-compose restart

# Parar todos los servicios
docker-compose down

# Parar y eliminar volúmenes
docker-compose down -v

# Reconstruir contenedores
docker-compose up -d --build

# Ver configuración de red
docker network ls
docker network inspect nginx-infrastructure_web-network
\`\`\`

## 🔧 Troubleshooting

### Problema: Servicios no responden
\`\`\`bash
# Verificar estado
./scripts/check-services.sh

# Reiniciar servicios problemáticos
docker-compose restart [servicio]
\`\`\`

### Problema: Puertos ocupados
\`\`\`bash
# Verificar puertos en uso
netstat -tulpn | grep :80
netstat -tulpn | grep :81

# Cambiar puertos en docker-compose.yml si es necesario
\`\`\`

### Problema: Permisos de archivos
\`\`\`bash
# Corregir permisos
sudo chown -R $USER:$USER .
chmod -R 755 httpd1 httpd2 nginx
chmod -R 777 nginx-proxy-manager wordpress1 wordpress2
\`\`\`

## 📁 Estructura del Proyecto

\`\`\`
.
├── docker-compose.yml          # Configuración principal
├── nginx/
│   ├── nginx.conf             # Config LB para HTTPD
│   └── wordpress-nginx.conf   # Config LB para WordPress
├── httpd1/html/               # Contenido servidor 1
├── httpd2/html/               # Contenido servidor 2
├── scripts/
│   ├── setup.sh              # Script de configuración
│   ├── check-services.sh     # Verificación de servicios
│   ├── ssl-setup.sh          # Guía SSL
│   └── generate-ssl.yml      # Generador de certificados
└── README.md                  # Esta documentación
\`\`\`

## 🎯 Casos de Uso

1. **Desarrollo Local:** Simular entorno de producción
2. **Testing:** Probar balanceadores de carga
3. **Aprendizaje:** Entender arquitecturas web
4. **Demostración:** Mostrar configuraciones SSL

## 📈 Próximos Pasos

- [ ] Configurar monitoreo con Prometheus
- [ ] Añadir métricas de rendimiento
- [ ] Implementar backup automático
- [ ] Configurar CI/CD pipeline
