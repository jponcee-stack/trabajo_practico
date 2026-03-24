#!/bin/bash

export FILENAME="alumnos_info"
if [ $1 == "-d" ]; then
 pkill -f "consolidar.sh"
 rm -rf "$HOME/EPNro1"
 echo "se borraron con exito los procesos en background y el entorno de la carpeta EPNro1"
 exit
fi

while true; do
echo "=== MENU ==="
echo "1 Crear entorno"
echo "2 Correr proceso"
echo "3 Mostrar por pantalla listado de alumnos ordenados por numero de padron"
echo "4 Mostrar las 10 notas mas altas del listado"
echo "5 Buscar alumno por numero de padron"
echo "6 salir"
echo ""
read -p "Ingrese una opcion con el numero correspondiente: " opcion

echo ""

case $opcion in
     1)
          # Uso fundamental -p para que se cree tambien EPNro1
         mkdir -p "$HOME/EPNro1/entrada" "$HOME/EPNro1/salida" "$HOME/EPNro1/procesado"
    	 if   [ ! -f "$HOME/EPNro1/salida/${FILENAME}.txt" ]; then
 		touch "$HOME/EPNro1/salida/${FILENAME}.txt"
                cp "$HOME/consolidar.sh" "$HOME/EPNro1/"
         fi
	 echo "Se creo con exito el entorno"
    ;;
     2)
	 if [ -d "$HOME/EPNro1" ]; then
 		chmod +x "$HOME/EPNro1/consolidar.sh"
       		 BACK=$(pgrep -f "consolidar.sh")
       		 if [ -n "$BACK" ]; then
          		 echo "Ya se esta ejecutando el script"
       		 else
            		 "$HOME/EPNro1/consolidar.sh" &
          		 echo "Ya se activo con exito y se esta ejecutando"
       		 fi
        else
                 echo "ERROR. No se crearon todavia los directorios, porfavor elegir primero la opcion 1"
        fi
    ;;
     3)
	if [ -f "$HOME/EPNro1/salida/${FILENAME}.txt" ]; then
           	 sort -n  "$HOME/EPNro1/salida/${FILENAME}.txt"
        else
           	 echo "El archivo ${FILENAME}.txt no esta en la carpeta todavia"
        fi
    ;;
     4)
        if [ -f "$HOME/EPNro1/salida/${FILENAME}.txt" ]; then
           	 sort -k 5 -n -r "$HOME/EPNro1/salida/${FILENAME}.txt" | head
        else
           	 echo "El archivo ${FILENAME}.txt no esta en la carpeta todavia"
        fi
    ;;
     5)
        read -p "Ingrese el numero de padron: " padron
      	resultado=$( grep "^$padron" "$HOME/EPNro1/salida/${FILENAME}.txt")
        if [ -z "$resultado" ]; then
         	 echo "No se encontraron datos del numero $padron."
        else
        	 echo "Datos encontrados"
        	 echo "$resultado"
        fi
    ;;
     6)
      echo "Se salio con exito del menu"
      exit 0
    ;;
     *)
      echo "Ingresaste una opcion no valida, porfavor ingrese de nuevo otra opcion"
esac
done
exit
