A collection of [flat assembler (FASM)](https://flatassembler.net/) programs inspired by the MS-DOS viruses, pranks, and party tricks of the mid-1980s to early-1990s.

Everything here is 100% benign — no infection, no payload, just nostalgia and some questionable use of `in ah, 0x40`. Some of them will happily hang your machine, which is exactly the point.

---

## ⚠️ Read This Before You Run Anything

Most of these programs are completely harmless. The exceptions are prefixed with `P_`:

> **`P_` programs hang MS-DOS on purpose.** Recovery requires a **power cycle** — a `Ctrl+Alt+Del` won't cut it.

---

## Building

### FreeDOS

Run `build.bat`. It needs both **FASM** and **CWSDPMI** present on the system — check you have them before you run it.

### Linux

Requires `make` and `fasm`:

```sh
make
```

Cross-assembling on Linux and testing on real hardware works fine!

---

## How These Were Made

It's a mix. Some programs were written from scratch by hand where as others started as AI output — LLMs are good at plausible-looking 80386 assembly and bad at assembly that actually assembles and runs without human intervention!


---

## Shout-Outs

- [FASM](https://flatassembler.net/)
- [FreeDOS](https://www.fdos.org/)
- [SizeCoding.org](https://sizecoding.org/)
- [danooct1](https://www.youtube.com/@danooct1)
- [Pouët.net](https://pouet.net/)

---

## Final Note

Some of this code is messy

It all works

I test each com file on my Pentium III freedos rig
