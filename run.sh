#!/usr/bin/env bash
echo "######################################################"
echo "# STEP B2 — Anteprima a nome fisso (la verifico io) 11:46 #"
echo "######################################################"
D="staging.primamonza.it"
DOC="$HOME/www/$D/current"
if [ ! -d "$DOC" ]; then echo "ERRORE: docroot non trovata: $DOC"; exit 1; fi
F="ak-check.html"
echo "-> genero $F dal render col plugin..."
curl -s -m 12 http://localhost/ -H "Host: $D" -H 'X-Forwarded-Proto: https' > "$DOC/$F"
echo "   salvati $(wc -c < "$DOC/$F") byte"
echo
echo "Fatto. Link (puoi aprirlo tu, e lo controllo anche io):"
echo "   https://$D/$F"
