#!/bin/bash
# instalar.sh — liga ~/.local/bin/orca-worker a este repositório, sem apagar arquivos.
set -eu

dest="$HOME/.local/bin/orca-worker"

if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    echo "erro: $dest já existe e não é um link; parei sem alterar nada." >&2
    echo "Se quiser trocar, mova ou remova esse arquivo manualmente e rode de novo." >&2
    exit 1
fi

mkdir -p "$HOME/.local/bin"
ln -sf "$(cd "$(dirname "$0")" && pwd)/orca-worker" ~/.local/bin/orca-worker
echo "instalado: ~/.local/bin/orca-worker -> $(cd "$(dirname "$0")" && pwd)/orca-worker"
