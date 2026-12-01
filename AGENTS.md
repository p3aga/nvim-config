# AGENTS.md

Guia de referência para agentes e contribuidores sobre a estrutura, configurações, dependências, convenções e fluxo de extensão desta configuração do Neovim.

## Visão Geral

- **Propósito**: Configuração pessoal do Neovim escrita em Lua.
- **Gerenciador de plugins**: [`lazy.nvim`](https://github.com/folke/lazy.nvim) (`--branch=stable`), configurado com `rocks = { enabled = false }`.
- **Compatibilidade alvo**: Neovim `>= 0.11` (utiliza a API nativa `vim.lsp.enable` / `vim.lsp.config` e `nvim-treesitter` na branch `main`; atualmente validada no Neovim `v0.12.6`).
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
│   └── queries/
│       └── markdown/
│           └── injections.scm
├── init.lua
├── lua/
│   ├── config/
│   │   ├── filetypes.lua
│   │   ├── keymaps.lua
│   │   ├── lazy.lua
│   │   └── options.lua
│   └── plugins/
│       ├── config/
│       │   ├── lsp/
│       │   │   ├── init.lua
│       │   │   └── servers.lua
│       │   └── lualine.lua
│       ├── editor.lua
│       ├── lsp.lua
│       ├── theme.lua
│       └── ui.lua
└── mise.toml
```

### Papel de Cada Arquivo

- **`init.lua`**: Ponto de entrada da configuração. Carrega os módulos base estritamente na ordem `config.filetypes` → `config.options` → `config.keymaps` → `config.lazy` (o `mapleader` e `maplocalleader` precisam ser definidos antes da inicialização do `lazy.nvim`).
- **`lua/config/filetypes.lua`**: Registra filetypes customizados via `vim.filetype.add` (atualmente mapeia `.mdx` para `markdown.mdx`).
- **`lua/config/options.lua`**: Define opções globais do editor, desabilita `netrw` (para uso do `oil.nvim`), habilita `exrc` e configura os sinais de diagnóstico (`E`, `W`, `I`, `H`).
- **`lua/config/keymaps.lua`**: Define `mapleader` (`<Space>`), `maplocalleader` (`,`), a função global `Close_buffer_or_exit()`, os atalhos de buffers (`<S-l>`, `<S-h>`, `<S-x>`) e `<leader>l` (`:Lazy`).
- **`lua/config/lazy.lua`**: Faz bootstrap automático do `lazy.nvim` em `vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'`, importa `{ import = 'plugins' }` e desabilita LuaRocks (`rocks = { enabled = false }`).
- **`lua/plugins/theme.lua`**: Spec do tema `catppuccin/nvim` (`name = 'catppuccin'`, `flavour = 'mocha'`, `lazy = false`, `priority = 1000`).
- **`lua/plugins/editor.lua`**: Specs de edição e sintaxe (`nvim-treesitter`, `rainbow-delimiters.nvim`, `indent-blankline.nvim`, `Comment.nvim`, `nvim-autopairs`, `gitsigns.nvim`).
- **`lua/plugins/lsp.lua`**: Specs de LSP, autocompletar, formatação e diagnósticos (`nvim-lspconfig`, `blink.cmp`, `friendly-snippets`, `mason.nvim`, `mason-lspconfig.nvim`, `conform.nvim`, `trouble.nvim`).
- **`lua/plugins/ui.lua`**: Specs de interface e navegação (`lualine.nvim`, `fzf-lua`, `which-key.nvim`, `oil.nvim`, `nvim-web-devicons`).
- **`lua/plugins/config/lualine.lua`**: Configuração customizada do `lualine` usando a paleta `mocha` do `catppuccin`.
- **`lua/plugins/config/lsp/init.lua`**: Habilita os servidores via `vim.lsp.enable(servers)`, configura `vim.diagnostic.config` (`virtual_text = true`, `severity_sort = true`) e define configurações específicas por servidor (atualmente `lua_ls` com `globals = { 'vim' }`).
- **`lua/plugins/config/lsp/servers.lua`**: Lista única de nomes de servidores LSP compartilhada entre `mason-lspconfig` (`ensure_installed`) e `vim.lsp.enable`.
- **`after/queries/markdown/injections.scm`**: Extensão (`; extends`) de queries do Tree-sitter para injetar `typescript` em nós `inline` que iniciam com `import` ou `export` em arquivos Markdown/MDX.
- **`mise.toml` / `.stylua.toml` / `.editorconfig`**: Ferramentas de desenvolvimento (`stylua = "2"`) e regras de formatação do código.
- **`.gitignore`**: Ignora `lazy-lock.json`, `plugin`, `*.bkp` e `.venv`.
- **`README.txt` / `LICENSE`**: Descrição breve e licença do repositório.

## Configurações Principais

### Opções do Editor (`lua/config/options.lua`)

- **Desabilitação do `netrw`**: `vim.g.loaded_netrw = 1` e `vim.g.loaded_netrwPlugin = 1`.
- **Configuração por projeto**: `vim.o.exrc = true` (permite arquivos locais `.nvim.lua` / `.exrc`).
- **Visualização e cursor**: `number`, `relativenumber`, `cursorline`, `scrolloff = 5`, `signcolumn = 'yes'`, `termguicolors`, `background = 'dark'`, `guicursor = 'n:block,i:ver1,v:hor1'`, `list = true` com `space:⋅`.
- **Indentação e quebra de linha**: `tabstop = 2`, `shiftwidth = 2`, `expandtab = true`, `autoindent = true`, `wrap = true`.
- **Busca e janelas**: `ignorecase = true`, `smartcase = true`, `splitright = true`, `splitbelow = true`, `confirm = true`, `mouse = 'a'`.
- **Texto e clipboard**: `backspace = 'indent,eol,start'`, `iskeyword:append '-'`, `clipboard:append 'unnamedplus'`.
- **Diagnósticos**: sinais textuais `ERROR = 'E'`, `WARN = 'W'`, `INFO = 'I'`, `HINT = 'H'`, além de `virtual_text = true` e `severity_sort = true` em `lua/plugins/config/lsp/init.lua`.

### Atalhos Principais

- **Leaders**: `<Space>` (`mapleader`), `,` (`maplocalleader`).
- **Buffers (`lua/config/keymaps.lua`)**:
  - `<S-l>`: próximo buffer (`:bnext`)
  - `<S-h>`: buffer anterior (`:bprev`)
  - `<S-x>`: fecha o buffer atual ou sai do Neovim se restar apenas 1 buffer listado (`Close_buffer_or_exit`, com aviso caso haja alterações não salvas)
- **Menus e Utilitários**:
  - `<leader>l`: abre o `lazy.nvim` (`:Lazy`)
  - `<leader>m`: abre o `mason.nvim` (`:Mason`)
  - `<leader>e`: abre/fecha o `oil.nvim` (`:Oil` / `actions.close` dentro do Oil)
  - `<leader>d`: formata o buffer/seleção com `conform.nvim` (`async = true`, `lsp_format = 'fallback'`)
- **Busca e Git via `fzf-lua` (`lua/plugins/ui.lua`)**:
  - Arquivos/Buffers/Texto: `<leader>ff` (`files`), `<leader>fb` (`buffers`), `<leader>fg` (`live_grep`)
  - Git: `<leader>gs` (`git_status`), `<leader>gd` (`git_diff`), `<leader>gc` (`git_commits`), `<leader>gx` (`git_bcommits`), `<leader>gt` (`git_tags`), `<leader>gb` (`git_branches`)
- **Diagnósticos e Definições via `trouble.nvim` (`lua/plugins/lsp.lua`)**:
  - `<leader>tx`: diagnósticos do workspace (`Trouble diagnostics toggle`)
  - `<leader>tX`: diagnósticos do buffer atual (`Trouble diagnostics toggle filter.buf=0`)
  - `td`: definições LSP em painel à direita (`size = 80`)
- **Autocompletar via `blink.cmp` (`lua/plugins/lsp.lua`)**:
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

- **`trouble.nvim` (`lua/plugins/lsp.lua`)**: Sobrescreve `trouble.view.treesitter.setup = function() end` via `pcall` antes de executar `require('trouble').setup(opts)` para compatibilidade com a branch `main` do `nvim-treesitter`.
- **`which-key.nvim` (`lua/plugins/ui.lua`)**: O `spec` possui descrições definidas manualmente (incluindo entradas legadas `<leader>w` e `<leader>q`, cujos atalhos foram removidos de `keymaps.lua`, e o comentário `-- Mini files` acima de `<leader>e`, que atualmente abre o `oil.nvim`).
- **`oil.nvim` (`lua/plugins/ui.lua`)**: Define `is_hidden_file` para ocultar apenas `.git` por padrão (demais arquivos ocultos ficam visíveis).

## Dependências

### Requisitos Base do Sistema

- **Neovim** `>= 0.11`
- **`git`** (usado pelo `lazy.nvim` para clonar e atualizar plugins)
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

### Plugins Gerenciados pelo `lazy.nvim`

| Plugin | Arquivo | Pin (`version` / branch) | Carregamento | Dependências declaradas |
| :--- | :--- | :--- | :--- | :--- |
| `catppuccin/nvim` (`catppuccin`) | `lua/plugins/theme.lua` | — | `lazy = false`, `priority = 1000` | — |
| `nvim-treesitter/nvim-treesitter` | `lua/plugins/editor.lua` | `main` (lockfile) | `lazy = false`, `build = ':TSUpdate'` | `HiPhish/rainbow-delimiters.nvim` |
| `lukas-reineke/indent-blankline.nvim` | `lua/plugins/editor.lua` | — | `event = 'VeryLazy'` | — |
| `numToStr/Comment.nvim` | `lua/plugins/editor.lua` | `v0.8.*` | `event = 'VeryLazy'` | — |
| `windwp/nvim-autopairs` | `lua/plugins/editor.lua` | — | `event = 'VeryLazy'` | — |
| `lewis6991/gitsigns.nvim` | `lua/plugins/editor.lua` | `v1.*` | `event = 'VeryLazy'` | — |
| `neovim/nvim-lspconfig` | `lua/plugins/lsp.lua` | `v2.*` | `event = 'VeryLazy'` | `saghen/blink.cmp`, `mason-org/mason.nvim` |
| `saghen/blink.cmp` | `lua/plugins/lsp.lua` | `v1.*` | `lazy = true` | `rafamadriz/friendly-snippets` |
| `mason-org/mason.nvim` | `lua/plugins/lsp.lua` | `v2.*` | `keys` (`<leader>m`) / dependência LSP | `mason-org/mason-lspconfig.nvim` |
| `stevearc/conform.nvim` | `lua/plugins/lsp.lua` | — | `event = { 'BufWritePre' }`, `cmd`, `keys` | — |
| `folke/trouble.nvim` | `lua/plugins/lsp.lua` | `v3.*` | `keys` (`<leader>tx`, `<leader>tX`, `td`) | — |
| `nvim-lualine/lualine.nvim` | `lua/plugins/ui.lua` | — | `event = 'VeryLazy'` | `nvim-tree/nvim-web-devicons` |
| `ibhagwan/fzf-lua` | `lua/plugins/ui.lua` | — | `keys` (`<leader>f*`, `<leader>g*`) | `nvim-tree/nvim-web-devicons` |
| `folke/which-key.nvim` | `lua/plugins/ui.lua` | `v3.*` | `event = 'VeryLazy'` | — |
| `stevearc/oil.nvim` | `lua/plugins/ui.lua` | `v2.15.*` | `keys` (`<leader>e`) | `nvim-tree/nvim-web-devicons` |
| `nvim-tree/nvim-web-devicons` | `lua/plugins/ui.lua` | — | `lazy = true` | — |

### Servidores LSP (`lua/plugins/config/lsp/servers.lua`)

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

### Parsers Tree-sitter (`lua/plugins/editor.lua`)

Lista instalada via `nvim_treesitter.install`:

- `python`, `vue`, `html`, `bash`, `javascript`, `json`, `lua`, `dockerfile`, `yaml`, `markdown`, `markdown_inline`, `query`, `vim`, `vimdoc`, `gitcommit`, `gitignore`.

## Como Adicionar Novos Plugins e Extensões

### Adicionar um Novo Plugin

1. **Escolha o arquivo de spec em `lua/plugins/`**:
   - Edição e sintaxe: `lua/plugins/editor.lua`
   - LSP, autocompletar, formatação e diagnósticos: `lua/plugins/lsp.lua`
   - Interface, menus e navegação: `lua/plugins/ui.lua`
   - Aparência/tema: `lua/plugins/theme.lua`
   - Ou crie um novo arquivo `lua/plugins/<categoria>.lua` retornando uma lista de specs (ele será importado automaticamente por `{ import = 'plugins' }` em `lua/config/lazy.lua`).

2. **Escreva a spec seguindo as convenções do projeto**:
   - Prefira lazy-loading com `event = 'VeryLazy'`, `cmd`, `ft` ou `keys`.
   - Fixe versões com `version = 'vX.*'` quando o plugin usar tags semver.
   - Siga `.stylua.toml` (aspas simples e sem parênteses desnecessários quando possível).
   - Se o plugin depender de ícones, declare `'nvim-tree/nvim-web-devicons'` em `dependencies`.
   - Lembre-se que `rocks = { enabled = false }` está ativo em `lua/config/lazy.lua`: plugins que dependem de LuaRocks exigirão alteração dessa opção.

   Exemplo com configuração inline (`opts`):

   ```lua
   {
     'autor/nome-do-plugin.nvim',
     version = 'v1.*',
     event = 'VeryLazy',
     dependencies = 'nvim-tree/nvim-web-devicons',
     opts = {
       enable = true,
     },
   }
   ```

3. **Extraia configurações extensas para `lua/plugins/config/`**:
   - Crie `lua/plugins/config/<plugin>.lua` e carregue-o na spec com:

   ```lua
   config = function()
     require 'plugins.config.<plugin>'
   end
   ```

   - **Atenção**: **nunca** crie `lua/plugins/config/init.lua`, pois `{ import = 'plugins' }` no `lazy.nvim` faz scan dos submódulos de `lua/plugins/` e tentaria carregá-lo como uma plugin spec.

4. **Registre atalhos no `which-key.nvim` (se aplicável)**:
   - Se adicionar atalhos com `<leader>`, verifique conflitos e adicione a descrição correspondente em `spec` dentro de `lua/plugins/ui.lua`.

5. **Formate e valide**:
   - Execute `stylua .` na raiz do repositório.
   - Valide o carregamento sem erros com `nvim --headless +qa` e sincronize/instale via `:Lazy sync` dentro do Neovim.
   - Não versione `lazy-lock.json` (arquivo listado no `.gitignore`).

### Adicionar um Novo Servidor LSP

1. Adicione o nome do servidor (padrão `nvim-lspconfig` / `mason-lspconfig`) na lista retornada por `lua/plugins/config/lsp/servers.lua`. Isso o registra automaticamente tanto no `ensure_installed` do `mason-lspconfig` quanto no `vim.lsp.enable(servers)`.
2. Caso o servidor precise de opções customizadas, adicione `vim.lsp.config('<nome_do_servidor>', { ... })` em `lua/plugins/config/lsp/init.lua`.

### Adicionar um Novo Formatador

1. Adicione o filetype e o(s) formatador(es) na tabela `formatters_by_ft` da spec do `conform.nvim` em `lua/plugins/lsp.lua`.
2. Garanta que o binário do formatador esteja instalado e disponível no `PATH` (ou declarado em `mise.toml`, quando aplicável).

### Adicionar um Novo Parser Tree-sitter

1. Adicione o nome da linguagem na lista passada para `nvim_treesitter.install { ... }` em `lua/plugins/editor.lua`.
2. Execute `:TSUpdate` no Neovim se necessário.
