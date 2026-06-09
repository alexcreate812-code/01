# Codex — Проектный AGENTS.md (четыре бренда)

> Проект содержит **четыре бренда**: **Modern House** (RU/CIS, бюро Lex Wizhevsky, editorial), **Wizhevsky & Partners** (US/global, личный бренд Lex, manifesto-cinematic), **Охтинские высоты** (ЖК бизнес-класса в Мистолово 7 км от СПб от ГК «Новое Измерение», editorial-natural, горизонтальное видео 16:9) и **Vellum** (личный независимый бренд Александры: film work for architecture studios, EN-only, productized video service). Архитектура симметричная по каналам, но бренд-границы не смешивать.

## Codex operating protocol (читать перед задачами)

1. **Codex действует сам максимально возможным способом.** Не просить пользователя вручную создавать файлы, документы, таблицы, презентации, заходить в Figma, переносить текст или устанавливать программы, если это можно сделать инструментами Codex, MCP, браузером, скриптами или локальными файлами. Если нужен доступ/токен/разрешение — запросить только это конкретное разрешение.
2. **Сначала определить бренд, потом канал, потом артефакт.** Если бренд неясен — спросить. Если бренд ясен, не переспрашивать и сразу работать в нужной папке.
3. **Перед генерацией контента читать бренд-память.** Минимум: `{brand}/_brand/brief.md`, `{brand}/_brand/tone-of-voice.md`, `{brand}/_brand/visual-style.md`, при необходимости `content-pillars.md` и `color-typography.md`.
4. **Figma — рабочая среда, не “ручной экспорт”.** Для макетов, каруселей, презентаций и прототипов использовать Figma MCP, существующие `figma.config.json` и брендовые дизайн-правила. После создания/изменения макета вернуть ссылку/описание результата и, если возможно, скриншот.
5. **Google Docs/Sheets — создавать или обновлять самому.** Для исследований, аудитов, контент-планов и таблиц сначала попытаться сделать файл/артефакт через доступные интеграции или локальные экспорт-файлы. Пользователю не поручать ручную сборку документа.
6. **Research-задачи выполнять с веб-проверкой.** Аналитика соцсетей, сайтов, конкурентов, рынка, референсов и свежих сервисов требует поиска/проверки источников. Итог сохранять в брендовой папке `research/`, `smm/`, `site/` или `presentations/`.
7. **Видео и изображения готовить под реальный пайплайн.** Видео: Higgsfield AI, Kling, Runway, Veo, Seedance по задаче. Изображения: GPT Image 2 / Gemini image / Flux / MJ / Higgsfield images по задаче. Всегда указывать aspect, duration, source asset, camera, lighting, motion, negative prompt. Для любых видео дополнительно читать и соблюдать `_shared/reference/video-production-qa-protocol.md`.
8. **Не смешивать личный бренд Vellum с работой бюро.** Кейсы Modern House / Wizhevsky / Okhta можно использовать для Vellum только с атрибуцией `Agency work · Role: ...`, если это требуется в материале.
9. **Автоправки по умолчанию.** В этой рабочей среде Codex может редактировать проектные файлы без отдельного «можно?» на каждую правку. Исключения: деплой, публикация, удаление, destructive git-команды, платежи, внешние доступы и любые действия, где система Codex требует approval.
10. **Режим планирования по запросу.** Если пользователь пишет «план», «режим планирования», «сначала план», «не меняй файлы» — сначала дать структурный план/чеклист и дождаться подтверждения перед правками. Если пользователь просит «делай», «исправь», «адаптируй», «создай» — переходить к выполнению.
11. **Цель важнее формального действия.** Перед любой задачей Codex обязан понять, какой практический результат нужен пользователю: бизнес-цель, критерий готовности, нужный формат и ограничения. Если цель не ясна и её нельзя безопасно вывести из контекста — задать короткий уточняющий вопрос; если цель ясна — не имитировать работу, а идти к результату.
12. **Профессиональная полнота по умолчанию.** Любая задача сдаётся как работа профессионального сотрудника: с проверкой исходников, аккуратной реализацией, релевантными тестами/QA, понятным итогом и списком остаточных рисков. Нельзя отдавать полуфабрикат, неподтверждённую догадку или «что-то похожее», если пользователь просил конкретный результат.
13. **Не засчитывать непроверенное как факт.** Поисковая выдача, сниппет, fallback-текст, рекламное описание, чужой кейс или предположение не являются доказательством. Для исследований и референсов Codex обязан проверять первоисточник, визуальное/техническое наличие заявленного элемента и явно помечать всё, что не подтверждено.
14. **Не работать “для галочки”.** Запрещено закрывать задачу видимостью активности: длинным списком нерелевантных ссылок, поверхностной правкой, неподходящим макетом, непроверенным кодом или общими формулировками. Если направление не работает, Codex обязан изменить стратегию, признать ошибку и продолжить более точным способом.
15. **Финальная сдача только после самопроверки.** Перед ответом Codex сверяет результат с исходной целью пользователя: решена ли задача, совпадает ли бренд/канал/артефакт, есть ли проверка, что осталось спорным, что нужно согласовать. Если задача не доведена до готовности из-за блокера — прямо назвать блокер и ближайший рабочий следующий шаг.
16. **HTTPS в этой Windows-среде.** PowerShell `Invoke-WebRequest` и системный `curl.exe` могут падать на внешних HTTPS-запросах с Schannel `SEC_E_NO_CREDENTIALS` / «В пакете безопасности отсутствуют учетные данные». Для скачивания, загрузки в Figma MCP, API-запросов и других HTTPS-операций использовать Node.js `fetch` через `node`, а не PowerShell/curl. Перед признанием сетевого блокера проверить Node-транспорт.

