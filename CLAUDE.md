# Claude — Проектный CLAUDE.md (три бренда)

> Проект содержит **три бренда**: **Modern House** (RU/CIS, бюро Lex Wizhevsky, editorial), **Wizhevsky & Partners** (US/global, личный бренд Lex, manifesto-cinematic) и **Охтинские высоты** (ЖК бизнес-класса в Мистолово 7 км от СПб от ГК «Новое Измерение», editorial-natural, горизонтальное видео 16:9). Симметричная архитектура по каналам.

## Архитектура брендов (читать первым)

```
claude/
├── modern-house/           ← бренд RU/CIS (cdproject.ru)
│   ├── _brand/             — brief, ToV, visual, pillars, color-typo
│   ├── smm/                — IG карусели + Telegram + Reels (RU)
│   ├── presentations/      — каркас на потом
│   ├── video/              — Reels 7 форматов 9:16 + ads
│   ├── site/               — указатель на theme/ и MH_wordpress-main/
│   ├── theme/              — HTML-прототип (статика)
│   ├── agents/             — backend orchestration (n8n + Docker)
│   ├── telegram-bot/       — Python-бот портфолио
│   └── deploy/             — deploy-скрипты
│
├── wizhevsky/              ← бренд US/global
│   ├── _brand/             — brief (3 уровня ДНК), ToV (EN, manifesto), visual (cinematic), content-bank (60 постов)
│   ├── smm/                — IG-посты EN (Hook → Payload → Call)
│   │   └── posts/2026-05-20_cyberhouse-biohack-debut/  — первый дебют
│   ├── presentations/      — 14-слайдовая «Тройная спираль ДНК» (Figma)
│   ├── video/              — Reels 10 форматов 9:16/2.39:1 + ads (cinematic anamorphic)
│   └── site/               — каркас (нет production пока)
│
├── okhta/                  ← ЖК Охтинские высоты (ГК «Новое Измерение»)
│   ├── _brand/             — brief (бизнес-класс, Мистолово, 7км от СПб), ToV (editorial-natural RU), visual (сосновый лес + кровля), color-typo (nordic + pine green), pillars (5 тем)
│   ├── video/              — главный канал: горизонтальные 16:9, 7 форматов + ads
│   │   ├── reels-formats.md — Rooftop-life, Forest-morning, Courtyard-day, Arrival, Material-macro, Scenario-day-in-life, Architecture-low-rise
│   │   └── projects/2026-05-22_yoga-zone/  — первый ролик (kровля yoga, 30 сек, 5 шотов)
│   ├── smm/                — каркас (Telegram-канал — P0)
│   ├── presentations/      — каркас (КП клиентам)
│   └── site/               — каркас (рабочий сайт у девелопера: novoeizm.ru)
│
├── _shared/                ← кросс-бренд слой
│   ├── README.md
│   ├── brand-comparison.md — таблица различий MH · Wizhevsky · Охта (3 колонки)
│   ├── agents/             — image-prompter, storyboard, video-prompter, copywriter, designer, tester (все brand+channel aware)
│   └── reference/          — video-models, image-models, cinematography-glossary
│
├── MH_wordpress-main/      ← production WP-тема MH (не трогаем структуру, hooks в settings.json)
├── _legacy/                — старые материалы (video/ архив)
└── ... (audit_tmp/, app/, etc.)
```

## Бренд-routing (как выбрать)

| Вход | Бренд |
|------|-------|
| Запрос на русском про резиденции (бутик) / WP / cdproject | **Modern House** |
| Запрос на английском, манифест, biohacking, US-аудитория | **Wizhevsky** |
| Кейсы CyberVillage, Djibouti Towers, Chronoturismo, 3 уровня ДНК | **Wizhevsky** |
| Кейсы конкретных резиденций в RU/CIS (личное бюро) | **Modern House** |
| КП для клиента из Москвы (бутик) | **Modern House** |
| Pitch deck для US family office | **Wizhevsky** |
| **ЖК Охтинские высоты, Мистолово, ГК «Новое Измерение»** | **Охтинские высоты** |
| **Горизонтальное видео 16:9 про сосновый лес / кровлю / yoga / Охта Парк / Мистолово** | **Охтинские высоты** |
| **Реклама малоэтажного ЖК в ЛО, Telegram-канал ЖК** | **Охтинские высоты** |
| Неопределённо | **Спросить пользователя** |

Полная таблица — в [_shared/brand-comparison.md](_shared/brand-comparison.md).

## Общие агенты (`_shared/agents/`)

