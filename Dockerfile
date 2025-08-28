FROM node:latest

WORKDIR /app

# Copy package.json and package-lock.json first (better for caching)
COPY package*.json ./

RUN npm install

# Copy tsconfig.json and source files
COPY tsconfig.json ./
COPY ./src ./src

# Build the project
RUN npm run build

# Run the compiled app
CMD ["node", "./dist/index.js"]
EXPOSE 3000
