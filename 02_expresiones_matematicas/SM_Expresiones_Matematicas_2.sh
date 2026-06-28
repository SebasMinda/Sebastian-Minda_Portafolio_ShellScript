#!/bin/bash

# Nombres: Sebastián Minda
# Breve explicación: Este programa calcula la hipotenusa usando el teorema de Pitágoras.

# Solicitar los catetos al usuario
read -p "Ingrese el valor del primer cateto: " cateto1
read -p "Ingrese el valor del segundo cateto: " cateto2

# Calcular los cuadrados de los catetos
cuadrado1=$(($cateto1 * $cateto1))
cuadrado2=$(($cateto2 * $cateto2))

# Sumar los cuadrados
suma=$(($cuadrado1 + $cuadrado2))

# Calcular la raíz cuadrada usando bc
# scale=2 significa que el resultado se mostrará con 2 decimales
# sqrt($suma) calcula la raíz cuadrada de la suma
hipotenusa=$(echo "scale=2; sqrt($suma)" | bc -l)

# Mostrar el resultado
echo "----- TEOREMA DE PITAGORAS -----"
echo "Primer cateto: $cateto1"
echo "Segundo cateto: $cateto2"
echo "Suma de cuadrados: $suma"
echo "La hipotenusa es: $hipotenusa"
