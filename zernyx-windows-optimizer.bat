@echo off
title ZERNYX Windows Optimizer
color 0B
setlocal enabledelayedexpansion

:: ============================================================
:: ZERNYX WINDOWS OPTIMIZER
:: ============================================================
::
:: Creado por: Matias Frutos
:: Proyecto: ZERNYX Windows Optimizer
:: Version: 1.0.0
:: Tipo: Consola tecnica CMD/BAT para optimizacion Windows
::
:: ------------------------------------------------------------
:: PARA QUE SIRVE
:: ------------------------------------------------------------
:: Esta herramienta sirve para optimizar equipos Windows de forma
:: controlada, segura y tecnica.
::
:: El objetivo es mejorar rendimiento, liberar espacio, limpiar
:: cache, ajustar energia, revisar programas de inicio, generar
:: reportes y dejar trazabilidad mediante logs.
::
:: ------------------------------------------------------------
:: ENFOQUE TECNICO
:: ------------------------------------------------------------
:: Este script evita acciones agresivas que puedan romper Windows.
:: Las acciones sensibles solicitan confirmacion.
::
:: Areas principales:
::
:: [AREA SISTEMA]
:: - Informacion del equipo
:: - Punto de restauracion
:: - Reporte antes/despues
::
:: [AREA LIMPIEZA]
:: - Temporales
:: - Papelera
:: - Prefetch
:: - Cache Windows Update
::
:: [AREA RENDIMIENTO]
:: - Plan alto rendimiento
:: - Desactivar hibernacion
:: - Reiniciar Explorer
:: - Revisar programas de inicio
::
:: [AREA RED]
:: - Limpiar DNS
:: - Renovar IP
:: - Reset Winsock/TCP-IP
::
:: [AREA REPARACION]
:: - SFC
:: - DISM
:: - CHKDSK lectura
::
:: [AREA OPTIMIZACION]
:: - Mantenimiento rapido
:: - Optimizacion conservadora
:: - Optimizacion profunda con confirmacion
::
:: ------------------------------------------------------------
:: IMPORTANTE
:: ------------------------------------------------------------
:: Ejecutar siempre como ADMINISTRADOR.
:: Usar con criterio tecnico.
::
:: ============================================================


:: ============================================================
:: AREA GLOBAL · VARIABLES GENERALES
:: ============================================================

set "APP_NAME=ZERNYX WINDOWS OPTIMIZER"
set "APP_VERSION=1.0.0"
set "AUTHOR_NAME=Matias Frutos"

set "ROOT_DIR=C:\ZERNYX_OPTIMIZER"
set "LOG_DIR=%ROOT_DIR%\logs"
set "REPORT_DIR=%ROOT_DIR%\reportes"
set "BACKUP_DIR=%ROOT_DIR%\backups"

set "LOG_FILE=%LOG_DIR%\optimizer.log"

if not exist "%ROOT_DIR%" mkdir "%ROOT_DIR%" >nul 2>&1
if not exist "%LOG_DIR%" mkdir "%LOG_DIR%" >nul 2>&1
if not exist "%REPORT_DIR%" mkdir "%REPORT_DIR%" >nul 2>&1
if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%" >nul 2>&1


:: ============================================================
:: AREA GLOBAL · VALIDAR ADMINISTRADOR
:: ============================================================

net session >nul 2>&1
if %errorlevel% neq 0 (
    cls
    echo ============================================================
    echo   %APP_NAME%
    echo ============================================================
    echo.
    echo   Creado por: %AUTHOR_NAME%
    echo.
    echo   Este script necesita ejecutarse como ADMINISTRADOR.
    echo.
    echo   Clic derecho sobre el archivo .bat
    echo   y selecciona: "Ejecutar como administrador"
    echo.
    pause
    exit /b
)

call :LOG "Optimizer iniciado correctamente"


:: ============================================================
:: AREA GLOBAL · MENU PRINCIPAL
:: ============================================================

