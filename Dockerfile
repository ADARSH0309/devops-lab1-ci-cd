# =========================================================
# Stage 1: Build & Dependencies
# =========================================================
FROM node:20-alpine AS builder

WORKDIR /app

# Copy package manifests for cached layer installation
COPY package*.json ./

# Install all dependencies (including devDependencies for testing & build)
RUN npm ci

# Copy application source code
COPY . .

# Run test suite during Docker build to enforce continuous integration
RUN npm test

# =========================================================
# Stage 2: Production Runtime
# =========================================================
FROM node:20-alpine AS production

LABEL maintainer="DevOps Student <student@example.com>"
LABEL description="Lab 1 DevOps Foundations - Containerized Application"

WORKDIR /app

# Set Node environment to production
ENV NODE_ENV=production
ENV PORT=3000

# Copy package manifests and install production dependencies only
COPY package*.json ./
RUN npm ci --omit=dev && npm cache clean --force

# Copy application code from builder stage
COPY --from=builder /app/src ./src

# Create non-root system user for security compliance
USER node

# Expose server port
EXPOSE 3000

# Configure health check for container orchestration monitoring
HEALTHCHECK --interval=15s --timeout=5s --start-period=5s --retries=3 \
  CMD wget --quiet --tries=1 --spider http://localhost:3000/health || exit 1

# Launch application
CMD ["node", "src/app.js"]
