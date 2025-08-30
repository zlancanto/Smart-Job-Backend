# =========================
# Base image
# =========================
FROM node:20-alpine AS base
WORKDIR /app
COPY package*.json ./

# =========================
# Dependencies
# =========================
FROM base AS deps
RUN npm install

# =========================
# Development
# =========================
FROM deps AS development
# installer nodemon globalement
RUN npm install -g nodemon
COPY . .
EXPOSE 9000
CMD ["nodemon", "src/index.js"]
# change "src/index.js" par ton point d'entrée

# =========================
# Production
# =========================
FROM base AS build
RUN npm install --production
COPY . .
EXPOSE 9000
CMD ["npm", "start"]
