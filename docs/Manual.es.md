# CCNetSpeedCheck – Manual

Versión 1.1.0 · © 2026 Markus Debus, CITRO Computer

🌐 [Deutsch](Handbuch.md) · [English](Manual.md) · [Français](Manual.fr.md) · [Español](Manual.es.md) · [Italiano](Manual.it.md) · [Polski](Manual.pl.md) · [Nederlands](Manual.nl.md)

## Contenido

1. [Descripción general](#1-descripción-general)
2. [Instalación](#2-instalación)
3. [Preparar el equipo remoto (servidor iperf3)](#3-preparar-el-equipo-remoto-servidor-iperf3)
4. [Manejo](#4-manejo)
5. [Ajustes en detalle](#5-ajustes-en-detalle)
6. [Entender los resultados](#6-entender-los-resultados)
7. [Exportación, historial y registro](#7-exportación-historial-y-registro)
8. [Línea de comandos y automatización](#8-línea-de-comandos-y-automatización)
9. [Archivos y ubicaciones](#9-archivos-y-ubicaciones)
10. [Solución de problemas](#10-solución-de-problemas)
11. [Compilación y pruebas](#11-compilación-y-pruebas)

---

## 1. Descripción general

CCNetSpeedCheck responde a dos preguntas típicas del día a día en TI:

- **«¿Qué velocidad tiene la red entre este PC y el dispositivo?»**
  Se mide con iperf3 y no depende de ningún disco.
- **«¿A qué velocidad puedo escribir y leer en el recurso compartido?»**
  Aquí DiskSpd mide el conjunto de red, protocolo SMB y almacenamiento del servidor.

Además se mide la latencia con ping. Los resultados se comparan con las velocidades Ethernet habituales y se valoran frente a la conexión esperada.

> **Consejo:** solo ambas mediciones juntas muestran dónde está el cuello de botella. Si la red es rápida pero el recurso compartido es lento, el problema está en el servidor, la configuración SMB o el antivirus. Si ambos son lentos, es la red.

## 2. Instalación

CCNetSpeedCheck no necesita instalación:

1. Descomprima el paquete y copie la carpeta donde quiera, p. ej. `C:\Herramientas\CCNetSpeedCheck\` o una memoria USB. Por motivos de licencia, iperf3 y DiskSpd no están incluidos.
2. Descargue las herramientas una vez y colóquelas en las subcarpetas preparadas:

   | Herramienta | Carpeta | Origen | Archivos necesarios |
   |---|---|---|---|
   | iperf3 | `tools\iperf3\` | <https://github.com/ar51an/iperf3-win-builds/releases> | todo el contenido de `iperf-<versión>-win64.zip`: `iperf3.exe`, `cygwin1.dll` |
   | DiskSpd | `tools\diskspd\` | <https://github.com/microsoft/diskspd/releases> | `diskspd.exe` de la carpeta `amd64` (o `x86`/`ARM64`) o todo el archivo descomprimido |

   **¿Qué compilación de iperf3?** Para CCNetSpeedCheck siempre basta la variante **sin «auth»** (`…-win64.zip`).
   - Las variantes *auth* incluyen OpenSSL para la autenticación opcional de iperf3. CCNetSpeedCheck no la usa.
   - Con *static-auth*, OpenSSL está integrado en el EXE; con *dynamic-auth* viene como DLL adicionales que también deben copiarse.
   - La variante *win7* está pensada solo para Windows 7 / Server 2008 R2.
   - Las compilaciones de iperf.fr están desactualizadas (3.1.3 de 2016) y no conocen, p. ej., `--connect-timeout`.

   Más información en [tools/README.md](../tools/README.md).

   **Orden de búsqueda:**
   1. ruta indicada en *Ajustes → Programas*
   2. **`tools\iperf3\iperf3.exe`** o **`tools\diskspd\diskspd.exe`**
   3. `tools\diskspd\amd64\diskspd.exe` (se elige la arquitectura adecuada)
   4. todavía admitidas: `tools\`, `tools\amd64\`, carpeta del programa, `..\tools\`, carpeta de trabajo
   5. todas las carpetas de `PATH`
3. Opcionalmente **portátil**: coloque un archivo `CCNetSpeedCheck.ini` (puede estar vacío) junto al programa. Los ajustes, el historial y el registro se guardan entonces en la carpeta del programa en lugar de en `%APPDATA%`.

Con *Ajustes → Programas → Comprobar versión* puede verificar si cada herramienta se encuentra y se inicia.

## 3. Preparar el equipo remoto (servidor iperf3)

La medición con iperf3 es **opcional** y está desactivada por defecto. Necesita un servidor iperf3 en el dispositivo de destino, que por defecto escucha en el puerto TCP/UDP 5201. Para pruebas sencillas de recursos compartidos no es necesario: la prueba DiskSpd mide el rendimiento a lo largo de todo el camino. iperf3 merece la pena para evaluar por separado la red y el almacenamiento.

Si iperf3 está marcado pero no hay ningún servidor accesible, **no es un error**. Las filas *Subida/Bajada* aparecen en gris como «no medido», el motivo figura en *Indicaciones*, y el ping y las pruebas del recurso compartido se ejecutan con normalidad. El código de salida no se ve afectado.

| Dispositivo | Procedimiento |
|---|---|
| **PC/servidor Windows** | Inicie también CCNetSpeedCheck allí → botón *Iniciar este PC como servidor iperf3* arriba a la derecha en la cabecera. Un nuevo clic detiene el servidor. Alternativamente, ejecute `iperf3.exe -s` en la línea de comandos. |
| **Linux** | `apt install iperf3` o `dnf install iperf3`, luego `iperf3 -s`. Para funcionamiento permanente: `systemctl enable --now iperf3`, si la distribución incluye una unidad. |
| **Synology / QNAP** | Por SSH, si iperf3 está disponible (paquete de la comunidad Synology, Entware), o como contenedor Docker, p. ej. `networkstatic/iperf3 -s`. |
| **Router / firewall** | Muchos sistemas (OPNsense, pfSense, MikroTik con contenedores) ofrecen iperf3 como paquete. |

**Firewall:** deben permitirse las conexiones entrantes en el puerto 5201. Al iniciar el servidor con el botón, CCNetSpeedCheck comprueba el firewall de Windows. Si bloquea, el programa ofrece crear las reglas adecuadas (TCP y UDP en el puerto de iperf3, solo para `iperf3.exe`; Windows solicita derechos de administrador mediante UAC). El servidor se ejecuta de forma invisible en segundo plano; sus mensajes (conexiones, resultados, errores) aparecen en la página *Registro*. Los firewalls de otros fabricantes no se comprueban. Manualmente, como administrador:

```bat
netsh advfirewall firewall add rule name="iperf3 TCP" dir=in action=allow protocol=TCP localport=5201
netsh advfirewall firewall add rule name="iperf3 UDP" dir=in action=allow protocol=UDP localport=5201
```

> Un servidor iperf3 solo atiende **una** prueba a la vez. Si hay otra medición en curso, responde «server is busy».

## 4. Manejo

### 4.1 Página «Medición»

**Destino**

| Campo | Significado |
|---|---|
| *Destino* | Nombre de host, dirección IPv4 o IPv6 del dispositivo (p. ej. `wnas`, `192.168.118.118`, `2001:db8::5`, también `[fe80::1%12]`). **El ping, iperf3 y la prueba del recurso compartido se refieren todos a este destino.** Los destinos usados recientemente están en la lista. |
| *Dirección* | Solo seleccionable para nombres de host (con una dirección IP la familia es fija): **Automático** – Windows elige la dirección como al copiar normalmente (predeterminado); **Solo IPv4** o **Solo IPv6** – la medición usa esa dirección IP; **IPv4 e IPv6 sucesivamente** – todas las mediciones se realizan una vez por familia de direcciones y los resultados aparecen uno junto a otro (marcados «v4»/«v6»). Si el destino solo tiene una familia de direcciones, solo se mide esa. |
| *Comprobar* | Comprobación rápida sin medir: resolución de nombres, ping, adaptador local con velocidad de enlace, accesibilidad del puerto iperf3 y de la ruta. Un cuadro de espera muestra el paso actual. Con destinos inaccesibles la comprobación puede tardar hasta unos 30 segundos. *Cancelar* surte efecto tras el paso actual. |
| *Rendimiento de red (iperf3, opcional)* / *Puerto* | Activa la medición con iperf3. El puerto debe coincidir con el del servidor. |
| *Medir recurso compartido del destino (DiskSpd)* | Activa la medición con DiskSpd. Indique solo el **recurso compartido** con una subcarpeta opcional, p. ej. `datos\speedtest`; se mide `\\<destino>\datos\speedtest` (con IPv6 en la notación `…ipv6-literal.net`). Una ruta pegada `\\<destino>\…` se descompone automáticamente; si apunta a otro servidor, aparece un mensaje. Una ruta local como `D:\Prueba` mide en su lugar una unidad de este PC. Se necesita permiso de escritura en la carpeta de destino. |
| *Usuario / Contraseña* | Opcional para recursos compartidos con inicio de sesión propio (p. ej. `NAS\admin`). Vacío = inicio de sesión actual de Windows. La contraseña **no** se guarda. |

**Alcance**

- *Ping / latencia*: Sí o No
- *Perfil*:

  | Perfil | iperf3 por sentido | DiskSpd por prueba | Archivo de prueba | Pings |
  |---|---|---|---|---|
  | Rápido | 5 s (+1 s omitido) | 10 s (+2 s de calentamiento) | 1 GB | 5 |
  | Estándar | 10 s (+2 s) | 20 s (+5 s) | 4 GB | 10 |
  | Exhaustivo | 30 s (+3 s) | 60 s (+10 s) | 16 GB | 30 |
  | Personalizado | valores de *Ajustes* | | | |

  Todos los demás parámetros (flujos, tamaños de bloque, pruebas …) proceden siempre de los ajustes.

Debajo del perfil se muestran el alcance y la **duración estimada**.

**Ejecución**

*Iniciar medición* ejecuta todos los pasos seleccionados uno tras otro. El botón se desactiva de inmediato. Se muestran la barra de progreso, el paso actual y el tiempo transcurrido y restante. El gráfico se actualiza tras cada paso. *Cancelar* detiene inmediatamente la prueba en curso. Aun así se elimina el archivo de prueba y se desconecta una unidad conectada temporalmente.

Orden de los pasos (con *IPv4 e IPv6 sucesivamente*, una vez por familia de direcciones):
1. Resolver el destino, determinar el adaptador local
2. Ping
3. Subida iperf3, luego bajada iperf3
4. Preparar el recurso compartido:
   - conectar una unidad si es necesario
   - comprobar carpeta, espacio libre y permiso de escritura
5. DiskSpd: escritura secuencial (crea el archivo de prueba), lectura secuencial, escritura aleatoria, lectura aleatoria
6. Eliminar el archivo de prueba, desconectar la unidad

Si falla la conexión iperf3, se omite el segundo sentido. Si no puede crearse el archivo de prueba, también se descartan las demás pruebas DiskSpd. Así no se pierde tiempo.

### 4.2 El gráfico

- **Esperado (arriba a la derecha en la cabecera del gráfico):** referencia para la valoración, por defecto **1 Gbit/s**. Puede elegir de 10 Mbit/s a 40 Gbit/s o *Automático*. *Automático* usa la velocidad de enlace del adaptador local por el que se llega al destino. Si no puede determinarse, se estima. Se puede cambiar en cualquier momento: antes, durante o después de una medición, también para una medición cargada del historial. La valoración, el gráfico, las indicaciones y las exportaciones se recalculan al instante.
- **Cabecera:** destino, dirección IP, hora, adaptador local, conexión esperada (con su origen) y recurso compartido.
- **Velocímetro:** mejor rendimiento de la medición. Los valores de red tienen prioridad; si no, se usa el mejor valor secuencial del recurso compartido. La escala es logarítmica (1 M … 10 G). El triángulo azul marca la conexión esperada. Sin valor, la aguja reposa en gris al inicio de la escala.
- **Valoración:**
  - nivel y porcentaje de lo esperado
  - nivel alcanzado (p. ej. «Gigabit Ethernet alcanzado – 40 % de 2,5 Gbit/s»)
  - subida/bajada, ping
  - indicaciones automáticas
- **Barras de comparación:** todos los rendimientos en escala logarítmica. Líneas discontinuas marcan 10 Mbit/s, 100 Mbit/s, 1 Gbit/s, opcionalmente 2,5/5/7,5 Gbit/s, 10 Gbit/s y – en cuanto la escala llega a 100 Gbit/s – 40 Gbit/s. Si las etiquetas están demasiado juntas, una pasa a la segunda fila o se omite; la línea se mantiene. La línea azul representa la conexión esperada. A la derecha figuran Mbit/s, MB/s y porcentaje; para accesos aleatorios, IOPS y latencia.

El color de las barras indica la valoración (véase la [sección 6](#6-entender-los-resultados)). Los accesos aleatorios aparecen en azul neutro. Los resultados de DiskSpd se denominan «Recurso compartido: …» (o «Unidad: …» con una ruta local).

## 5. Ajustes en detalle

Todos los cambios se aplican de inmediato a la siguiente medición. Se guardan automáticamente al salir. *Guardar ajustes* los escribe al instante, *Descartar cambios* recarga el estado guardado y *Predeterminados* restablece todo excepto destinos, rutas de programas e idioma.

### 5.1 iperf3

| Ajuste | Predeterminado | Explicación |
|---|---|---|
| Duración por sentido | 10 s | `-t`; solo efectivo en el perfil *Personalizado* |
| Omitir arranque | 2 s | `-O`; de lo contrario el «slow start» de TCP distorsiona las mediciones cortas |
| Flujos paralelos | 4 | `-P`; a partir de 1 Gbit/s un solo flujo a menudo no llena el enlace (CPU, tamaño de ventana). Use 1 flujo para una impresión de «copiar un archivo». |
| Sentidos | Subida + bajada | Subida = este PC envía; bajada = el dispositivo envía (`-R`) |
| Protocolo | TCP | UDP envía a velocidad fija y proporciona jitter y pérdida de paquetes |
| UDP Mbit/s | 1000 | velocidad objetivo **total**; se reparte entre los flujos (`-b` por flujo) |
| Tamaño de ventana TCP | vacío | `-w`, p. ej. `1M` para latencias altas (WAN/VPN) |
| Tiempo de conexión | 3000 ms | `--connect-timeout` (iperf3 3.8 o posterior); 0 para versiones anteriores |
| Parámetros extra | – | se añaden sin cambios, p. ej. `-Z` (zero copy), `-l 64K` |

La versión de IP resulta de la elección de *Dirección* en la página *Medición*.

### 5.2 DiskSpd

| Ajuste | Predeterminado | Explicación |
|---|---|---|
| Tamaño del archivo de prueba | 4096 MB | perfil *Personalizado*. Debe ser bastante **mayor que la RAM del servidor**. Si no, la prueba de lectura mide la caché RAM del servidor. |
| Duración por prueba | 20 s | `-d` |
| Calentamiento | 5 s | `-W`, no se contabiliza |
| Caché | Sin caché + escritura directa (`-Sh`) | `-Sh`: realista, cada escritura debe ser confirmada por el servidor. `-Su`: solo se desactiva la caché local de Windows. *Con caché*: suele dar valores poco realistas. |
| Secuencial: bloque / cola / hilos | 1024 KB / 8 / 1 | copia típica de archivos grandes (`-s`; con más de un hilo `-si`, para que los hilos compartan un flujo secuencial) |
| Aleatorio: bloque / cola / hilos | 4 KB / 32 / 4 | muchos accesos pequeños, p. ej. base de datos o PST de Outlook (`-r`) |
| Pruebas | Escritura sec., lectura sec., lectura aleatoria | La escritura aleatoria es opcional porque carga mucho el almacenamiento |
| Escribir datos aleatorios | activado | `-Z`; evita valores inflados con compresión/deduplicación |
| Eliminar el archivo de prueba | activado | Desactívelo si se realizan varias mediciones seguidas. El archivo se vuelve a crear la próxima vez. |
| Conectar ruta UNC como unidad | desactivado | Desactivado (predeterminado): DiskSpd mide directamente por la ruta UNC; con usuario/contraseña se establece una conexión sin letra de unidad que se elimina después. Activado: `\\servidor\recurso` se conecta temporalmente a una letra libre y se desconecta después; normalmente no es necesario. |
| Parámetros extra | – | p. ej. `-D500` (estadísticas cada 500 ms), `-g100M` (limitación) |

> **Nota de seguridad:** el archivo de prueba se llama `CCNSC_<nombre del equipo>_test.dat`. Solo se elimina este archivo; los demás archivos de la carpeta de destino no se modifican. Aun así, la carpeta de destino debería estar pensada para pruebas (p. ej. `\\servidor\datos\_speedtest`).

### 5.3 Ping y general

| Ajuste | Predeterminado | Explicación |
|---|---|---|
| Número de pings | 10 | perfil *Personalizado* |
| Tiempo de espera del ping | 1000 ms | |
| Guardar los resultados en el historial automáticamente | activado | |
| Abrir el informe HTML tras guardarlo | activado | |
| Líneas de referencia de 2,5/5/7,5 Gbit/s | activado | niveles multi-gig en el gráfico, el texto de nivel y la tabla de comparación |
| Escala del gráfico hasta | Automático | *Automático*: hasta 10 Gbit/s, hasta 100 Gbit/s con valores o expectativas más altos. *10 Gbit/s*: escala fija. *100 Gbit/s*: línea de 40 Gbit/s siempre visible, rangos bajos algo comprimidos. |
| CSV con coma decimal | activado | para Excel en español/alemán; desactivado = punto decimal |
| Idioma | Automático | al final de la página *Ajustes*, véase 5.5 |

### 5.4 Valoración

| Ajuste | Predeterminado |
|---|---|
| «Muy bueno» a partir de | 85 % de la expectativa neta |
| «Bueno» a partir de | 60 % |
| «Regular» a partir de | 35 %, por debajo «Bajo» |
| Eficiencia TCP neta | 95 % del nominal |

### 5.5 Idioma

CCNetSpeedCheck es multilingüe. Están integrados **alemán, inglés, francés, español, italiano, polaco** y **neerlandés**.

- **Automático (predeterminado):** se usa el idioma de visualización de Windows. Para idiomas sin traducción aparece la interfaz en inglés.
- **Fijar manualmente:** *Ajustes → Idioma / Language*. El cambio se guarda y surte efecto tras reiniciar; CCNetSpeedCheck ofrece el reinicio directamente.
- **Línea de comandos:** `/lang=de|en|fr|es|it|pl|nl|auto` (también se guarda).
- **INI:** `[General] Language=auto|de|en|fr|es|it|pl|nl`

El idioma también determina el formato de números y fechas en la interfaz, el informe y el resumen de texto (p. ej. español `1.234,5` / `06/12/2026`, inglés `1,234.5` / `2026-12-06`). El separador decimal del CSV se sigue controlando con *CSV con coma decimal*. *Abrir manual* muestra el manual en el idioma de la interfaz; si falta el archivo junto al programa, se abre la versión de GitHub.

**Añadir otro idioma:** copie `lang\templates\en.lng` como `lang\<código>.lng` (p. ej. `lang\pt.lng`) junto al programa y adáptelo:

```
@Code=pt
@Name=Português
@LangIds=16            identificador de idioma principal de Windows (hex), varios separados por comas
@Decimal=,
@Thousands=.           (se permiten espacios)
@DateFormat=dd/MM/yyyy
ui.tab.measure=Medição
…
```

`%1`, `%2` … son marcadores de posición, `\n` es un salto de línea. Las entradas que faltan se muestran en inglés. Un archivo `.lng` de un idioma integrado en `lang\` sustituye textos integrados concretos. Guarde el archivo en UTF-8. Las traducciones son bienvenidas en el proyecto.

Las entradas del historial ya guardadas conservan las etiquetas del idioma en que se midieron.

## 6. Entender los resultados

### 6.1 Neto en lugar de bruto

Un enlace gigabit nunca transfiere 1000 Mbit/s de **datos útiles**. Las tramas Ethernet, el preámbulo, los intervalos entre tramas y las cabeceras IP y TCP cuestan alrededor de un 5 % con MTU 1500. En Windows (sin marcas de tiempo TCP) son posibles como máximo unos **950 Mbit/s ≈ 119 MB/s**. CCNetSpeedCheck valora frente a este valor neto (eficiencia TCP neta 95 %). Si una medición alcanza 950 Mbit/s, muestra «100 % – Muy bueno». Los valores hasta el 105 % se consideran tolerancia de medición y se muestran como 100 %; solo por encima aparece el porcentaje real, con la indicación de que la expectativa probablemente es demasiado baja.

| Nominal | TCP neto ≈ | ≈ MB/s |
|---|---|---|
| 10 Mbit/s | 9,5 Mbit/s | 1,2 |
| 100 Mbit/s | 95 Mbit/s | 11,9 |
| 1 Gbit/s | 950 Mbit/s | 119 |
| 2,5 Gbit/s | 2,38 Gbit/s | 297 |
| 5 Gbit/s | 4,75 Gbit/s | 594 |
| 7,5 Gbit/s | 7,13 Gbit/s | 891 |
| 10 Gbit/s | 9,5 Gbit/s | 1.188 |
| 40 Gbit/s | 38 Gbit/s | 4.750 |

### 6.2 Niveles de valoración

| Color | Nivel | Significado |
|---|---|---|
| 🟢 verde | Muy bueno (≥ 85 %) | El enlace se aprovecha prácticamente al máximo. |
| 🟢 verde claro | Bueno (≥ 60 %) | correcto, ligeras reservas |
| 🟡 amarillo | Regular (≥ 35 %) | claramente por debajo de sus posibilidades |
| 🔴 rojo | Bajo (< 35 %) | problema evidente |
| 🔵 azul | sin valorar | accesos aleatorios (IOPS) – dependen del almacenamiento, no del enlace |

El ping se valora por separado:

| Ping medio | Nivel |
|---|---|
| ≤ 1 ms sin pérdida | muy bueno (LAN) |
| ≤ 5 ms | bueno |
| ≤ 30 ms | regular (WAN/VPN) |
| por encima o ≥ 5 % de pérdida | bajo |

### 6.3 Patrones típicos

| Observación | Posible causa |
|---|---|
| ≈ 950 Mbit/s con un adaptador de 10 Gbit/s («Bajo», indicación «coincide casi exactamente con 1 Gbit/s») | Un tramo del camino solo funciona a 1 Gbit/s: puerto/enlace ascendente del switch, el equipo remoto (NAS) o su tarjeta de red. Si es intencionado, elija 1 Gbit/s como *Esperado*; la valoración se hace entonces frente a ese camino. |
| ≈ 95 Mbit/s en lugar de 950 Mbit/s | El puerto o el cable solo negoció 100 Mbit/s (hilos rotos, switch antiguo, ahorro de energía) |
| Subida ≠ bajada (> 30 %) | Discordancia de dúplex, controlador/offloading, Wi-Fi, carga de CPU en un lado |
| Muchas retransmisiones | Pérdida de paquetes: cable, búferes del switch, problemas de MTU, camino saturado |
| Red rápida, recurso compartido lento | Almacenamiento (HDD/RAID), firma/cifrado SMB, antivirus, servidor ocupado |
| Lectura más rápida de lo posible (p. ej. 3 Gbit/s por 1 Gbit/s) | Archivo de prueba menor que la caché del servidor – aumentar el archivo de prueba |
| Escritura mucho más lenta que la lectura | Escritura directa (`-Sh`) en almacenamiento sin caché de escritura, RAID de paridad, discos SMR |
| Valores muy variables | Wi-Fi, carga paralela, ahorro de energía – medir varias veces, perfil *Exhaustivo* |

Más información: [Metodología](Methodology.es.md).

## 7. Exportación, historial y registro

- **Informe HTML:** un único archivo con datos clave, gráfico (incrustado), tabla de resultados, indicaciones, tabla de comparación y parámetros de medición (solo de las herramientas realmente usadas), incluidas las líneas de comandos. Adecuado para archivar, imprimir y enviar.
- **Gráfico como PNG:** el gráfico a 980 × 700 píxeles
- **Copiar texto:** resumen compacto para tickets/correos
- **Exportar CSV:** todos los valores de la medición actual
- **Historial:** cada medición finalizada se añade a `CCNetSpeedCheck_Verlauf.csv`.
  - *Mostrar medición* (o doble clic) vuelve a cargar una medición anterior en el gráfico. Después puede exportarse de nuevo.
  - *Abrir CSV* abre el archivo, p. ej. en Excel para comparaciones antes/después.
- **Registro:** cada paso con la hora, las líneas de comandos exactas y, opcionalmente, la salida en bruto completa de iperf3/DiskSpd. Además puede escribirse en `CCNetSpeedCheck.log`. **Ctrl+A** selecciona todo el registro, p. ej. para copiarlo en un ticket. Aquí también aparecen los mensajes de un servidor iperf3 en ejecución.

## 8. Línea de comandos y automatización

```
CCNetSpeedCheck.exe [opciones]

/host=<nombre|IP>     Destino: nombre de host, dirección IPv4 o IPv6
/share=<ruta>         Recurso compartido en el destino (p. ej. datos\prueba) o ruta local (activa DiskSpd)
/ip=<auto|4|6|both>   Dirección para nombres de host (both = IPv4 e IPv6 sucesivamente)
/user=<usuario>       Usuario para el recurso compartido
/pass=<contraseña>    Contraseña (atención: visible en la lista de procesos)
/port=<n>             Puerto de iperf3
/profile=<quick|standard|thorough|custom>
/expected=<Mbit/s>    Conexión esperada (0 = automático)
/lang=<auto|de|en|fr|es|it|pl|nl>   Idioma de la interfaz (se guarda)
/ping /noping  /iperf /noiperf  /disk /nodisk  /tcp /udp
/run                  Iniciar la medición de inmediato
/report=<archivo.html> Guardar el informe HTML tras la medición
/csv=<archivo.csv>    Añadir los resultados al archivo CSV (se crea si es necesario)
/exit                 Salir tras la medición (solo junto con /run)
/?                    Mostrar la ayuda
```

**Códigos de salida:**

| Código | Significado |
|---|---|
| 0 | todo correcto |
| 1 | al menos una medición falló (un servidor iperf3 inaccesible no cuenta) |
| 2 | cancelado |
| 3 | entrada no válida |

Los valores de la línea de comandos se guardan como «usados recientemente», igual que las entradas en la interfaz.

Ejemplo de medición de aceptación de varias sedes mediante un archivo por lotes:

```bat
@echo off
setlocal enabledelayedexpansion
for %%H in (nas-central nas-sucursal1 nas-sucursal2) do (
  start /wait "" CCNetSpeedCheck.exe /host=%%H /share=speedtest /profile=standard /run ^
        /report=C:\Aceptacion\%%H.html /csv=C:\Aceptacion\todos.csv /exit
  echo %%H: codigo de salida !errorlevel!
)
```

## 9. Archivos y ubicaciones

| Archivo | Ubicación (predeterminada) | Ubicación (portátil) |
|---|---|---|
| Ajustes `CCNetSpeedCheck.ini` | `%APPDATA%\CITRO Computer\CCNetSpeedCheck\` | carpeta del programa |
| Historial `CCNetSpeedCheck_Verlauf.csv` | igual que arriba | carpeta del programa |
| Registro `CCNetSpeedCheck.log` (opcional) | igual que arriba | carpeta del programa |
| Archivo de prueba `CCNSC_<PC>_test.dat` | en la carpeta de destino elegida (solo durante la medición) | |
| Idiomas adicionales `lang\<código>.lng` | carpeta del programa | carpeta del programa |

`CCNetSpeedCheck.ini.example` muestra todas las claves con sus valores predeterminados.

## 10. Solución de problemas

| Mensaje / síntoma | Solución |
|---|---|
| *No se encontró iperf3.exe* | Copie los archivos en `tools\iperf3\` (o `diskspd.exe` en `tools\diskspd\`) o indique la ruta en los ajustes; pruebe con *Comprobar versión*. |
| *Comprobar versión* no muestra salida | Falta una DLL junto a `iperf3.exe`: `cygwin1.dll`, con *dynamic-auth* también las DLL de OpenSSL. Copie todo el contenido del archivo. |
| Indicación *Ningún servidor iperf3 … accesible* | No es un error: en el dispositivo no se ejecuta `iperf3 -s` (u otro puerto, o un firewall lo bloquea). Inicie iperf3 allí o desmarque *Rendimiento de red (iperf3, opcional)*. Los detalles están en el registro. |
| El servidor iperf3 funciona, pero no hay conexión | Firewall en el dispositivo o intermedio; permita el puerto 5201 TCP (con UDP también UDP). En un PC con Windows y el botón de servidor, CCNetSpeedCheck ofrece crear las reglas. |
| *server is busy* | Ya hay una prueba en curso en el servidor; espere un momento. |
| *unrecognized option --connect-timeout* | iperf3 anterior a 3.8: ponga el tiempo de conexión a 0 o actualice iperf3. |
| Acceso al recurso compartido por dirección IP rechazado (dirección *Solo IPv4/IPv6*) | Con una familia de direcciones fija, la conexión usa la dirección IP; Kerberos no es posible y Windows usa NTLM. Si NTLM está bloqueado en la red, elija *Automático* o introduzca usuario/contraseña. |
| *Error 1219* al conectar el recurso compartido | Ya existe una conexión al servidor con otro usuario. Mida sin usuario o elimine la conexión existente (`net use \\servidor\recurso /delete`). |
| *Error 1326 / contraseña incorrecta* | Introduzca el usuario como `SERVIDOR\usuario` o `DOMINIO\usuario`. |
| *Sin permiso de escritura* | Elija una carpeta de destino con permiso de escritura. |
| *Espacio libre insuficiente* | Reduzca el archivo de prueba (perfil *Rápido* o *Personalizado*). |
| Adaptador local «desconocido» | No es posible la consulta WMI (p. ej. derechos restringidos, adaptador VPN). La expectativa se estima entonces, o fíjela explícitamente en *Esperado*. |
| Ping «sin respuesta», iperf3 funciona | El firewall del dispositivo bloquea ICMP; no es crítico. |
| Wi-Fi: expectativa p. ej. «866 Mbit/s» | Windows indica la velocidad bruta de radio. El Wi-Fi suele alcanzar solo un 50–70 % neto; es mejor elegir una expectativa fija. |

Para cualquier problema ayuda el **registro** con las líneas de comandos exactas. También pueden ejecutarse manualmente en un símbolo del sistema para contrastar.

## 11. Compilación y pruebas

- **Compilar:** abra `CCNetSpeedCheck.au3` en SciTE y compile con F7 (AutoIt3Wrapper). Las directivas establecen versión de archivo, versión de producto, descripción, copyright, nombre del producto, empresa e idioma 1031 en las propiedades del archivo.
  - Para una nueva versión, aumente `Res_Fileversion` y `Res_ProductVersion` **juntos** y ajuste `$CCNSC_VERSION_SRC` en `include\CCNSC_Globals.au3`.
  - `Res_Fileversion_AutoIncrement=y` solo aumentaría la versión de archivo; la versión de producto se quedaría atrás.
- **Textos de idioma:** la fuente son los archivos `lang\*.lng`. Tras modificarlos, ejecute `AutoIt3.exe _genlang.au3`; genera `include\CCNSC_LangData.au3`, que integra todos los idiomas en el EXE. La autoprueba comprueba en cada idioma las claves que faltan y los marcadores de posición, y avisa si los datos integrados son más antiguos que los archivos `.lng` (entonces vuelva a ejecutar `_genlang.au3`).
- **Paquetes de versión:** `AutoIt3.exe _release.au3` genera los datos de idioma, comprueba (Au3Check, autoprueba), compila y empaqueta en `release\<versión>\`:
  - `CCNetSpeedCheck_<versión>.zip` – programa (las herramientas de medición no se incluyen)
  - `SHA256SUMS.txt`

  Opciones: `/nozip`, `/nocompile`, `/notests`, `/sign="<comando con %1>"`, `/nosign`, `/out=<carpeta>`. Para empaquetar se usa 7-Zip, si no `tar.exe` de Windows, si no PowerShell.
  El EXE se firma **antes** de empaquetar, para que el ZIP y `SHA256SUMS.txt` contengan el archivo firmado. El comando de firma procede de `/sign=`, de la variable de entorno `CCNSC_SIGN` o de `_release.local.ini` (`[Release]` `Sign=<comando con %1>`, fuera del repositorio). Sin comando, el script se detiene para poder firmar el EXE a mano; después comprueba que exista una firma.
- **Comprobación de sintaxis:** `Au3Check.exe -d -w 1 -w 2 -w 3 -w 4 -w 5 -w 6 -w 7 CCNetSpeedCheck.au3`
- **Autoprueba:** `AutoIt3.exe tests\CCNSC_Tests.au3` comprueba sin red:
  - análisis de iperf3 (TCP/UDP/errores) y DiskSpd (éxito/errores)
  - formato, valoración y líneas de comandos
  - gráfico, informe HTML y CSV
  - funciones auxiliares de destino/familia de direcciones y firewall
  - todos los idiomas (completos, marcadores de posición, datos integrados actualizados)

  Los resultados quedan después en `tests\output\`.
