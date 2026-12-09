#!/usr/bin/env bash

failokelias=$1

if [[ -f "$1" ]]; then
	echo "failas yra"
	exit
else
	echo "Failo nera"
	exit 1
fi
