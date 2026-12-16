FROM node:24-alpine

WORKDIR /app
ENV ASTRO_TELEMETRY_DISABLED=1

COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund

COPY astro.config.mjs ./
COPY public/ ./public/
COPY src/ ./src/
RUN npm run build && test -s /app/dist/index.html

CMD ["sh", "-ec", "cp -R /app/dist/. /built_site/ && test -s /built_site/index.html && echo 'Patch Lantern Studio published'"]
