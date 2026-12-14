#!/usr/bin/env bash

KODAS=0
PAVYKO=0
KLAIDA=0


# Tikrina kai statusas teisingas
./http-status.sh 200 >/dev/null || KODAS=$?

if [[ $KODAS -eq 0 ]]; then
	echo "200 patikra pavyko"
	PAVYKO=$((PAVYKO + 1))
else
	echo "200 patikra nepavyko"
	KLAIDA=$((KLAIDA + 1))
	exit 1
fi

# Tikrina kai statusas teisingas
./http-status.sh 500 >/dev/null || KODAS=$?
if [[ $KODAS -ne 1 ]]; then
	echo "500 patikra pavyko"
	PAVYKO=$((PAVYKO + 1))
else
	echo "500 patikra nepavyko: kodas $KODAS"
	KLAIDA =$((KLAIDA + 1))
	exit 1
fi

echo "Pavyko: $PAVYKO is $((PAVYKO + KLAIDA))"

# Klaidos grazinimas
if [[ $KLAIDA -eq 0 ]]; then
	exit 0
else
	exit 1
fi