Все вызываются с параметром `brand=<mh|wizhevsky|okhta>`:

| Команда | Что делает |
|---------|-----------|
| `/image-prompt brand=... model=mj7\|nano-banana\|flux\|gpt-image-2` | Генерит image-промт под бренд-стиль |
| `/storyboard brand=... duration=Xs aspect=9:16\|16:9\|1:1` | Раскадровка видео |
| `/video-prompt brand=... model=kling2\|runway-gen4\|veo\|seedance` | Видео-промт под модель |
| `/copywriter brand=... channel=smm\|presentation\|site\|video` | Текст под канал |
| `/designer brand=... channel=...` | Дизайн (Figma / HTML) |
| `/tester brand=... channel=... type=visual\|smoke\|photos\|content` | QA |

Если `brand` не указан → агент обязан спросить.

**Дефолтный aspect видео по бренду:**
- Modern House → 9:16 (Reels) / 4:5 feed
- Wizhevsky → 9:16 / 2.39:1 anamorphic
- **Охтинские высоты → 16:9 (1920×1080)** мастер, кропы 9:16 / 1:1 при необходимости

---

# Modern House WordPress — Протокол сборки архива

## Проект MH WordPress

WordPress-тема `modern-house-wp` + Telegram-бот для управления портфолио.

**Расположение:** `MH_wordpress-main/modern-house-wp/`
**Итоговый архив:** `C:\Users\1\Desktop\modern-house-wp-fixed.zip`
**Production:** https://cdproject.ru
**REST API:** https://cdproject.ru/wp-json/wp/v2/ (admin / app_password из `MH_wordpress-main/telegram-bot/.env`)

---

## MH Автомаршрутизация (обязательная)

Claude обязан выбирать workflow и запускать нужных агентов/скиллы **без явного указания пользователя** — по содержанию запроса.

> **Кросс-бренд routing.** Если в запросе явно упомянут другой бренд (**Wizhevsky** / **Охтинские высоты**) — действовать в его контексте (см. бренд-routing выше, общие агенты `_shared/agents/` с параметром `brand=`). Если бренд не ясен — **спросить пользователя, а не угадывать**. Таблица ниже — специфика для **Modern House**.

### Таблица роутинга

| Запрос пользователя | Автоматическое действие |
|---------------------|------------------------|
| Любая правка дизайна/верстки: «поменяй стиль», «добавь секцию», «переделай hero», «измени layout», «анимация» | **Edit файлов** → обновить `audit_tmp/preview_changes.html` → скриншот через `cdp-screenshot.mjs` → показать превью → **ждать «ок»** → `/wp-build` → `/wp-deploy` → `/wp-tester` |
| Правки копирайта/текстов: «перепиши», «измени заголовок», «новый текст» | **Агент `copywriter-mh`** → Edit PHP-файлов → обновить превью → показать изменения → ждать «ок» → `/wp-build` → `/wp-deploy` |
| «собери архив», «пересобери ZIP» | `/wp-build` |
| «деплой», «залей на сайт», «обнови на cdproject» | `/wp-build` → `/wp-deploy` |
| «проверь сайт», «smoke», «health», «что-то сломало» | `/wp-tester` |
| «фото-аудит», «проверь картинки», «битые изображения» | `/wp-tester photos` |
| «создай страницу/проект/пост», «добавь портфолио», «загрузи фото», «правки контента» | `/wp-content` |
| «правки бота», «бот упал», «новая команда бота» | Edit в `MH_wordpress-main/telegram-bot/` — тему не трогать |
| «напиши пост для Instagram/Telegram», «карусель», «SMM» | Агент `copywriter-mh` + Figma MCP для карусели |
| «конкурентный анализ», «что пишут конкуренты» | Скилл `competitor-scan` |
| «ресёрч», «найди в интернете», «собери референсы» | Сразу спавнить `general-purpose` агент с WebSearch |
| «ЦА», «целевая аудитория», «портрет клиента», «сегментация», «персоны», «buyer persona», «кому продаём», «target audience» | **Агент `audience-mh`** (для бренда MH); для Wizhevsky / Охта — спросить о бренде. Выход — Google Doc + Sheet, ссылки в чат |
| «сегментация по полу», «мужчины и женщины», «гендерная аудитория», «м/ж клиенты», «портреты мужчин и женщин» | **Агент `audience-mh-gender`** (для MH; для других брендов — спросить). Выход — один Google Doc |
| «UX-аудит сайта», «оцени сайт», «маркетинговый аудит сайта», «что не так на сайте», «улучшить сайт», «анализ страницы», «что хорошо плохо на сайте» | **Агент `site-audit-mh`** — спросить URL если не указан; использует гендерную сегментацию как lens. Выход — один Google Doc |
| «action plan сайта», «что исправить за 1-2 дня», «конкретные правки сайта», «quick-wins», «переделать сайт в рабочий инструмент», «как сайт привлечёт заявки» | **Агент `site-action-plan-mh`** — нужен готовый audit-файл; даёт executable action plan с P0/P1/P2, effort в часах, метрики валидации. Выход — один Google Doc |
| «сравнить сайты», «какой сайт за основу», «basis для multipage», «сводный отчёт по сайтам», «выбрать сайт для multipage», «какой переделывать» | **Агент `site-comparison-mh`** — сводное сравнение N сайтов через психологию UHNW, краткий action-формат (➕↔️🖼️🎨❌), рекомендация basis. Выход — один Google Doc |
| «multipage план», «структура нового сайта», «как переделать сайт», «план реализации multipage», «контент-маппинг», «детальный план страниц» | **Агент `multipage-plan-mh`** — после `site-comparison-mh`, создаёт master Doc (wireframe + content brief 6 страниц) + Sheet (content-mapping). Учитывает паттерны старой темы `modern-house-wp` как референс для самостоятельной реализации |
| «развёртывание на новый хостинг» | Прочитать `MH_wordpress-main/DEPLOYMENT-REGRU.md` |

