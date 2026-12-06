#!/usr/bin/env bash
echo "######################################################"
echo "# STEP A — Validazione staging        (agg. 11:35)   #"
echo "######################################################"
D="staging.primamonza.it"

echo "-> 1/3 scarico render locale della homepage (max 8s)..."
H="$(curl -s -m 8 http://localhost/ -H "Host: $D" -H 'X-Forwarded-Proto: https')"
echo "   ricevuti ${#H} byte"

echo
echo "## Front-end (render locale)"
ck() { if printf '%s' "$H" | grep -qi "$1"; then echo "  [OK] $2"; else echo "  [NO] $2"; fi; }
ck "accesskit.css"          "CSS AccessKit"
ck "accesskit-widget"       "Widget AccessKit"
ck "AccessKitConfig"        "Config widget"
ck "accesskit-footer-link"  "Link 'Dichiarazione' in footer"
lang="$(printf '%s' "$H" | grep -ioE '<html[^>]*lang="[^"]*"' | head -1)"
echo "  lang: ${lang:-(non trovato)}"

echo
echo "-> 2/3 controllo pagina dichiarazione (max 8s)..."
code="$(curl -s -m 8 -o /dev/null -w '%{http_code}' http://localhost/dichiarazione-di-accessibilita/ -H "Host: $D" -H 'X-Forwarded-Proto: https')"
echo "   pagina dichiarazione: HTTP $code (atteso 200)"

echo
echo "-> 3/3 correzioni nel render"
ck 'id="main"' "landmark #main"
nalt=$(printf '%s' "$H" | grep -oiE '<img[^>]*>' | grep -c 'alt=')
ntot=$(printf '%s' "$H" | grep -ociE '<img[^>]*>')
echo "   immagini con alt: $nalt / $ntot"
echo
echo "== fine STEP A =="
