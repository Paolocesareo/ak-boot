#!/usr/bin/env bash
echo "######################################################"
echo "# STEP C — Diagnostica multi-nodo           11:57    #"
echo "######################################################"
D="staging.primamonza.it"
echo "## 1) Quali nodi hanno gia' il plugin (render diretto per-nodo)"
for n in 01 02 03 04 05 06 07; do
  host="sites-$n.quotidiani.nkcloud.lan"
  c=$(curl -s -m 6 "http://$host/" -H "Host: $D" -H 'X-Forwarded-Proto: https' 2>/dev/null | grep -c -i 'accesskit')
  if [ -z "$c" ]; then c="(irraggiungibile)"; fi
  echo "   sites-$n -> occorrenze accesskit: $c"
done
echo
echo "## 2) SSH da qui verso un altro nodo (key-based, senza password)"
ssh -o BatchMode=yes -o ConnectTimeout=5 -o StrictHostKeyChecking=no quotidiano@sites-02.quotidiani.nkcloud.lan 'hostname' 2>&1 | head -3
echo
echo "## 3) Chiavi SSH presenti per quotidiano"
ls -la ~/.ssh 2>/dev/null | head
echo
echo "== fine STEP C =="
