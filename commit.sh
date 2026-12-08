#!/usr/bin/env bash

git status

read -p "Ar norite testi su siuo atnaujinimu (taip/ne)?" atsakymas

if [[ $atsakymas ==  "taip" ]]; then
	if [[ $# -eq 0 ]]; then
		read -p "Iveskite norima commit zinute: " zinute
	else
		zinute=$1
	fi
	git add .
	git commit -m "$zinute"
	git push
elif [[ $atsakymas == "ne" ]]; then
	echo "Atsisakyta atnaujinti" 
	exit

else
	echo "Tokio pasirinkimo nera" >&2
	exit 2
fi


