# Single stage Dockerfile (build + serve in Node)
FROM node:20

WORKDIR /app

# Copy dependency files
COPY package.json package-lock.json ./
RUN npm install

# Copy project files
COPY . .

# Expose port
EXPOSE 5173

# Serve the built frontend
CMD ["npm", "run", "dev"]
