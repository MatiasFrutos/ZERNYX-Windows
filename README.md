# ZERNYX Windows Optimizer

ZERNYX Windows Optimizer es una consola tecnica desarrollada en CMD/BAT para optimizar, limpiar, diagnosticar y mantener equipos Windows de forma controlada.

El proyecto fue creado con el objetivo de centralizar tareas frecuentes de mantenimiento preventivo, mejora de rendimiento, limpieza del sistema, reparacion basica y generacion de reportes tecnicos desde una herramienta simple, portable y facil de ejecutar.

---

## Autor

Creado por Matias Frutos.

Proyecto desarrollado para uso tecnico, soporte informatico, mantenimiento preventivo, optimizacion de equipos Windows y diagnostico operativo.

---

## Para que sirve

ZERNYX Windows Optimizer sirve para ejecutar desde una consola interactiva distintas tareas de optimizacion y mantenimiento sobre Windows, sin necesidad de escribir comandos manualmente.

Permite trabajar sobre areas como:

- Sistema
- Limpieza
- Rendimiento
- Red
- Reparacion
- Optimizacion guiada
- Herramientas administrativas
- Reportes antes y despues

Es util para tecnicos, administradores, soporte interno, mantenimiento de PCs, notebooks de trabajo, equipos lentos, puestos administrativos y entornos donde se necesita una mejora rapida y controlada del rendimiento.

---

## Enfoque del proyecto

El enfoque de esta herramienta es conservador y tecnico.

No busca aplicar cambios agresivos ni desactivar servicios criticos sin criterio. La prioridad es mejorar el rendimiento y liberar recursos sin comprometer la estabilidad del sistema operativo.

Las acciones sensibles solicitan confirmacion antes de ejecutarse.

---

## Caracteristicas principales

- Consola interactiva desde CMD.
- Validacion automatica de permisos de administrador.
- Menu separado por areas.
- Comentarios tecnicos dentro del codigo.
- Registro de actividad en logs.
- Generacion de reportes antes de optimizar.
- Generacion de reportes despues de optimizar.
- Limpieza de archivos temporales.
- Limpieza de cache DNS.
- Limpieza opcional de Prefetch.
- Limpieza opcional de cache de Windows Update.
- Activacion de plan Alto rendimiento.
- Restauracion de plan Equilibrado.
- Activacion y desactivacion de hibernacion.
- Reinicio de Explorer.
- Diagnostico rapido de red.
- Reparacion con SFC.
- Reparacion con DISM.
- Comprobacion de disco con CHKDSK.
- Consulta de estado SMART del disco.
- Mantenimiento rapido recomendado.
- Optimizacion conservadora.
- Optimizacion profunda con confirmacion.
- Acceso rapido a herramientas administrativas de Windows.
- Estructura tecnica automatica en C:\ZERNYX_OPTIMIZER.

---

## Requisitos

- Windows 10 o superior.
- CMD disponible.
- PowerShell disponible para algunas funciones.
- Permisos de administrador.
- Servicios nativos de Windows habilitados.
- Microsoft Defender activo para funciones relacionadas con seguridad.
- Conexion a internet recomendada para reparaciones DISM cuando Windows lo requiera.

---

## Instalacion

Clonar el repositorio:

git clone https://github.com/tu-usuario/zernyx-windows-optimizer.git

Entrar a la carpeta:

cd zernyx-windows-optimizer

Ejecutar el archivo:

zernyx-windows-optimizer.bat

Tambien se puede ejecutar manualmente:

Clic derecho sobre zernyx-windows-optimizer.bat
Ejecutar como administrador

---

## Estructura sugerida del repositorio

zernyx-windows-optimizer/
|
|-- zernyx-windows-optimizer.bat
|-- README.md
|-- LICENSE
|-- CHANGELOG.md
|
|-- docs/
|   |-- uso.md
|
|-- screenshots/
|   |-- menu-principal.png
|
|-- examples/
    |-- reporte-ejemplo.txt

---

## Estructura generada en Windows

