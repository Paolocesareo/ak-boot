#!/usr/bin/env bash
echo "######################################################"
echo "# STEP B3 — Anteprima in /contents (la verifico io) 11:51 #"
echo "######################################################"
D="staging.primamonza.it"
DOC="$HOME/www/$D/current"
DEST="$DOC/contents/ak-check.html"
if [ ! -d "$DOC/contents" ]; then echo "ERRORE: $DOC/contents non trovata"; exit 1; fi
echo "-> genero l'anteprima dal render col plugin..."
curl -s -m 12 http://localhost/ -H "Host: $D" -H 'X-Forwarded-Proto: https' > "$DEST"
echo "   salvati $(wc -c < "$DEST") byte in contents/ak-check.html"
echo
echo "Link (aprilo tu, e lo controllo anche io):"
echo "   https://$D/contents/ak-check.html"