:MENU
cls
echo ============================================================
echo   %APP_NAME% v%APP_VERSION%
echo ============================================================
echo   Creado por: %AUTHOR_NAME%
echo ============================================================
echo.
echo   Consola tecnica para optimizacion, limpieza,
echo   rendimiento y mantenimiento preventivo de Windows.
echo.
echo ============================================================
echo   AREA SISTEMA
echo ============================================================
echo   [1]  Ver informacion del sistema
echo   [2]  Crear punto de restauracion
echo   [3]  Generar reporte ANTES de optimizar
echo   [4]  Generar reporte DESPUES de optimizar
echo   [5]  Crear estructura tecnica local
echo.
echo ============================================================
echo   AREA LIMPIEZA
echo ============================================================
echo   [10] Limpiar temporales de usuario
echo   [11] Limpiar temporales de Windows
echo   [12] Limpiar Prefetch
echo   [13] Vaciar papelera
echo   [14] Limpiar cache Windows Update
echo   [15] Limpieza completa segura
echo.
echo ============================================================
echo   AREA RENDIMIENTO
echo ============================================================
echo   [20] Activar plan Alto rendimiento
echo   [21] Restaurar plan Equilibrado
echo   [22] Desactivar hibernacion
echo   [23] Activar hibernacion
echo   [24] Reiniciar Explorer
echo   [25] Ver programas de inicio
echo   [26] Abrir administrador de tareas
echo   [27] Ver procesos activos
echo.
echo ============================================================
echo   AREA RED
echo ============================================================
echo   [30] Limpiar cache DNS
echo   [31] Liberar y renovar IP
echo   [32] Reset Winsock y TCP/IP
echo   [33] Diagnostico rapido de red
echo.
echo ============================================================
echo   AREA REPARACION
echo ============================================================
echo   [40] Ejecutar SFC /SCANNOW
echo   [41] Ejecutar DISM RestoreHealth
echo   [42] Comprobar disco con CHKDSK
echo   [43] Ver estado SMART del disco
echo.
echo ============================================================
echo   AREA OPTIMIZACION GUIADA
echo ============================================================
echo   [50] Mantenimiento rapido recomendado
echo   [51] Optimizacion conservadora
echo   [52] Optimizacion profunda con confirmacion
echo.
echo ============================================================
echo   AREA HERRAMIENTAS
echo ============================================================
echo   [60] Abrir Liberador de espacio
echo   [61] Abrir Configuracion de almacenamiento
echo   [62] Abrir Servicios
echo   [63] Abrir Programas instalados
echo   [64] Abrir Windows Update
echo.
echo   [0]  Salir
echo.
echo ============================================================
set /p option=Selecciona una opcion: 

if "%option%"=="1" goto INFO_SISTEMA
if "%option%"=="2" goto PUNTO_RESTAURACION
if "%option%"=="3" goto REPORTE_ANTES
if "%option%"=="4" goto REPORTE_DESPUES
if "%option%"=="5" goto CREAR_ESTRUCTURA

if "%option%"=="10" goto LIMPIAR_TEMP_USUARIO
if "%option%"=="11" goto LIMPIAR_TEMP_WINDOWS
if "%option%"=="12" goto LIMPIAR_PREFETCH
if "%option%"=="13" goto VACIAR_PAPELERA
if "%option%"=="14" goto LIMPIAR_WINDOWS_UPDATE
if "%option%"=="15" goto LIMPIEZA_COMPLETA_SEGURA

if "%option%"=="20" goto PLAN_ALTO_RENDIMIENTO
if "%option%"=="21" goto PLAN_EQUILIBRADO
if "%option%"=="22" goto HIBERNACION_OFF
if "%option%"=="23" goto HIBERNACION_ON
if "%option%"=="24" goto REINICIAR_EXPLORER
if "%option%"=="25" goto PROGRAMAS_INICIO
if "%option%"=="26" goto ADMIN_TAREAS
if "%option%"=="27" goto PROCESOS_ACTIVOS

if "%option%"=="30" goto DNS_FLUSH
if "%option%"=="31" goto IP_RENEW
if "%option%"=="32" goto RESET_RED
if "%option%"=="33" goto DIAGNOSTICO_RED

if "%option%"=="40" goto SFC
if "%option%"=="41" goto DISM
if "%option%"=="42" goto CHKDSK
if "%option%"=="43" goto SMART

if "%option%"=="50" goto MANTENIMIENTO_RAPIDO
if "%option%"=="51" goto OPTIMIZACION_CONSERVADORA
if "%option%"=="52" goto OPTIMIZACION_PROFUNDA

if "%option%"=="60" goto CLEANMGR
if "%option%"=="61" goto STORAGE_SETTINGS
if "%option%"=="62" goto SERVICIOS
if "%option%"=="63" goto PROGRAMAS_INSTALADOS
if "%option%"=="64" goto WINDOWS_UPDATE

if "%option%"=="0" goto SALIR

echo.
echo Opcion invalida.
pause
goto MENU


:: ============================================================
:: AREA GLOBAL · FUNCION LOG
:: ============================================================

:LOG
echo [%date% %time%] %~1 >> "%LOG_FILE%"
exit /b


:: ============================================================
:: AREA GLOBAL · FUNCION PAUSA
:: ============================================================

:PAUSA
echo.
pause
goto MENU


:: ============================================================
:: AREA SISTEMA · INFORMACION DEL SISTEMA
:: ============================================================

:INFO_SISTEMA
cls
echo ============================================================
echo   AREA SISTEMA · INFORMACION DEL SISTEMA
echo ============================================================
echo.

call :LOG "Consulta informacion del sistema"

echo Usuario actual:
whoami
echo.

echo Equipo:
hostname
echo.

echo Version Windows:
ver
echo.

echo Informacion general:
systeminfo | findstr /C:"OS Name" /C:"OS Version" /C:"System Manufacturer" /C:"System Model" /C:"System Type" /C:"Total Physical Memory"
echo.

echo Procesador:
wmic cpu get name
echo.

echo Discos:
wmic logicaldisk get caption,description,filesystem,size,freespace
echo.

goto PAUSA


:: ============================================================
:: AREA SISTEMA · PUNTO DE RESTAURACION
:: ============================================================

