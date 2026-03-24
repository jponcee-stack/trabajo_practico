#!/bin/bash
cd "$HOME/EPNro1" || exit 

while true ; do
	for archivo in "$HOME/EPNro1/entrada/*";
	do
		if [ -f "$archivo" ]; then
			 cat "$archivo" >> "salida/${FILENAME}.txt"
			 mv  "$archivo"  "$HOME/EPNro1/procesado/"
		fi
	done
sleep 5
done
















