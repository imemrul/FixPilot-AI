FROM python:3.12-alpine
WORKDIR /app
COPY apps/analyzer-service /app
USER nobody