:PUNTO_RESTAURACION
cls
echo ============================================================
echo   AREA SISTEMA · CREAR PUNTO DE RESTAURACION
echo ============================================================
echo.
echo Esta accion crea un punto de restauracion antes de optimizar.
echo Windows puede limitar la frecuencia de creacion de puntos.
echo.

set /p confirmar=Crear punto de restauracion? S/N: 
if /i not "%confirmar%"=="S" goto MENU

call :LOG "Creacion punto de restauracion solicitada"

powershell -NoProfile -ExecutionPolicy Bypass -Command "Checkpoint-Computer -Description 'ZERNYX Optimizer - Punto previo a optimizacion' -RestorePointType 'MODIFY_SETTINGS'"

echo.
echo Proceso finalizado.
goto PAUSA


:: ============================================================
:: AREA SISTEMA · REPORTE ANTES
:: ============================================================

:REPORTE_ANTES
cls
echo ============================================================
echo   AREA SISTEMA · REPORTE ANTES DE OPTIMIZAR
echo ============================================================
echo.

set "REPORT_FILE=%REPORT_DIR%\ANTES_OPTIMIZAR_%date:/=-%_%time::=-%.txt"
set "REPORT_FILE=%REPORT_FILE: =_%"

call :GENERAR_REPORTE "%REPORT_FILE%" "REPORTE ANTES DE OPTIMIZAR"

echo Reporte generado:
echo %REPORT_FILE%
echo.

goto PAUSA


:: ============================================================
:: AREA SISTEMA · REPORTE DESPUES
:: ============================================================

:REPORTE_DESPUES
cls
echo ============================================================
echo   AREA SISTEMA · REPORTE DESPUES DE OPTIMIZAR
echo ============================================================
echo.

set "REPORT_FILE=%REPORT_DIR%\DESPUES_OPTIMIZAR_%date:/=-%_%time::=-%.txt"
set "REPORT_FILE=%REPORT_FILE: =_%"

call :GENERAR_REPORTE "%REPORT_FILE%" "REPORTE DESPUES DE OPTIMIZAR"

echo Reporte generado:
echo %REPORT_FILE%
echo.

goto PAUSA


:: ============================================================
:: AREA SISTEMA · FUNCION GENERAR REPORTE
:: ============================================================

:GENERAR_REPORTE
set "OUT_FILE=%~1"
set "REPORT_TITLE=%~2"

call :LOG "Generando reporte: %REPORT_TITLE%"

echo ============================================================ > "%OUT_FILE%"
echo %REPORT_TITLE% >> "%OUT_FILE%"
echo %APP_NAME% v%APP_VERSION% >> "%OUT_FILE%"
echo Creado por: %AUTHOR_NAME% >> "%OUT_FILE%"
echo Fecha: %date% %time% >> "%OUT_FILE%"
echo ============================================================ >> "%OUT_FILE%"
echo. >> "%OUT_FILE%"

echo USUARIO >> "%OUT_FILE%"
whoami >> "%OUT_FILE%"
echo. >> "%OUT_FILE%"

echo EQUIPO >> "%OUT_FILE%"
hostname >> "%OUT_FILE%"
echo. >> "%OUT_FILE%"

echo WINDOWS >> "%OUT_FILE%"
ver >> "%OUT_FILE%"
echo. >> "%OUT_FILE%"

echo SYSTEMINFO >> "%OUT_FILE%"
systeminfo >> "%OUT_FILE%"
echo. >> "%OUT_FILE%"

echo DISCOS >> "%OUT_FILE%"
wmic logicaldisk get caption,description,filesystem,size,freespace >> "%OUT_FILE%"
echo. >> "%OUT_FILE%"

echo SMART >> "%OUT_FILE%"
wmic diskdrive get model,status >> "%OUT_FILE%"
echo. >> "%OUT_FILE%"

echo RED >> "%OUT_FILE%"
ipconfig /all >> "%OUT_FILE%"
echo. >> "%OUT_FILE%"

echo PROCESOS >> "%OUT_FILE%"
tasklist >> "%OUT_FILE%"
echo. >> "%OUT_FILE%"

echo PROGRAMAS DE INICIO HKCU >> "%OUT_FILE%"
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" >> "%OUT_FILE%" 2>nul
echo. >> "%OUT_FILE%"

echo PROGRAMAS DE INICIO HKLM >> "%OUT_FILE%"
reg query "HKLM\Software\Microsoft\Windows\CurrentVersion\Run" >> "%OUT_FILE%" 2>nul
echo. >> "%OUT_FILE%"

echo SERVICIOS ACTIVOS >> "%OUT_FILE%"
net start >> "%OUT_FILE%"
echo. >> "%OUT_FILE%"

exit /b


:: ============================================================
:: AREA SISTEMA · CREAR ESTRUCTURA TECNICA
:: ============================================================

:CREAR_ESTRUCTURA
cls
echo ============================================================
echo   AREA SISTEMA · CREAR ESTRUCTURA TECNICA
echo ============================================================
echo.

call :LOG "Crear estructura tecnica local"

