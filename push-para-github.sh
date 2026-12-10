#!/usr/bin/env bash
# Publica o pacote portátil do Painel de Instagram no GitHub.
# Uso: bash push-para-github.sh [nome-do-repositorio]
# O nome padrão é painel-instagram-portatil.
# Precisa de login no GitHub antes: rode `gh auth login` e autentique no navegador.
# Sem login, o script para e explica o que falta, sem publicar nada.
set -euo pipefail

REPO_NAME="${1:-painel-instagram-portatil}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if ! command -v gh >/dev/null 2>&1; then
  echo "O programa gh não foi encontrado. Instale o GitHub CLI e tente de novo."
  exit 1
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "Você ainda não fez login no GitHub nesta máquina."
  echo "Rode: gh auth login"
  echo "Depois rode este script de novo."
  exit 1
fi

if [ ! -d .git ]; then
  git init -b main
fi

git add .
git commit -m "Pacote portátil do Painel de Instagram" || echo "Nada novo para commitar."

if gh repo view "$REPO_NAME" >/dev/null 2>&1; then
  echo "O repositório $REPO_NAME já existe. Enviando para ele."
else
  echo "Criando o repositório $REPO_NAME no GitHub."
  gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
  echo "Publicado: $(gh repo view "$REPO_NAME" --json url -q .url)"
  exit 0
fi

git push -u origin main
echo "Publicado: $(gh repo view "$REPO_NAME" --json url -q .url)"