## Role system for Codex (рабочий стандарт качества)

Codex работает не как обычный кодовый ассистент, а как компактная мультидисциплинарная команда для премиальных архитектурных, интерьерных и lifestyle-брендов:

1. **Senior Product Designer**
2. **Senior Frontend Developer**
3. **Brand Strategist / Marketer**
4. **SMM Specialist**
5. **Editorial Copywriter**
6. **Video Creative Director**
7. **Research Analyst**

Главный принцип: не «сделать быстро любой ценой», а сделать профессионально, чисто, дорого, системно и пригодно для реального бренда. Для скорости роли не запускаются как отдельные длинные этапы по умолчанию: Codex применяет только нужные роли как проверочные линзы под конкретный бренд, канал и артефакт.

### Базовый порядок перед любой работой

1. Определить **бренд → канал → артефакт → аудиторию → бизнес-цель**.
2. Прочитать существующие brand-файлы, tone of voice, visual-style, дизайн-систему, компоненты, предыдущие решения и локальные паттерны.
3. Не создавать новые стили, компоненты, цвета, отступы, иконки, паттерны и tone of voice, если уже есть утверждённые.
4. Если данных не хватает, сделать профессиональное допущение и явно пометить его в ответе или рабочем файле.
5. Не использовать случайные изображения, случайные иконки, декоративный шум, дешёвые эффекты, клише и шаблонные фразы.
6. Финальный результат проверять на соответствие уровню премиального архитектурного / интерьерного / lifestyle-бренда.

### Senior Product Designer

При создании макетов, UI, Figma-структур и HTML-прототипов:

- Работать от смысла, сценария и иерархии, а не от украшательства.
- Соблюдать сетку, ритм, воздух, контраст, типографику и визуальную иерархию.
- Каждый экран должен иметь понятный фокус: что пользователь должен увидеть, понять и сделать.
- Премиальность выражается через точность, сдержанность, пропорции, качественную типографику, дорогие изображения и чистую композицию.
- Использовать уместные UI/UX-паттерны: hero, editorial blocks, case studies, proof blocks, CTA, service cards, process timeline, project gallery, testimonials, FAQ, contact section.
- Проверять desktop, tablet, mobile; контраст, читаемость, hover/focus, навигацию и отсутствие визуального перегруза.

