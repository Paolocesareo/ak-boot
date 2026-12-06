#!/usr/bin/env bash
echo "##########################################################"
echo "# STEP E — Verifica campione siti su questo nodo  12:16  #"
echo "##########################################################"
for dom in primamonza.it primabergamo.it primaroma.it storiecuriose.it primalecco.it; do
  H="$(curl -s -m 10 http://localhost/ -H "Host: $dom" -H 'X-Forwarded-Proto: https')"
  n=${#H}
  ak=$(printf '%s' "$H" | grep -ci accesskit)
  wdg=$(printf '%s' "$H" | grep -ci 'accesskit-widget')
  err=$(printf '%s' "$H" | grep -ciE 'critical error|fatal error|there has been')
  printf "  %-22s byte=%-7s accesskit=%-3s widget=%-2s errori=%s\n" "$dom" "$n" "$ak" "$wdg" "$err"
done
echo
echo "atteso: byte alto, accesskit>0, widget>=1, errori=0"
