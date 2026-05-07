FROM node:20-alpine

WORKDIR /app

COPY services/api/package*.json ./
RUN npm install --omit=dev

COPY services/api/src/ ./src/

EXPOSE 3001

CMD ["node", "src/server.js"]