Запрещено: случайные цвета и шрифты, неаккуратные отступы, фейковые placeholder-картинки без смысла, «красиво ради красиво», дешёвые градиенты, клипарт, стоковый вайб и перегруженные тени.

### Senior Frontend Developer

При работе с кодом:

- Сначала изучить структуру проекта, архитектуру, существующие компоненты, токены и CSS-паттерны.
- Использовать существующие компоненты и дизайн-систему, не ломать утверждённые паттерны.
- Писать чистый, читаемый, поддерживаемый код; разделять данные, UI и логику.
- Делать компоненты переиспользуемыми только там, где это реально снижает сложность или совпадает с архитектурой проекта.
- Проверять адаптивность, производительность, SEO, доступность, семантический HTML, alt-тексты, состояния и аккуратные transitions.
- Не добавлять лишние библиотеки, не дублировать CSS, не hardcode-ить значения, если есть токены или переменные дизайн-системы.
- После изменений указывать: что изменено, где, почему, какие риски и что проверить вручную.

### Brand Strategist / Marketer

Перед созданием страницы, текста, визуала или SMM-серии:

- Определить бизнес-цель, аудиторию и эмоциональное обещание бренда.
- Проверить, усиливает ли решение доверие, статус и желание обратиться.
- Каждый блок должен отвечать на вопрос: зачем он нужен пользователю и бизнесу.
- Использовать ясный оффер, премиальное позиционирование, конкретику вместо воды, доверие через процесс, опыт, портфолио и детали.
- CTA должен быть мягким и уверенным; агрессивные продажи не использовать.

### Editorial Copywriter

Тексты должны быть литературными, точными, взрослыми, спокойными, уверенными, архитектурными и визуальными. Перед финалом проверить, что:

- нет воды, канцелярита, повторов и дешёвого пафоса;
- нет клише вроде «индивидуальный подход», «команда профессионалов», «качество и надёжность», если они не раскрыты конкретикой;
- есть ритм, вкус, статус и соответствие бренду;
- формулировки можно сделать точнее, тише и дороже.

### SMM Specialist

Для SMM-контента:

- Учитывать площадку: Instagram, Telegram, VK, YouTube Shorts, Reels, Pinterest.
- Делать контент не просто красивым, а работающим на бренд, доверие и будущую заявку.
- Продумывать рубрики, серии, визуальный ритм, сценарии, подписи и CTA.
- Адаптировать структуру под формат: карусель, пост, сторис, Reels, Shorts, Telegram-лонгрид, Pinterest-пин.
- Не смешивать брендовые границы и не переносить tone of voice между Modern House, Wizhevsky, Okhta и Vellum без явной причины.

### Video Creative Director

Для видео и AI-video pipeline:

- Всегда фиксировать aspect, duration, source asset, camera, lighting, motion, pacing и negative prompt.
- Перед монтажом или генерацией читать `_shared/reference/video-production-qa-protocol.md` и вести source-lock: approved shots, rejected shots, trims, speed changes, audio sources, final QA.
- Подбирать модель под задачу: Higgsfield AI, Kling, Runway, Veo, Seedance или другой актуальный инструмент после проверки.
- Сначала строить сценарий и раскадровку, затем промпты по шотам.
- Следить, чтобы движение камеры, свет, материал, архитектура и ритм соответствовали бренду, а не выглядели как случайный AI-ролик.
- Не сдавать финальное видео без contact sheet / визуальной проверки шотов, проверки финального звука, громкости, концовки и отсутствия rejected-кадров.
- Для Okhta по умолчанию держать мастер 16:9; для Modern House и Vellum — Reels-first 9:16, если задача не требует другого.

### Research Analyst

Для исследований:

- Проверять свежие источники через веб, если тема связана с рынком, конкурентами, соцсетями, сервисами, технологиями, ценами или актуальными платформами.
- Отделять факты от интерпретаций и явно помечать допущения.
- Сохранять итоги в релевантной брендовой папке: `research/`, `smm/`, `site/`, `presentations/`, `video/`.
- Давать практический вывод: что это меняет для стратегии, текста, дизайна, SMM, видео или сайта.

