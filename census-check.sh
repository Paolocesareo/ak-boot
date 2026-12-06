#!/usr/bin/env bash
# AccessKit — confronto domini presenti sul nodo vs censimento (57 siti + 32 alias).
# Uso: dalla home (dove c'e' www/):  curl -sL <url> | bash
WWW="${1:-$HOME/www}"
if [ ! -d "$WWW" ]; then echo "ERRORE: cartella www non trovata ($WWW). Lancia dalla home."; exit 1; fi

SITES="giornaledeinavigli.it newsprima.it nuovagazzettadisaluzzo.it opsnews.it primaalessandria.it primaarezzo.it primabelluno.it primabergamo.it primabiella.it primabrescia.it primachivasso.it primacomo.it primacremona.it primacuneo.it primadituttomantova.it primadituttomilano.it primadituttoverona.it primafirenze.it primafrosinone.it primailcanavese.it primaillevante.it primalamartesana.it primalariviera.it primalatina.it primalavalcamonica.it primalavaltellina.it primalecco.it primalivorno.it primalodi.it primalucca.it primamassacarrara.it primamerate.it primamilanoovest.it primamodena.it primamonza.it primanovara.it primapadova.it primapavia.it primapisa.it primapistoia.it primaprato.it primareggioemilia.it primarieti.it primaroma.it primarovigo.it primasaronno.it primasettimo.it primasiena.it primatorino.it primatreviglio.it primatreviso.it primavarese.it primavenezia.it primavercelli.it primavicenza.it primaviterbo.it storiecuriose.it"

ALIASES="ecodibiella.it gardaweek.it inchiarinews.it inmontichiariweek.it manerbioweek.it giornaledicantu.it giornaledierba.it giornalediolgiate.it cremascoweek.it giornalediivrea.it ilnuovolevante.it gazzettadellamartesana.it gazzettadelladda.it la-riviera.it centrovalle.it giornaledisondrio.it primasondrio.it giornaledilecco.it giornaledimerate.it settegiornialtomilanese.it settegiornibollate.it settegiornimagenta.it settegiornirho.it giornaledidesio.it giornaledimonza.it giornalediseregno.it giornaledivimercate.it giornaledicarate.it lasettimanadisaronno.it giornaleditreviglio.it romanoweek.it notiziaoggivercelli.it"

ls -1 "$WWW" 2>/dev/null | sort > /tmp/_node.txt
printf '%s\n' $SITES   | sort > /tmp/_sites.txt
printf '%s\n' $ALIASES | sort > /tmp/_alias.txt

n_node=$(wc -l < /tmp/_node.txt)
echo "=============================================="
echo " Domini presenti sul nodo: $n_node"
echo "=============================================="

echo
echo "## 57 SITI in contratto — MANCANTI sul nodo:"
comm -23 /tmp/_sites.txt /tmp/_node.txt | sed 's/^/  - /'
miss=$(comm -23 /tmp/_sites.txt /tmp/_node.txt | grep -c .)
pres=$(comm -12 /tmp/_sites.txt /tmp/_node.txt | grep -c .)
echo "  (presenti: $pres / 57 ; mancanti: $miss)"

echo
echo "## ALIAS (rimandi) presenti sul nodo:"
comm -12 /tmp/_alias.txt /tmp/_node.txt | sed 's/^/  - /'
apres=$(comm -12 /tmp/_alias.txt /tmp/_node.txt | grep -c .)
echo "  (alias presenti: $apres / 32)"

echo
echo "## DOMINI DI TROPPO sul nodo (ne' 57 ne' alias — da capire):"
cat /tmp/_sites.txt /tmp/_alias.txt | sort -u > /tmp/_known.txt
comm -23 /tmp/_node.txt /tmp/_known.txt | sed 's/^/  - /'

rm -f /tmp/_node.txt /tmp/_sites.txt /tmp/_alias.txt /tmp/_known.txt
echo
echo "fine."
