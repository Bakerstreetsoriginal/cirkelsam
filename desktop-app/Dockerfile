# Multi-stage Dockerfile voor Electron app build
FROM node:22-bookworm AS builder

# Installeer build dependencies voor Electron
RUN apt-get update && apt-get install -y \
    wine \
    wine64 \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy source files
COPY . .

# Build the application
RUN npm run build

# Output stage - just to copy artifacts
FROM scratch AS export
COPY --from=builder /app/dist /dist


