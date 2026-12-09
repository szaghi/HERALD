---
layout: home

hero:
  name: HERALD
  text: "The MPI handler of HPC codes: one object that knows where the program runs and speaks for its ranks"
  tagline: "HPC Environment, Ranks, Accounting, Logging, Devices: Ranks and node topology, named timers reduced over the ranks, the memory budget of a rank, messages with the rank prefix, a fatal path that stops every rank, and the binding of ranks to devices, in modern Fortran with no dependencies."
  image:
    light: /logo.svg
    dark: /logo-dark.svg
    alt: HERALD (HPC Environment, Ranks, Accounting, Logging, Devices), a wild goose carrying a letter across the moon
  actions:
    - theme: brand
      text: Quick start
      link: /guide/quickstart
    - theme: alt
      text: Tutorial
      link: /tutorial/
    - theme: alt
      text: Cookbook
      link: /cookbook/
    - theme: alt
      text: Reference
      link: /reference/
    - theme: alt
      text: API
      link: /api/
    - theme: alt
      text: View on GitHub
      link: https://github.com/szaghi/HERALD
features:
  - icon:
      light: /icons/ranks.svg
      dark: /icons/ranks-dark.svg
      width: 44
      height: 44
    title: One handler, declared once
    details: The communicator, the rank, the ranks of the run and of the node. Initialized once whoever calls it, on any communicator; MPI started on demand and finalized by who started it.
    link: /tutorial/01-ranks
    linkText: Tutorial 1
  - icon:
      light: /icons/abort.svg
      dark: /icons/abort-dark.svg
      width: 44
      height: 44
    title: An error stops every rank
    details: A check that one rank alone evaluates ends the whole run, with its message and a non-zero exit status, instead of leaving the others waiting until the time limit.
    link: /tutorial/02-errors
    linkText: Tutorial 2
  - icon:
      light: /icons/timers.svg
      dark: /icons/timers-dark.svg
      width: 44
      height: 44
    title: Timers reduced over the ranks
    details: Named, accumulating timers; minimum, mean and maximum over the ranks, load imbalance, seconds per call, CPU over wall time, as a table or as CSV. Mismatched tic/toc are counted.
    link: /tutorial/03-timers
    linkText: Tutorial 3
  - icon:
      light: /icons/memory.svg
      dark: /icons/memory-dark.svg
      width: 44
      height: 44
    title: The memory budget of a rank
    details: The node's memory or the cgroup limit of the job, whichever binds, divided by the ranks on the node; the memory in use and its peak; a readable error before an allocation that does not fit.
    link: /tutorial/04-memory
    linkText: Tutorial 4
  - icon:
      light: /icons/device.svg
      dark: /icons/device-dark.svg
      width: 44
      height: 44
    title: The device of a rank
    details: Ranks bound to the devices of their node in turn, the ranks sharing each device and its memory share, on OpenACC or OpenMP; the timers wait for the device.
    link: /tutorial/06-device
    linkText: Tutorial 6
  - icon:
      light: /icons/serial.svg
      dark: /icons/serial-dark.svg
      width: 44
      height: 44
    title: No dependencies, three compilers
    details: MPI, the compiler and Linux. Without MPI, a single-rank build with the same interface. Tested with gfortran, nvfortran and ifx; built with FoBiS or fpm.
    link: /guide/installation
    linkText: Installation
---

<script setup>
import { VPTeamMembers } from 'vitepress/theme-without-fonts'

const authors = [
  {
    avatar: 'https://github.com/szaghi.png',
    name: 'Stefano Zaghi',
    title: 'Chief Yak Shaver & Serial Library Resurrector',
    desc: "Trained a goose to carry one rank's bad news to all the others, and timed its flight on every rank: minimum, mean and maximum.",
    links: [{ icon: 'github', link: 'https://github.com/szaghi' }],
  },
]
</script>

## Quick start

::: code-group

```bash [FoBiS]
git clone https://github.com/szaghi/HERALD && cd HERALD
fobis build --mode static-gnu                                 # lib/gnu/static/libherald.a
fobis build --mode tests-gnu && bash scripts/run_tests.sh     # the test programs, MPI ones on 2 ranks
```

```bash [installer]
# the serial library (one rank, no MPI), into ~/.local
curl -fsSL https://github.com/szaghi/HERALD/releases/latest/download/install.sh | bash
```

```ini [fobos]
[dependencies]
deps_dir = src/third_party
HERALD   = https://github.com/szaghi/HERALD :: branch=main
```

```toml [fpm.toml]
# the serial library: one rank, no MPI
[dependencies]
HERALD = { git = "https://github.com/szaghi/HERALD", branch = "main" }
```

:::

One handler, initialized once: the program of the [quick start](/guide/quickstart), as `scripts/docs_examples.sh`
compiles it and runs it on two ranks.

<<< @/examples/snippets/quickstart.F90{fortran}

<<< @/examples/output/quickstart.txt{text}

