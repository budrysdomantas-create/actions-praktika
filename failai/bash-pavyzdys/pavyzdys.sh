#!/usr/bin/env bash

if [[ -f "$1" ]]; then
	echo "Aplankalas yra"
	exit 0
else
	echo "Aplankalo nera"
	exit 1
fi
