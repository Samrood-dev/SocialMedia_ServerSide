# Use Node LTS
FROM node:18-alpine

# Set working directory
WORKDIR /app

# Install build tools for native modules like bcrypt
RUN apk add --no-cache python3 make g++

# Copy package files first for caching
COPY package.json package-lock.json* ./

# Install dependencies
RUN npm install

# Copy the rest of the code
COPY . .

# Expose backend port
EXPOSE 3001

# Start backend
CMD ["node", "index.js"]
