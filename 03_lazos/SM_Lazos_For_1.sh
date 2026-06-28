#!/bin/bash

# Nombres: Sebastián Minda
# Breve explicación: Este programa utiliza un lazo for para mostrar los números del 1 al 10.

# Recorrer los números del 1 al 10 usando el comando seq
for var in `seq 1 10`

# do indica el inicio de las instrucciones que se repetirán en cada vuelta del ciclo
do
    # Mostrar el valor actual de la variable
    echo $var

# done indica el final del ciclo for
done
