#!/usr/bin/env bash

if [[ $# -eq 0 ]]; then
	echo "Naudojimas: pateik bent vieną prekę" >&2
	exit 2
fi

for i in "$@"; do
	echo "Preke: $i"
done
