#!/usr/bin/env bash

aplankalokelias=$1
failas1=$2
failas2=$3



#Ne trys argumentai

if [[ $# -ne 3 ]]; then
	echo " Naudojimas: ./projekto-patikra.sh <aplankas> <failas1> <failas2>"
	exit 1
elif [[ -f $1/$2 ]] && [[ -f $1/$3 ]]; then
	echo "Projektas Paruostas"
	exit
else
	echo "Truksta projekto aplanko arba failu"
	exit 1
fi
