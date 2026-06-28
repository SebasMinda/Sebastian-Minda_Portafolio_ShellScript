#!/bin/bash

# Nombres: Sebastián Minda
# Breve explicación: Este programa utiliza select y case para indicar el tipo de voto según el rango de edad seleccionado.

# Mostrar pregunta inicial
echo "¿Cuál es su edad?"

# select crea un menú con diferentes rangos de edad
select age in 0-15 16-17 18-64 65+ salir
do
    # case evalúa la opción seleccionada por el usuario
    case $age in
        0-15)
            # Si la edad está entre 0 y 15 años, no vota
            echo "No vota"
            ;;

        16-17)
            # Si la edad está entre 16 y 17 años, el voto es voluntario
            echo "Voto voluntario"
            ;;

        18-64)
            # Si la edad está entre 18 y 64 años, el voto es obligatorio
            echo "Voto obligatorio"
            ;;

        65+)
            # Si la edad es de 65 años o más, el voto es voluntario
            echo "Voto voluntario"
            ;;

        salir)
            # La opción salir termina el programa
            echo "Programa finalizado."
            break
            ;;

        *)
            # El * se ejecuta cuando la opción no coincide con ninguna anterior
            echo "Opción no válida"
            ;;
    # esac indica el final de la estructura case
    esac

# done indica el final del ciclo select
done
