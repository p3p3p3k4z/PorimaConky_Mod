#!/bin/bash

# Script mejorado para Conky - Detecta Artista usando Playerctl
# Prioridad de reproductores: Spotify, Rhythmbox, VLC, y luego navegadores (Chromium, Firefox)

# Obtener estado (Playing o Paused) de cualquier reproductor activo
STATUS=$(playerctl status 2>/dev/null)

if [[ $STATUS == "Playing" ]] || [[ $STATUS == "Paused" ]]; then
    # Intentar obtener el Artista
    ARTIST=$(playerctl metadata xesam:artist 2>/dev/null)
    
    # A veces el artista viene vacío (ej. algunas radios web), manejamos ese caso:
    if [[ -z "$ARTIST" ]]; then
        # Si no hay artista, intentamos mostrar el "Nombre del Reproductor" (ej. Firefox)
        PLAYER=$(playerctl metadata --format '{{ playerName }}' 2>/dev/null)
        echo "$PLAYER" | cut -c 1-20
    else
        # Si hay artista, lo mostramos (cortado a 20 letras para no romper el diseño)
        echo "$ARTIST" | cut -c 1-20
    fi
else
    # Si nada se está reproduciendo
    echo "No Music"
fi

exit
