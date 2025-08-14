FROM node:22

WORKDIR /app
COPY package*.json ./
RUN npm i

COPY . ./
RUN npm run generate

RUN npm run build 