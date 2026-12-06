#!/usr/bin/env bash
echo "######################################################"
echo "# STEP B — Anteprima staging (vedi il widget) 11:43  #"
echo "######################################################"
D="staging.primamonza.it"
DOC="$HOME/www/$D/current"
if [ ! -d "$DOC" ]; then echo "ERRORE: docroot non trovata: $DOC"; exit 1; fi
F="ak-preview-$(date +%H%M%S).html"
echo "-> genero l'anteprima dal render col plugin..."
curl -s -m 12 http://localhost/ -H "Host: $D" -H 'X-Forwarded-Proto: https' > "$DOC/$F"
sz=$(wc -c < "$DOC/$F")
echo "   salvati $sz byte in $F"
echo
echo "=================================================="
echo " APRI QUESTO LINK NEL BROWSER (anche incognito):"
echo
echo "   https://$D/$F"
echo
echo " In basso a destra deve comparire l'icona del"
echo " widget AccessKit. Aprila: contrasto, testo, ecc."
echo "=================================================="
echo
echo "(e' una copia statica solo per vederlo; la cancelli dopo)"
