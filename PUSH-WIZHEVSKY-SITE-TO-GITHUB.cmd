@echo off
setlocal EnableExtensions EnableDelayedExpansion

rem Push a safe working copy of the Wizhevsky CyberHouse site to GitHub.
rem This script intentionally excludes local secrets and portable Codex profile data.

set "ROOT=%~dp0"
set "SITE=%ROOT%wizhevsky\site\next-site"
set "CONTEXT_DIR=%SITE%\docs\codex-context"
set "LOG=%ROOT%push-wizhevsky-site-to-github.log"
set "BRANCH=codex/cyberhouse-working-copy"
set "REMOTE_NAME=personal"

echo [%date% %time%] Push Wizhevsky site working copy started>"%LOG%"
echo ROOT=%ROOT%>>"%LOG%"
echo SITE=%SITE%>>"%LOG%"
echo BRANCH=%BRANCH%>>"%LOG%"
echo REMOTE_NAME=%REMOTE_NAME%>>"%LOG%"
echo.>>"%LOG%"

if not exist "%SITE%\.git\" (
  echo ERROR: site git repository not found: %SITE%>>"%LOG%"
  echo Site git repository not found: %SITE%
  pause
  exit /b 1
)

echo Preparing Codex project context copy...
mkdir "%CONTEXT_DIR%" >>"%LOG%" 2>&1
if exist "%ROOT%AGENTS.md" copy /Y "%ROOT%AGENTS.md" "%CONTEXT_DIR%\AGENTS.md" >>"%LOG%" 2>&1
if exist "%ROOT%.agents\skills\" (
  robocopy "%ROOT%.agents\skills" "%CONTEXT_DIR%\skills" /MIR /R:1 /W:1 /NFL /NDL /NP >>"%LOG%" 2>&1
  if errorlevel 8 (
    echo ERROR: failed to copy .agents skills.>>"%LOG%"
    echo Failed to copy .agents skills. See %LOG%
    pause
    exit /b 1
  )
)

pushd "%SITE%"

echo Checking current repository status...>>"%LOG%"
git status --short --branch >>"%LOG%" 2>&1

git rev-parse --verify "%BRANCH%" >>"%LOG%" 2>&1
if errorlevel 1 (
  git switch -c "%BRANCH%" >>"%LOG%" 2>&1 || goto fail_git
) else (
  git switch "%BRANCH%" >>"%LOG%" 2>&1 || goto fail_git
)

echo Staging safe site files...>>"%LOG%"
git add -- app public scripts docs package.json package-lock.json tsconfig.json next.config.* vercel.json README.md .gitignore >>"%LOG%" 2>&1

echo Explicitly unstaging secrets and local runtime state...>>"%LOG%"
git reset -- .env .env.* .codex-secrets .codex-portable node_modules .next .vercel >>"%LOG%" 2>&1
git reset -- "**/*.pem" "**/*.key" "**/*token*" "**/*secret*" >>"%LOG%" 2>&1

git diff --cached --name-status >>"%LOG%" 2>&1
git diff --cached --quiet >>"%LOG%" 2>&1
if not errorlevel 1 (
  echo INFO: no staged changes to commit.>>"%LOG%"
) else (
  git commit -m "WIP CyberHouse working copy" >>"%LOG%" 2>&1 || goto fail_git
)

echo Resolving target GitHub remote...>>"%LOG%"
if not defined GITHUB_REPO_URL (
  echo.
  echo Enter the PERSONAL GitHub repository HTTPS URL.
  echo Example: https://github.com/alexcreate812/wizhevsky-site.git
  echo.
  set /p GITHUB_REPO_URL=Personal GitHub repo URL: 
)
if not defined GITHUB_REPO_URL (
  echo ERROR: personal GitHub repository URL was not provided.>>"%LOG%"
  echo Personal GitHub repository URL was not provided.
  pause
  exit /b 1
)
echo GITHUB_REPO_URL=%GITHUB_REPO_URL%>>"%LOG%"
git remote get-url "%REMOTE_NAME%" >>"%LOG%" 2>&1
if errorlevel 1 (
  git remote add "%REMOTE_NAME%" "%GITHUB_REPO_URL%" >>"%LOG%" 2>&1 || goto fail_git
) else (
  git remote set-url "%REMOTE_NAME%" "%GITHUB_REPO_URL%" >>"%LOG%" 2>&1 || goto fail_git
)
git remote -v >>"%LOG%" 2>&1

echo Pushing branch %BRANCH%...>>"%LOG%"
set "GIT_TERMINAL_PROMPT=0"
set "ASKPASS_FILE=%TEMP%\git-askpass-codex-push.cmd"
set "TOKEN_FILE=%ROOT%.codex-secrets\github-token.txt"
if exist "%TOKEN_FILE%" (
  set /p GITHUB_TOKEN=<"%TOKEN_FILE%"
)
if not defined GITHUB_TOKEN (
  echo.
  echo GitHub token was not found in:
  echo   %TOKEN_FILE%
  echo.
  echo Paste a temporary GitHub token for this push.
  echo It will be used only in this process and will NOT be saved to the project.
  echo.
  set /p GITHUB_TOKEN=GitHub token: 
)
if defined GITHUB_TOKEN (
  >"%ASKPASS_FILE%" echo @echo off
  >>"%ASKPASS_FILE%" echo set "PROMPT=%%~1"
  >>"%ASKPASS_FILE%" echo echo %%PROMPT%% ^| findstr /I "Username" ^>nul ^&^& echo x-access-token ^& exit /b 0
  >>"%ASKPASS_FILE%" echo echo %%PROMPT%% ^| findstr /I "Password" ^>nul ^&^& echo %GITHUB_TOKEN% ^& exit /b 0
  >>"%ASKPASS_FILE%" echo echo.
  set "GIT_ASKPASS=%ASKPASS_FILE%"
)
git push -u "%REMOTE_NAME%" "%BRANCH%" >>"%LOG%" 2>&1 || goto fail_git

if exist "%ASKPASS_FILE%" del /Q "%ASKPASS_FILE%" >>"%LOG%" 2>&1
git status --short --branch >>"%LOG%" 2>&1
popd

echo [%date% %time%] SUCCESS: branch pushed to GitHub.>>"%LOG%"
echo.
echo SUCCESS: safe CyberHouse working copy pushed to personal GitHub branch:
echo   %BRANCH%
echo.
echo Log:
echo   %LOG%
echo.
pause
exit /b 0

:fail_git
if exist "%ASKPASS_FILE%" del /Q "%ASKPASS_FILE%" >>"%LOG%" 2>&1
popd
echo [%date% %time%] FAILED. See log.>>"%LOG%"
echo.
echo FAILED. Open this log:
echo   %LOG%
echo.
pause
exit /b 1
