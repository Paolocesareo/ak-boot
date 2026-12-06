#!/usr/bin/env bash
echo "##########################################################"
echo "# STEP G — Test asset CSS/JS sul nodo locale     12:36   #"
echo "##########################################################"
D="staging.primamonza.it"
base="/contents/mu-plugins/accesskit/assets"
echo "## su QUESTO nodo (localhost):"
for f in "css/accesskit.css" "widget/accesskit-widget.min.js"; do
  code=$(curl -s -m 8 -o /dev/null -w '%{http_code}' "http://localhost$base/$f" -H "Host: $D" -H 'X-Forwarded-Proto: https')
  echo "   $f -> HTTP $code"
done
echo "## file fisici presenti?"
ls -la "$HOME/www/$D/current/contents/mu-plugins/accesskit/assets/css/accesskit.css" 2>&1 | head -1
ls -la "$HOME/www/$D/current/contents/mu-plugins/accesskit/assets/widget/accesskit-widget.min.js" 2>&1 | head -1
echo "## su un altro nodo (sites-02), stesso asset:"
code2=$(curl -s -m 8 -o /dev/null -w '%{http_code}' "http://sites-02.quotidiani.nkcloud.lan$base/css/accesskit.css" -H "Host: $D" -H 'X-Forwarded-Proto: https')
echo "   sites-02 css -> HTTP $code2"
echo
echo "atteso: localhost=200, file presenti, sites-02=404 (conferma: serve su tutti i nodi)"
