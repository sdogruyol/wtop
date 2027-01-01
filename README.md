<div align="center">

# wtop

**See what your Windows PC is doing, and what it was doing half an hour ago.**

A fast, colourful resource monitor for the terminal, in the spirit of btop.<br>
One small exe. No administrator rights, no driver, nothing to configure.

[Install](#install) · [Features](#features) · [Keys](#keys) · [What the numbers mean](#what-the-numbers-mean)

<img src="docs/shots/overview.png" width="900" alt="wtop showing the processor and its cores, memory, two GPUs, disks, the network and the process table">

</div>

## Install

Paste this into PowerShell:

```powershell
irm https://raw.githubusercontent.com/sdogruyol/wtop/master/install.ps1 | iex
```

Then run `wtop`. The same line brings it up to date.

It is a single exe that needs nothing else, on 64-bit Windows 10 or 11. The
[installer](install.ps1) checks its checksum, puts it in `%LOCALAPPDATA%\Programs\wtop` and adds that
folder to your `PATH`. You can also take `wtop.exe` from the
[releases](https://github.com/sdogruyol/wtop/releases/latest) and put it where you like.

<details>
<summary><b>Uninstall</b></summary>

Delete `%LOCALAPPDATA%\Programs\wtop` and `%APPDATA%\wtop`, and take the first out of your `PATH`.

</details>

## Features

- ⏪ **Go back in time.** The last hour is kept, processes and all. Click a peak to see what made it.
- 🧊 **Find what froze.** It says so, and any program is found by the title of its window.
- 🔒 **Find who is using a file.** Paste its path, and end what holds it.
- 🌐 **See who is using the network.** Every process has its own traffic, on Windows 11 24H2 and later.
- 🔌 **Find who has a port open.** Type `:3000` and there it is.
- 🐧 **Look inside WSL.** `l` shows the Linux programs that Windows calls `vmmemWSL`.
- 📈 **Find what leaks.** Sort by how much memory grew.
- 🏷️ **Know your `svchost.exe`.** Each is shown with the services it runs, and found by them.
- 🎮 **Every GPU.** AMD, Intel and NVIDIA, integrated or on a card, one or several.
- 📦 **One line per program.** 26 `svchost.exe` become one, with their sum.
- 🌳 **The process tree,** with branches to fold.
- 🔍 **The details of any process:** path, command line, user, services, connections.
- ⚡ **Catch what comes and goes.** A list of what started and ended, when, and by whom.
- 🎯 **Act on it.** End a process, or all it started. Suspend it for a while, or change its priority.
- 🎨 **Six themes,** and the mouse works too.
- 🪶 **Light.** 7 MB of memory after five minutes, and less than 1% of one core.

### What was that spike?

The fans spin up, you open a monitor, and it is already over. In wtop click the peak in the graph, or
press `b` for the busiest moment: it goes back there and shows the processes as they were then. An hour
is kept. `z` fits more of it in the graph, and `[` and `]` step through it.

<img src="docs/shots/busiest.png" width="820" alt="wtop 23 minutes in the past, at 98% CPU, with eight rustc.exe at the top of the table">

### Something hangs

A program that stopped responding is marked `frozen`. `X` ends it with everything it started, the helpers
and updaters too, after asking. Not sure whose window that is? Press `f` and type a part of its title.

<img src="docs/shots/frozen.png" width="820" alt="The process tree with launcher.exe marked as frozen, and the question whether to end it and the 4 it started">

### Who is using port 3000?

Press `f` and type `:3000`. `Enter` shows the rest: where the program is, how it was started, and whom
it is connected to. A `:` alone lists everything with an open port.

<img src="docs/shots/port.png" width="820" alt="The table filtered by port 3000, with the details of node.exe above it">

### Why does vmmemWSL have 14 GB?

To Windows, all of WSL is a single process. Press `l`, or `Enter` on it, and there are the Linux
processes, to sort, search, show as a tree and end like the others. The first line tells where the
memory went. Often most of it is files Linux keeps in case they are read again, which it gives up when
one of its programs needs the room.

<img src="docs/shots/linux.png" width="820" alt="The processes in Ubuntu sorted by memory, and above them where it went: programs 5.2 GiB, file cache 8.5 GiB, kernel 714 MiB">

A port that is open in Linux belongs to `wslrelay.exe` in Windows. `Enter` there tells whose it is.

### "The file is open in another program"

Press `f`, paste the path of the file and press `Enter`: those that have it open are left. It works for a
program, a DLL or a folder too, and needs no administrator rights. `x` ends the one chosen.

<img src="docs/shots/file.png" width="820" alt="The table filtered by the path of orders.db, with the three processes that use it">

### What just flashed by?

A window opens and is gone, or something keeps starting over. Press `a` for what started and ended, how
long it ran and what started it.

<img src="docs/shots/events.png" width="820" alt="The list of what started and ended: print-agent.exe starts every 15 seconds and ends after 3">

### Themes

`T` goes to the next one, and wtop remembers it.

<img src="docs/shots/themes.png" width="820" alt="The six themes: wtop, nord, gruvbox, dracula, gray and light">

<sub>The pictures are frames drawn by wtop from a made-up machine.</sub>

## Keys

Press `?` in wtop to see them all. These are enough to start:

| Key | |
|---|---|
| `↑` `↓` | choose a process |
| `Enter` | its details |
| `f` | filter by name, window title, service, pid, `:port` or the path of a file |
| `g` / `e` | group by program / show as a tree |
| `b`, or a click on the graph | go back to the busiest moment, or to any peak |
| `w` | sort by who uses the network most |
| `a` | what started and ended |
| `l` | what runs inside WSL |
| `x` / `X` | end the process / and all it started, after asking |
| `q` | quit |

<details>
<summary><b>All keys</b></summary>

| Key | |
|---|---|
| **Move and sort** | |
| `↑` `↓` `PgUp` `PgDn` `Home` `End`, `j` `k`, the wheel, a click | move in the table |
| `←` `→`, or a click on a heading | sort by another column |
| `c` `m` `i` `w` `u` `p` `n` `t` | sort by CPU, memory, I/O, network, GPU, pid, name, threads |
| `d` | sort by how much memory grew in the last hour |
| `r` | reverse the order |
| **Look closer** | |
| `Enter` | details: path, command line, window, services, user, parent, ports, connections, traffic, GPU memory, CPU graph |
| `f` or `/` | filter by name, window title, service or pid, by open port as `:8080`, by a file in use as `C:\file`, or by `frozen`; `Enter` keeps it, `Esc` clears it |
| `g` | one line for each program |
| `e` | the processes as a tree; `Tab` folds a branch, or opens it |
| `l`, or `Enter` on `vmmemWSL` | the processes inside WSL; `l` or `Esc` goes back |
| **Travel in time** | |
| a click on the graph | what made that peak |
| `b` | the busiest moment: of memory or the GPU when sorted by it, of the CPU otherwise |
| `[` `]` | go back and forward by a sample; `{` `}` by a minute |
| `z` `Z`, or the wheel over the graph | more or less time in the graphs |
| `Space` | hold the picture still, or return to now |
| `a` | what started and ended, instead of the table; `a` or `Esc` goes back |
| **Act** | |
| `x` or `Delete` | end the process, or all of the program, after asking; unsaved work is lost |
| `X` | end the process and all it started, after asking |
| `s` | suspend the process, or all of the program, after asking; `s` again lets it go on |
| `<` `>` | lower or raise the priority of the process, or of all of the program |
| **wtop itself** | |
| `+` `-` | sample less or more often (250 ms to 5 s) |
| `1` `2` `3` `4` `5` | hide or show the CPU, memory, GPU, disks, network |
| `T` | another theme |
| `?` | the keys |
| `q`, `Ctrl-C` | quit |

</details>

The sorting, the view, the interval, the hidden panels and the theme are kept in `%APPDATA%\wtop\settings`.

## What the numbers mean

CPU and memory are counted as in Task Manager: a process's CPU is its share of the whole machine, and
its memory is its private working set.

Two readings depend on your hardware:

- **CPU temperature** is shown while [Core Temp](https://www.alcpu.com/CoreTemp/) runs. The sensor
  takes a driver to read, and Windows has no reading of its own that can be trusted.
- **GPU sensors** are whatever the maker's driver tells Windows. Power is in watts for NVIDIA and for
  Intel's integrated GPUs, and a percentage of the maximum for the others.

<details>
<summary><b>The fine print</b></summary>

- Of the last 300 samples every one is kept, and of the rest of the hour the busiest of every ten
  seconds. There, changes too small to matter are left out, such as less than 1 MB of memory.
- `frozen` is what Windows says of a program whose window has not responded for five seconds. Of one
  without a window it cannot tell.
- `X` goes by who started whom. If one in between has already ended, those it started are not found.
- I/O is everything a process reads and writes: disks, network and pipes.
- Net is what a process receives and sends through its sockets, to other programs on the same machine
  too. Windows counts it from Windows 11 24H2 on; before that there is no such column. A `?` is a process
  Windows tells only administrators about.
- What starts and ends between two samples is never seen. `-` makes the samples closer.
- A suspended process stays so when wtop quits. What wtop itself runs in is not suspended, and no
  terminal is: you could not press the key that lets it go on.
- A GPU's load is that of its busiest engine. The graph below several GPUs is that of the busiest one.
- The graphs of the disks are what all drives together read, and below it what they write, in the colours of
  `r` and `w`. Like those of the GPU and the network they take the rows a taller terminal has to spare.
- A process's GPU memory is what it has there now, which may be less than what Task Manager shows: its
  numbers can add up to more than the GPU has in use.
- An integrated GPU's memory counts what it borrows from the machine's.
- A GPU that nothing uses is not asked for its sensors, so that a laptop can turn it off.
- CPU temperature is that of the hottest core. CPU power is that of the whole package, as the processor
  meters it, and is left out where Windows has no such meter.
- A process grows from the first sample of the last hour it is in. A program grows by the processes it
  started since, too.
- Who uses a file is asked again every five seconds. A folder is used by those that are in it, not by
  those that use a file in it.
- Ports, connections and window titles are those of now, also while looking at the past.
- The watts of an NVIDIA GPU are the percentage Windows gives, of the most the card may draw. A second
  wtop asks their library for that at the start, and ends.
- The network is the sum of the hardware adapters; a VPN's traffic is counted on the adapter that
  carries it.
- WSL is asked by a shell in each distribution that runs, as its default user and only while you look
  inside: Linux does not go to sleep meanwhile. No distribution is started for it.
- The memory of a Linux process is what it shares with no other, and its CPU a share of the whole
  machine too. Its traffic, I/O and GPU load are not shown, and what ran in Linux is not kept: going back
  in time shows Windows again.
- A Linux process is first asked to end. If it does not, a second `x` ends it by force. Processes of
  another user, such as root, cannot be ended, and Linux does not tell which ports are theirs.

</details>

So far wtop has run on Windows 11 with an Intel processor and an NVIDIA card, and on a laptop with an AMD
processor and its integrated Radeon. AMD cards and Intel GPUs are covered by tests, but not yet tried on
real ones: if you have one, please
[open an issue](https://github.com/sdogruyol/wtop/issues) with what `wtop --once 120x40` prints.

## Development

You need [iyi](https://iyi.dev) 0.22.0 and the Visual C++ build tools.

```powershell
iyi run wtop.iyi
```

```powershell
iyi test
```

`wtop --once 120x40` prints a single frame and exits. A tag such as `v0.4.0` makes
[CI](.github/workflows/ci.yml) build, check and publish a release.

<details>
<summary><b>Where things are</b></summary>

| File | |
|---|---|
| `wtop.iyi` | the options and the event loop |
| `wtop/sampling.iyi` | percentages and rates from two readings |
| `wtop/monitor.iyi` | sorting, grouping, history, cursor, keys |
| `wtop/past.iyi` | the last hour, kept as what changed |
| `wtop/track.iyi` | the few numbers of every sample the graphs are drawn from |
| `wtop/family.iyi` | who started whom |
| `wtop/linux.iyi` | what runs inside WSL |
| `wtop/view.iyi` | the frame |
| `wtop/drawing.iyi` | braille graphs, meters, panels |
| `wtop/display.iyi` | writes the cells that changed since the last frame |
| `wtop/width.iyi` | how many columns a text takes |
| `wtop/themes.iyi` | the colours |
| `wtop/settings.iyi` | what is kept between runs |
| `wtop/heap.iyi` | when garbage is collected |
| `wtop/winapi.iyi`, `devices.iyi`, `counters.iyi`, `adapters.iyi`, `coretemp.iyi`, `sockets.iyi`, `services.iyi`, `holders.iyi`, `desktop.iyi`, `child.iyi`, `room.iyi`, `wide.iyi` | the Windows calls, and the only `@[Unsafe]` modules |

</details>

Written in [iyi](https://iyi.dev) with [itui](https://github.com/canermastan/itui).

## License

[MIT](LICENSE)
