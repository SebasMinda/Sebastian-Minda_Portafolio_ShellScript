#!/bin/bash

# Nombres: Sebastián Minda
# Breve explicación: Este programa utiliza un lazo while para buscar usuarios en el archivo /etc/passwd.
# El usuario ingresa una letra y el programa muestra las líneas que empiezan con esa letra.
# El ciclo termina cuando se escribe la palabra exit.

# Variable inicial para que el ciclo while pueda comenzar
c="n"

# El while se repite mientras la variable c sea diferente de exit
while [ "$c" != "exit" ]; do

    # read -p permite pedir un dato al usuario y guardarlo en la variable c
    read -p "usuario? " c

    # egrep busca coincidencias dentro de un archivo
    # "-n" muestra el número de línea donde aparece la coincidencia
    # "^" indica que la búsqueda debe iniciar desde el comienzo de la línea
    # En este caso busca usuarios que empiezan con la letra ingresada en el archivo /etc/passwd.
    egrep -n "^$c" /etc/passwd

    # "egrep -c" cuenta cuántas líneas coinciden con la búsqueda y lo guarda en una variable
    cant=`egrep -c "^$c" /etc/passwd`

    # Muestra la cantidad de usuarios encontrados
    echo "hay $cant usuarios que empiezan con $c"

# done indica el final del ciclo while
done
