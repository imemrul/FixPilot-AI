FROM php:8.3-cli-alpine
WORKDIR /app
COPY apps/identity-service /app
USER nobody