### PREVIEW-FIRST — железное правило

**Перед каждым `/wp-build` обязательно:**
1. Обновить `audit_tmp/preview_changes.html` изменёнными секциями
2. Снять скриншот через chrome-browser (`cdp-screenshot.mjs` или `take-preview-screenshots.mjs`)
3. Показать скриншот(ы) пользователю
4. Получить явное «ок» / «деплой» / «собирай»
5. Только тогда → `/wp-build`

**Исключение:** пользователь явно говорит «сразу деплой», «без превью», «срочно».

### Какой агент для какой задачи

| Задача | Агент/скилл |
|--------|------------|
| PHP/CSS правки темы | Напрямую Edit/Write в main context |
| Тексты, копирайт, tone of voice | `/copywriter-mh` (скилл) |
| Дизайн, UI, анимации | `/designer-mh` (скилл) |
| Тестирование на сайте | `/wp-tester` (скилл) |
| Контент сайта (посты, медиа) | `/wp-content` (скилл) |
| Исследование / ресёрч / конкуренты | `general-purpose` Agent (background) |
| **Анализ ЦА, сегментация, персоны** | **`audience-mh` (`.claude/agents/audience-mh.md`)** — выдаёт Google Doc + Sheet (3 сегмента UHNW) |
| **Гендерная сегментация (м/ж)** | **`audience-mh-gender` (`.claude/agents/audience-mh-gender.md`)** — 2 сегмента, Google Doc |
| **UX + маркетинг-аудит сайта** | **`site-audit-mh` (`.claude/agents/site-audit-mh.md`)** — Nielsen + UX-rethink + CRO + copywriting через призму гендерных аудиторий |
| **Action plan сайта на 1-2 дня** | **`site-action-plan-mh` (`.claude/agents/site-action-plan-mh.md`)** — выход после `site-audit-mh`, executable P0/P1/P2 с effort и метриками |
| **Сравнение сайтов / выбор basis для multipage** | **`site-comparison-mh` (`.claude/agents/site-comparison-mh.md`)** — Modern House как бренд бюро (не личный Лекс), краткий action-формат через психологию UHNW |
| **Multipage план + content-mapping** | **`multipage-plan-mh` (`.claude/agents/multipage-plan-mh.md`)** — wireframe + content brief + roadmap + Sheet с переносом контента из 3 текущих сайтов в 6 новых страниц |
| SMM карусели / Instagram | `copywriter-mh` + Figma MCP |
| Параллельные независимые задачи | Несколько `Agent(run_in_background=True)` |

### Параллелизация

Если запрос содержит несколько независимых задач — запускать их параллельно через `Agent` в одном сообщении, а не последовательно. Пример: «фото-аудит + создай пост + проверь SEO» → 3 агента одновременно.

**Hook `mh-theme-watch.ps1`:** срабатывает на Edit/Write любого файла `modern-house-wp/` (кроме .md/.txt/.json) и напоминает о пересборке. Конфиг — в `.claude/settings.json`.

---

---

## Обязательные проверки ПЕРЕД сборкой архива

