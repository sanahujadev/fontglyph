# Fontglyph Optimizer

Este proyecto utiliza `glyphhanger` para optimizar fuentes (archivos `.otf` y `.ttf`) creando subconjuntos en formato `woff2`.

## Configuración

Sigue estos pasos para configurar el entorno de desarrollo.

### 1. Instalar dependencias de Node.js

Este proyecto utiliza `npm` para gestionar las dependencias de Node.js.

```bash
npm install
```

### 2. Configurar el entorno de Python

`glyphhanger` requiere `fonttools`, una biblioteca de Python. Usaremos un entorno virtual para gestionar las dependencias de Python.

1.  **Crear un entorno virtual:**

    ```bash
    python3 -m venv .venv
    ```

2.  **Activar el entorno virtual:**

    Debes activar el entorno virtual en tu sesión de terminal para poder usar las dependencias de Python.

    ```bash
    source .venv/bin/activate
    ```

    *Nota: Si estás en Windows, el comando es `.\venv\Scripts\activate`.*

3.  **Instalar las dependencias de Python:**

    ```bash
    pip install -r requirements.txt
    ```

## Uso

Para optimizar las fuentes, colócalas en el directorio `asset/` y ejecuta el siguiente comando:

```bash
npm run convert
```

Las fuentes optimizadas se guardarán en el directorio `output/`.

Por defecto, se utiliza el subconjunto de caracteres `U+0-FF` (Basic Latin). Puedes especificar un rango de Unicode diferente pasándolo como argumento:

```bash
npm run convert -- "U+0000-00FF,U+0131"
```
