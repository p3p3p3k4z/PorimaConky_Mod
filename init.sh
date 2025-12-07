#!/bin/bash

# ==============================================================================
# Script para iniciar Conky SOLO si hay 2 o más monitores conectados
# Creado para m4r10
# ==============================================================================

# 1. Esperar un momento para asegurar que el entorno de escritorio y las pantallas cargaron.
# Puedes aumentar este número si tu PC tarda en iniciar.
sleep 10

# 2. Definir la ruta de tu configuración de Conky
# IMPORTANTE: Verifica que este sea el nombre correcto de tu archivo .conf
# Si tu configuración está en el archivo por defecto (.conkyrc), borra la parte "-c ..." abajo.
THEME_CONFIG="$HOME/.config/conky/Porrima/Porrima.conf"

# 3. Detectar monitores
# 'xrandr' lista las salidas, 'grep' busca las conectadas y 'wc' las cuenta.
NUM_MONITORS=$(xrandr --query | grep " connected" | wc -l)

# 4. Lógica de decisión
if [ "$NUM_MONITORS" -ge 2 ]; then
    # Si hay 2 o más pantallas:
    
    # Matamos cualquier conky previo para evitar duplicados
    killall conky 2>/dev/null
    
    # Iniciamos Conky apuntando a tu configuración
    # El símbolo '&' al final es vital para que se ejecute en segundo plano
    conky -c "$THEME_CONFIG" &
    
    echo "Segunda pantalla detectada. Conky iniciado."
else
    # Si hay solo 1 pantalla (o ninguna detectada):
    echo "Solo se detectó $NUM_MONITORS pantalla(s). Conky no se iniciará."
    # Opcional: Asegurarse de que Conky esté cerrado si desconectaste la pantalla
    killall conky 2>/dev/null
fi

exit 0