if not exist "%ROOT_DIR%" mkdir "%ROOT_DIR%"
if not exist "%LOG_DIR%" mkdir "%LOG_DIR%"
if not exist "%REPORT_DIR%" mkdir "%REPORT_DIR%"
if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"
if not exist "%ROOT_DIR%\scripts" mkdir "%ROOT_DIR%\scripts"
if not exist "%ROOT_DIR%\documentacion" mkdir "%ROOT_DIR%\documentacion"
if not exist "%ROOT_DIR%\instaladores" mkdir "%ROOT_DIR%\instaladores"

echo Estructura creada en:
echo %ROOT_DIR%
echo.

goto PAUSA


:: ============================================================
:: AREA LIMPIEZA · TEMP USUARIO
:: ============================================================

:LIMPIAR_TEMP_USUARIO
cls
echo ============================================================
echo   AREA LIMPIEZA · TEMPORALES DE USUARIO
echo ============================================================
echo.

call :LOG "Limpieza temporales usuario"

echo Limpiando:
echo %temp%
echo.

del /s /f /q "%temp%\*" >nul 2>&1
for /d %%x in ("%temp%\*") do rd /s /q "%%x" >nul 2>&1

echo Limpieza de temporales de usuario finalizada.
goto PAUSA


:: ============================================================
:: AREA LIMPIEZA · TEMP WINDOWS
:: ============================================================

:LIMPIAR_TEMP_WINDOWS
cls
echo ============================================================
echo   AREA LIMPIEZA · TEMPORALES DE WINDOWS
echo ============================================================
echo.

call :LOG "Limpieza temporales Windows"

echo Limpiando:
echo C:\Windows\Temp
echo.

del /s /f /q "C:\Windows\Temp\*" >nul 2>&1
for /d %%x in ("C:\Windows\Temp\*") do rd /s /q "%%x" >nul 2>&1

echo Limpieza de temporales de Windows finalizada.
goto PAUSA


:: ============================================================
:: AREA LIMPIEZA · PREFETCH
:: ============================================================

:LIMPIAR_PREFETCH
cls
echo ============================================================
echo   AREA LIMPIEZA · PREFETCH
echo ============================================================
echo.
echo Esta accion limpia archivos de prefetch.
echo Windows los vuelve a generar automaticamente.
echo.

set /p confirmar=Continuar? S/N: 
if /i not "%confirmar%"=="S" goto MENU

call :LOG "Limpieza Prefetch"

del /s /f /q "C:\Windows\Prefetch\*" >nul 2>&1

echo Limpieza de Prefetch finalizada.
goto PAUSA


:: ============================================================
:: AREA LIMPIEZA · PAPELERA
:: ============================================================

:VACIAR_PAPELERA
cls
echo ============================================================
echo   AREA LIMPIEZA · VACIAR PAPELERA
echo ============================================================
echo.

set /p confirmar=Vaciar papelera de reciclaje? S/N: 
if /i not "%confirmar%"=="S" goto MENU

call :LOG "Vaciar papelera"

powershell -NoProfile -ExecutionPolicy Bypass -Command "Clear-RecycleBin -Force" >nul 2>&1

echo Papelera vaciada correctamente.
goto PAUSA


:: ============================================================
:: AREA LIMPIEZA · WINDOWS UPDATE CACHE
:: ============================================================

:LIMPIAR_WINDOWS_UPDATE
cls
echo ============================================================
echo   AREA LIMPIEZA · CACHE WINDOWS UPDATE
echo ============================================================
echo.
echo Esta accion detiene temporalmente servicios de Windows Update,
echo renombra carpetas de cache y vuelve a iniciar servicios.
echo.
echo Puede ayudar cuando las actualizaciones quedan trabadas.
echo.

set /p confirmar=Continuar? S/N: 
if /i not "%confirmar%"=="S" goto MENU

call :LOG "Limpieza cache Windows Update"

echo Deteniendo servicios...
net stop wuauserv >nul 2>&1
net stop bits >nul 2>&1
net stop cryptsvc >nul 2>&1

echo Renombrando SoftwareDistribution...
ren C:\Windows\SoftwareDistribution SoftwareDistribution.old >nul 2>&1

echo Renombrando catroot2...
ren C:\Windows\System32\catroot2 catroot2.old >nul 2>&1

echo Iniciando servicios...
net start cryptsvc >nul 2>&1
net start bits >nul 2>&1
net start wuauserv >nul 2>&1

echo Cache de Windows Update procesada.
goto PAUSA


:: ============================================================
:: AREA LIMPIEZA · LIMPIEZA COMPLETA SEGURA
:: ============================================================

:LIMPIEZA_COMPLETA_SEGURA
cls
echo ============================================================
echo   AREA LIMPIEZA · LIMPIEZA COMPLETA SEGURA
echo ============================================================
echo.
echo Esta opcion ejecuta:
echo - Limpieza de temporales de usuario
echo - Limpieza de temporales de Windows
echo - Limpieza DNS
echo - Vaciar papelera con confirmacion previa
echo.
echo No borra documentos personales.
echo.

