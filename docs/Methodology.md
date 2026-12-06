# Measurement methodology

🌐 [Deutsch](Messmethodik.md) · [English](Methodology.md) · [Français](Methodology.fr.md) · [Español](Methodology.es.md) · [Italiano](Methodology.it.md) · [Polski](Methodology.pl.md) · [Nederlands](Methodology.nl.md)

This document explains **what** CCNetSpeedCheck measures, **how** the displayed values are derived and **where the limits** of the measurement lie.

## 1. Units

| Unit | Definition | Use |
|---|---|---|
| Mbit/s | 1,000,000 bits per second (decimal) | main value, as usual for network speeds |
| Gbit/s | 1,000 Mbit/s | from 1,000 Mbit/s |
| MB/s | 1,000,000 bytes/s = Mbit/s ÷ 8 | secondary value, matches the display when copying |
| MiB/s | 1,048,576 bytes/s | raw value of DiskSpd; conversion: MiB/s × 8.388608 = Mbit/s |
| IOPS | input/output operations per second | random access |

> Windows Explorer shows "MB/s" in binary units (MiB/s). Its values are therefore about 5 % lower than the MB/s in CCNetSpeedCheck.

## 2. Network throughput (iperf3)

Invocation (example, *Standard* profile):

```
iperf3 -c <target> -p 5201 -t 10 -O 2 -P 4 [-R] --connect-timeout 3000 -J
```

- `-t 10`: measure for 10 seconds.
- `-O 2`: the first 2 seconds are discarded. During TCP slow start the rate has not settled yet.
- `-P 4`: four parallel TCP connections. From about 1 Gbit/s a single stream often does not reach the line limit. Causes are the CPU load of one core, the window size or the latency. For the question "How fast does *one* file copy?" you can set 1 stream.
- `-R`: reverse direction. The server sends, this PC receives (**download**).
- `-J`: JSON output that can be parsed robustly.

With the address choice *IPv4 only*, *IPv6 only* or *IPv4 and IPv6 in turn*, iperf3 receives the respective IP address directly; with *Automatic* the host name is passed and Windows chooses the address.

**Evaluated value:** `end.sum_received.bits_per_second`, i.e. the payload rate that arrived at the receiver. The send rate (`sum_sent`) and the TCP retransmits are stored in addition.

**UDP mode** (`-u -b <rate>`): the sender transmits at a fixed rate without flow control. This yields:
- receive rate
- **jitter**: variation of the packet transit time
- **packet loss** in %

UDP is suitable for demonstrating losses at a certain load, e.g. for VoIP or video. If the target rate exceeds the link capacity, loss inevitably increases. The configured total rate is split evenly across the streams, because iperf3 interprets `-b` per stream.

## 3. Share / drive throughput (DiskSpd)

Four test types:

| Test | Parameters (default) | Everyday equivalent |
|---|---|---|
| Sequential write | `-b1024K -o8 -t1 -s -w100` | copying large files, writing backups |
| Sequential read | `-b1024K -o8 -t1 -s -w0` | opening large files, restore |
| Random write | `-b4K -o32 -t4 -r -w100` | databases, many small files |
| Random read | `-b4K -o32 -t4 -r -w0` | starting programs from the network, Outlook PST, databases |

Common parameters:

- `-c<size>M` (first test only): the test file is created. DiskSpd writes the file completely once; over the network this takes correspondingly long for large files.
- `-d` / `-W`: duration and warm-up time that is not counted.
- `-Sh`: no Windows file cache and write-through. A write only counts as done when the server confirms it. This is the most honest measurement. Without this option, reading partly measures the client's RAM.
- `-Z<n>K`: the write buffer is filled with random data. Storage with compression or deduplication (e.g. ZFS, Windows deduplication, some NAS) would otherwise hardly write zeros.
- `-s` / `-si`: sequential access. With more than one thread `-si` is used (interlocked offset), so that all threads share one sequential stream instead of each reading the file separately from the start.
- `-L`: capture latencies (average and standard deviation).

**Evaluated values:** the first `total:` line of the "Total IO" table is evaluated:

- MiB/s (converted to Mbit/s)
- I/O per second
- average latency and standard deviation

### What DiskSpd measures over a share

The value is the **end-to-end performance** of the following links:

