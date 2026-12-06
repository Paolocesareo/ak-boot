#!/usr/bin/env bash
# =====================================================================
# AccessKit — runner. Aggiornato da Claude a ogni passo.
# Tu lanci UNA volta il comando curl; poi premi SOLO freccia-su + Invio.
# =====================================================================
echo "######################################################"
echo "# STEP A — Validazione staging        (agg. 11:31)   #"
echo "######################################################"

D="staging.primamonza.it"

# Render FRESCO dal web server locale (bypassa la cache Varnish)
H="$(curl -s -m 20 http://localhost/ -H "Host: $D" -H 'X-Forwarded-Proto: https')"
echo
echo "## Front-end (render locale, ${#H} byte)"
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
echo "  HTTP $code (atteso 200)"

echo
echo "## Correzioni nel render"
ck 'id="main"' "landmark #main presente"
nalt=$(printf '%s' "$H" | grep -oiE '<img[^>]*>' | grep -c 'alt=')
ntot=$(printf '%s' "$H" | grep -ociE '<img[^>]*>')
echo "  immagini con alt: $nalt / $ntot"
echo
echo "== fine STEP A =="
