FROM node:22.22.0-bookworm-slim

WORKDIR /usr/src/app

COPY package*.json ./

RUN npm install --omit=dev && npm cache clean --force

COPY --chown=node:node . .

RUN chown -R node:node /usr/src/app

USER node

EXPOSE 5090

CMD ["node", "server.js"]
