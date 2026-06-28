#!/bin/bash

# Nombres: Sebastián Minda
# Breve explicación: Este programa permite adivinar un número aleatorio del 1 al 10.
# El usuario tiene tres oportunidades y puede decidir si desea volver a jugar.

# Variable para controlar si el usuario desea continuar jugando
continuar="S"

# El while permite repetir el juego mientras el usuario escriba S o s
while [ "$continuar" = "S" ] || [ "$continuar" = "s" ]
do
    # shuf genera un número aleatorio
    # -i 1-10 indica que el número estará entre 1 y 10
    # -n 1 indica que solo se generará un número
    numero=$(shuf -i 1-10 -n 1)

    # Variable para contar los intentos
    intentos=1

    # Variable para saber si el usuario adivinó o no
    adivino="N"

    echo "----- JUEGO: ADIVINA EL NÚMERO -----"
    echo "Estoy pensando en un número del 1 al 10."
    echo "Tienes 3 oportunidades para adivinarlo."

    # Este while permite dar solo 3 oportunidades
    while [ $intentos -le 3 ]
    do
        # Solicitar un número al usuario
        read -p "Intento $intentos - Ingrese un número: " respuesta

        # Comparar la respuesta con el número aleatorio
        if [ $respuesta -eq $numero ]; then
            echo "¡Correcto! Adivinaste el número."
            adivino="S"

            # break permite salir del ciclo porque ya adivinó
            break
        else
            echo "Incorrecto."
        fi

        # Aumentar el número de intentos
        intentos=$((intentos + 1))
    done

    # Si no adivinó, se muestra el número correcto
    if [ "$adivino" = "N" ]; then
        echo "No adivinaste. El número correcto era: $numero"
    fi

    # Preguntar si desea continuar jugando
    read -p "¿Desea continuar? S/N: " continuar

done

# Mensaje final
echo "Gracias por jugar."