set /p confirmar=Ejecutar limpieza completa segura? S/N: 
if /i not "%confirmar%"=="S" goto MENU

call :LOG "Inicio limpieza completa segura"

echo Limpiando TEMP usuario...
del /s /f /q "%temp%\*" >nul 2>&1
for /d %%x in ("%temp%\*") do rd /s /q "%%x" >nul 2>&1

echo Limpiando TEMP Windows...
del /s /f /q "C:\Windows\Temp\*" >nul 2>&1
for /d %%x in ("C:\Windows\Temp\*") do rd /s /q "%%x" >nul 2>&1

echo Limpiando DNS...
ipconfig /flushdns

echo.
set /p papelera=Vaciar tambien papelera? S/N: 
if /i "%papelera%"=="S" (
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Clear-RecycleBin -Force" >nul 2>&1
)

call :LOG "Limpieza completa segura finalizada"

echo.
echo Limpieza completa segura finalizada.
goto PAUSA


:: ============================================================
:: AREA RENDIMIENTO · PLAN ALTO RENDIMIENTO
:: ============================================================

:PLAN_ALTO_RENDIMIENTO
cls
echo ============================================================
echo   AREA RENDIMIENTO · PLAN ALTO RENDIMIENTO
echo ============================================================
echo.

call :LOG "Activar plan alto rendimiento"

powercfg /setactive SCHEME_MIN

echo Plan Alto rendimiento activado.
goto PAUSA


:: ============================================================
:: AREA RENDIMIENTO · PLAN EQUILIBRADO
:: ============================================================

:PLAN_EQUILIBRADO
cls
echo ============================================================
echo   AREA RENDIMIENTO · PLAN EQUILIBRADO
echo ============================================================
echo.

call :LOG "Restaurar plan equilibrado"

powercfg /setactive SCHEME_BALANCED

echo Plan Equilibrado activado.
goto PAUSA


:: ============================================================
:: AREA RENDIMIENTO · HIBERNACION OFF
:: ============================================================

:HIBERNACION_OFF
cls
echo ============================================================
echo   AREA RENDIMIENTO · DESACTIVAR HIBERNACION
echo ============================================================
echo.
echo Esta accion puede liberar espacio eliminando hiberfil.sys.
echo.

set /p confirmar=Desactivar hibernacion? S/N: 
if /i not "%confirmar%"=="S" goto MENU

call :LOG "Desactivar hibernacion"

powercfg /hibernate off

echo Hibernacion desactivada.
goto PAUSA


:: ============================================================
:: AREA RENDIMIENTO · HIBERNACION ON
:: ============================================================

:HIBERNACION_ON
cls
echo ============================================================
echo   AREA RENDIMIENTO · ACTIVAR HIBERNACION
echo ============================================================
echo.

set /p confirmar=Activar hibernacion? S/N: 
if /i not "%confirmar%"=="S" goto MENU

call :LOG "Activar hibernacion"

powercfg /hibernate on

echo Hibernacion activada.
goto PAUSA


:: ============================================================
:: AREA RENDIMIENTO · REINICIAR EXPLORER
:: ============================================================

:REINICIAR_EXPLORER
cls
echo ============================================================
echo   AREA RENDIMIENTO · REINICIAR EXPLORER
echo ============================================================
echo.

call :LOG "Reiniciar Explorer"

taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe

echo Explorer reiniciado.
goto PAUSA


:: ============================================================
:: AREA RENDIMIENTO · PROGRAMAS DE INICIO
:: ============================================================

:PROGRAMAS_INICIO
cls
echo ============================================================
echo   AREA RENDIMIENTO · PROGRAMAS DE INICIO
echo ============================================================
echo.

call :LOG "Consulta programas de inicio"

echo Inicio HKCU:
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" 2>nul
echo.

echo Inicio HKLM:
reg query "HKLM\Software\Microsoft\Windows\CurrentVersion\Run" 2>nul
echo.

echo Nota:
echo Para desactivar programas de inicio de forma visual,
echo usar Administrador de tareas, pestana Inicio.
echo.

goto PAUSA


:: ============================================================
:: AREA RENDIMIENTO · ADMINISTRADOR DE TAREAS
:: ============================================================

:ADMIN_TAREAS
cls
echo ============================================================
echo   AREA RENDIMIENTO · ADMINISTRADOR DE TAREAS
echo ============================================================
echo.

call :LOG "Abrir administrador de tareas"

start taskmgr

goto MENU


:: ============================================================
:: AREA RENDIMIENTO · PROCESOS ACTIVOS
:: ============================================================

:PROCESOS_ACTIVOS
cls
echo ============================================================
echo   AREA RENDIMIENTO · PROCESOS ACTIVOS
echo ============================================================
echo.

call :LOG "Consulta procesos activos"

tasklist

goto PAUSA


:: ============================================================
:: AREA RED · LIMPIAR DNS
:: ============================================================

:DNS_FLUSH
cls
echo ============================================================
echo   AREA RED · LIMPIAR CACHE DNS
echo ============================================================
echo.

call :LOG "Limpiar cache DNS"

ipconfig /flushdns

