FROM node:18.12.1-bullseye-slim

WORKDIR /usr/src/app

COPY giftlink-backend/package*.json ./

RUN npm install

COPY giftlink-backend/ .

EXPOSE 3060

CMD ["node", "app.js"]