The [tutorial](/tutorial/) goes from the first message to the device of a rank; the [cookbook](/cookbook/) has one
recipe per task, from timing a GPU region to running under Slurm; the [reference](/reference/) lists every component
and method; every option of the build is in [Installation](/guide/installation).

## Gallery

What the examples of the tutorial print, run on the CPU with gfortran and Open MPI: `scripts/gallery.sh` runs them
through `scripts/docs_examples.sh` and renders these windows from their outputs.

<div class="herald-gallery">

<figure>

[![Three ranks print through the handler: each message opens with its rank prefix, the facts of the run come from rank 0 alone](/gallery/ranks.svg){.light-only}![Three ranks print through the handler: each message opens with its rank prefix, the facts of the run come from rank 0 alone](/gallery/ranks-dark.svg){.dark-only}](/tutorial/01-ranks)

<figcaption>

**[Ranks and messages](/tutorial/01-ranks)**: every line carries the rank that wrote it; the facts of the run come from
rank 0 alone.

</figcaption>
</figure>

<figure>

[![Rank 1 calls error_stop while rank 0 waits in a barrier: the run ends with rank 1's message and exit status 1](/gallery/errors.svg){.light-only}![Rank 1 calls error_stop while rank 0 waits in a barrier: the run ends with rank 1's message and exit status 1](/gallery/errors-dark.svg){.dark-only}](/tutorial/02-errors)

<figcaption>

**[An error stops every rank](/tutorial/02-errors)**: rank 1 fails while rank 0 waits in a barrier; the run ends with
rank 1's message and exit status 1.

</figcaption>
</figure>

<figure>

[![A named timer on two ranks: the calls of all the ranks, the fastest and the slowest rank, the imbalance, the CPU over wall time](/gallery/timers.svg){.light-only}![A named timer on two ranks: the calls of all the ranks, the fastest and the slowest rank, the imbalance, the CPU over wall time](/gallery/timers-dark.svg){.dark-only}](/tutorial/03-timers)

<figcaption>

**[Timers over the ranks](/tutorial/03-timers)**: one named timer on two ranks, one twice as slow: the calls, the
extremes, the imbalance, CPU over wall.

</figcaption>
</figure>

<figure>

[![The memory budget of a rank on two ranks: the limit over the node ranks, the memory in use and its peak, cells sized from the budget](/gallery/memory.svg){.light-only}![The memory budget of a rank on two ranks: the limit over the node ranks, the memory in use and its peak, cells sized from the budget](/gallery/memory-dark.svg){.dark-only}](/tutorial/04-memory)

<figcaption>

**[The memory budget of a rank](/tutorial/04-memory)**: the node's memory or the cgroup limit, over the ranks of the
node; the use, the peak, a pool sized from the budget.

</figcaption>
</figure>

<figure>

[![Four ranks split in two halves: the handler of a half sees two ranks and does not own MPI](/gallery/communicator.svg){.light-only}![Four ranks split in two halves: the handler of a half sees two ranks and does not own MPI](/gallery/communicator-dark.svg){.dark-only}](/tutorial/05-communicator)

<figcaption>

**[A communicator of your own](/tutorial/05-communicator)**: four ranks split in two halves, each with its own handler;
MPI stays the program's.

</figcaption>
</figure>

<figure>

[![The device query of a build without a device runtime: running on the host, no devices, the timers do not wait](/gallery/device.svg){.light-only}![The device query of a build without a device runtime: running on the host, no devices, the timers do not wait](/gallery/device-dark.svg){.dark-only}](/tutorial/06-device)

<figcaption>

**[The device of a rank](/tutorial/06-device)**: a build without a device runtime runs on the host, with the same calls.

</figcaption>
</figure>

</div>

## Status

The handler is tested with gfortran, nvfortran and ifx, with and without MPI. The device layer has run on NVIDIA GPUs
with OpenACC (nvfortran) and with OpenMP (gfortran). The device memory query of AMD's HIP runtime (`-DHERALD_HIP`) is
written and not compiled by any build mode.

## Authors

<VPTeamMembers size="medium" :members="authors" />

Issues and pull requests are welcome: see [Contributing](/guide/contributing).

## License

HERALD is available under your choice of license:

| License | SPDX | File |
|---|---|---|
| GNU General Public License v3 | `GPL-3.0-or-later` | [LICENSE.gpl3.md](https://github.com/szaghi/HERALD/blob/main/LICENSE.gpl3.md) |
| BSD 2-Clause | `BSD-2-Clause` | [LICENSE.bsd-2.md](https://github.com/szaghi/HERALD/blob/main/LICENSE.bsd-2.md) |
| BSD 3-Clause | `BSD-3-Clause` | [LICENSE.bsd-3.md](https://github.com/szaghi/HERALD/blob/main/LICENSE.bsd-3.md) |
| MIT | `MIT` | [LICENSE.mit.md](https://github.com/szaghi/HERALD/blob/main/LICENSE.mit.md) |

© [Stefano Zaghi](https://github.com/szaghi)
