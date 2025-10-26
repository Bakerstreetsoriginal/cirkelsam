# Dedicated builder Dockerfile voor cross-platform builds
FROM node:22-bookworm

# Installeer build dependencies
RUN apt-get update && apt-get install -y \
    wine \
    wine64 \
    dpkg \
    fakeroot \
    rpm \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Install global dependencies
RUN npm install -g electron-builder

# Copy package files first (for caching)
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy source files
COPY . .

# Default command
CMD ["npm", "run", "build"]


