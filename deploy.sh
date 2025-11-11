#!/bin/bash
# =========================================================
# Script de Deploy Automático para o site Robô Ecológica
# =========================================================
# Uso:
#   bash deploy.sh
# =========================================================

# Nome do repositório e usuário (edite abaixo)
REPO_URL="https://github.com/SEU-USUARIO/robo-ecologica.git"
BRANCH="main"

echo "🚀 Iniciando processo de deploy..."

# Verifica se é um repositório Git
if [ ! -d ".git" ]; then
  echo "⚙️  Inicializando novo repositório Git..."
  git init
  git branch -M $BRANCH
fi

# Adiciona todos os arquivos
git add .
git commit -m "Atualização automática do site" || echo "ℹ️ Nenhuma mudança para commit."

# Adiciona o remoto se não existir
if ! git remote | grep -q origin; then
  echo "🔗 Conectando ao repositório remoto..."
  git remote add origin $REPO_URL
fi

# Envia os arquivos
echo "📤 Enviando para o GitHub..."
git push -u origin $BRANCH

# Mensagem final
echo "✅ Deploy concluído com sucesso!"
echo "🌍 Acesse: https://SEU-USUARIO.github.io/robo-ecologica/"
