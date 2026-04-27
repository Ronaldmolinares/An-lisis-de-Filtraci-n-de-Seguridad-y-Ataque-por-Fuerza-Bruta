#!/bin/bash

space1="a b c d e f g h i j k l m n o p q r s t u v w x y z"
space2="a b c d e f g h i j k l m n o p q r s t u v w x y z A B C D E F G H I J K L M N O P Q R S T U V W X Y Z"
space3="a b c d e f g h i j k l m n o p q r s t u v w x y z A B C D E F G H I J K L M N O P Q R S T U V W X Y Z : . ; , _ + < > ? = ( ) / % #"
space4="a b c d e f g h i j k l m n o p q r s t u v w x y z A B C D E F G H I J K L M N O P Q R S T U V W X Y Z : . ; , _ + < > ? = ( ) / % # 0 1 2 3 4 5 6 7 8 9"

if [ $# -le 1 ]
then
    echo "Usage: " $0 SALT PASSWORD_CODED
    exit
fi

intentos=0
inicio=$(date +%s)

for i in $space2
do
for j in $space2
do
for k in $space2
do
for l in $space2
do
    ((intentos++))
    # variable=$(mkpasswd -m des -S "$1" "$i$j$k")
    variable=$(openssl passwd -crypt -salt "$1" "$i$j$k$l")
    echo "$i$j$k$l -> $variable"
    if [ "$variable" = "$2" ]
    then
        fin=$(date +%s)
        tiempo=$((fin - inicio))
        echo "Password found: " $i$j$k$l
        echo "Total attempts: $intentos"
        echo "Time taken: $tiempo seconds, $(($tiempo / 60)) minutes"
        exit
    fi
done
done
done
done

fin=$(date +%s)
tiempo=$((fin - inicio))

echo "No se encontró la contraseña"
echo "Intentos totales: $intentos"
echo "Tiempo total: ${tiempo} segundos, ~ $(($tiempo / 60)) minutos"