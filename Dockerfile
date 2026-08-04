FROM node:20-slim

WORKDIR /app

# Copy dependency configs
COPY package*.json ./

# Install express
RUN npm install

# Copy application files
COPY . .

# Run as non-root user
USER node

EXPOSE 8080

CMD ["node", "server.js"]
