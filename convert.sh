#!/bin/bash

# Activar el entorno virtual de Python
source .venv/bin/activate


# Directorios
ASSET_DIR="asset"
OUTPUT_DIR="output"
GLYPHHANGER="./node_modules/.bin/glyphhanger"

# Asegurarse de que el directorio de salida exista
mkdir -p "$OUTPUT_DIR"

# Verificar si hay fuentes en el directorio de assets
if ! ls "$ASSET_DIR"/*.otf &> /dev/null && ! ls "$ASSET_DIR"/*.ttf &> /dev/null; then
    echo "No se encontraron archivos .otf o .ttf en el directorio '$ASSET_DIR'."
    echo "Por favor, copia tus fuentes en esa carpeta y vuelve a ejecutar el script."
    exit 1
fi

# Opciones para glyphhanger
SUBSET_OPT_VALUE="U+0-FF" # Default to basic Latin if no argument is provided
if [ "$1" ]; then
  SUBSET_OPT_VALUE="$1"
fi

# Iterar sobre todos los archivos .otf y .ttf en el directorio de assets
for font in "$ASSET_DIR"/*.otf "$ASSET_DIR"/*.ttf
do
  if [ -f "$font" ]; then
    echo "Procesando: $font"
    # Ejecutar glyphhanger para convertir a woff2 y guardar en el output
    "$GLYPHHANGER" --formats=woff2 --output="$OUTPUT_DIR" --whitelist="$SUBSET_OPT_VALUE" --subset="$font"
  fi
done

echo "¡Proceso completado! Las fuentes convertidas están en la carpeta '$OUTPUT_DIR'."
