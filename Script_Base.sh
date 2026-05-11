#!/bin/bash
# =============================================================================
# Herramienta de ataque por fuerza bruta sobre hashes DES
# Autores: Cely, Molinares, Peña, Sogamoso, Sosa
# Descripción: Script modificado que soporta longitudes variables (3, 4, 5),
#              múltiples alfabetos y medición de tiempos e intentos.
# Uso: ./script.sh <SALT> <PASSWORD_CODED> <LONGITUD> <ALFABETO>
#      LONGITUD: 3, 4 o 5
#      ALFABETO: 1, 2, 3 o 4
# =============================================================================

space1="a b c d e f g h i j k l m n o p q r s t u v w x y z"

space2="a b c d e f g h i j k l m n o p q r s t u v w x y z A B C D E F G H I J K L M N O P Q R S T U V W X Y Z"

space3="a b c d e f g h i j k l m n o p q r s t u v w x y z A B C D E F G H I J K L M N O P Q R S T U V W X Y Z : . ; , _ + < > ? = ( ) / % #"

space4="a b c d e f g h i j k l m n o p q r s t u v w x y z A B C D E F G H I J K L M N O P Q R S T U V W X Y Z : . ; , _ + < > ? = ( ) / % # 0 1 2 3 4 5 6 7 8 9"

# -----------------------------------------------------------------------------
# VALIDACIÓN DE ARGUMENTOS
# Se requieren 4 argumentos: SALT, HASH, LONGITUD, ALFABETO
# -----------------------------------------------------------------------------
if [ $# -ne 4 ]
then
    echo "Uso: $0 SALT PASSWORD_CODED LONGITUD ALFABETO"
    echo "  LONGITUD : 3, 4 o 5"
    echo "  ALFABETO : 1 (26 chars) | 2 (52 chars) | 3 (74 chars) | 4 (84 chars)"
    echo "Ejemplo: $0 ok 'ok/gej3.yEFeI' 3 1"
    exit 1
fi

# Asignación de argumentos a variables con nombres descriptivos
SALT="$1"           # Sal del hash DES objetivo
TARGET_HASH="$2"    # Hash DES objetivo a descifrar
LENGTH="$3"         # Longitud de la contraseña a buscar
ALPHABET_ID="$4"    # Identificador del alfabeto a usar

# -----------------------------------------------------------------------------
# VALIDACIÓN DE LONGITUD (solo 3, 4 o 5 están soportados)
# -----------------------------------------------------------------------------
if [ "$LENGTH" != "3" ] && [ "$LENGTH" != "4" ] && [ "$LENGTH" != "5" ]
then
    echo "Error: LONGITUD debe ser 3, 4 o 5."
    exit 1
fi

# -----------------------------------------------------------------------------
# SELECCIÓN DEL ALFABETO según el identificador proporcionado
# -----------------------------------------------------------------------------
case "$ALPHABET_ID" in
    1) CHARSET=$space1 ;;
    2) CHARSET=$space2 ;;
    3) CHARSET=$space3 ;;
    4) CHARSET=$space4 ;;
    *)
        echo "Error: ALFABETO debe ser 1, 2, 3 o 4."
        exit 1
        ;;
esac

# -----------------------------------------------------------------------------
# INICIO DE MEDICIÓN DE TIEMPO E INTENTOS
# date +%s%N captura tiempo
# -----------------------------------------------------------------------------
START_TIME=$(date +%s%N)   # Tiempo de inicio
ATTEMPTS=0                 # Contador de intentos inicializado en 0

echo "=============================================="
echo " Iniciando ataque de fuerza bruta DES"
echo "=============================================="
echo " SALT         : $SALT"
echo " HASH objetivo: $TARGET_HASH"
echo " Longitud     : $LENGTH caracteres"
echo " Alfabeto     : $ALPHABET_ID"
echo " Fecha/Hora   : $(date '+%Y-%m-%d %H:%M:%S')"
echo "=============================================="

