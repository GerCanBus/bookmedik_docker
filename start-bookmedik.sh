#!/bin/bash

# Colores
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}🚀 Iniciando BookMedik...${NC}"

# Levantar contenedores
docker compose up -d --build

echo -e "${YELLOW}⏳ Esperando inicialización...${NC}"
sleep 5

# Verificar estado
if docker ps | grep -q bookmedik; then
    echo -e "${GREEN}🎉 ¡BookMedik listo!${NC}"
    echo -e "${BLUE}🌐 http://localhost:8080${NC}"
    echo -e "${YELLOW}👤 admin / admin${NC}"
else
    echo -e "${RED}❌ Error. Revisa: docker-compose logs${NC}"
fi
