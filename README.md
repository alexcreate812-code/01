---
title: Modern House Panel
emoji: 🏠
colorFrom: gray
colorTo: blue
sdk: docker
pinned: false
app_port: 7860
---

# Modern House — Панель проектов

Web-панель управления портфолио архитектурного бюро Modern House.

- **FastAPI** + Jinja2 web UI
- **PostgreSQL** (Neon cloud) для metadata
- **Cloudflare R2** (S3-compat) для фото
- **WordPress REST API** (cdproject.ru) для публикации проектов на сайт

## Локальный запуск

```bash
docker build -t mh-panel .
docker run -p 7860:7860 --env-file MH_wordpress-main/telegram-bot/.env mh-panel
```

Открой http://localhost:7860/login → пароль из `WEB_ADMIN_PASSWORD`.

## Environment variables

См. `MH_wordpress-main/telegram-bot/.env.example` или `MH_wordpress-main/telegram-bot/DEPLOY-R2-NEON-RENDER.md`.

Минимум: `DATABASE_URL` (Neon), `MINIO_*` (R2), `WP_*` (WordPress REST), `WEB_ADMIN_PASSWORD`.

## Deploy

- **HF Spaces** (free, no card): этот README + Dockerfile в repo root → push в HF Space git remote
- **Render / Koyeb**: `MH_wordpress-main/telegram-bot/DEPLOY-R2-NEON-RENDER.md`
- **Reg.ru VPS**: `docker-compose up -d` (см. DEPLOYMENT-REGRU.md when ready)
