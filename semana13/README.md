# Semana 13 - Archivos, providers y datos

## Que hace

`organizar-archivos.ps1` genera 50 archivos de prueba en `mezcla/`, los clasifica por extension en cinco categorias dentro de `organized/` y exporta un resumen por categoria en `resumen.csv`. Soporta `-WhatIf` para ensayar sin mover archivos.

## Archivos

- `organizar-archivos.ps1` - script principal
- `resumen.csv` - resumen exportado por categoria
- `README.md` - este archivo
- `mezcla/` - 50 archivos generados localmente (no se versiona)
- `organized/` - clasificacion resultante (no se versiona)

## Como se ejecuta

    cd semana13
    pwsh ./organizar-archivos.ps1 -WhatIf
    pwsh ./organizar-archivos.ps1

## Que se aprendio

- `[CmdletBinding(SupportsShouldProcess)]` y `$PSCmdlet.ShouldProcess` para soportar `-WhatIf`.
- Clasificacion con `Group-Object Extension` y `switch` con rama `default`.
- Exportacion de objetos a CSV con `Export-Csv -NoTypeInformation`.
- `Set-StrictMode`, el equivalente de `set -u` en Bash.

## Nota

El contenido de los `.jpg` es ficticio: son archivos de texto con esa extension, suficientes para clasificar, pero no son imagenes reales.

## Que quedo pendiente

Extension opcional: aceptar un parametro con la lista de extensiones a clasificar, en lugar de tenerla fija en el `switch`.