Al ejecutar el script, se crea automaticamente la siguiente estructura local:

C:\ZERNYX_OPTIMIZER
|
|-- logs
|   |-- optimizer.log
|
|-- reportes
|
|-- backups
|
|-- scripts
|
|-- documentacion
|
|-- instaladores

---

# Areas funcionales

---

## Area Sistema

Funciones orientadas a obtener informacion general del equipo, crear puntos de restauracion y generar reportes tecnicos.

| Opcion | Funcion | Descripcion |
|---|---|---|
| 1 | Ver informacion del sistema | Muestra usuario, equipo, version de Windows, CPU, memoria y discos |
| 2 | Crear punto de restauracion | Crea un punto previo a cambios importantes |
| 3 | Reporte antes de optimizar | Genera un informe tecnico antes de aplicar cambios |
| 4 | Reporte despues de optimizar | Genera un informe tecnico posterior a los cambios |
| 5 | Crear estructura tecnica local | Crea carpetas de logs, reportes, backups y documentacion |

---

## Area Limpieza

Funciones orientadas a liberar espacio y eliminar archivos temporales sin tocar documentos personales.

| Opcion | Funcion | Descripcion |
|---|---|---|
| 10 | Limpiar temporales de usuario | Elimina archivos del directorio TEMP del usuario |
| 11 | Limpiar temporales de Windows | Elimina temporales de C:\Windows\Temp |
| 12 | Limpiar Prefetch | Limpia archivos Prefetch con confirmacion |
| 13 | Vaciar papelera | Vacia la papelera de reciclaje con confirmacion |
| 14 | Limpiar cache Windows Update | Renombra cache de Windows Update y reinicia servicios |
| 15 | Limpieza completa segura | Ejecuta limpieza segura de temporales, DNS y papelera opcional |

---

## Area Rendimiento

Funciones orientadas a mejorar rendimiento operativo sin modificar componentes criticos.

| Opcion | Funcion | Descripcion |
|---|---|---|
| 20 | Activar plan Alto rendimiento | Cambia el plan de energia a Alto rendimiento |
| 21 | Restaurar plan Equilibrado | Vuelve al plan Equilibrado |
| 22 | Desactivar hibernacion | Desactiva hibernacion y puede liberar espacio |
| 23 | Activar hibernacion | Reactiva hibernacion |
| 24 | Reiniciar Explorer | Reinicia explorer.exe |
| 25 | Ver programas de inicio | Muestra programas configurados al inicio |
| 26 | Abrir administrador de tareas | Abre el Administrador de tareas |
| 27 | Ver procesos activos | Lista procesos activos con tasklist |

---

## Area Red

Funciones para diagnostico y reparacion basica de conectividad.

| Opcion | Funcion | Descripcion |
|---|---|---|
| 30 | Limpiar cache DNS | Ejecuta ipconfig /flushdns |
| 31 | Liberar y renovar IP | Ejecuta release, renew y flushdns |
| 32 | Reset Winsock y TCP/IP | Reinicia pila de red y configuraciones TCP/IP |
| 33 | Diagnostico rapido de red | Ejecuta ipconfig, ping y netstat |

---

## Area Reparacion

Funciones orientadas a reparar componentes del sistema operativo y revisar discos.

| Opcion | Funcion | Descripcion |
|---|---|---|
| 40 | Ejecutar SFC /SCANNOW | Repara archivos protegidos del sistema |
| 41 | Ejecutar DISM RestoreHealth | Repara imagen de Windows |
| 42 | Comprobar disco con CHKDSK | Comprueba errores en una unidad indicada |
| 43 | Ver estado SMART del disco | Muestra estado basico SMART de discos |

---

## Area Optimizacion Guiada

Funciones automatizadas para ejecutar flujos de mantenimiento completos.

