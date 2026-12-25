FROM node:22-alpine AS runtime
WORKDIR /app
COPY app.js server.js ./
EXPOSE 3000
HEALTHCHECK --interval=10s --timeout=3s CMD wget -qO- http://localhost:3000/health || exit 1
CMD ["node", "server.js"]
