# orca-tools

Utilitário para despachar workers no Orca a partir do terminal.

## O que faz

`orca-worker` cria um terminal novo no Orca, sobe o `omp` nele, espera a TUI ficar pronta e inicia um worker supervisionado com a spec lida de um arquivo Markdown. Cada execução lança exatamente um worker novo.

## Uso

```sh
orca-worker "<título>" <spec.md>
orca-worker --close <terminal>
orca-worker --help
```

- A primeira forma cria o terminal, imprime `terminal=<handle>` e, no fim, `INICIOU` (exit 0), `NÃO INICIOU` (exit 2) ou `TUI não ficou pronta` (exit 1).
- `--close <terminal>` fecha o terminal do worker, depois que o relatório foi lido.
- Sem argumentos ou com `--help`, imprime a ajuda embutida no script.

## Variáveis

Todas opcionais:

| Variável | Padrão |
|---|---|
| `ORCA_RUN` | Run atual do coordenador (`orchestration run-current`) |
| `ORCA_WORKER_MODEL` | `opencode-go/muse-ember-1.1-free` |
| `ORCA_WORKER_THINKING` | `xhigh` |
| `ORCA_WORKER_APPROVAL` | `yolo` |
| `ORCA_WORKER_READY` | `Muse Ember` (regex do rótulo da TUI pronta) |
| `ORCA_CLI_COMMAND` | `~/.config/orca/linux-orca-cli-shim/orca` |

## Regras

- Um worker **novo** por tarefa; nunca reaproveitar terminal de worker anterior.
- Fechar o terminal depois de ler o relatório: `orca-worker --close <terminal>`.
- Revisão sempre por outro worker novo, nunca pelo worker que fez a tarefa.

## Instalação

```sh
./instalar.sh
```

Cria o link `~/.local/bin/orca-worker` apontando para este repositório. Se o destino já existir como arquivo comum (não for um link), o instalador para sem apagar nada — nesse caso, mova ou remova o arquivo manualmente e rode de novo.

Repositório local apenas; sem remoto configurado. Criar o remoto e dar push é decisão do dono.
