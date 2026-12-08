FROM node:20-slim
WORKDIR /app
COPY bundle.b64 .
RUN base64 -d bundle.b64 > a.tgz && tar xzf a.tgz && rm a.tgz bundle.b64
RUN npm install --omit=dev --no-audit --no-fund
ENV NODE_ENV=production
CMD ["node", "src/server.js"]
