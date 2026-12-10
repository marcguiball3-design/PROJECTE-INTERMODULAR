# Sistema de registro de equipos – TRIADA SPORT

**Proyecto Intermodular – Actividad 3**                                                                                                                    Marcos Guillen B / Nabil Aisatin 

## Contexto

La empresa **TRIADA SPORT**, dedicada a la distribución de material deportivo y con 24 empleados, necesita un registro básico de los equipos informáticos que utilizan sus trabajadores antes de cualquier actuación sobre su infraestructura. Como primera tarea, nuestra consultora ha desarrollado un pequeño script en **PowerShell** que solicita la información de cada equipo, la valida y muestra una ficha final con los datos.

## Contenido del repositorio

| Archivo | Descripción |
|---|---|
| `registro-equipos.ps1` | Script de PowerShell que registra la información del equipo. |
| `img/ejecucion.png` | Captura de una ejecución del script en Windows PowerShell ISE. |
| `README.md` | Este documento, con la explicación del funcionamiento. |

## Cómo ejecutarlo

1. Descargar o clonar el repositorio.
2. Abrir PowerShell en la carpeta del proyecto.
3. Si la política de ejecución lo impide, permitirla solo para la sesión actual:
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   ```
4. Ejecutar el script:
   ```powershell
   .\registro-equipos.ps1
   ```

También se puede abrir en **Windows PowerShell ISE** y pulsar **F5**.

## Requisitos cumplidos

| Nº | Requisito | Cómo se cumple |
|---|---|---|
| 1 | Mensaje de bienvenida | Cabecera "SISTEMA DE REGISTRO DE EQUIPOS – TRIADA SPORT" en color cian. |
| 2 | Solicitar los datos | Se usa `Read-Host` para nombre del equipo, empleado, departamento y RAM. |
| 3 | Guardar en variables | Cada dato se guarda en su propia variable (ver tabla de variables). |
| 4 | Nombre de equipo y empleado no vacíos | `[string]::IsNullOrWhiteSpace()` en ambos campos. |
| 5 | RAM numérica y mayor que cero | `[double]::TryParse()` y comprobación `-le 0`. |
| 6 | Mensaje según la RAM | `if / elseif / else` con los tramos < 8, 8–16 y > 16 GB. |
| 7 | Ficha final | Se muestra el bloque "REGISTRO DE EQUIPO - TRIADA SPORT" con todos los datos. |
| 8 | Manejo de excepciones | Todo el proceso está dentro de un bloque `try / catch`. |

## Variables utilizadas

| Variable | Tipo | Para qué sirve |
|---|---|---|
| `$nombreEquipo` | Texto | Nombre del equipo informático (por ejemplo, `TS-ADM-01`). |
| `$empleadoResponsable` | Texto | Nombre del empleado responsable del equipo. |
| `$departamentoInput` | Texto | Departamento tal como lo escribe el usuario. |
| `$departamento` | Texto | Departamento ya validado y normalizado (`Administración`, `Comercial` o `Logística`). |
| `$ramInput` | Texto | Cantidad de RAM tal como la escribe el usuario. |
| `$ramNormalizada` | Texto | La RAM con la coma decimal cambiada por punto (`7,5` → `7.5`). |
| `$ramGB` | Número decimal (`double`) | Valor numérico de la RAM después de convertirlo. |
| `$esNumero` | Booleano | Indica si la conversión de la RAM a número ha funcionado (`$true` / `$false`). |
| `$ramTexto` | Texto | RAM formateada para mostrarla (`16 GB` en lugar de `16.0 GB`). |
| `$estadoMemoria` | Texto | Mensaje que describe el estado de la memoria RAM. |

Todos los textos introducidos se limpian con `.Trim()` para quitar los espacios sobrantes al principio y al final.

## Condiciones implementadas

### 1. Campos obligatorios

```powershell
if ([string]::IsNullOrWhiteSpace($nombreEquipo)) {
    throw "El nombre del equipo no puede estar vacio."
}
```

Se aplica lo mismo a `$empleadoResponsable`. Si el campo está vacío o solo tiene espacios, se lanza un error.

### 2. Departamento válido

Con un `switch` se compara el texto en minúsculas, de modo que se acepta escrito con o sin tilde y en mayúsculas o minúsculas (`logistica`, `Logística`, `LOGISTICA`…). El valor se guarda siempre con el formato correcto. Si no coincide con ninguno de los tres departamentos, el bloque `default` lanza un error.

### 3. RAM numérica y mayor que cero

```powershell
$esNumero = [double]::TryParse($ramNormalizada, ..., [ref]$ramGB)
if (-not $esNumero -or $ramGB -le 0) {
    throw "La cantidad de memoria RAM debe ser un numero valido mayor que cero."
}
```

`TryParse` intenta convertir el texto en número sin provocar un error; devuelve `$false` si no puede (por ejemplo, con `abc`). Además se rechazan el `0` y los valores negativos.

### 4. Estado de la memoria RAM

| RAM | Mensaje mostrado |
|---|---|
| Menos de 8 GB | El equipo tiene poca memoria RAM. |
| Entre 8 y 16 GB (ambos incluidos) | Memoria RAM adecuada. |
| Más de 16 GB | El equipo dispone de una cantidad elevada de memoria RAM. |

```powershell
if ($ramGB -lt 8) { ... }
elseif ($ramGB -le 16) { ... }
else { ... }
```

## Gestión de errores

Todo el script está dentro de un bloque **`try / catch`**:

- En el bloque `try` se piden los datos, se validan y se muestra la ficha.
- Cuando una validación falla, se usa **`throw`** con un mensaje claro que explica el problema.
- El `throw` detiene la ejecución y salta directamente al bloque **`catch`**, así que nunca se muestra una ficha con datos incorrectos.
- En el `catch` se muestra el mensaje del error en **rojo** (`$_.Exception.Message`) y un aviso en **amarillo** para que el usuario vuelva a ejecutar el script.
- El `catch` también recoge cualquier error inesperado durante la ejecución, de modo que el programa termina siempre de forma controlada.

Ejemplo de salida con un dato incorrecto:

```
ERROR EN EL REGISTRO: La cantidad de memoria RAM debe ser un numero valido mayor que cero.
No se ha podido completar el registro del equipo. Vuelve a ejecutar el script.
```

## Ejemplo de ejecución

Ejecución del script en Windows PowerShell ISE registrando un equipo del departamento Comercial con 8 GB de RAM:

![Ejecución del script registro-equipos.ps1](img/ejecucion.png)

Ficha mostrada:

```
REGISTRO DE EQUIPO - TRIADA SPORT
Nombre del equipo: PEPE
Empleado responsable: PEPE LUIS
Departamento: Comercial
Memoria RAM: 8 GB
Estado de memoria: Memoria RAM adecuada.
```

## Pruebas realizadas

| Entrada | Resultado esperado |
|---|---|
| RAM = `4` | "El equipo tiene poca memoria RAM." |
| RAM = `8` | "Memoria RAM adecuada." |
| RAM = `16` | "Memoria RAM adecuada." |
| RAM = `32` | "El equipo dispone de una cantidad elevada de memoria RAM." |
| RAM = `abc`, `0` o `-4` | Error: la RAM debe ser un número válido mayor que cero. |
| Nombre del equipo vacío | Error: el nombre del equipo no puede estar vacío. |
| Departamento = `Marketing` | Error: departamento no válido. |
