FROM node:26-alpine

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .

EXPOSE 5173

# Au démarrage : met à jour node_modules si package.json a changé, puis lance Vite
# --host : rend Vite accessible depuis le Mac, hors du conteneur
CMD ["sh", "-c", "npm install && exec npm run dev -- --host"]