Перед каждой сборкой архива выполнить все пункты:

### 1. Проверка структуры файлов темы
```
modern-house-wp/
├── style.css          ← ОБЯЗАТЕЛЬНО: заголовок темы (Theme Name: ...)
├── functions.php      ← ОБЯЗАТЕЛЬНО
├── index.php          ← ОБЯЗАТЕЛЬНО (fallback)
├── front-page.php     ← главная страница
├── page.php           ← статические страницы (О компании, Блог и т.д.)
├── header.php
├── footer.php
├── single-portfolio.php
├── archive-portfolio.php
├── single.php
├── archive.php
├── page-project-manager.php
├── assets/
│   ├── css/styles.css
│   ├── js/main.js
│   ├── fonts/
│   ├── img/
│   └── svg/
└── template-parts/
    ├── section-hero.php
    ├── section-about.php
    ├── section-mission.php
    ├── section-services.php
    ├── section-technology.php
    ├── section-trust.php
    ├── section-portfolio.php
    ├── section-team.php
    ├── section-media.php
    ├── section-contact.php
    └── section-partners.php
```

### 2. Проверка style.css — заголовок темы
Первые строки `style.css` ДОЛЖНЫ содержать:
```css
/*
Theme Name: Modern House
...
*/
```
Без этого WordPress не распознает тему.

### 3. Проверка структуры ZIP-архива
Архив ДОЛЖЕН иметь структуру:
```
modern-house-wp/        ← одна корневая папка с именем темы
  style.css
  functions.php
  ...
```
❌ НЕВЕРНО: файлы в корне архива без папки (WordPress выдаст ошибку)
❌ НЕВЕРНО: вложенные папки типа `archive/modern-house-wp/modern-house-wp/`

