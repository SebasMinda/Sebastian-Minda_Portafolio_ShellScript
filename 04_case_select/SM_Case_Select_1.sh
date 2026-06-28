#!/bin/bash

# Nombres: Sebastián Minda
# Breve explicación: Este programa utiliza select para crear un menú interactivo donde el usuario escoge un sistema operativo de su preferencia.

# Mostrar pregunta inicial
echo "¿Cuál sistema operativo te gusta?"

# select crea un menú automático con las opciones indicadas
select os in Linux BSD Windows ninguno
do
    # do indica el inicio del bloque de instrucciones que se ejecutará
    # cuando el usuario seleccione una opción del menú.

    echo "Hola UDLA"
    echo "Te gusta $os"

    # break permite salir del menú después de seleccionar una opción
    break

# done indica el final del ciclo select
done
