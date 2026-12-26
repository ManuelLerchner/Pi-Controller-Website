# The full image has the toolchain that onoff's native epoll addon needs.
FROM node:24-bookworm AS deps
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev

FROM node:24-bookworm-slim
ENV NODE_ENV=production
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY . .
# Runs as root: the sysfs GPIO files are only writable by root or the host's gpio group.
CMD ["node", "app.js"]
