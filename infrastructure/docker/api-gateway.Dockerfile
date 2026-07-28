FROM node:22-alpine AS base
WORKDIR /app
COPY package.json tsconfig.base.json ./
COPY apps/api-gateway/package.json apps/api-gateway/package.json
USER node

