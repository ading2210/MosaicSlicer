# Use an official Node.js runtime as base
FROM node:current-slim

# Install git
RUN apt-get update && apt-get install -y git

# Install http-server globally
RUN npm install -g http-server

# Set working directory
WORKDIR /app

# Clone the repository and initialize submodules
RUN git clone --recursive https://github.com/ading2210/MosaicSlicer.git . && \
    git submodule update --init --progress

# Run the resource bundling script
RUN chmod +x scripts/bundle_resources.sh && ./scripts/bundle_resources.sh

# Install dependencies
RUN npm i

# Build the project for production
RUN npm run build:prod

EXPOSE 3123

# Keep the container running
CMD ["tail", "-f", "/dev/null"]