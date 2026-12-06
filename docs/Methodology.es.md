# Metodología de medición

🌐 [Deutsch](Messmethodik.md) · [English](Methodology.md) · [Français](Methodology.fr.md) · [Español](Methodology.es.md) · [Italiano](Methodology.it.md) · [Polski](Methodology.pl.md) · [Nederlands](Methodology.nl.md)

Este documento explica **qué** mide CCNetSpeedCheck, **cómo** se obtienen los valores mostrados y **dónde están los límites** de la medición.

## 1. Unidades

| Unidad | Definición | Uso |
|---|---|---|
| Mbit/s | 1.000.000 bits por segundo (decimal) | valor principal, habitual para velocidades de red |
| Gbit/s | 1.000 Mbit/s | a partir de 1.000 Mbit/s |
| MB/s | 1.000.000 bytes/s = Mbit/s ÷ 8 | valor secundario, coincide con lo que se muestra al copiar |
| MiB/s | 1.048.576 bytes/s | valor bruto de DiskSpd; conversión: MiB/s × 8,388608 = Mbit/s |
| IOPS | operaciones de entrada/salida por segundo | accesos aleatorios |

> El Explorador de Windows muestra «MB/s» en unidades binarias (MiB/s). Por eso sus valores son aprox. un 5 % menores que los MB/s de CCNetSpeedCheck.

## 2. Rendimiento de red (iperf3)

Llamada (ejemplo, perfil *Estándar*):

```
iperf3 -c <destino> -p 5201 -t 10 -O 2 -P 4 [-R] --connect-timeout 3000 -J
```

- `-t 10`: medir durante 10 segundos.
- `-O 2`: se descartan los 2 primeros segundos. Durante el «slow start» de TCP la velocidad aún no se ha estabilizado.
- `-P 4`: cuatro conexiones TCP en paralelo. A partir de aprox. 1 Gbit/s, un solo flujo a menudo no alcanza el límite de la línea. Las causas son la carga de un núcleo de CPU, el tamaño de ventana o la latencia. Para la pregunta «¿A qué velocidad se copia *un* archivo?» puede configurar 1 flujo.
- `-R`: sentido inverso. El servidor envía y este PC recibe (**descarga**).
- `-J`: salida JSON que se puede analizar de forma fiable.

Con la elección de dirección *Solo IPv4*, *Solo IPv6* o *IPv4 e IPv6 sucesivamente*, iperf3 recibe directamente la dirección IP correspondiente; con *Automático* se pasa el nombre de host y Windows elige la dirección.

**Valor evaluado:** `end.sum_received.bits_per_second`, es decir, la velocidad de datos útiles que llegó al receptor. Además se guardan la velocidad de envío (`sum_sent`) y las retransmisiones TCP.

**Modo UDP** (`-u -b <velocidad>`): el emisor envía a una velocidad fija y sin control de flujo. Se obtiene:
- la velocidad de recepción
- el **jitter**: variación del tiempo de tránsito de los paquetes
- la **pérdida de paquetes** en %

UDP sirve para mostrar pérdidas con una carga determinada, p. ej. para VoIP o vídeo. Si la velocidad objetivo supera la capacidad del enlace, las pérdidas aumentan inevitablemente. La velocidad total configurada se reparte por igual entre los flujos, porque iperf3 interpreta `-b` por flujo.

## 3. Rendimiento del recurso compartido / unidad (DiskSpd)

Cuatro tipos de prueba:

| Prueba | Parámetros (predeterminados) | Equivalente cotidiano |
|---|---|---|
| Escritura secuencial | `-b1024K -o8 -t1 -s -w100` | copiar archivos grandes, escribir copias de seguridad |
| Lectura secuencial | `-b1024K -o8 -t1 -s -w0` | abrir archivos grandes, restauración |
| Escritura aleatoria | `-b4K -o32 -t4 -r -w100` | bases de datos, muchos archivos pequeños |
| Lectura aleatoria | `-b4K -o32 -t4 -r -w0` | iniciar programas desde la red, PST de Outlook, bases de datos |

Parámetros comunes:

- `-c<tamaño>M` (solo en la primera prueba): se crea el archivo de prueba. DiskSpd escribe el archivo completo una vez; a través de la red esto tarda lo correspondiente con archivos grandes.
- `-d` / `-W`: duración y tiempo de calentamiento que no se contabiliza.
- `-Sh`: sin caché de archivos de Windows y con escritura directa (write-through). Una escritura solo cuenta como hecha cuando el servidor la confirma. Es la medición más honesta. Sin esta opción, la lectura mide en parte la RAM del cliente.
- `-Z<n>K`: el búfer de escritura se llena con datos aleatorios. De lo contrario, un almacenamiento con compresión o deduplicación (p. ej. ZFS, deduplicación de Windows, algunos NAS) apenas escribiría los ceros.
- `-s` / `-si`: acceso secuencial. Con más de un hilo se usa `-si` (desplazamiento compartido), para que todos los hilos compartan un único flujo secuencial en lugar de leer cada uno el archivo desde el principio.
- `-L`: registrar latencias (media y desviación estándar).

**Valores evaluados:** se evalúa la primera línea `total:` de la tabla «Total IO»:

- MiB/s (convertido a Mbit/s)
- E/S por segundo
- latencia media y desviación estándar

### Qué mide DiskSpd a través de un recurso compartido

El valor es el **rendimiento de extremo a extremo** de los siguientes eslabones:

1. Cliente: CPU, adaptador de red, cliente SMB
2. Red: cables, switches, routers, VPN
3. Servidor: servidor SMB incl. firma/cifrado, antivirus
4. Almacenamiento: sistema de archivos, RAID, discos/SSD, caché

El eslabón más lento determina el resultado. La comparación con iperf3 muestra si el cuello de botella es la red (eslabón 2) o el resto de la cadena.

Con una elección de dirección fija, el recurso compartido se direcciona mediante la dirección IP (para IPv6 en la notación `…ipv6-literal.net`). Windows usa entonces NTLM en lugar de Kerberos.

### Límites

- **Caché del servidor:** si el archivo de prueba es más pequeño que la RAM libre del servidor, DiskSpd lee en parte desde su caché tras la escritura. El valor de lectura resulta entonces demasiado alto. Solución: perfil *Exhaustivo* (16 GB) o un tamaño de archivo de prueba propio.
- **Los accesos aleatorios** miden el almacenamiento (IOPS, latencia), no el enlace. Por eso no se valoran frente a la conexión esperada y se muestran en azul neutro.
- **Las unidades locales** (`D:\`) también se pueden medir. La comparación con las velocidades de red es entonces solo orientativa.

## 4. Ping

Para IPv4, AutoIt envía solicitudes de eco ICMP con 200 ms de intervalo; para IPv6 se usa `ping.exe -6` de Windows en cada solicitud (el ping de AutoIt solo admite IPv4). El tiempo de ida y vuelta se entrega en milisegundos enteros, por eso aparece «< 1 ms» en valores típicos de LAN. Si el dispositivo de destino bloquea ICMP, el ping falla sin que la conexión se vea afectada.

## 5. Conexión esperada

Orden de determinación:

1. **Valor predefinido** en la página *Medición* (10 Mbit/s … 40 Gbit/s), **por defecto 1 Gbit/s**
2. **Adaptador local** (solo con *Automático*): Windows determina con `GetBestInterfaceEx` la interfaz por la que se enruta la dirección de destino (IPv4 o IPv6). Su velocidad negociada procede de WMI (`Win32_NetworkAdapter.Speed`).
3. **Estimación:** la velocidad estándar más baja cuyo valor neto cubre el mejor resultado

El adaptador local solo informa del **primer tramo** del camino. Si sigue un tramo más lento (switch de 100 Mbit, puente Wi-Fi, VPN), la valoración «Bajo» es precisamente la indicación deseada.

## 6. Valoración y nivel

```
expectativa neta = conexión esperada × eficiencia TCP (por defecto 95 %)
porcentaje       = resultado ÷ expectativa neta
```

| Porcentaje | Nivel |
|---|---|
| ≥ 85 % | Muy bueno |
| ≥ 60 % | Bueno |
| ≥ 35 % | Regular |
| por debajo | Bajo |

Los umbrales son configurables.

**Nivel:** una velocidad estándar se considera «alcanzada» si el resultado llega al menos al 85 % de su valor neto. Además se indica el porcentaje del siguiente nivel superior, p. ej. «Gigabit Ethernet alcanzado – 40 % de 2,5 Gbit/s».

### Origen del 95 %

Con MTU 1500, una trama Ethernet transporta 1460 bytes de carga útil TCP (1500 − 20 IP − 20 TCP). Windows no usa marcas de tiempo TCP de forma predeterminada. En el cable la trama ocupa 1538 bytes:

- preámbulo 8 bytes
- cabecera 14 bytes
- carga útil 1500 bytes
- FCS 4 bytes
- intervalo entre tramas 12 bytes

1460 / 1538 ≈ 94,9 %, es decir, unos 949 Mbit/s con 1 Gbit/s. Es el valor más alto que puede alcanzar un recurso compartido de Windows o iperf3 en Windows por gigabit. Con marcas de tiempo TCP (p. ej. Linux ↔ Linux) son 1448 bytes, es decir ≈ 94,1 % o 941 Mbit/s. Los resultados que superan ligeramente el máximo calculado por tolerancias de medición se muestran como 100 % hasta el 105 %. Con tramas jumbo (MTU 9000) el valor sube a aprox. 99 %. En ese caso conviene ajustar la eficiencia TCP en los ajustes.

## 7. Indicaciones automáticas

| Indicación | Condición |
|---|---|
| Cuello de botella detectado (se muestra primero) | mejor valor < 85 % de la expectativa neta, pero entre el 85 y el 108 % del valor neto de un nivel estándar inferior – p. ej. adaptador de 10 Gbit/s, pero puerto del switch o equipo remoto a 1 Gbit/s. «Muy por debajo de lo esperado» se omite entonces. |
| iperf3 no medido | ningún servidor iperf3 accesible o falta iperf3.exe – una indicación, no un error |
| Medición fallida | al menos una prueba sin resultado (sin contar «no medido») |
| Adaptador más lento que el valor predefinido | expectativa fija > velocidad negociada del adaptador |
| Muy por debajo de lo esperado | mejor valor < umbral «Regular» |
| Por encima de lo esperado | mejor valor > 110 % (expectativa probablemente demasiado baja) |
| Asimetría | subida y bajada difieren más de un 30 % |
| Retransmisiones | > 1.000 retransmisiones TCP en una pasada |
| Pérdida UDP | > 1 % |
| Pérdida de ping | > 0 % |
| Recurso compartido lento | mejor valor del recurso compartido < 50 % del mejor valor de red |