| Opcion | Funcion | Descripcion |
|---|---|---|
| 50 | Mantenimiento rapido recomendado | Ejecuta reporte antes, limpieza segura, DNS, Explorer y reporte despues |
| 51 | Optimizacion conservadora | Ejecuta punto de restauracion, reportes, limpieza, alto rendimiento y ajustes seguros |
| 52 | Optimizacion profunda con confirmacion | Ejecuta limpieza avanzada, Prefetch, Windows Update, SFC/DISM opcional y reportes |

---

## Area Herramientas

Accesos rapidos a utilidades administrativas de Windows.

| Opcion | Funcion | Descripcion |
|---|---|---|
| 60 | Abrir Liberador de espacio | Abre cleanmgr |
| 61 | Abrir Configuracion de almacenamiento | Abre configuracion de almacenamiento |
| 62 | Abrir Servicios | Abre services.msc |
| 63 | Abrir Programas instalados | Abre appwiz.cpl |
| 64 | Abrir Windows Update | Abre configuracion de Windows Update |

---

# Modos de uso recomendados

---

## Mantenimiento rapido recomendado

Ideal para equipos con lentitud leve o mantenimiento preventivo.

Ejecuta:

1. Reporte antes.
2. Limpieza de temporales del usuario.
3. Limpieza de temporales de Windows.
4. Limpieza de cache DNS.
5. Reinicio de Explorer.
6. Reporte despues.

Opcion recomendada:

[50] Mantenimiento rapido recomendado

---

## Optimizacion conservadora

Ideal para equipos de clientes o puestos de trabajo donde se busca mejorar rendimiento sin aplicar cambios agresivos.

Ejecuta:

1. Punto de restauracion.
2. Reporte antes.
3. Limpieza segura.
4. Activacion de plan Alto rendimiento.
5. Desactivacion opcional de hibernacion.
6. Reinicio de Explorer.
7. Reporte despues.

Opcion recomendada:

[51] Optimizacion conservadora

---

## Optimizacion profunda

Ideal para equipos muy lentos, con fallas acumuladas o problemas de Windows Update, red o componentes del sistema.

Ejecuta:

1. Punto de restauracion.
2. Reporte antes.
3. Limpieza completa.
4. Limpieza de Prefetch.
5. Limpieza opcional de cache Windows Update.
6. Plan Alto rendimiento.
7. Desactivacion opcional de hibernacion.
8. SFC opcional.
9. DISM opcional.
10. Reinicio de Explorer.
11. Reporte despues.

Opcion recomendada:

[52] Optimizacion profunda con confirmacion

---

# Logs

El sistema registra acciones importantes en:

C:\ZERNYX_OPTIMIZER\logs\optimizer.log

Ejemplo:

[26/04/2026 22:10:45] Optimizer iniciado correctamente
[26/04/2026 22:11:20] Consulta informacion del sistema
[26/04/2026 22:12:03] Inicio mantenimiento rapido
[26/04/2026 22:15:30] Mantenimiento rapido finalizado

---

# Reportes

Los reportes tecnicos se guardan en:

C:\ZERNYX_OPTIMIZER\reportes

Ejemplos:

ANTES_OPTIMIZAR_26-04-2026_22-20-10.txt
DESPUES_OPTIMIZAR_26-04-2026_22-25-40.txt
MANTENIMIENTO_ANTES_26-04-2026_22-30-01.txt
MANTENIMIENTO_DESPUES_26-04-2026_22-35-12.txt
CONSERVADORA_ANTES_26-04-2026_22-40-44.txt
CONSERVADORA_DESPUES_26-04-2026_22-48-10.txt
PROFUNDA_ANTES_26-04-2026_23-00-00.txt
PROFUNDA_DESPUES_26-04-2026_23-30-00.txt

---

# Flujo sugerido para uso tecnico

Para un mantenimiento preventivo profesional:

1. Ejecutar como administrador.
2. Crear punto de restauracion.
3. Generar reporte antes de optimizar.
4. Ejecutar optimizacion conservadora.
5. Reiniciar equipo.
6. Generar reporte despues de optimizar.
7. Revisar logs.

---

# Flujo sugerido para equipos lentos

Para equipos con bajo rendimiento:

