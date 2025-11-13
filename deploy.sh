#!/bin/bash

# Script de despliegue para CV Ángela Ramos
# Uso: ./deploy.sh [build|up|down|restart|logs]

set -e

# Colores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Funciones
info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Verificar que Docker está instalado
if ! command -v docker &> /dev/null; then
    error "Docker no está instalado"
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    error "Docker Compose no está instalado"
    exit 1
fi

# Verificar red de Traefik
if ! docker network ls | grep -q traefik_net; then
    warn "La red traefik_net no existe. Creándola..."
    docker network create traefik_net
fi

# Funciones de despliegue
build() {
    info "🔨 Construyendo imagen Docker..."
    docker-compose build --no-cache
    info "✅ Imagen construida correctamente"
}

up() {
    info "🚀 Levantando contenedores..."
    docker-compose up -d
    info "✅ Contenedores levantados"
    info "📍 Accede a: https://eliza.eramos.me"
}

down() {
    info "🛑 Deteniendo contenedores..."
    docker-compose down
    info "✅ Contenedores detenidos"
}

restart() {
    info "🔄 Reiniciando contenedores..."
    docker-compose restart
    info "✅ Contenedores reiniciados"
}

logs() {
    info "📋 Mostrando logs..."
    docker-compose logs -f --tail=100
}

status() {
    info "📊 Estado de los contenedores:"
    docker-compose ps
}

rebuild() {
    info "🔨 Reconstruyendo y reiniciando..."
    down
    build
    up
}

# Menú principal
case "${1:-help}" in
    build)
        build
        ;;
    up)
        up
        ;;
    down)
        down
        ;;
    restart)
        restart
        ;;
    logs)
        logs
        ;;
    status)
        status
        ;;
    rebuild)
        rebuild
        ;;
    *)
        echo "Uso: $0 {build|up|down|restart|logs|status|rebuild}"
        echo ""
        echo "Comandos disponibles:"
        echo "  build    - Construir la imagen Docker"
        echo "  up       - Levantar los contenedores"
        echo "  down     - Detener los contenedores"
        echo "  restart  - Reiniciar los contenedores"
        echo "  logs     - Ver logs en tiempo real"
        echo "  status   - Ver estado de contenedores"
        echo "  rebuild  - Reconstruir y reiniciar todo"
        exit 1
        ;;
esac
