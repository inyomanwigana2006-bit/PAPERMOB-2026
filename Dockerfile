# ===========================
# Stage 1: Build TypeScript
# ===========================
FROM node:18-alpine AS builder
WORKDIR /app

# Install build dependencies
COPY package*.json ./
RUN npm ci --legacy-peer-deps

COPY tsconfig.json ./
COPY src/ ./src/
RUN npm run build

# ===========================
# Stage 2: Production Image
# ===========================
FROM node:18-alpine AS production
WORKDIR /app

# Install dumb-init for signal handling
RUN apk add --no-cache dumb-init wget

# Non-root user
RUN addgroup -g 1001 -S nodejs && adduser -S canvamob -u 1001

# Copy production dependencies only
COPY package*.json ./
RUN npm ci --only=production --legacy-peer-deps && npm cache clean --force

# Copy compiled output
COPY --from=builder --chown=canvamob:nodejs /app/dist ./dist

# Copy static files
COPY --chown=canvamob:nodejs public/ ./public/

USER canvamob
EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
  CMD wget -qO- http://localhost:3000/health || exit 1

ENTRYPOINT ["dumb-init", "--"]
CMD ["node", "dist/index.js"]
