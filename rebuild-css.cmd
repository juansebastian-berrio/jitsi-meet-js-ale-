@echo off
setlocal

cd /d "%~dp0"

node node_modules\sass\sass.js --no-source-map css\main.scss css\all.bundle.css
if errorlevel 1 exit /b %errorlevel%

node node_modules\clean-css-cli\bin\cleancss --skip-rebase -o css\all.css css\all.bundle.css
if errorlevel 1 exit /b %errorlevel%

del css\all.bundle.css

echo CSS rebuilt: css\all.css
