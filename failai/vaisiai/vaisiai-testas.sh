#!/usr/bin/env bash

PASS=0
FAIL=0
S=./vaisiai.sh

OUT=$("$S" Obuolys Burokas 2>/dev/null)
KODAS=$?
#1
if [ "$OUT" == $'Vaisius: Obuolys\nVaisius: Burokas' ] && [ "$KODAS" -eq 0 ]; then
	echo "✅Isvestis sutapo"
        PASS=$((PASS + 1))
else
	echo "❌Isvestis nesutapo"
        echo "Gauta (KODAS $KODAS): $OUT" 
        FAIL=$((FAIL + 1))
fi
#2
OUT=$("$S" Obuolys 2>/dev/null)
KODAS=$?

if [ "$OUT" == $'Vaisius: Obuolys' ] && [ "$KODAS" -eq 0 ]; then
	echo "✅Isvestis sutapo"
	PASS=$((PASS + 1))
else
	echo "❌Isvestis nesutapo"
	echo "Gauta (KODAS $KODAS): $OUT"
	FAIL=$((FAIL + 1))
fi
#PABAIGA
echo "Islaikyta $PASS / $((PASS + FAIL))"

if [ "$FAIL" -gt 0 ]; then
        exit 1
fi





