# Build stage
FROM node:18-alpine AS builder

WORKDIR /app

# Instala dependências de build
RUN apk add --no-cache python3 make g++ 

COPY package.json package-lock.json* ./

# Instala TODAS as dependências (precisa das devDeps pro build)
RUN npm ci

COPY . .

# Compila TypeScript
RUN npm run build

# Production stage
FROM node:18-alpine

WORKDIR /app

# Dependências de runtime
RUN apk add --no-cache ffmpeg

# Copia do builder
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/package.json .
COPY --from=builder /app/public ./public

# Railway usa a variável PORT automaticamente
ENV NODE_ENV=production

# Expõe a porta (Railway sobrescreve)
EXPOSE 8081

CMD ["node", "dist/server.js"]