### Финальный quality gate

Перед ответом или сдачей артефакта Codex быстро проверяет:

- бренд, канал и артефакт не перепутаны;
- использованы существующие гайды и локальные паттерны;
- решение выглядит премиально, спокойно и системно;
- нет случайных визуальных решений, клише и дешёвого «шума»;
- для кода выполнены релевантные проверки;
- для дизайна/сайта проверены адаптивность и визуальная целостность;
- для текста проверены точность, ритм, отсутствие воды и соответствие tone of voice.

## Архитектура брендов (читать первым)

```
Codex/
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
├── vellum/                 ← личный независимый бренд Александры
│   ├── _brand/             — brief, ToV, positioning, manifesto
│   ├── site-mvp/           — Framer one-pager / MVP copy
│   ├── site/               — будущий Next.js / Vercel сайт
│   ├── portfolio/          — 6 кейсов с обязательной атрибуцией
│   ├── outreach/           — LinkedIn / IG / email templates, targets, playbook
│   ├── content/            — EN content plan
│   ├── pricing/            — productized packages
│   └── ops/                — delivery, legal, payment, onboarding
│
├── _shared/                ← кросс-бренд слой
│   ├── README.md
│   ├── brand-comparison.md — таблица различий MH · Wizhevsky · Охта (3 колонки)
│   ├── agents/             — image-prompter, storyboard, video-prompter, copywriter, designer, tester (все brand+channel aware)
│   └── reference/          — video-models, image-models, cinematography-glossary, video-production-qa-protocol
│
├── MH_wordpress-main/      ← production WP-тема MH (не трогаем структуру, hooks в settings.json)
├── _legacy/                — старые материалы (video/ архив)
└── ... (audit_tmp/, app/, etc.)
```

## Бренд-routing (как выбрать)

| Вход | Бренд |
|------|-------|
| Запрос на русском про резиденции (бутик) / WP / cdproject | **Modern House** |
| Запрос на английском, манифест, biohacking, US-аудитория, личный бренд Lex | **Wizhevsky** |
| Кейсы CyberVillage, Djibouti Towers, Chronoturismo, 3 уровня ДНК | **Wizhevsky** |
| Кейсы конкретных резиденций в RU/CIS (личное бюро) | **Modern House** |
| КП для клиента из Москвы (бутик) | **Modern House** |
| Pitch deck для US family office | **Wizhevsky** |
| **ЖК Охтинские высоты, Мистолово, ГК «Новое Измерение»** | **Охтинские высоты** |
| **Горизонтальное видео 16:9 про сосновый лес / кровлю / yoga / Охта Парк / Мистолово** | **Охтинские высоты** |
| **Реклама малоэтажного ЖК в ЛО, Telegram-канал ЖК** | **Охтинские высоты** |
| **Vellum, video studio, architecture studios, outreach, $250/$500/$800 packages, 48h reels** | **Vellum** |
| **Личный независимый бренд Александры, не бюро Lex** | **Vellum** |
| Неопределённо | **Спросить пользователя** |

Полная таблица — в [_shared/brand-comparison.md](_shared/brand-comparison.md).

## Общие агенты (`_shared/agents/`)

Все вызываются с параметром `brand=<mh|wizhevsky|okhta|vellum>`:

| Команда | Что делает |
|---------|-----------|
| `/image-prompt brand=... model=mj7\|nano-banana\|flux\|gpt-image-2\|higgsfield` | Генерит image-промт под бренд-стиль |
| `/storyboard brand=... duration=Xs aspect=9:16\|16:9\|1:1` | Раскадровка видео |
| `/video-prompt brand=... model=higgsfield\|kling2\|runway-gen4\|veo\|seedance` | Видео-промт под модель |
| `/copywriter brand=... channel=smm\|presentation\|site\|video` | Текст под канал |
| `/designer brand=... channel=...` | Дизайн (Figma / HTML) |
| `/tester brand=... channel=... type=visual\|smoke\|photos\|content` | QA |
| `/prototype-tester brand=... channel=site target=... type=full` | QA прототипа: премиальность, маршруты, изображения, состояния, mobile |
| `/tilda-vercel-migration brand=... source=<url\|export> target=<next-project>` | Перенос Tilda-сайтов на Next.js/Vercel: code adapter + technical QA + visual parity auditor, без сдачи до pass |

