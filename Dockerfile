# Этап 1: Сборка
FROM node:22-slim AS builder

WORKDIR /src
# Копируем файлы зависимостей
COPY package*.json ./
RUN npm install

# Копируем остальное и собираем
COPY . .
RUN npm run build

# Этап 2: Финальный образ
FROM node:22-slim

WORKDIR /app
# Копируем только собранный результат из builder
COPY --from=builder /src/.output ./.output

# Nuxt 4 / Nitro использует порт 3000 по умолчанию
ENV PORT=3000
ENV NODE_ENV=production

EXPOSE 3000

# Запуск через встроенный сервер Nitro
CMD ["node", ".output/server/index.mjs"]
