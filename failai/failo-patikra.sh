#!/usr/bin/env bash

failokelias=$1

if [[ -f "$1" ]]; then
	echo "failas yra"
	exit 1
else
	echo "Failo nera"
	exit 
fi
