#!/usr/bin/env bash

S=./prekes.sh
PASS=0
FAIL=0

# 1. Tikrinama su Knyga Puodelis
OUT=$("$S" Knyga Puodelis 2>/dev/null)
KODAS=$?

if [ "$OUT" == $'Preke: Knyga\nPreke: Puodelis' ] && [ "$KODAS" -eq 0 ]; then
	echo "✅Isvestis sutapo"
	PASS=$((PASS + 1))
else
	echo "❌Isvestis nesutapo"
	echo "Gauta (KODAS $KODAS): $OUT" 
	FAIL=$((FAIL + 1))

fi

# 2. Be argumento tikrinama
OUT=$("$S" 2>/dev/null)
KODAS=$?

if [ -z "$OUT" ] && [ "$KODAS" -eq 2 ]; then
	echo "✅ Be argumento: stdout tuscias, kodas 2"
	PASS=$((PASS + 1))
else
	echo "❌ Be argumento:  Tiketasi tuscio stdout ir kodo 2"
	echo "Gauta (KODAS $KODAS): $OUT"
	FAIL=$((FAIL + 1))
fi



# 3. Instrukcija neturi patekti i stdout
OUT=$("$S" 2>&1>/dev/null)
KODAS=$?

if [ "$OUT" == 'Naudojimas: pateik bent vieną prekę' ] && [ "$KODAS" -eq 2 ]; then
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
