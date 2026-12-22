# wintop

A resource monitor for the Windows terminal, in the manner of btop, written in
[iyi](https://iyi.dev) with [itui](https://github.com/canermastan/itui).

- The processor and every core, memory, the disks and the network.
- Every GPU, of any maker: AMD, Intel and NVIDIA, on a card or in the
  processor, one or several.
- A process table with CPU, GPU, memory and I/O, and a small CPU graph on each
  line.
- One line for each program, or the processes as a tree.
- The last 300 samples are kept whole. Go back to the moment of a spike, or
  have it found with `b`, and see which process it was.
- Which process has a port open: filter by `:8080`. The details of a process
  tell its ports and whom it is connected to.
- Six themes, one of them for light backgrounds.
- One exe, no administrator rights, no configuration to write.

## Running

iyi 0.22.0 and the Visual C++ build tools are needed to build it.

```powershell
iyi run wintop.iyi
```

```powershell
iyi build --release wintop.iyi -o wintop.exe
```

`wintop --once 120x40` prints one frame and exits.

## Keys

| Key | |
|---|---|
| `↑` `↓` `PgUp` `PgDn` `Home` `End`, `j` `k`, the wheel, a click | move in the table |
| `←` `→`, or a click on a heading | sort by another column |
| `c` `m` `i` `u` `p` `n` `t` | sort by CPU, memory, I/O, GPU, pid, name, threads |
| `r` | reverse the order |
| `g` | one line for each program |
| `e` | the processes as a tree |
| `f` or `/` | filter by name, by pid, or by open port as `:8080` (`:` alone for any); `Enter` keeps it, `Esc` clears it |
| `Enter` | details: path, command line, user, parent, ports, connections, GPU memory, CPU graph |
| `x` or `Delete` | end the process, or all of the program, after asking; unsaved work is lost |
| `<` `>` | lower or raise the priority of the process, or of all of the program |
| `Space` | hold the picture still |
| `[` `]` | go back and forward in time |
| `b` | go back to the busiest moment: of memory or the GPU when sorted by it, of the CPU otherwise |
| `+` `-` | sample less or more often (250 ms to 5 s) |
| `T` | another theme |
| `?` | the keys |
| `q`, `Ctrl-C` | quit |

The sorting, the view, the interval and the theme are kept in `%APPDATA%\wintop\settings`.

## What the numbers are

- A process's CPU is its share of the whole machine and its memory is its
  private working set, as in Task Manager.
- I/O is everything a process reads and writes: disks, network and pipes.
- A GPU's load is that of its busiest engine. Load, memory, temperature, fan
  and power come from Windows, which asks every maker's driver alike; what a
  driver does not tell is left out.
- A GPU's power is in watts for NVIDIA's and for Intel's in the processor, and
  otherwise a percentage of the most it may draw.
- A process's GPU memory is what it has there now, which may be less than what
  Task Manager shows: its numbers can add up to more than the GPU has in use.
- An integrated GPU's memory counts what it borrows from the machine's.
- A GPU that nothing uses is not asked for its sensors, so that a laptop can
  turn it off.
- The processor's temperature is that of its hottest core, and is shown while
  [Core Temp](https://www.alcpu.com/CoreTemp/) runs: Windows has no reading of
  its own that can be trusted, and the sensor takes a driver to read.
- The processor's power is that of the whole package, as the processor itself
  meters it. It is left out where Windows has no such meter.
- Ports and connections are those of now, also while looking at the past.
- The network is the sum of the hardware adapters; a VPN's traffic is counted
  on the adapter that carries it.

## Layout

- `wintop.iyi`: the options and the event loop
- `wintop/winapi.iyi`, `devices.iyi`, `counters.iyi`, `adapters.iyi`, `coretemp.iyi`,
  `sockets.iyi`, `wide.iyi`: the Windows calls, and the only `@[Unsafe]` modules
- `wintop/sampling.iyi`: percentages and rates from two readings
- `wintop/monitor.iyi`: sorting, grouping, history, cursor, keys
- `wintop/drawing.iyi`: braille graphs, meters, panels, the screen
- `wintop/width.iyi`: how many columns a text takes
- `wintop/themes.iyi`: the colours
- `wintop/view.iyi`: the frame
- `wintop/settings.iyi`: what is kept between runs

`iyi test` runs the tests.
