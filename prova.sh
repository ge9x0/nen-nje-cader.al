#!/usr/bin/env bash
# ./prova.sh        nis provën
# ./prova.sh ndalo  e ndal
set -euo pipefail
cd "$(dirname "$0")"
[ -f .env ] || cp .env.example .env
f=(-f compose.yml -f compose.prova.yml)
[ -e /dev/kfd ] && f+=(-f compose.amd.yml)
if [ "${1:-}" = ndalo ]; then docker compose "${f[@]}" down; exit; fi
mkdir -p models
if [ ! -s models/zeri.bin ]; then
  echo "Po shkarkoj modelin e zërit (rreth 600 MB)…"
  curl -fL -o models/zeri.part https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-large-v3-turbo-q5_0.bin
  mv models/zeri.part models/zeri.bin
fi
docker compose "${f[@]}" up -d --build app ollama whisper mailpit
model=$(sed -n 's/^AI_MODEL=//p' .env)
echo "Po shkarkoj AI-në ($model, disa GB herën e parë)…"
docker compose "${f[@]}" exec -T ollama ollama pull "$model"
echo
echo "Gati."
echo "Faqja:   http://localhost:8080"
echo "Email-et: http://localhost:8025"
