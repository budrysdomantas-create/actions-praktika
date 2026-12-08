#!/usr/bin/env bash


S=./scripts/sveikas.sh
PASS=0
FAIL=0


echo "Testas: $S"

# 1. Su vienu vardu tikrinama
OUT=$("$S" Ona 2>/dev/null)
KODAS=$?

if [ "$OUT" == $'Sveiki, Ona\nPasveikinta: 1' ] && [ "$KODAS" -eq 0 ]; then
	echo "Isvestis sutapo"
	PASS=$((PASS + 1))
else
	echo "Isvestis nesutapo"
	echo "Gauta (KODAS $KODAS): $OUT" 
	FAIL=$((FAIL + 1))
fi

# 2. Be argumento tikrinama
OUT=$("$S" 2>/dev/null)
KODAS=$?

if [ -z "$OUT" ] && [ "$KODAS" -eq 2 ]; then
        echo "Be argumento: stdout tuscias, kodas 2"
        PASS=$((PASS + 1))
else
        echo "Be argumento: Tiketasi tuscio stdout ir kodo 2"
        echo "Gauta (KODAS $KODAS): $OUT" 
        FAIL=$((FAIL + 1))
fi



# 3. Instrukcija neturi patekti i stdout
if ! printf '%s/n' "$OUT" | grep -q "Naudojimas"; then
	echo "Instrukcija veikia"
	PASS=$((PASS + 1))
else
	echo "Instrukcija veikia"
	echo "Gauta: $OUT"
	FAIL=$((FAIL + 1))
fi



#PABAIGA
echo "Islaikyta $PASS / $((PASS + FAIL))"

if [ "$FAIL" -gt 0 ]; then
        exit 1

fi
