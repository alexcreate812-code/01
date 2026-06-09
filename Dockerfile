FROM python:3.11-slim

# System deps для Pillow/imagehash + psycopg2
RUN apt-get update && apt-get install -y --no-install-recommends \
        libjpeg-dev zlib1g-dev libpng-dev libfreetype6-dev libpq-dev \
        gcc \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Кэшируем install — копируем requirements первым
COPY MH_wordpress-main/telegram-bot/requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Копируем код web-панели бота
COPY MH_wordpress-main/telegram-bot/ /app/

# HF Spaces по умолчанию слушают 7860; Render/Koyeb/VPS передают $PORT
ENV PORT=7860
EXPOSE 7860

# HF Spaces требует чтобы приложение писало в /data или /tmp (read-only filesystem кроме этих)
# Наша БД в Neon → локальная SQLite не нужна, но создадим /app/data на всякий случай
RUN mkdir -p /app/data /tmp/cache && chmod 777 /app/data /tmp/cache

CMD uvicorn web.app:app --host 0.0.0.0 --port ${PORT}
