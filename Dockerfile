FROM node:24-alpine

WORKDIR /server

COPY package*.json ./

RUN npm i

COPY . .

CMD ["node", "--watch", "server.js"]