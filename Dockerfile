# Base image
FROM node:20-alpine

# Setting up working directory
WORKDIR /app

# Copy package files and install dependencies
COPY package*.json . 
RUN npm install

# Copy the rest of the application
COPY . .

# Expose port 5173
EXPOSE 5173

# Label the author
LABEL Author="Subhash"

# Command to run the application
CMD ["npm", "run", "dev"]
