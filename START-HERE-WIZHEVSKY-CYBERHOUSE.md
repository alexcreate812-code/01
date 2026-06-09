# Wizhevsky CyberHouse: продолжение работы с другого устройства

Цель: получить рабочую GitHub-копию сайта CyberHouse, чтобы можно было продолжать разработку на другом устройстве, пока локальный Codex sandbox чинится.

## 1. Что запустить на этом устройстве

Запусти один файл:

```bat
C:\Users\1\Desktop\claude\PUSH-WIZHEVSKY-SITE-TO-GITHUB.cmd
```

Он создаст/переключит ветку:

```text
codex/cyberhouse-working-copy
```

и попросит ввести URL личного GitHub-репозитория в формате:

```text
https://github.com/<your-account>/<repo>.git
```

Например:

```text
https://github.com/alexcreate812/wizhevsky-site.git
```

После этого он запушит безопасный состав проекта из:

```text
C:\Users\1\Desktop\claude\wizhevsky\site\next-site
```

Если локальный токен не найден в:

```text
C:\Users\1\Desktop\claude\.codex-secrets\github-token.txt
```

скрипт попросит вставить GitHub token в окне запуска. Он используется только для этого push и не сохраняется в проект.

Лог будет здесь:

```text
C:\Users\1\Desktop\claude\push-wizhevsky-site-to-github.log
```

## 2. Что входит в GitHub-копию

- исходники Next.js сайта;
- публичные изображения и видео CyberHouse;
- QA-скрипты;
- документация по запуску;
- контекст Codex/AGENTS/skills, если он доступен локально.

## 3. Что не входит специально

Пароли и токены не коммитятся:

- `.env`, `.env.local`;
- `.codex-secrets`;
- `.codex-portable`;
- GitHub/Vercel токены;
- API keys;
- app passwords.

Это не бюрократия: если положить токены в Git, они остаются в истории репозитория и могут утечь через форки, логи деплоя, кэши и CI. Для другого устройства секреты нужно перенести отдельно через password manager, GitHub Secrets, Vercel Environment Variables или локальный `.env.local`.

## 4. На другом устройстве

```powershell
git clone <repo-url>
cd <repo>
git switch codex/cyberhouse-working-copy
npm install
npm run build
npm run qa:cyberhouse
npm run qa:tilda-source
npm run qa:tilda-assets
npm run qa:cyberhouse-visual
```

Для деплоя:

```powershell
npm run deploy:prod
```

## 5. Текущий локальный blocker

Codex command executor в этой сессии падает до запуска любой команды:

```text
windows sandbox: spawn setup refresh
```

Поэтому изнутри текущей сессии нельзя выполнить `git push`, `npm run build`, QA или Vercel deploy. Внешний push-runner нужен именно как обходной рабочий путь.