1. Client: CPU, network adapter, SMB client
2. Network: cables, switches, routers, VPN
3. Server: SMB server incl. signing/encryption, virus scanner
4. Storage: file system, RAID, disks/SSDs, cache

The slowest link determines the result. Comparing with iperf3 shows whether the network (link 2) or the rest of the chain is the bottleneck.

With a fixed address choice the share is addressed via the IP address (for IPv6 in the `…ipv6-literal.net` notation). Windows then uses NTLM instead of Kerberos.

### Limits

- **Server cache:** if the test file is smaller than the server's free RAM, DiskSpd partly reads from its cache after writing. The read value is then too high. Remedy: *Thorough* profile (16 GB) or a custom test file size.
- **Random access** measures the storage (IOPS, latency), not the link. It is therefore not rated against the expected link and is shown in neutral blue.
- **Local drives** (`D:\`) can be measured as well. The comparison with network speeds is then only an orientation.

## 4. Ping

For IPv4, AutoIt sends ICMP echo requests at 200 ms intervals; for IPv6 Windows' `ping.exe -6` is used for each request (AutoIt's ping only supports IPv4). The round-trip time is returned in whole milliseconds, so "< 1 ms" appears for typical LAN values. If the target device blocks ICMP, ping fails without the connection being impaired.

## 5. Expected link

Order of determination:

1. **Preset** on the *Measurement* page (10 Mbit/s … 40 Gbit/s), **default 1 Gbit/s**
2. **Local adapter** (only with *Automatic*): Windows determines with `GetBestInterfaceEx` the interface through which the target address (IPv4 or IPv6) is routed. Its negotiated speed comes from WMI (`Win32_NetworkAdapter.Speed`).
3. **Estimate:** the smallest standard speed whose net value covers the best result

The local adapter only says something about the **first section** of the path. If a slower section follows (100 Mbit switch, Wi-Fi bridge, VPN), the rating "Poor" is exactly the desired hint.

## 6. Rating and level

```
net expectation = expected link × TCP efficiency (default 95 %)
share           = result ÷ net expectation
```

| Share | Level |
|---|---|
| ≥ 85 % | Excellent |
| ≥ 60 % | Good |
| ≥ 35 % | Fair |
| below | Poor |

The thresholds are configurable.

**Level:** a standard speed counts as "reached" if the result is at least 85 % of its net value. In addition, the percentage of the next higher level is shown, e.g. "Gigabit Ethernet reached – 40 % of 2.5 Gbit/s".

### Derivation of the 95 %

At MTU 1500 an Ethernet frame carries 1460 bytes of TCP payload (1500 − 20 IP − 20 TCP). Windows does not use TCP timestamps by default. On the wire the frame occupies 1538 bytes:

- preamble 8 bytes
- header 14 bytes
- payload 1500 bytes
- FCS 4 bytes
- inter-frame gap 12 bytes

1460 / 1538 ≈ 94.9 % – about 949 Mbit/s at 1 Gbit/s. This is the highest value a Windows share or iperf3 on Windows can reach over gigabit. With TCP timestamps (e.g. Linux ↔ Linux) it is 1448 bytes, i.e. ≈ 94.1 % or 941 Mbit/s. Results that slightly exceed the calculated maximum due to measurement tolerances are shown as 100 % up to 105 %. With jumbo frames (MTU 9000) the value rises to about 99 %. The TCP efficiency should then be adjusted in the settings.

## 7. Automatic notes

| Note | Trigger |
|---|---|
| Bottleneck detected (shown first) | best value < 85 % of the net expectation, but at 85–108 % of the net value of a smaller standard level – e.g. 10 Gbit/s adapter, but switch port or remote end with 1 Gbit/s. "Well below expectation" is then omitted. |
| iperf3 not measured | no iperf3 server reachable or iperf3.exe missing – a note, not an error |
| Measurement failed | at least one test without a result (excluding "not measured") |
| Adapter slower than preset | fixed expectation > negotiated adapter speed |
| Well below expectation | best value < "Fair" threshold |
| Above expectation | best value > 110 % (expectation probably too low) |
| Asymmetry | upload and download differ by > 30 % |
| Retransmits | > 1,000 TCP retransmits in one run |
| UDP loss | > 1 % |
| Ping loss | > 0 % |
| Share slow | best share value < 50 % of the best network value |