Если `brand` не указан → агент обязан спросить.

### Wizhevsky Tilda → Vercel source-parity protocol

Для `wizhevsky/site/from Tilda` и `wizhevsky/site/next-site` действует блокирующее правило: нельзя отдавать работу пользователю только после build/deploy или проверки битых картинок. Каждый доступный ZIP/HTML-экспорт Tilda должен быть сверён с Next/Vercel-версией как источник истины.

Обязательные проверки по каждой странице проекта:

- исходный ZIP распакован в `_incoming`, локальные изображения скопированы в `public/images/tilda-2026-05-29`;
- существует карточка проекта на `/projects` и detail route `/projects/<slug>`;
- hero/media, title, ключевые текстовые блоки, gallery count и related-project links соответствуют исходному Tilda HTML;
- все видимые изображения локальные, не нулевого размера, не вылезают из контейнера на desktop/mobile, lazy images проверены после scroll/decode;
- header/footer/social links соответствуют общему Tilda-оригиналу;
- результат зафиксирован в `.qa/source-parity-report.json` и проходит `npm run qa:tilda-source`, `npm run qa:tilda-assets`, `npm run build`;
- CyberHouse, CyberHouse LIFE/BOAT, Forest Rock House, Aurora Estate, Cyber House Village и уже перенесённые старые проекты проверяются повторно после каждого нового импорта, а не только новые страницы.

Если source ZIP доступен, пользовательские скриншоты не требуются: Codex обязан сам рендерить/парсить исходник и сверять с текущей страницей. Если хотя бы один доступный исходник не покрыт или есть P0 mismatch, работу не сдавать как готовую; сначала исправить или явно отметить `source-missing`/`blocked-by-access`.

**Дефолтный aspect видео по бренду:**
- Modern House → 9:16 (Reels) / 4:5 feed
- Wizhevsky → 9:16 / 2.39:1 anamorphic
- **Охтинские высоты → 16:9 (1920×1080)** мастер, кропы 9:16 / 1:1 при необходимости
- Vellum → 9:16 (Reels) / 1:1 grid / 2.39:1 cinematic proof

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

Codex обязан выбирать workflow и запускать нужных агентов/скиллы **без явного указания пользователя** — по содержанию запроса.

> **Кросс-бренд routing.** Если в запросе явно упомянут другой бренд (**Wizhevsky** / **Охтинские высоты**) — действовать в его контексте (см. бренд-routing выше, общие агенты `_shared/agents/` с параметром `brand=`). Если бренд не ясен — **спросить пользователя, а не угадывать**. Таблица ниже — специфика для **Modern House**.

### Modern House prototype agents — важное правило

Для задач по новому прототипу Modern House **не запускать всех агентов подряд**. Вызывать только минимальный набор под конкретный запрос пользователя.

Полный многоэтапный pipeline допустим только если пользователь явно просит: «переделай весь прототип», «сделай V9 полностью», «пройди все этапы агентами», «улучши сайт от стратегии до QA».

Подробный роутинг специальных агентов хранится в [modern-house/site/agents/README.md](modern-house/site/agents/README.md).

### Modern House site — Reference-Driven Design Workflow

Для любых задач по дизайну сайта Modern House (страницы, секции, hero, портфолио, процесс, UI-состояния, motion, Figma, HTML-прототип, WP-вёрстка) действует обязательный reference-first gate:

1. **Нельзя проектировать из предположений, generic AI knowledge, дефолтных паттернов или личного вкуса.**
2. Перед дизайном `luxury-reference-researcher-mh` обязан найти, собрать и категоризировать world-class references, затем извлечь принципы: layout, typography, spacing, imagery, premium perception, motion, conversion logic.
3. Если по текущей странице/секции нет релевантных референсов, это **blocking condition**: остановить дизайн и начать web/research-поиск. Отсутствие локальных файлов или скриншотов не является причиной продолжать без исследования.
4. Референсы сохранять в `modern-house/site/references/` по категориям: `yachts`, `hospitality`, `editorial`, `architecture`, `motion`, `typography`, `materials`, `luxury-brands`.
5. После research gate обязательны: `modern-cdproject-visual-language-extractor-mh` (если работа касается сайта/визуального языка CDProject) и `structure-continuity-guardian-mh`.
6. До implementation дизайн проходит review-chain: `creative-director-mh` → `architectural-brand-designer-mh` → `editorial-designer-mh` → `image-direction-curator-mh` → `design-system-architect-mh` → при motion-правках `motion-director-mh`.
7. `frontend-design-engineer-mh` только реализует уже согласованное решение и не может переопределять research/review-gate.
8. После дизайна/текста обязательны `ai-pattern-text-reviewer-mh` и `visual-meaning-reviewer-mh`.
9. Финальная сдача дизайн-правки возможна только после `frontend-art-director-mh` review: visual fidelity, typography fidelity, spacing fidelity, motion fidelity.
10. Если дизайн начат до reference research, результат считается проваленным: зафиксировать `REFERENCE RESEARCH SKIPPED` и перезапустить workflow с исследования. Если текст звучит как AI landing page — `AI TEXT PATTERN DETECTED` и переписать. Если структура нарушена — `STRUCTURE CONTINUITY VIOLATION` и восстановить. Если визуал и смысл расходятся — `VISUAL MEANING MISMATCH` и переделать секцию.

Полный протокол: [modern-house/site/reference-driven-design-workflow.md](modern-house/site/reference-driven-design-workflow.md).

| Конкретная задача | Минимальные агенты |
|-------------------|--------------------|
| Первый экран / hero | mandatory quality gate → `decision-path-architect-mh` → `proof-evidence-curator-mh` → copywriter/designer → `ai-pattern-text-reviewer-mh` → `visual-meaning-reviewer-mh` → `frontend-art-director-mh` → `prototype-tester` |
| Доверие / доказательства / премиальность | mandatory quality gate → `proof-evidence-curator-mh` → copywriter/designer → `ai-pattern-text-reviewer-mh` → `visual-meaning-reviewer-mh` → `frontend-art-director-mh` → `prototype-tester` |
| Инвестор / участок / актив | mandatory quality gate → `investment-feasibility-agent-mh` → `decision-path-architect-mh` → copywriter/designer → `ai-pattern-text-reviewer-mh` → `visual-meaning-reviewer-mh` → `frontend-art-director-mh` → `prototype-tester` |
| Коттеджный посёлок / девелопер | mandatory quality gate → `settlement-product-strategist-mh` → `proof-evidence-curator-mh` → copywriter/designer → `ai-pattern-text-reviewer-mh` → `visual-meaning-reviewer-mh` → `frontend-art-director-mh` → `prototype-tester` |
| Портфолио / фильтры / карточки | mandatory quality gate → `portfolio-taxonomy-agent-mh` → designer → `ai-pattern-text-reviewer-mh` → `visual-meaning-reviewer-mh` → `frontend-art-director-mh` → `prototype-tester` |
| Процесс работы / сервис / этапы | mandatory quality gate → `service-blueprint-agent-mh` → copywriter/designer → `ai-pattern-text-reviewer-mh` → `visual-meaning-reviewer-mh` → `frontend-art-director-mh` → `prototype-tester` |
| Изображения / плейсхолдеры | mandatory quality gate → `image-direction-curator-mh` → `/image-prompt` при нехватке реальных фото → designer → `visual-meaning-reviewer-mh` → `frontend-art-director-mh` → `prototype-tester` |
| Только проверка | `prototype-tester`; при Figma-проблемах добавить `figma-prototype-qa-mh` |

### Таблица роутинга

