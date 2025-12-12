FROM node:18-alpine

WORKDIR /usr/src/app

COPY app/package*.json ./
RUN npm install

COPY app .

ENV PORT=80
EXPOSE 80

CMD ["npm", "start"]
