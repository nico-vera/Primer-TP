#!/bin/bash

x=1

if [ -z "$FILENAME" ]; then
  echo "Variable de ambiente no declarada"
  x=0
else
  archivo=~/EPNro1/salida/$FILENAME.txt
fi

if [ "$1" == "-d" ]; then
  pkill -f consolidar.sh
  rm -rf ~/EPNro1
  echo "Entorno y procesos finalizados."
  x=0
fi

while [ $x -ne 0 ]
do
  echo ""
  echo "------------MENU-------------"
  echo ""
  echo "Opción 1) Crear entorno"
  echo "Opción 2) Correr proceso"
  echo "Opción 3) Ordenar alumnos por padrón"
  echo "Opción 4) Mostrar 10 notas mas altas"
  echo "Opción 5) Mostrar datos de un padrón"
  echo "Opción 6) Salir"
  echo ""
  echo -n "Ingrese opción: "

  read opcion

  echo ""

  case $opcion in
    1)
      mkdir -p ~/EPNro1/entrada ~/EPNro1/procesado ~/EPNro1/salida
      cp ~/Intro/consolidar.sh ~/EPNro1
      echo "Entorno creado"
      ;;

    2)
      if [ -d ~/EPNro1 ]; then
        bash ~/EPNro1/consolidar.sh &
        echo "Proceso iniciado en background"
      else
        echo "Primero se debe crear el entorno"
      fi
      ;;

    3)
      if [ -f "$archivo" ]; then
        sort -n "$archivo"
      else
        echo "El archivo no existe"
      fi
      ;;

    4)
      if [ -f "$archivo" ]; then
        sort -k5 -nr "$archivo" | head -10
      else
        echo "El archivo no existe"
      fi
      ;;

    5)
      if [ -f "$archivo" ]; then
        echo -n "Ingrese el padrón: "
        read padron
        echo ""
        grep "^$padron " "$archivo"
      else
        echo "El archivo no existe"
      fi
      ;;

    6)
      echo "Salida exitosa"
      x=0
      ;;

    *)
      echo "Opción invalida"
      ;;

  esac

done
