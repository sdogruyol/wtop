# wintop

A resource monitor for the Windows terminal, in the manner of btop, written in
[iyi](https://iyi.dev) with [itui](https://github.com/canermastan/itui).

It shows the processor (a graph and every core), memory, and a process table
that can be sorted and filtered. It needs no administrator rights.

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
| `←` `→` | sort by the column beside |
| `c` `m` `p` `n` `t` | sort by CPU, memory, pid, name, threads |
| `r` | reverse the order |
| `f` or `/` | filter by name or pid; `Enter` keeps it, `Esc` clears it |
| `x` or `Delete` | end the selected process, after asking; its unsaved work is lost |
| `+` `-` | sample less or more often (500 ms to 5 s) |
| `q`, `Ctrl-C` | quit |

A process's CPU is its share of the whole machine and its memory is its
private working set, as in Task Manager.

## Layout

- `wintop.iyi`: the options and the event loop
- `wintop/winapi.iyi`: the Windows calls, and the only `@[Unsafe]` module
- `wintop/sampling.iyi`: percentages from two readings
- `wintop/monitor.iyi`: sorting, filter, cursor, keys
- `wintop/drawing.iyi`: braille graphs, meters, panels, the screen
- `wintop/view.iyi`: the frame

`iyi test` runs the tests.