echo Cache DNS limpiada.
goto PAUSA


:: ============================================================
:: AREA RED · LIBERAR Y RENOVAR IP
:: ============================================================

:IP_RENEW
cls
echo ============================================================
echo   AREA RED · LIBERAR Y RENOVAR IP
echo ============================================================
echo.
echo Esta accion puede cortar momentaneamente la conexion.
echo.

set /p confirmar=Continuar? S/N: 
if /i not "%confirmar%"=="S" goto MENU

call :LOG "Liberar y renovar IP"

ipconfig /release
ipconfig /renew
ipconfig /flushdns

echo Proceso finalizado.
goto PAUSA


:: ============================================================
:: AREA RED · RESET WINSOCK TCP/IP
:: ============================================================

:RESET_RED
cls
echo ============================================================
echo   AREA RED · RESET WINSOCK Y TCP/IP
echo ============================================================
echo.
echo Esta accion reinicia configuraciones de red.
echo Puede requerir reiniciar el equipo.
echo.

set /p confirmar=Continuar? S/N: 
if /i not "%confirmar%"=="S" goto MENU

call :LOG "Reset Winsock y TCP/IP"

netsh winsock reset
netsh int ip reset
ipconfig /flushdns

echo Reset de red finalizado.
echo Se recomienda reiniciar Windows.
goto PAUSA


:: ============================================================
:: AREA RED · DIAGNOSTICO RAPIDO
:: ============================================================

:DIAGNOSTICO_RED
cls
echo ============================================================
echo   AREA RED · DIAGNOSTICO RAPIDO
echo ============================================================
echo.

call :LOG "Diagnostico rapido de red"

echo Configuracion IP:
ipconfig
echo.

echo Ping a 8.8.8.8:
ping 8.8.8.8 -n 4
echo.

echo Ping a google.com:
ping google.com -n 4
echo.

echo Puertos activos:
netstat -ano
echo.

goto PAUSA


:: ============================================================
:: AREA REPARACION · SFC
:: ============================================================

:SFC
cls
echo ============================================================
echo   AREA REPARACION · SFC /SCANNOW
echo ============================================================
echo.
echo Este proceso puede demorar varios minutos.
echo.

set /p confirmar=Ejecutar SFC? S/N: 
if /i not "%confirmar%"=="S" goto MENU

call :LOG "Ejecutar SFC"

sfc /scannow

echo SFC finalizado.
goto PAUSA


:: ============================================================
:: AREA REPARACION · DISM
:: ============================================================

:DISM
cls
echo ============================================================
echo   AREA REPARACION · DISM RESTOREHEALTH
echo ============================================================
echo.
echo Este proceso puede demorar varios minutos.
echo.

set /p confirmar=Ejecutar DISM? S/N: 
if /i not "%confirmar%"=="S" goto MENU

call :LOG "Ejecutar DISM RestoreHealth"

DISM /Online /Cleanup-Image /RestoreHealth

echo DISM finalizado.
goto PAUSA


:: ============================================================
:: AREA REPARACION · CHKDSK
:: ============================================================

:CHKDSK
cls
echo ============================================================
echo   AREA REPARACION · CHKDSK
echo ============================================================
echo.
echo Ejemplo:
echo C:
echo D:
echo.
set /p unidad=Unidad a comprobar: 

if "%unidad%"=="" goto MENU

call :LOG "CHKDSK unidad %unidad%"

chkdsk %unidad%

goto PAUSA


:: ============================================================
:: AREA REPARACION · SMART
:: ============================================================

:SMART
cls
echo ============================================================
echo   AREA REPARACION · ESTADO SMART
echo ============================================================
echo.

call :LOG "Consulta estado SMART"

wmic diskdrive get model,status

goto PAUSA


:: ============================================================
:: AREA OPTIMIZACION · MANTENIMIENTO RAPIDO
:: ============================================================

:MANTENIMIENTO_RAPIDO
cls
echo ============================================================
echo   AREA OPTIMIZACION · MANTENIMIENTO RAPIDO RECOMENDADO
echo ============================================================
echo.
echo Ejecuta acciones seguras:
echo - Reporte antes
echo - Limpieza TEMP usuario
echo - Limpieza TEMP Windows
echo - Limpieza DNS
echo - Reiniciar Explorer
echo - Reporte despues
echo.
echo No modifica firewall, usuarios, servicios ni politicas criticas.
echo.

set /p confirmar=Ejecutar mantenimiento rapido? S/N: 
if /i not "%confirmar%"=="S" goto MENU

call :LOG "Inicio mantenimiento rapido"

set "REPORT_BEFORE=%REPORT_DIR%\MANTENIMIENTO_ANTES_%date:/=-%_%time::=-%.txt"
set "REPORT_BEFORE=%REPORT_BEFORE: =_%"
call :GENERAR_REPORTE "%REPORT_BEFORE%" "REPORTE ANTES - MANTENIMIENTO RAPIDO"

echo Limpiando TEMP usuario...
del /s /f /q "%temp%\*" >nul 2>&1
for /d %%x in ("%temp%\*") do rd /s /q "%%x" >nul 2>&1