### 4. Путь в ZIP — только прямые слэши
Все пути в архиве используют `/` (не `\`).
Проверить: `modern-house-wp/style.css` ← правильно.

### 5. Скрипт сборки архива (PowerShell)
```powershell
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$sourceDir = "C:\Users\1\Desktop\claude\MH_wordpress_extracted\MH_wordpress-main\modern-house-wp"
$destZip   = "C:\Users\1\Desktop\modern-house-wp-fixed.zip"

if (Test-Path $destZip) { Remove-Item $destZip -Force }

$stream = [System.IO.File]::Open($destZip, [System.IO.FileMode]::Create)
$zip    = New-Object System.IO.Compression.ZipArchive($stream, [System.IO.Compression.ZipArchiveMode]::Create)

Get-ChildItem -Path $sourceDir -Recurse -File | ForEach-Object {
    $relativePath = $_.FullName.Substring($sourceDir.Length).TrimStart('\').Replace('\', '/')
    $entryName    = "modern-house-wp/$relativePath"
    $entry        = $zip.CreateEntry($entryName, [System.IO.Compression.CompressionLevel]::Optimal)
    $entryStream  = $entry.Open()
    $fileStream   = [System.IO.File]::OpenRead($_.FullName)
    $fileStream.CopyTo($entryStream)
    $fileStream.Close()
    $entryStream.Close()
}
$zip.Dispose(); $stream.Close()
```

### 6. Верификация архива после сборки
```powershell
$zip = [System.IO.Compression.ZipFile]::OpenRead("C:\Users\1\Desktop\modern-house-wp-fixed.zip")
$entries = $zip.Entries | ForEach-Object { $_.FullName }
$zip.Dispose()

# Обязательные файлы
$required = @(
    "modern-house-wp/style.css",
    "modern-house-wp/functions.php",
    "modern-house-wp/index.php",
    "modern-house-wp/front-page.php",
    "modern-house-wp/page.php",
    "modern-house-wp/header.php",
    "modern-house-wp/footer.php",
    "modern-house-wp/single-portfolio.php",
    "modern-house-wp/archive-portfolio.php",
    "modern-house-wp/assets/css/styles.css"
)
$missing = $required | Where-Object { $_ -notin $entries }
if ($missing) { Write-Error "MISSING: $($missing -join ', ')" }
else { Write-Host "✅ Все обязательные файлы на месте ($($entries.Count) файлов)" }

# Проверка — нет файлов без корневой папки
$bad = $entries | Where-Object { -not $_.StartsWith("modern-house-wp/") }
if ($bad) { Write-Error "WRONG PATHS: $($bad -join ', ')" }
```

---

## Telegram-бот

**Расположение:** `MH_wordpress_extracted/MH_wordpress-main/telegram-bot/`

**Запуск локально:**
```bash
cd telegram-bot
pip install -r requirements.txt
cp .env.example .env   # заполнить .env реальными данными
python bot.py
```

**Что нужно заполнить в `.env`:**
- `TELEGRAM_TOKEN` — от @BotFather
- `WP_URL` — URL сайта на Рег.ру
- `WP_USERNAME` + `WP_APP_PASSWORD` — пароль приложения из WP-профиля
- `WP_CATEGORIES` — список рубрик `slug:Название`
- `ALLOWED_USERS` — Telegram ID разрешённых пользователей

**Пароль приложения WordPress:**
WP-админка → Пользователи → Профиль → Пароли приложений → «Telegram Bot» → Добавить → скопировать

---

## Правила (не нарушать)

- При загрузке темы через WordPress-админку: сначала удалить старую версию, потом загружать новую
- После каждого изменения PHP/CSS файлов — пересобрать архив и прогнать верификацию
- В архиве всегда ровно одна корневая папка `modern-house-wp/`

---

# TourDS

## Проект

Среда parity React DS ↔ Figma DS. Цель — поддерживать одностороннее или двустороннее соответствие между React-кодовой базой и Figma-файлом: токены, переменные, стили, компоненты, варианты.

## Неразрывная связь (parity)

React-компонент = Figma-компонент = токен. Любое расхождение между кодом и Figma — баг, решается правкой обоих, не одного.

| Сущность | React | Figma |
|----------|-------|-------|
| Цвет | `tokens.color.[group].[name]` / CSS var | Variable `Colors/[Group]/[Name]` |
| Шрифт | Text style из `typography.ts` | Text Style с тем же именем |
| Spacing | `tokens.space.[n]` | Variable `Spacing/[N]` |
| Radius | `tokens.radius.[size]` | Variable `Radius/[Size]` |
| Shadow | `tokens.shadow.[name]` | Effect Style с тем же именем |
| Компонент | `<Button variant="primary"/>` | Component `Button` + variant `Primary` |

## Архитектура (3 слоя)

- **Layer 1 — Directives** (`directives/`) — markdown-инструкции по каждому шагу пайплайна.
- **Layer 2 — Orchestration** (основной агент) — читает нужную директиву, принимает решения, вызывает MCP/скрипты.
- **Layer 3 — Execution** — скрипты парсинга, генератор токенов, Figma MCP-вызовы.

## Стек

- React + Vite + TypeScript
- CSS Variables + CSS Modules
- Figma MCP (`mcp__figma__*`)
- Node + cheerio для парсинга HTML

## Структура

```
.
├── CLAUDE.md
├── quickstart.md              ← точка входа (в корне)
├── .mcp.json
├── figma.config.json
├── .gitignore
├── directives/
│   ├── figma_mcp_setup.md
│   ├── sync_to_figma.md
│   ├── parity_check.md
│   ├── extract_patterns.md
│   ├── build_tokens.md
│   ├── build_react_ds.md
│   └── demo_app.md
├── source/                    ← HTML-дампы сайтов
├── app/                       ← React + Vite
│   └── scripts/
└── artifacts/                 ← tokens, mirror, audit, parity-report
```

## Директивы

- `quickstart` — точка входа (корень)
- `figma_mcp_setup` — подключение Figma MCP
- `extract_patterns` — парсинг HTML → design-audit.json
- `build_tokens` — design-audit.json → tokens.json + tokens.css/ts
- `build_react_ds` — создание/обновление React-компонентов
- `sync_to_figma` — заливка ДС в Figma через use_figma батчами
- `parity_check` — формальная сверка React ↔ Figma
- `demo_app` — сборка демо-страницы из инстансов

## Правила

- Никакого хардкода цветов / размеров / шрифтов вне `tokens.ts`. Только переменные.
- Имена компонентов в React и Figma — 1:1. Variant property = React prop.
- Каждый новый компонент — мгновенно зеркалится. Не копить долги синхронизации.
- `parity_check` после каждой значимой итерации.
- При создании Figma-нод **никогда не вызывать `node.resize(W, 0)`** на auto-layout. Для HUG — `primaryAxisSizingMode = "AUTO"` без resize по этой оси.
- Каждый TEXT-нод в Figma подвязывается к локальному Text Style через `setTextStyleIdAsync`.

## MCP

- Figma MCP (`mcp__figma__*`) — чтение и запись Figma.

## Credentials

- `figma.config.json` — публичные параметры (fileKey, team id).
- Личные токены — в `.env` (gitignored).
