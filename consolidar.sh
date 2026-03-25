#!bin/bash

x=0

while [ $x -eq 0 ];
do
  for archivo in ~/EPNro1/entrada/*.txt;
  do
    [ -e "$archivo" ] || continue

    cat "$archivo" >> ~/EPNro1/salida/$FILENAME.txt
    mv "$archivo" ~/EPNro1/procesado/
  done

  sleep 5

done