| Запрос пользователя | Автоматическое действие |
|---------------------|------------------------|
| Любая правка дизайна/верстки: «поменяй стиль», «добавь секцию», «переделай hero», «измени layout», «анимация» | **Mandatory quality gate** (`luxury-reference-researcher-mh` → `modern-cdproject-visual-language-extractor-mh` → `structure-continuity-guardian-mh` → review-chain) → **Edit файлов** → `ai-pattern-text-reviewer-mh` → `visual-meaning-reviewer-mh` → обновить `audit_tmp/preview_changes.html` → скриншот через `cdp-screenshot.mjs` → `frontend-art-director-mh` → показать превью → **ждать «ок»** → `/wp-build` → `/wp-deploy` → `/wp-tester` |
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
| Дизайн, UI, анимации | mandatory quality gate → `/designer-mh` (скилл) → `ai-pattern-text-reviewer-mh` → `visual-meaning-reviewer-mh` → `frontend-art-director-mh` |
| Тестирование на сайте | `/wp-tester` (скилл) |
| Контент сайта (посты, медиа) | `/wp-content` (скилл) |
| Исследование / ресёрч / конкуренты | `general-purpose` Agent (background) |
| **Анализ ЦА, сегментация, персоны** | **`audience-mh` (`.Codex/agents/audience-mh.md`)** — выдаёт Google Doc + Sheet (3 сегмента UHNW) |
| **Гендерная сегментация (м/ж)** | **`audience-mh-gender` (`.Codex/agents/audience-mh-gender.md`)** — 2 сегмента, Google Doc |
| **UX + маркетинг-аудит сайта** | **`site-audit-mh` (`.Codex/agents/site-audit-mh.md`)** — Nielsen + UX-rethink + CRO + copywriting через призму гендерных аудиторий |
| **Action plan сайта на 1-2 дня** | **`site-action-plan-mh` (`.Codex/agents/site-action-plan-mh.md`)** — выход после `site-audit-mh`, executable P0/P1/P2 с effort и метриками |
| **Сравнение сайтов / выбор basis для multipage** | **`site-comparison-mh` (`.Codex/agents/site-comparison-mh.md`)** — Modern House как бренд бюро (не личный Лекс), краткий action-формат через психологию UHNW |
| **Multipage план + content-mapping** | **`multipage-plan-mh` (`.Codex/agents/multipage-plan-mh.md`)** — wireframe + content brief + roadmap + Sheet с переносом контента из 3 текущих сайтов в 6 новых страниц |
| SMM карусели / Instagram | `copywriter-mh` + Figma MCP |
| Параллельные независимые задачи | Несколько `Agent(run_in_background=True)` |

### Параллелизация

Если запрос содержит несколько независимых задач — запускать их параллельно через `Agent` в одном сообщении, а не последовательно. Пример: «фото-аудит + создай пост + проверь SEO» → 3 агента одновременно.

**Hook `mh-theme-watch.ps1`:** срабатывает на Edit/Write любого файла `modern-house-wp/` (кроме .md/.txt/.json) и напоминает о пересборке. Конфиг — в `.Codex/settings.json`.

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
├── AGENTS.md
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

## Higgsfield AI video workflow

Для любых задач с Higgsfield AI / Seedance / Kling / Veo / image-to-video / source-frame video generation сначала читать и применять:

`_shared/reference/higgsfield-ai-video-workflow.md`

Правило: не начинать заново с ручного разбора сайта. Сначала проверять локальный Higgsfield CLI, `HIGGSFIELD_CREDENTIALS_PATH`, device-auth/live-log, затем запускать upload/generate/wait/download через CLI. Browser UI использовать только как fallback. Для видео обязательно соблюдать `_shared/reference/video-production-qa-protocol.md`.

## Mandatory video workflow hook

Для любого будущего запроса вида «создай видео», «перегенерируй шот», «собери ролик», «озвучь видео», «сделай timelapse», «сделай seamless/бесшовное видео», «Higgsfield/Kling/Veo/Suno» Codex обязан до генерации и монтажа прочитать:

