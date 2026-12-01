# Semana 11 - El modelo de objetos

## Que hace

`analizar-datos.ps1` convierte cada linea de `acceso.log` (15 lineas Apache) en un objeto `[PSCustomObject]` con propiedades `IP`, `Hora`, `Recurso`, `Estado` y `Bytes`, y genera un reporte con top de IP, conteo por codigo de estado, errores 500, hora pico y trafico total.

## Archivos

- `acceso.log` - registro de entrada de 15 lineas
- `analizar-datos.ps1` - script principal
- `reporte-ps.txt` - reporte generado con `>`
- `README.md` - este archivo

## Como se ejecuta

    cd semana11
    pwsh ./analizar-datos.ps1
    pwsh ./analizar-datos.ps1 > reporte-ps.txt

## Que se aprendio

- Construccion de objetos personalizados con `[PSCustomObject]@{ ... }`.
- Uso de `-match` y `$Matches` para extraer campos con expresiones regulares.
- Conversion de tipos (`[int]`) para poder sumar y comparar numericamente.
- Uso de `Group-Object`, `Where-Object` y `Measure-Object` sobre objetos.

## Que quedo pendiente

Extension opcional: exportar los registros parseados a JSON con `ConvertTo-Json`.
