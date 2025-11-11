@echo off
:: =========================================================
:: Script de Deploy Automático para o site Robô Ecológica (Windows)
:: =========================================================
:: Uso:
::   Clique duas vezes ou execute no CMD
:: =========================================================

set REPO_URL=https://github.com/Pk869/robo-ecological.git
set BRANCH=main

echo 🚀 Iniciando processo de deploy...

if not exist .git (
  echo ⚙️  Inicializando novo repositório Git...
  git init
  git branch -M %BRANCH%
)

git add .
git commit -m "Atualização automática do site" || echo ℹ️ Nenhuma mudança para commit.

git remote | find "origin" >nul
if errorlevel 1 (
  echo 🔗 Conectando ao repositório remoto...
  git remote add origin %REPO_URL%
)

echo 📤 Enviando para o GitHub...
git push -u origin %BRANCH%

echo ✅ Deploy concluído com sucesso!
echo 🌍 Acesse: https://Pk869.github.io/robo-ecological/
pause
