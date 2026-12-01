# AGENTS.md

Guia de referência para agentes e contribuidores sobre a estrutura, configurações, dependências, convenções e fluxo de extensão desta configuração do Neovim.

## Visão Geral

- **Propósito**: Configuração pessoal do Neovim escrita em Lua.
- **Gerenciador de plugins**: [`vim.pack`](https://neovim.io/doc/user/pack.html#vim.pack) nativo do Neovim, com lockfile em `nvim-pack-lock.json`.
- **Compatibilidade alvo**: Neovim `>= 0.12` (utiliza `vim.pack`, `vim.lsp.enable` / `after/lsp/*.lua` e `nvim-treesitter` na branch `main`; atualmente validada no Neovim `v0.12.6`).
- **Tema padrão**: Catppuccin (`flavour = 'mocha'`).
- **Convenção de commits**: Conventional Commits (`feat:`, `fix:`, `chore:`, etc.).

## Estrutura do Projeto

```text
.
├── .editorconfig
├── .gitignore
├── .stylua.toml
├── LICENSE
├── README.txt
├── after/
│   ├── lsp/
│   │   └── lua_ls.lua
│   └── queries/
│       └── markdown/
│           └── injections.scm
├── init.lua
├── lua/
│   └── config/
│       ├── filetypes.lua
│       ├── keymaps.lua
│       └── options.lua
├── mise.toml
├── nvim-pack-lock.json
└── plugin/
    ├── 00-theme.lua
    ├── editor.lua
    ├── lsp.lua
    ├── lualine.lua
    ├── pack.lua
    └── ui.lua
```

### Papel de Cada Arquivo

- **`init.lua`**: Ponto de entrada da configuração. Carrega os módulos base estritamente na ordem `config.filetypes` → `config.options` → `config.keymaps` (o `mapleader` e `maplocalleader` precisam ser definidos antes do carregamento automático de `plugin/*.lua`).
- **`lua/config/filetypes.lua`**: Registra filetypes customizados via `vim.filetype.add` (atualmente mapeia `.mdx` para `markdown.mdx`).
- **`lua/config/options.lua`**: Define opções globais do editor, desabilita `netrw` (para uso do `oil.nvim`), habilita `exrc` e configura os sinais de diagnóstico (`E`, `W`, `I`, `H`).
- **`lua/config/keymaps.lua`**: Define `mapleader` (`<Space>`), `maplocalleader` (`,`), a função global `Close_buffer_or_exit()` e os atalhos de buffers (`<S-l>`, `<S-h>`, `<S-x>`).
- **`plugin/00-theme.lua`**: Instala e ativa o tema `catppuccin/nvim` (`flavour = 'mocha'`) antes dos demais arquivos em `plugin/`.
- **`plugin/editor.lua`**: Instala e configura plugins de edição e sintaxe (`rainbow-delimiters.nvim`, `nvim-treesitter` com hook `PackChanged` para `:TSUpdate`, `indent-blankline.nvim`, `Comment.nvim`, `nvim-autopairs`, `gitsigns.nvim`).
- **`plugin/lsp.lua`**: Instala e configura LSP, autocompletar, formatação e diagnósticos (`friendly-snippets`, `blink.cmp`, `mason-lspconfig.nvim`, `mason.nvim`, `nvim-lspconfig`, `conform.nvim`, `trouble.nvim`), habilita os servidores via `vim.lsp.enable(servers)` e configura `vim.diagnostic.config`.
- **`plugin/lualine.lua`**: Instala `nvim-web-devicons` e `lualine.nvim` com tema customizado baseado na paleta `mocha` do `catppuccin`.
- **`plugin/pack.lua`**: Define os comandos de gerenciamento do `vim.pack`: `:PackRm`, `:PackRmAll`, `:PackClean` e `:PackUpdate`.
- **`plugin/ui.lua`**: Instala e configura `nvim-web-devicons`, `fzf-lua`, `which-key.nvim` e `oil.nvim`, além dos respectivos atalhos.
- **`after/lsp/lua_ls.lua`**: Override nativo (`vim.lsp.Config`) para o servidor `lua_ls` (configura `globals = { 'vim' }`), carregado sobre os padrões do `nvim-lspconfig`.
- **`after/queries/markdown/injections.scm`**: Extensão (`; extends`) de queries do Tree-sitter para injetar `typescript` em nós `inline` que iniciam com `import` ou `export` em arquivos Markdown/MDX.
- **`nvim-pack-lock.json`**: Lockfile gerenciado automaticamente pelo `vim.pack` (versionado no repositório).
- **`mise.toml` / `.stylua.toml` / `.editorconfig`**: Ferramentas de desenvolvimento (`stylua = "2"`) e regras de formatação do código.
- **`.gitignore`**: Ignora `*.bkp`, `.venv` e `*.log`.
- **`README.txt` / `LICENSE`**: Descrição breve e licença do repositório.

## Configurações Principais

### Opções do Editor (`lua/config/options.lua`)

- **Desabilitação do `netrw`**: `vim.g.loaded_netrw = 1` e `vim.g.loaded_netrwPlugin = 1`.
- **Configuração por projeto**: `vim.o.exrc = true` (permite arquivos locais `.nvim.lua` / `.exrc`).
- **Visualização e cursor**: `number`, `relativenumber`, `cursorline`, `scrolloff = 5`, `signcolumn = 'yes'`, `termguicolors`, `background = 'dark'`, `guicursor = 'n:block,i:ver1,v:hor1'`, `list = true` com `space:⋅`.
- **Indentação e quebra de linha**: `tabstop = 2`, `shiftwidth = 2`, `expandtab = true`, `autoindent = true`, `wrap = true`.
- **Busca e janelas**: `ignorecase = true`, `smartcase = true`, `splitright = true`, `splitbelow = true`, `confirm = true`, `mouse = 'a'`.
- **Texto e clipboard**: `backspace = 'indent,eol,start'`, `iskeyword:append '-'`, `clipboard:append 'unnamedplus'`.
- **Diagnósticos**: sinais textuais `ERROR = 'E'`, `WARN = 'W'`, `INFO = 'I'`, `HINT = 'H'`, além de `virtual_text = true` e `severity_sort = true` em `plugin/lsp.lua`.

### Atalhos Principais

- **Leaders**: `<Space>` (`mapleader`), `,` (`maplocalleader`).
- **Buffers (`lua/config/keymaps.lua`)**:
  - `<S-l>`: próximo buffer (`:bnext`)
  - `<S-h>`: buffer anterior (`:bprev`)
  - `<S-x>`: fecha o buffer atual ou sai do Neovim se restar apenas 1 buffer listado (`Close_buffer_or_exit`, com aviso caso haja alterações não salvas)
- **Menus e Utilitários**:
  - `<leader>m`: abre o `mason.nvim` (`:Mason`)
  - `<leader>e`: abre/fecha o `oil.nvim` (`:Oil` / `actions.close` dentro do Oil)
  - `<leader>d`: formata o buffer/seleção com `conform.nvim` (`async = true`, `lsp_format = 'fallback'`)
- **Gerenciamento de Plugins (`plugin/pack.lua`)**:
  - `:PackUpdate [plugins...]` (use `!` para atualizar sem confirmação)
  - `:PackClean`: remove do disco plugins inativos não declarados em `vim.pack.add`
  - `:PackRm <plugin...>`: remove plugins específicos (use `!` para forçar remoção de plugins ativos)
  - `:PackRmAll`: remove todos os plugins instalados (use `!` para pular confirmação)
- **Busca e Git via `fzf-lua` (`plugin/ui.lua`)**:
  - Arquivos/Buffers/Texto: `<leader>ff` (`files`), `<leader>fb` (`buffers`), `<leader>fg` (`live_grep`)
  - Git: `<leader>gs` (`git_status`), `<leader>gd` (`git_diff`), `<leader>gc` (`git_commits`), `<leader>gx` (`git_bcommits`), `<leader>gt` (`git_tags`), `<leader>gb` (`git_branches`)
- **Diagnósticos e Definições via `trouble.nvim` (`plugin/lsp.lua`)**:
  - `<leader>tx`: diagnósticos do workspace (`Trouble diagnostics toggle`)
  - `<leader>tX`: diagnósticos do buffer atual (`Trouble diagnostics toggle filter.buf=0`)
  - `td`: definições LSP em painel à direita (`size = 80`)
- **Autocompletar via `blink.cmp` (`plugin/lsp.lua`)**:
  - `preset = 'none'`
  - `<Tab>` / `<S-Tab>`: próximo / anterior (`fallback`)
  - `<CR>`: aceitar item (`fallback`)
  - `<C-\>`: exibir menu
  - `<C-e>`: ocultar menu

### Formatação e Estilo de Código

- **`.stylua.toml`**:
  - `column_width = 88`
  - `line_endings = "Unix"`
  - `indent_type = "Spaces"`
  - `indent_width = 2`
  - `quote_style = "AutoPreferSingle"`
  - `call_parentheses = "None"` (ex.: `require 'config.options'`, `vim.filetype.add { ... }`)
- **`.editorconfig`**: UTF-8, `end_of_line = lf`, `indent_style = space`, `indent_size = 2`, `trim_trailing_whitespace = false`, `insert_final_newline = false`.
- **Comando de formatação**: `stylua .` (com `stylua` versão 2 gerenciado via `mise.toml`).

### Particularidades e Workarounds Conhecidos

- **`trouble.nvim` (`plugin/lsp.lua`)**: Sobrescreve `trouble.view.treesitter.setup = function() end` via `pcall` antes de executar `require('trouble').setup(...)` para compatibilidade com a branch `main` do `nvim-treesitter`.
- **`which-key.nvim` (`plugin/ui.lua`)**: O `spec` possui descrições definidas manualmente (incluindo entradas legadas `<leader>w` e `<leader>q`, cujos atalhos foram removidos de `keymaps.lua`, e o comentário `-- Mini files` acima de `<leader>e`, que atualmente abre o `oil.nvim`).
- **`oil.nvim` (`plugin/ui.lua`)**: Define `is_hidden_file` para ocultar apenas `.git` por padrão (demais arquivos ocultos ficam visíveis).

## Dependências

### Requisitos Base do Sistema

- **Neovim** `>= 0.12`
- **`git`** (usado pelo `vim.pack` para clonar e atualizar plugins)
- **Nerd Font** configurada no terminal (ícones no `lualine`, `fzf-lua`, `oil.nvim` e `nvim-web-devicons`)
- **Provedor de clipboard do sistema** (`wl-clipboard`, `xclip` ou `xsel`, devido a `clipboard:append 'unnamedplus'`)

### Ferramentas Externas (CLI)

- **Busca (`fzf-lua`)**: `fzf`, `rg` (ripgrep) e, opcionalmente, `fd`.
- **Tree-sitter (`nvim-treesitter` branch `main`)**: compilador C (`gcc` ou `clang`) e `tree-sitter` CLI para compilar os parsers.
- **Gerenciador de toolchain (`mise`)**: opcional/recomendado; provisiona `stylua = "2"` conforme `mise.toml`.
- **Formatadores (`conform.nvim`)**:
  - `stylua` (`lua`)
  - `shfmt` (`sh`)
  - `ruff` (`python`: executa `ruff_fix`, `ruff_format` e `ruff_organize_imports`)
  - `taplo` (`toml`)
  - `yamlfmt` (`yaml`)
  - `dockerfmt` (`docker`)
- **Runtimes para servidores do Mason**: ferramentas como `node`/`npm`, `python3`/`pip`, `go`, `curl`, `tar` e `unzip` conforme os servidores LSP habilitados.

### Plugins Gerenciados pelo `vim.pack`

| Plugin | Arquivo | Versão (`version`) |
| :--- | :--- | :--- |
| `catppuccin/nvim` (`catppuccin`) | `plugin/00-theme.lua` | branch padrão |
| `HiPhish/rainbow-delimiters.nvim` | `plugin/editor.lua` | branch padrão |
| `nvim-treesitter/nvim-treesitter` | `plugin/editor.lua` | `main` |
| `lukas-reineke/indent-blankline.nvim` | `plugin/editor.lua` | branch padrão |
| `numToStr/Comment.nvim` | `plugin/editor.lua` | `vim.version.range '0.8.*'` |
| `windwp/nvim-autopairs` | `plugin/editor.lua` | branch padrão |
| `lewis6991/gitsigns.nvim` | `plugin/editor.lua` | `vim.version.range '1.*'` |
| `rafamadriz/friendly-snippets` | `plugin/lsp.lua` | branch padrão |
| `saghen/blink.cmp` | `plugin/lsp.lua` | `vim.version.range '1.*'` |
| `mason-org/mason-lspconfig.nvim` | `plugin/lsp.lua` | branch padrão |
| `mason-org/mason.nvim` | `plugin/lsp.lua` | `vim.version.range '2.*'` |
| `neovim/nvim-lspconfig` | `plugin/lsp.lua` | `vim.version.range '2.*'` |
| `stevearc/conform.nvim` | `plugin/lsp.lua` | branch padrão |
| `folke/trouble.nvim` | `plugin/lsp.lua` | `vim.version.range '3.*'` |
| `nvim-tree/nvim-web-devicons` | `plugin/lualine.lua`, `plugin/ui.lua` | branch padrão |
| `nvim-lualine/lualine.nvim` | `plugin/lualine.lua` | branch padrão |
| `ibhagwan/fzf-lua` | `plugin/ui.lua` | branch padrão |
| `folke/which-key.nvim` | `plugin/ui.lua` | `vim.version.range '3.*'` |
| `stevearc/oil.nvim` | `plugin/ui.lua` | `vim.version.range '2.15.*'` |

### Servidores LSP (`plugin/lsp.lua`)

Lista de servidores instalados via `mason-lspconfig` e habilitados via `vim.lsp.enable`:

- `ansiblels`
- `astro`
- `bashls`
- `cssls`
- `docker_language_server`
- `docker_compose_language_service`
- `gopls`
- `html`
- `jsonls`
- `lua_ls`
- `pyright`
- `ts_ls`
- `vue_ls`
- `yamlls`

### Parsers Tree-sitter (`plugin/editor.lua`)

Lista instalada via `nvim_treesitter.install`:

- `python`, `vue`, `html`, `bash`, `javascript`, `json`, `lua`, `dockerfile`, `yaml`, `markdown`, `markdown_inline`, `query`, `vim`, `vimdoc`, `gitcommit`, `gitignore`.

## Como Adicionar Novos Plugins e Extensões

### Adicionar um Novo Plugin

1. **Escolha ou crie o arquivo em `plugin/`**:
   - Tema/aparência: `plugin/00-theme.lua`
   - Edição e sintaxe: `plugin/editor.lua`
   - LSP, autocompletar, formatação e diagnósticos: `plugin/lsp.lua`
   - Statusline: `plugin/lualine.lua`
   - Interface, menus e navegação: `plugin/ui.lua`
   - Ou crie um novo arquivo `plugin/<nome>.lua` (carregado automaticamente em ordem alfabética após `init.lua`).

2. **Siga a ordem padrão dentro de `plugin/<nome>.lua`**:
   1. Declare dependências e o plugin principal em uma única chamada `vim.pack.add { ... }`.
   2. Fixe versões semver com `version = vim.version.range 'X.*'` quando o repositório usar tags semver.
   3. Se precisar de build hook após instalação/atualização, registre um autocmd `PackChanged` **antes** de `vim.pack.add`.
   4. Chame `require('<plugin>').setup { ... }` imediatamente após `vim.pack.add`.
   5. Defina atalhos (`vim.keymap.set`) e autocmds logo abaixo do `setup()`.
   6. Siga `.stylua.toml` (aspas simples e sem parênteses desnecessários quando possível).

3. **Registre atalhos no `which-key.nvim` (se aplicável)**:
   - Se adicionar atalhos com `<leader>`, verifique conflitos e adicione a descrição correspondente em `spec` dentro de `plugin/ui.lua`.

4. **Formate e valide**:
   - Execute `stylua .` na raiz do repositório.
   - Valide o carregamento sem erros com `nvim --headless "+checkhealth vim.pack" +qa`.
   - Versione as alterações junto com `nvim-pack-lock.json`.

### Adicionar um Novo Servidor LSP

1. Adicione o nome do servidor (padrão `nvim-lspconfig` / `mason-lspconfig`) na lista `servers` em `plugin/lsp.lua`. Isso o registra automaticamente no `ensure_installed` do `mason-lspconfig` e em `vim.lsp.enable(servers)`.
2. Caso o servidor precise de opções customizadas, crie `after/lsp/<nome_do_servidor>.lua` retornando a tabela `vim.lsp.Config`.

### Adicionar um Novo Formatador

1. Adicione o filetype e o(s) formatador(es) na tabela `formatters_by_ft` do `conform.nvim` em `plugin/lsp.lua`.
2. Garanta que o binário do formatador esteja instalado e disponível no `PATH` (ou declarado em `mise.toml`, quando aplicável).

### Adicionar um Novo Parser Tree-sitter

1. Adicione o nome da linguagem na lista passada para `nvim_treesitter.install { ... }` em `plugin/editor.lua`.
2. Execute `:TSUpdate` no Neovim se necessário.
