# Imagen base ligera
FROM node:18-alpine

# Evitar correr como root
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser

# Directorio de trabajo
WORKDIR /app

# Copiar dependencias primero (para aprovechar cache)
COPY package*.json ./
RUN npm ci --only=production

# Copiar el código de la app
COPY . .

# Exponer puerto
EXPOSE 3000

# Comando por defecto
CMD ["npm", "start"]
