# ==============================================================================
# Sistema de registro de equipos - TRIADA SPORT
# ==============================================================================

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  SISTEMA DE REGISTRO DE EQUIPOS" -ForegroundColor Cyan
Write-Host "           TRIADA SPORT" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

try {
    # 1. Solicitud de datos e inicialización de variables
    $nombreEquipo = (Read-Host "Introduce el nombre del equipo informatico").Trim()
    $empleadoResponsable = (Read-Host "Introduce el nombre del empleado responsable").Trim()

    Write-Host "Departamentos disponibles: Administracion, Comercial, Logistica"
    $departamentoInput = (Read-Host "Introduce el departamento al que pertenece").Trim()
    $ramInput = (Read-Host "Introduce la cantidad de memoria RAM instalada (en GB)").Trim()

    # 2. Comprobación de campos obligatorios no vacíos
    if ([string]::IsNullOrWhiteSpace($nombreEquipo)) {
        throw "El nombre del equipo no puede estar vacio."
    }

    if ([string]::IsNullOrWhiteSpace($empleadoResponsable)) {
        throw "El nombre del empleado responsable no puede estar vacio."
    }

    # Normalización y validación del departamento
    switch ($departamentoInput.ToLower()) {
        "administracion" { $departamento = "Administración" }
        "administración" { $departamento = "Administración" }
        "comercial"      { $departamento = "Comercial" }
        "logistica"      { $departamento = "Logística" }
        "logística"      { $departamento = "Logística" }
        default          { throw "Departamento no valido. Debe ser Administracion, Comercial o Logistica." }
    }

    # 3. Comprobación de que la memoria RAM es un número válido y mayor que cero
    $ramGB = 0.0
    $ramNormalizada = $ramInput -replace ",", "."
    $esNumero = [double]::TryParse(
        $ramNormalizada,
        [System.Globalization.NumberStyles]::Float,
        [System.Globalization.CultureInfo]::InvariantCulture,
        [ref]$ramGB
    )

    if (-not $esNumero -or $ramGB -le 0) {
        throw "La cantidad de memoria RAM debe ser un numero valido mayor que cero."
    }

    # Formateo limpio si es un número entero (ej. 16 en vez de 16.0)
    if ($ramGB -eq [math]::Floor($ramGB)) {
        $ramTexto = "$([int]$ramGB) GB"
    }
    else {
        $ramTexto = "$ramGB GB"
    }

    # 4. Evaluación del estado de la memoria RAM según los tramos indicados
    if ($ramGB -lt 8) {
        $estadoMemoria = "El equipo tiene poca memoria RAM."
    }
    elseif ($ramGB -le 16) {
        $estadoMemoria = "Memoria RAM adecuada."
    }
    else {
        $estadoMemoria = "El equipo dispone de una cantidad elevada de memoria RAM."
    }

    # 5. Mostrar la ficha final del equipo registrado
    Write-Host ""
    Write-Host "REGISTRO DE EQUIPO - TRIADA SPORT" -ForegroundColor Green
    Write-Host "Nombre del equipo: $nombreEquipo"
    Write-Host "Empleado responsable: $empleadoResponsable"
    Write-Host "Departamento: $departamento"
    Write-Host "Memoria RAM: $ramTexto"
    Write-Host "Estado de memoria: $estadoMemoria"
    Write-Host ""
}
catch {
    Write-Host ""
    Write-Host "ERROR EN EL REGISTRO: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "No se ha podido completar el registro del equipo. Vuelve a ejecutar el script." -ForegroundColor Yellow
    Write-Host ""
}