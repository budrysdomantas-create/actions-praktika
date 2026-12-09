#!/usr/bin/env bash


S=./failai/failo-patikra.sh

#1
OUT=$( "$S" README.md 2>/dev/null)
KODAS=$?

if [ "$OUT" == "failas yra" ] && [ "$KODAS" -eq 0 ]; then
	echo "README.MD $OUT"
else
	echo "Nepavyko pirmasis testas"
	exit 1
fi

#2
OUT=$("$S" nerastas.txt 2>/dev/null)
KODAS=$?

if [ "$OUT" == "Failo nera" ] && [ "$KODAS" -eq 1 ]; then
	echo "nerastas.txt $OUT"
else
	echo "Nepavyko antrasis testas"
	exit 1
fi

echo "Testas sekmingas, viskas veikia kaip ir turetu"
