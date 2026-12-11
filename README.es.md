# CCNetSpeedCheck

🌐 [Deutsch](README.de.md) · [English](README.md) · [Français](README.fr.md) · [Español](README.es.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Nederlands](README.nl.md)

**¿Qué velocidad tiene realmente la conexión con un dispositivo?**
CCNetSpeedCheck mide el rendimiento de red con **iperf3** y la velocidad de lectura/escritura en recursos compartidos o unidades con **Microsoft DiskSpd**. También comprueba la latencia mediante ping. Todos los resultados se comparan gráficamente con las velocidades de red habituales **10 Mbit/s, 100 Mbit/s, 1 Gbit/s, (2,5/5/7,5 Gbit/s), 10 Gbit/s y 40 Gbit/s** y se valoran.

![Interfaz](docs/images/gui_es.png)

## Funciones

- **Rendimiento de red (iperf3, opcional):** subida y bajada por separado, TCP o UDP (con jitter y pérdida de paquetes), varios flujos en paralelo. Se omite la fase de arranque; se evalúa la velocidad realmente recibida. La medición necesita un servidor iperf3 en el dispositivo y por eso está desactivada por defecto. Si no hay ningún servidor accesible, solo aparece una indicación, no un error.
- **Un único destino para todo:** nombre de host, dirección IPv4 o IPv6; ping, iperf3 y la prueba del recurso compartido se refieren todos a él. Para nombres de host, a elegir: automático, solo IPv4, solo IPv6 o ambos sucesivamente para una comparación directa.
- **Prueba de recurso compartido/unidad (DiskSpd):** escritura/lectura secuencial (archivos grandes) y escritura/lectura aleatoria (IOPS 4K). La prueba se ejecuta sin caché de Windows y con datos aleatorios contra la compresión/deduplicación. Las rutas UNC pueden conectarse temporalmente como unidad, opcionalmente con usuario y contraseña. El archivo de prueba se elimina automáticamente después.
- **Ping:** media/mín./máx. y pérdida de paquetes.
- **Evaluación gráfica:**
  - velocímetro con escala logarítmica (1 Mbit/s a 10 Gbit/s, hasta 100 Gbit/s si es necesario o por ajuste)
  - gráfico de barras de todos los resultados con líneas de referencia para las velocidades habituales
  - marca de la conexión esperada
- **Valoración:** frente a la *conexión esperada*. Por defecto 1 Gbit/s; alternativamente un valor fijo de 10 Mbit/s a 40 Gbit/s o automáticamente a través del adaptador de red usado para llegar al destino. Se aplican valores netos: 1 Gbit/s ≈ 950 Mbit/s de datos útiles TCP. La conexión esperada se puede cambiar en cualquier momento, también durante o después de la medición, y la valoración se actualiza al instante.
- **Indicaciones automáticas:** p. ej. fuerte asimetría subida/bajada, muchas retransmisiones TCP, pérdida de paquetes, recurso compartido mucho más lento que la red, adaptador más lento de lo esperado, cuello de botella en una velocidad estándar inferior.
- **Perfiles:** Rápido, Estándar, Exhaustivo o Personalizado. La duración estimada se muestra de antemano.
- **Exportación:** informe HTML (un archivo con el gráfico incrustado), gráfico PNG, CSV y resumen de texto para tickets/correos.
- **Historial:** cada medición se guarda en un archivo CSV y puede volver a mostrarse en cualquier momento.
- **Modo servidor iperf3:** con un clic este PC se convierte en el equipo remoto para otros ordenadores. El servidor se ejecuta de forma invisible en segundo plano y sus mensajes aparecen en el registro. Antes se comprueba el firewall de Windows; si bloquea, CCNetSpeedCheck ofrece crear las reglas adecuadas.
- **Línea de comandos:** automatizable, p. ej. para mediciones de aceptación o de antes/después con informe y código de salida.
- **Multilingüe:** alemán, inglés, francés, español, italiano, polaco y neerlandés integrados. El idioma sigue automáticamente a Windows y puede fijarse en *Ajustes → Idioma* o con `/lang=`. Más idiomas mediante `lang\<código>.lng`.
- Funciona de forma **portátil** (INI junto al programa) o con los datos en `%APPDATA%`.

## Inicio rápido

Descargue `CCNetSpeedCheck_<versión>.zip` de la [página de versiones](https://github.com/citrocom/CCNetSpeedCheck/releases) y descomprímalo donde quiera, p. ej. en `C:\Herramientas\CCNetSpeedCheck\` o en una memoria USB. Por motivos de licencia, iperf3 y DiskSpd **no están incluidos**; son gratuitos y solo hay que copiarlos una vez (paso 1).

1. **Proporcionar las herramientas**: las carpetas ya están preparadas (detalles en [tools/README.md](tools/README.md)).
   - `tools\iperf3\`: contenido de `iperf-<versión>-win64.zip` (`iperf3.exe` + `cygwin1.dll`) de <https://github.com/ar51an/iperf3-win-builds/releases>. Basta la variante **sin** «auth».
   - `tools\diskspd\`: `diskspd.exe` de `DiskSpd.zip` (carpeta `amd64`) de <https://github.com/microsoft/diskspd/releases>
2. **Medir:** inicie CCNetSpeedCheck, introduzca el destino (nombre de host, dirección IPv4 o IPv6) y el recurso compartido en él (p. ej. `datos\prueba`) y haga clic en *Iniciar medición*. Por defecto se ejecutan el ping y la prueba del recurso compartido.
3. **Opcional – rendimiento de red puro:** inicie `iperf3 -s` en el dispositivo (NAS, servidor Linux o un segundo PC; en un PC basta el botón *Iniciar este PC como servidor iperf3*) y marque *Rendimiento de red (iperf3, opcional)* en CCNetSpeedCheck.

El [manual](docs/Manual.es.md) detallado describe todos los ajustes, la línea de comandos y la solución de problemas. Los fundamentos de la medición y la valoración están en la [Metodología](docs/Methodology.es.md).

## Línea de comandos (ejemplo)

```bat
CCNetSpeedCheck.exe /host=nas01 /share=datos\prueba /profile=quick /run /report=C:\Informes\nas01.html /exit
```

Códigos de salida: `0` = OK (también si no había ningún servidor iperf3 accesible), `1` = al menos una medición falló, `2` = cancelado, `3` = entrada no válida.

## Estructura del proyecto y compilación

Véase la [versión inglesa](README.md#project-structure) y el capítulo 11 del [manual](docs/Manual.es.md#11-compilación-y-pruebas).

## Requisitos

- Windows 10/11 o Windows Server 2016 o posterior
- Para medir: iperf3 (se recomienda 3.8 o posterior) y DiskSpd (2.0.21 o posterior)
- Para compilar: AutoIt 3.3.16 o posterior con SciTE4AutoIt3 (AutoIt3Wrapper)

## Licencia

Copyright © 2026 Markus Debus, CITRO Computer

Este programa es software libre bajo la **GNU General Public License v3.0 o posterior** (`GPL-3.0-or-later`). Según el §7(b) se aplica una condición adicional: deben mencionarse el proyecto y su autor. Detalles en [LICENSE](LICENSE) y [NOTICE](NOTICE).

iperf3 (BSD-3-Clause, ESnet/LBNL), la DLL de Cygwin (LGPL-3.0-or-later) y DiskSpd (Microsoft; código fuente MIT, binarios bajo los términos de licencia de Microsoft) son programas independientes. No forman parte de este repositorio y solo se ejecutan como procesos separados. No están incluidos en el paquete de versión; el usuario los descarga de sus fuentes oficiales.