1. Ejecutar como administrador.
2. Crear punto de restauracion.
3. Revisar informacion del sistema.
4. Ver programas de inicio.
5. Ejecutar mantenimiento rapido.
6. Reiniciar equipo.
7. Si continua lento, ejecutar optimizacion conservadora.
8. Revisar espacio en disco.
9. Revisar SMART del disco.
10. Evaluar hardware si el problema persiste.

---

# Flujo sugerido para problemas de red

Para fallas de conectividad:

1. Diagnostico rapido de red.
2. Limpiar cache DNS.
3. Liberar y renovar IP.
4. Reset Winsock y TCP/IP.
5. Reiniciar equipo.
6. Validar conectividad nuevamente.

---

# Acciones sensibles

Las siguientes acciones deben ejecutarse con criterio tecnico:

- Crear punto de restauracion.
- Limpiar cache de Windows Update.
- Reset Winsock y TCP/IP.
- Desactivar hibernacion.
- Ejecutar SFC.
- Ejecutar DISM.
- Ejecutar CHKDSK.
- Limpiar Prefetch.
- Optimizacion profunda.

Estas acciones pueden requerir reinicio o demorar varios minutos.

---

# Buenas practicas

Antes de ejecutar optimizaciones profundas:

1. Verificar que el equipo este conectado a energia.
2. Cerrar programas abiertos.
3. Guardar documentos importantes.
4. Crear punto de restauracion.
5. Generar reporte antes.
6. Ejecutar acciones con permisos de administrador.
7. Reiniciar al finalizar.
8. Generar reporte despues.
9. Revisar logs.

---

# Limitaciones

Esta herramienta no reemplaza un diagnostico tecnico completo.

No soluciona problemas causados por:

- Disco fisico dañado.
- Memoria RAM defectuosa.
- Malware avanzado.
- Instalaciones corruptas graves.
- Drivers incompatibles.
- Fallas de hardware.
- Configuraciones empresariales bloqueadas por politicas.
- Permisos restringidos por dominio.

---

# Roadmap

Mejoras futuras sugeridas:

- Separar modulos en archivos independientes.
- Crear version PowerShell avanzada.
- Agregar interfaz visual.
- Exportar reportes en HTML.
- Exportar reportes en CSV.
- Agregar comparador automatico antes/despues.
- Agregar modo silencioso para tecnicos.
- Agregar perfiles de mantenimiento.
- Agregar instalador automatico.
- Agregar archivo de configuracion .ini.
- Agregar deteccion automatica de errores comunes.
- Agregar dashboard web local.
- Agregar soporte para ejecucion remota controlada.
- Agregar integracion con inventario de equipos.
- Agregar modo portable para pendrive tecnico.

---

# Contribuciones

Las contribuciones son bienvenidas.

Se puede colaborar mediante:

- Issues.
- Pull Requests.
- Nuevos modulos.
- Correcciones.
- Mejoras de documentacion.
- Optimizacion de comandos.
- Pruebas en distintas versiones de Windows.
- Reporte de bugs.
- Propuestas de nuevas funciones.

---

# Licencia

Este proyecto puede distribuirse bajo licencia MIT.

Archivo sugerido:

LICENSE

Contenido sugerido:

MIT License

Copyright (c) 2026 Matias Frutos

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files, to deal in the Software
without restriction, including without limitation the rights to use, copy,
modify, merge, publish, distribute, sublicense, and/or sell copies of the
Software, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED AS IS, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
THE SOFTWARE.

---

# Estado del proyecto

Version inicial:

v1.0.0

Estado:

En desarrollo activo

---

# Disclaimer

ZERNYX Windows Optimizer se entrega como herramienta tecnica de apoyo.

El uso queda bajo responsabilidad del usuario, tecnico o administrador que lo ejecute.

No se garantiza compatibilidad total con todas las ediciones, idiomas, politicas empresariales o configuraciones de Windows.

Antes de ejecutar acciones profundas, se recomienda crear un punto de restauracion y guardar toda la informacion importante.