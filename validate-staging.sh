#!/usr/bin/env bash
# AccessKit — validazione completa di staging in un colpo solo.
D="staging.primamonza.it"
echo "=================================================="
echo " Validazione AccessKit su $D"
echo "=================================================="

# Render FRESCO dal web server locale (bypassa la cache Varnish del front-end)
H="$(curl -s -m 20 http://localhost/ -H "Host: $D" -H 'X-Forwarded-Proto: https')"
nbytes=${#H}
echo
echo "## Front-end (render locale, $nbytes byte)"
ck() { if printf '%s' "$H" | grep -qi "$1"; then echo "  [OK] $2"; else echo "  [NO] $2"; fi; }
ck "accesskit.css"          "CSS AccessKit caricato"
ck "accesskit-widget"       "Widget AccessKit caricato"
ck "AccessKitConfig"        "Config widget iniettata"
ck "accesskit-footer-link"  "Link 'Dichiarazione' in footer"
lang="$(printf '%s' "$H" | grep -ioE '<html[^>]*lang="[^"]*"' | head -1)"
echo "  lang: ${lang:-(non trovato)}"

echo
echo "## Pagina dichiarazione (locale)"
code="$(curl -s -m 20 -o /dev/null -w '%{http_code}' http://localhost/dichiarazione-di-accessibilita/ -H "Host: $D" -H 'X-Forwarded-Proto: https')"
echo "  HTTP $code  (atteso 200)"

echo
echo "## Correzioni visibili nel render"
ck 'id="main"'   "landmark #main presente"
nimg=$(printf '%s' "$H" | grep -oiE '<img[^>]*>' | grep -c 'alt=')
nimgtot=$(printf '%s' "$H" | grep -ociE '<img[^>]*>')
echo "  immagini con alt: $nimg / $nimgtot"

echo
echo "fine."