echo Limpiando TEMP Windows...
del /s /f /q "C:\Windows\Temp\*" >nul 2>&1
for /d %%x in ("C:\Windows\Temp\*") do rd /s /q "%%x" >nul 2>&1

echo Limpiando DNS...
ipconfig /flushdns

echo Reiniciando Explorer...
taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe

set "REPORT_AFTER=%REPORT_DIR%\MANTENIMIENTO_DESPUES_%date:/=-%_%time::=-%.txt"
set "REPORT_AFTER=%REPORT_AFTER: =_%"
call :GENERAR_REPORTE "%REPORT_AFTER%" "REPORTE DESPUES - MANTENIMIENTO RAPIDO"

call :LOG "Mantenimiento rapido finalizado"

echo.
echo Mantenimiento rapido finalizado.
echo.
echo Reporte antes:
echo %REPORT_BEFORE%
echo.
echo Reporte despues:
echo %REPORT_AFTER%
echo.

goto PAUSA


:: ============================================================
:: AREA OPTIMIZACION · CONSERVADORA
:: ============================================================

:OPTIMIZACION_CONSERVADORA
cls
echo ============================================================
echo   AREA OPTIMIZACION · OPTIMIZACION CONSERVADORA
echo ============================================================
echo.
echo Ejecuta:
echo - Punto de restauracion
echo - Reporte antes
echo - Limpieza completa segura
echo - Plan Alto rendimiento
echo - Desactivar hibernacion con confirmacion
echo - Reiniciar Explorer
echo - Reporte despues
echo.
echo No toca servicios criticos.
echo No desactiva firewall.
echo No elimina programas.
echo.

set /p confirmar=Ejecutar optimizacion conservadora? S/N: 
if /i not "%confirmar%"=="S" goto MENU

call :LOG "Inicio optimizacion conservadora"

echo Creando punto de restauracion...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Checkpoint-Computer -Description 'ZERNYX Optimizer - Optimizacion conservadora' -RestorePointType 'MODIFY_SETTINGS'" >nul 2>&1

set "REPORT_BEFORE=%REPORT_DIR%\CONSERVADORA_ANTES_%date:/=-%_%time::=-%.txt"
set "REPORT_BEFORE=%REPORT_BEFORE: =_%"
call :GENERAR_REPORTE "%REPORT_BEFORE%" "REPORTE ANTES - OPTIMIZACION CONSERVADORA"

echo Limpiando TEMP usuario...
del /s /f /q "%temp%\*" >nul 2>&1
for /d %%x in ("%temp%\*") do rd /s /q "%%x" >nul 2>&1

echo Limpiando TEMP Windows...
del /s /f /q "C:\Windows\Temp\*" >nul 2>&1
for /d %%x in ("C:\Windows\Temp\*") do rd /s /q "%%x" >nul 2>&1

echo Limpiando DNS...
ipconfig /flushdns

echo Activando Alto rendimiento...
powercfg /setactive SCHEME_MIN

echo.
set /p hib=Desactivar hibernacion para liberar espacio? S/N: 
if /i "%hib%"=="S" (
    powercfg /hibernate off
)

echo Reiniciando Explorer...
taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe

set "REPORT_AFTER=%REPORT_DIR%\CONSERVADORA_DESPUES_%date:/=-%_%time::=-%.txt"
set "REPORT_AFTER=%REPORT_AFTER: =_%"
call :GENERAR_REPORTE "%REPORT_AFTER%" "REPORTE DESPUES - OPTIMIZACION CONSERVADORA"

call :LOG "Optimizacion conservadora finalizada"

echo.
echo Optimizacion conservadora finalizada.
echo.
echo Reporte antes:
echo %REPORT_BEFORE%
echo.
echo Reporte despues:
echo %REPORT_AFTER%
echo.

goto PAUSA


:: ============================================================
:: AREA OPTIMIZACION · PROFUNDA
:: ============================================================

:OPTIMIZACION_PROFUNDA
cls
echo ============================================================
echo   AREA OPTIMIZACION · OPTIMIZACION PROFUNDA
echo ============================================================
echo.
echo Esta opcion ejecuta tareas mas completas:
echo.
echo - Punto de restauracion
echo - Reporte antes
echo - Limpieza completa segura
echo - Limpieza Prefetch
echo - Cache Windows Update
echo - Plan Alto rendimiento
echo - Desactivar hibernacion opcional
echo - Reset DNS
echo - SFC opcional
echo - DISM opcional
echo - Reporte despues
echo.
echo ATENCION:
echo Puede demorar bastante y algunas acciones pueden requerir reinicio.
echo.

set /p confirmar=Ejecutar optimizacion profunda? S/N: 
if /i not "%confirmar%"=="S" goto MENU

call :LOG "Inicio optimizacion profunda"

echo Creando punto de restauracion...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Checkpoint-Computer -Description 'ZERNYX Optimizer - Optimizacion profunda' -RestorePointType 'MODIFY_SETTINGS'" >nul 2>&1

