# 1. Usar imagen base oficial y ligera
FROM node:20-alpine

# 2. Crear directorio de trabajo
WORKDIR /app

# 3. Copiar archivos de dependencias
COPY package*.json ./

# 4. Instalar dependencias de producción
RUN npm ci --only=production

# 5. Copiar código fuente
COPY src/ ./src/

# 6. Ejecutar con usuario sin privilegios
USER node

# 7. Exponer puerto
EXPOSE 3000

# 8. Comando de ejecución
CMD ["node", "src/index.js"]
