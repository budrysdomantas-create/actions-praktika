#!/usr/bin/env bash

PASS=0
FAIL=0

S=./projekto-patikra.sh

#1 abu failai yra
OUT=$( "$S" projektas README.md config.txt 2>/dev/null )
KODAS=$?

if [ "$OUT" == "Projektas Paruostas" ] && [ "$KODAS" -eq 0 ]; then
	echo "Abu failai yra, Pirma patikra sekminga"
	PASS=$((PASS + 1))
else
	echo "Pirma patikra nesekminga, failai nerasti"
	FAIL=$((FAIL + 1))
fi

#2 kai nurodytas neteisingas aplankalas

OUT=$( "$S" projekt README.md config.txt 2>/dev/null )
KODAS=$?

if [ "$OUT" == "Truksta projekto aplanko arba failu" ] && [ "$KODAS" -eq 1 ]; then
	echo "Truksta aplankalo, antroji patikra sekminga"
	PASS=$((PASS + 1))
else
	echo "Antroji patikra nesekminga"
	FAIL=$((FAIL + 1))
fi

#3 kai neuztenka argumentu

OUT=$( "$S"  2>/dev/null )
KODAS=$?

if [ "$OUT" == " Naudojimas: ./projekto-patikra.sh <aplankas> <failas1> <failas2>" ] && [ "$KODAS" -eq 1 ]; then
	echo "Trecioji patikra sekminga"
	PASS=$((PASS + 1))
else
	echo "Trecioji patikra nesekminga"
	FAIL=$((FAIL + 1))
fi

#4 Jeigu bent viena nesekminga
if [[ $FAIL -gt 0 ]]; then
	echo "Nepavykusi patikra"
	exit 1
else
	echo "Viskas veikia kaip turetu"
	exit
fi