set "REPORT_BEFORE=%REPORT_DIR%\PROFUNDA_ANTES_%date:/=-%_%time::=-%.txt"
set "REPORT_BEFORE=%REPORT_BEFORE: =_%"
call :GENERAR_REPORTE "%REPORT_BEFORE%" "REPORTE ANTES - OPTIMIZACION PROFUNDA"

echo Limpiando TEMP usuario...
del /s /f /q "%temp%\*" >nul 2>&1
for /d %%x in ("%temp%\*") do rd /s /q "%%x" >nul 2>&1

echo Limpiando TEMP Windows...
del /s /f /q "C:\Windows\Temp\*" >nul 2>&1
for /d %%x in ("C:\Windows\Temp\*") do rd /s /q "%%x" >nul 2>&1

echo Limpiando Prefetch...
del /s /f /q "C:\Windows\Prefetch\*" >nul 2>&1

echo Limpiando DNS...
ipconfig /flushdns

echo Activando Alto rendimiento...
powercfg /setactive SCHEME_MIN

echo.
set /p papelera=Vaciar papelera? S/N: 
if /i "%papelera%"=="S" (
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Clear-RecycleBin -Force" >nul 2>&1
)

echo.
set /p wu=Limpiar cache de Windows Update? S/N: 
if /i "%wu%"=="S" (
    net stop wuauserv >nul 2>&1
    net stop bits >nul 2>&1
    net stop cryptsvc >nul 2>&1
    ren C:\Windows\SoftwareDistribution SoftwareDistribution.old >nul 2>&1
    ren C:\Windows\System32\catroot2 catroot2.old >nul 2>&1
    net start cryptsvc >nul 2>&1
    net start bits >nul 2>&1
    net start wuauserv >nul 2>&1
)

echo.
set /p hib=Desactivar hibernacion? S/N: 
if /i "%hib%"=="S" (
    powercfg /hibernate off
)

echo.
set /p sfcq=Ejecutar SFC /SCANNOW? S/N: 
if /i "%sfcq%"=="S" (
    sfc /scannow
)

echo.
set /p dismq=Ejecutar DISM RestoreHealth? S/N: 
if /i "%dismq%"=="S" (
    DISM /Online /Cleanup-Image /RestoreHealth
)

echo Reiniciando Explorer...
taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe

set "REPORT_AFTER=%REPORT_DIR%\PROFUNDA_DESPUES_%date:/=-%_%time::=-%.txt"
set "REPORT_AFTER=%REPORT_AFTER: =_%"
call :GENERAR_REPORTE "%REPORT_AFTER%" "REPORTE DESPUES - OPTIMIZACION PROFUNDA"

call :LOG "Optimizacion profunda finalizada"

echo.
echo Optimizacion profunda finalizada.
echo.
echo Reporte antes:
echo %REPORT_BEFORE%
echo.
echo Reporte despues:
echo %REPORT_AFTER%
echo.
echo Se recomienda reiniciar el equipo.
echo.

goto PAUSA


:: ============================================================
:: AREA HERRAMIENTAS · CLEANMGR
:: ============================================================

:CLEANMGR
cls
echo ============================================================
echo   AREA HERRAMIENTAS · LIBERADOR DE ESPACIO
echo ============================================================
echo.

call :LOG "Abrir cleanmgr"

start cleanmgr

goto MENU


:: ============================================================
:: AREA HERRAMIENTAS · STORAGE SETTINGS
:: ============================================================

:STORAGE_SETTINGS
cls
echo ============================================================
echo   AREA HERRAMIENTAS · CONFIGURACION ALMACENAMIENTO
echo ============================================================
echo.

call :LOG "Abrir configuracion almacenamiento"

start ms-settings:storagesense

goto MENU


:: ============================================================
:: AREA HERRAMIENTAS · SERVICIOS
:: ============================================================

:SERVICIOS
cls
echo ============================================================
echo   AREA HERRAMIENTAS · SERVICIOS
echo ============================================================
echo.

call :LOG "Abrir servicios"

start services.msc

goto MENU


:: ============================================================
:: AREA HERRAMIENTAS · PROGRAMAS INSTALADOS
:: ============================================================

:PROGRAMAS_INSTALADOS
cls
echo ============================================================
echo   AREA HERRAMIENTAS · PROGRAMAS INSTALADOS
echo ============================================================
echo.

call :LOG "Abrir programas instalados"

start appwiz.cpl

goto MENU


:: ============================================================
:: AREA HERRAMIENTAS · WINDOWS UPDATE
:: ============================================================

:WINDOWS_UPDATE
cls
echo ============================================================
echo   AREA HERRAMIENTAS · WINDOWS UPDATE
echo ============================================================
echo.

call :LOG "Abrir Windows Update"

start ms-settings:windowsupdate

goto MENU


:: ============================================================
:: AREA GLOBAL · SALIR
:: ============================================================

:SALIR
cls
call :LOG "Optimizer cerrado"
echo ============================================================
echo   %APP_NAME%
echo ============================================================
echo.
echo Creado por: %AUTHOR_NAME%
echo.
echo Consola finalizada.
echo.
pause
exit /b