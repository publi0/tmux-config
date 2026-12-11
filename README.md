# tmux-config

Minha configuração pessoal do [tmux](https://github.com/tmux/tmux): prefixo `Ctrl-Space`, navegação estilo Vim, mouse habilitado e tema [Catppuccin Mocha](https://github.com/catppuccin/tmux), com plugins gerenciados pelo [TPM](https://github.com/tmux-plugins/tpm).

Extraído do meu repositório privado de dotfiles.

## Requisitos

- tmux 3.2 ou superior
- git
- macOS (a integração de copy/paste usa `pbcopy`; no Linux, troque por `xclip` ou `xsel` no `tmux.conf`)

## Instalação

```sh
git clone https://github.com/publi0/tmux-config.git
cd tmux-config
./install.sh
mkdir -p ~/.config/tmux
ln -sf "$(pwd)/tmux.conf" ~/.config/tmux/tmux.conf
```

O `install.sh` lê os plugins declarados no `tmux.conf` e os clona (ou atualiza) em `~/.local/share/tmux/plugins`. Para reinstalar ou atualizar depois, rode `./install.sh` de novo; dentro do tmux, `prefix + U` também atualiza via TPM.

Variáveis de ambiente suportadas pelo instalador:

| Variável          | Padrão                              |
| ----------------- | ----------------------------------- |
| `TMUX_CONF`       | `tmux.conf` deste repositório       |
| `TMUX_PLUGIN_DIR` | `~/.local/share/tmux/plugins`       |

## Atalhos principais

| Atalho              | Ação                              |
| ------------------- | --------------------------------- |
| `Ctrl-Space`        | Prefixo                           |
| `h / j / k / l`     | Navegar entre panes               |
| `Alt + setas`       | Navegar entre panes (sem prefixo) |
| `Shift + setas`     | Janela anterior / próxima         |
| `Alt-H / Alt-L`     | Janela anterior / próxima         |
| `\|` e `-`          | Dividir pane horizontal/vertical  |
| `v` / `y` (copy)    | Selecionar / copiar (modo vi)     |

Janelas e panes começam no índice 1, com renumeração automática.

## Plugins

- [tmux-plugins/tpm](https://github.com/tmux-plugins/tpm) — gerenciador de plugins
- [tmux-plugins/tmux-sensible](https://github.com/tmux-plugins/tmux-sensible) — padrões sensatos
- [christoomey/vim-tmux-navigator](https://github.com/christoomey/vim-tmux-navigator) — navegação integrada com o Vim
- [catppuccin/tmux](https://github.com/catppuccin/tmux) — tema Mocha da barra de status
