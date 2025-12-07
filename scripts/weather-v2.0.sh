#!/bin/bash

# v2.0 Closebox73 (Corregido por m4r10)
# Script para obtener datos del clima de openopenweathermap.org

# Variables
# ID de ciudad (Nota: 1636544 es Arequipa, Perú. Si vives en otro lado, cámbialo).
city_id=1636544

# Tu API Key (La que probaste y funciona)
api_key=e46d6b1c945f2e9983f0735f8928ea2f

# Unidades: metric (Celsius) o imperial (Fahrenheit)
unit=imperial

# Idioma
lang=en

# --- COMANDO PRINCIPAL ---

# 1. Aseguramos que tenga https:// al principio
url="https://api.openweathermap.org/data/2.5/weather?id=${city_id}&appid=${api_key}&cnt=5&units=${unit}&lang=${lang}"

# 2. IMPORTANTE: Usamos comillas "${url}" para que Bash no corte el comando en los símbolos '&'
curl "${url}" -s -o ~/.cache/weather.json

exit