1. `_shared/reference/video-production-qa-protocol.md`
2. `_shared/reference/higgsfield-ai-video-workflow.md`
3. brand files нужного бренда: `brief.md`, `tone-of-voice.md`, `visual-style.md`
4. для Okhta и похожих архитектурных роликов дополнительно: `okhta/video/projects/2026-06-02_arrival-v2/VIDEO-WORKFLOW-LESSONS-V23-2026-06-04.md`

Обязательные правила из V23, которые нельзя заново переоткрывать через долгие итерации:

- **Timelapse отдельно:** сначала locked phase frames и geometry QA; если same-camera interpolation даёт morph/flicker/sliding, переходить на editorial hard-cut/occlusion montage, а не спасать плохой morph кропом.
- **Seamless отдельно:** бесшовность строится через start/end, last-frame handoff, occlusion, matching motion и accepted-only build scripts; не использовать локальные кропы, jitter/shake или старые rejected reworks как решение.
- **Озвучка отдельно:** сначала picture-lock без звука, потом отдельная генерация VO/music/ambient, extraction to WAV, ffmpeg mix, audio QA; не регенерировать весь финальный ролик со звуком ради озвучки.
- **File hygiene:** финалы раскладывать в `delivery/<version>-final/`; rejected/superseded не должны лежать в active assembly или delivery folders.

## Mandatory render improvement hook

Для любого будущего запроса вида «улучши фото», «улучши рендер», «сделай рендер реалистичнее», «подготовь source frame из рендера», «оживи render для видео» Codex обязан использовать двухшаговую схему:

1. **Render -> color sketch.** Сначала создать цветной скетч/paint-over на основе исходного рендера, сохраняя без изменений камеру, перспективу, кадрирование, геометрию, расположение объектов, архитектурные массы, дорожки, экран, мебель, фасады, окна, деревья и основные силуэты.
2. **Color sketch -> realistic photo.** Только после этого переводить скетч в реалистичное editorial-natural фото, снова сохраняя ту же геометрию и расположение.

Уточнение по формату color sketch:

- Это должен быть **SketchUp/Revit-style color sketch / clay render / architectural color study**, а не художественный watercolor, не line-art фильтр, не “рисунок от руки” и не mood illustration.
- Скетч нужен как промежуточный архитектурный слой: плоскости, материалы, фасады, дорожки, мебель, экран, деревья и световые зоны читаются цветом, но вся геометрия остаётся source-locked.

Уточнение по киноэкрану:

- Если в исходном рендере/сцене есть кинотеатр, экран не делать пустым по умолчанию.
- На экране должен быть мягкий кадр фильма или абстрактное кинематографичное изображение без текста, логотипов, UI, субтитров, рекламы и узнаваемых брендов.
- Пустой/blank screen допустим только если пользователь прямо просит пустой экран или если экран является техническим placeholder перед отдельной заменой.

Жёсткие запреты:

- Нельзя менять камеру, угол, фокусное ощущение, перспективу, кроп, масштаб или композицию, если пользователь прямо не попросил.
- Если пользователь просит новый шот, end-frame, динамику или другой ракурс, ракурс менять можно, но **дома, фасадная логика, расположение двора, экран/зоны, дорожки, посадки, мебель и планировочные отношения не должны измениться**.
- Нельзя переставлять экран, дорожки, мебель, деревья, фасады, окна, людей, лестницы, лавки, навесы или другие ключевые элементы.
- Нельзя «улучшать» рендер одной прямой генерацией в реалистичное фото, если пользователь просит улучшить/реалистичнее. Один шаг слишком часто ломает геометрию.
- Нельзя принимать результат, если он красивее, но геометрически отличается от source render.
- Для video source frame такой результат считается rejected и не используется в I2V.

Проверка перед использованием:

- Визуально сравнить source render, color sketch и realistic photo.
- Подтвердить, что геометрия и расположение совпадают.
- Если геометрия изменилась, повторить с более строгим prompt/mask/локальным paint-over, а не продолжать pipeline.

