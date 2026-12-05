FROM node:18-alpine

WORKDIR /app

COPY package*.json ./
RUN rm -f package-lock.json && npm install --legacy-peer-deps && npm install --no-save --force eslint@8.57.0 && node -p "require('./node_modules/eslint/package.json').version"

COPY . .

ENV NODE_OPTIONS=--openssl-legacy-provider
ENV SKIP_PREFLIGHT_CHECK=true
ENV CI=false
ENV DISABLE_ESLINT_PLUGIN=true
RUN npm run build

RUN npm install -g serve

EXPOSE 3000

CMD ["serve", "-s", "build", "-l", "3000"]
