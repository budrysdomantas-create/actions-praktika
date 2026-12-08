#!/usr/bin/env bash

# Patikrinti ar yra pakeitimu
if [[ -z "$(git status --porcelain)" ]]; then
  echo "Nėra pakeitimų."
  exit 0
fi

# Parodyti pakeitimus
git status
read -r -p "Ar norite testi su siuo atnaujinimu (taip/ne)?" atsakymas
# Patikrinti

if [[ $atsakymas ==  "taip" ]]; then
	if [[ -z $1 ]]; then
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


