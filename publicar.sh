#!/bin/zsh
# Publica la web de Orivion en sus dos dominios:
#   orivion.es        -> Vercel (se despliega solo al subir a GitHub)
#   orivionagency.com -> Cloudflare Workers (wrangler)
set -e
cd "$(dirname "$0")"
git push origin HEAD
npx --yes wrangler deploy
