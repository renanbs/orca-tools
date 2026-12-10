# orca-tools

Utility for dispatching workers in Orca from the terminal.

## What it does

`orca-worker` creates a new terminal in Orca, launches `omp` in it, waits for
the TUI to be ready, and starts a supervised worker with its spec read from a
Markdown file. Each run starts exactly one new worker.

## Prerequisites

- Orca, with its CLI available
- `omp`
- `bash`
- `python3`

## Usage

```sh
orca-worker "<title>" <spec.md>
orca-worker --close <terminal>
orca-worker --help
```

- The first form creates the terminal, prints `terminal=<handle>` and, at the
  end, `INICIOU` (exit 0), `NÃO INICIOU` (exit 2), or `TUI não ficou pronta`
  (exit 1).
- `--close <terminal>` closes the worker's terminal, after the report has been
  read.
- With no arguments or with `--help`, it prints the help embedded in the script.

## Variables

All optional:

| Variable | Default |
|---|---|
| `ORCA_RUN` | The coordinator's current run (`orchestration run-current`) |
| `ORCA_WORKER_MODEL` | `opencode-go/muse-ember-1.1-free` |
| `ORCA_WORKER_THINKING` | `xhigh` |
| `ORCA_WORKER_APPROVAL` | `yolo` |
| `ORCA_WORKER_READY` | `Muse Ember` (regex for the ready TUI label) |
| `ORCA_CLI_COMMAND` | `~/.config/orca/linux-orca-cli-shim/orca` |

## An assumption to know about

The defaults assume the `opencode-go/muse-ember-1.1-free` model. The TUI
readiness check looks for its label, `Muse Ember`, in the terminal screen
(`ORCA_WORKER_READY`). If you use a different model, set `ORCA_WORKER_MODEL`
and adjust `ORCA_WORKER_READY` to match that model's label in the TUI —
otherwise the script will report that the TUI did not become ready.

`ORCA_WORKER_THINKING` defaults to `xhigh`, the maximum the `omp` exposes for
that model.

## Rules

- One **new** worker per task; never reuse a previous worker's terminal.
- Close the terminal after reading the report: `orca-worker --close <terminal>`.
- Reviews are always done by another new worker, never by the worker that did
  the task.

## Installation

```sh
./instalar.sh
```

Creates the `~/.local/bin/orca-worker` link pointing to this repository. If the
destination already exists as a regular file (not a link), the installer stops
without deleting anything — in that case, move or remove the file manually and
run it again.

## License

MIT. See [LICENSE](LICENSE).