# -----------------------------------------------------------------------------
# FUNCIÓN DE BÚSQUEDA PARA LONGITUD 3
# -----------------------------------------------------------------------------
search_length_3() {
    for i in $CHARSET
    do
        for j in $CHARSET
        do
            for k in $CHARSET
            do
                ATTEMPTS=$((ATTEMPTS + 1))
                # Cifrar el intento con DES usando el SALT dado
                RESULT=$(mkpasswd -m des -S "$SALT" "$i$j$k" 2>/dev/null)
                # Comparar hash generado con hash objetivo
                if [ "$RESULT" = "$TARGET_HASH" ]
                then
                    END_TIME=$(date +%s%N)
                    ELAPSED=$(( (END_TIME - START_TIME) / 1000000 ))
                    echo " Password found : $i$j$k"
                    echo " Total attempts   : $ATTEMPTS"
                    echo " Time taken   : ${ELAPSED} ms"
                    echo " Fecha/Hora            : $(date '+%Y-%m-%d %H:%M:%S')"
                    exit 0
                fi
            done
        done
    done
}

# -----------------------------------------------------------------------------
# FUNCIÓN DE BÚSQUEDA PARA LONGITUD 4
# -----------------------------------------------------------------------------
search_length_4() {
    for i in $CHARSET
    do
        for j in $CHARSET
        do
            for k in $CHARSET
            do
                for l in $CHARSET
                do
                    ATTEMPTS=$((ATTEMPTS + 1))
                    RESULT=$(mkpasswd -m des -S "$SALT" "$i$j$k$l" 2>/dev/null)
                    if [ "$RESULT" = "$TARGET_HASH" ]
                    then
                        END_TIME=$(date +%s%N)
                        ELAPSED=$(( (END_TIME - START_TIME) / 1000000 ))
                        echo " Password found : $i$j$k$l"
                        echo " Total attempts   : $ATTEMPTS"
                        echo " Time taken   : ${ELAPSED} ms"
                        echo " Fecha/Hora            : $(date '+%Y-%m-%d %H:%M:%S')"
                        exit 0
                    fi
                done
            done
        done
    done
}

# -----------------------------------------------------------------------------
# FUNCIÓN DE BÚSQUEDA PARA LONGITUD 5
# -----------------------------------------------------------------------------
search_length_5() {
    for i in $CHARSET
    do
        for j in $CHARSET
        do
            for k in $CHARSET
            do
                for l in $CHARSET
                do
                    for m in $CHARSET
                    do
                        ATTEMPTS=$((ATTEMPTS + 1))
                        RESULT=$(mkpasswd -m des -S "$SALT" "$i$j$k$l$m" 2>/dev/null)
                        if [ "$RESULT" = "$TARGET_HASH" ]
                        then
                            END_TIME=$(date +%s%N)
                            ELAPSED=$(( (END_TIME - START_TIME) / 1000000 ))
                            echo " Password found : $i$j$k$l$m"
                            echo " Total attempts   : $ATTEMPTS"
                            echo " Time taken   : ${ELAPSED} ms"
                            echo " Fecha/Hora            : $(date '+%Y-%m-%d %H:%M:%S')"
                            exit 0
                        fi
                    done
                done
            done
        done
    done
}

# -----------------------------------------------------------------------------
# Llamamos a la función correspondiente según la longitud solicitada
# -----------------------------------------------------------------------------
case "$LENGTH" in
    3) search_length_3 ;;
    4) search_length_4 ;;
    5) search_length_5 ;;
esac

# -----------------------------------------------------------------------------
# Si ninguna combinación produjo el hash objetivo
# -----------------------------------------------------------------------------
END_TIME=$(date +%s%N)
ELAPSED=$(( (END_TIME - START_TIME) / 1000000 ))
echo "----------------------------------------------"
echo " Password NOT found in the given space."
echo " Total attempts   : $ATTEMPTS"
echo " Time taken   : ${ELAPSED} ms"
echo " Fecha/Hora            : $(date '+%Y-%m-%d %H:%M:%S')"
echo "----------------------------------------------"
exit 1