-- Install packer
local install_path = vim.fn.stdpath 'data' .. '/site/pack/packer/start/packer.nvim'

if vim.fn.empty(vim.fn.glob(install_path)) > 0 then
  vim.fn.execute('!git clone https://github.com/wbthomason/packer.nvim ' .. install_path)
end

vim.api.nvim_exec(
  [[
  augroup Packer
    autocmd!
    autocmd BufWritePost init.lua PackerCompile
  augroup end
]],
  false
)

local use = require('packer').use
require('packer').startup(function()
  use 'wbthomason/packer.nvim' -- Package manager
  use 'tpope/vim-fugitive' -- Git commands in nvim
  use 'tpope/vim-rhubarb' -- Fugitive-companion to interact with github
  use 'tpope/vim-commentary' -- "gc" to comment visual regions/lines
  use 'ludovicchabant/vim-gutentags' -- Automatic tags management
  -- UI to select things (files, grep results, open buffers...)
  use { 'nvim-telescope/telescope.nvim', requires = { 'nvim-lua/plenary.nvim' } }
  use 'joshdick/onedark.vim' -- Theme inspired by Atom
  use 'itchyny/lightline.vim' -- Fancier statusline
  -- Add indentation guides even on blank lines
  use 'lukas-reineke/indent-blankline.nvim'
  -- Add git related info in the signs columns and popups
  use { 'lewis6991/gitsigns.nvim', requires = { 'nvim-lua/plenary.nvim' } }
  -- Highlight, edit, and navigate code using a fast incremental parsing library
  use 'nvim-treesitter/nvim-treesitter'
  -- Additional textobjects for treesitter
  use 'nvim-treesitter/nvim-treesitter-textobjects'
  -- Get current scope on statusline
  use 'nvim-treesitter/nvim-treesitter-context'
  use 'neovim/nvim-lspconfig' -- Collection of configurations for built-in LSP client
  use 'hrsh7th/nvim-cmp' -- Autocompletion plugin
  use 'hrsh7th/cmp-nvim-lsp'
  use 'saadparwaiz1/cmp_luasnip'
  use 'L3MON4D3/LuaSnip' -- Snippets plugin

  -- MN additions.
  -- use { 'louchen1990/rainbow' }
  -- use { 'p00f/nvim-ts-rainbow' }
  use { 'HiPhish/rainbow-delimiters.nvim' }
  use { 'tpope/vim-surround' }
  use { 'rrethy/vim-hexokinase' }
  -- use {'rrethy/vim-hexokinase', run = 'cd ~/.local/share/nvim/site/pack/packer/start/vim-hexokinase && make hexokinase'}
  -- use { 'norcalli/nvim-colorizer.lua' }
  -- What does vim-impaired, vim-commentary do?
  use { 'tpope/vim-unimpaired' }
  use { 'plasticboy/vim-markdown' }
  use { 'windwp/nvim-autopairs' }
  use { 's1n7ax/nvim-terminal' }
  use { 'WhoIsSethDaniel/toggle-lsp-diagnostics.nvim' }
  use { 'wellle/targets.vim'}
  use { 'untitled-ai/jupyter_ascending.vim' }
  -- use { 'bredl/nvim-ipy' }
  -- Themes.
  use { 'NLKNguyen/papercolor-theme' } -- vim
  use { 'Th3Whit3Wolf/one-nvim' } -- vim
  use { 'jsit/toast.vim' } -- vim
  use { 'ayu-theme/ayu-vim' } -- vim
  -- use { 'tjdevries/colorbuddy.vim' } -- vim
  -- use { 'Th3Whit3Wolf/onebuddy' } -- vim
  -- use { 'kaicataldo/material.vim', { 'branch': 'main' } }
  use { 'rafamadriz/neon' }
  use { 'Th3Whit3Wolf/space-nvim' }
  use { 'sainnhe/everforest' }
  use { 'sainnhe/edge' }
  use { 'Pocco81/Catppuccino.nvim', as = "catppuccin" }
  use { 'ishan9299/modus-theme-vim'}
  use { "adisen99/codeschool.nvim", requires = {"rktjmp/lush.nvim"} }
  use { 'rose-pine/neovim' }
  use { 'rakr/vim-one' }
end)

--Incremental live completion (note: this is now a default on master)
vim.o.inccommand = 'nosplit'

--Set highlight on search
vim.o.hlsearch = false

--Make line numbers default
vim.wo.number = true

--Do not save when switching buffers (note: this is now a default on master)
vim.o.hidden = true

--Enable mouse mode
vim.o.mouse = 'a'

--Enable break indent
vim.o.breakindent = true

--Save undo history
vim.opt.undofile = true

--Case insensitive searching UNLESS /C or capital in search
vim.o.ignorecase = true
vim.o.smartcase = true

--Decrease update time
vim.o.updatetime = 250
vim.wo.signcolumn = 'yes'

--Set colorscheme (order is important here)
vim.o.termguicolors = true
vim.g.onedark_terminal_italics = 2

-- Remap space as leader key.
vim.api.nvim_set_keymap('', '<Space>', '<Nop>', { noremap = true, silent = true })
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

--Remap for dealing with word wrap
vim.api.nvim_set_keymap('n', 'k', "v:count == 0 ? 'gk' : 'k'", { noremap = true, expr = true, silent = true })
vim.api.nvim_set_keymap('n', 'j', "v:count == 0 ? 'gj' : 'j'", { noremap = true, expr = true, silent = true })

-- Highlight on yank
vim.api.nvim_exec(
  [[
  augroup YankHighlight
    autocmd!
    autocmd TextYankPost * silent! lua vim.highlight.on_yank()
  augroup end
]],
  false
)

-- Y yank until the end of line  (note: this is now a default on master)
vim.api.nvim_set_keymap('n', 'Y', 'y$', { noremap = true })

-- Rainbow delimiters.
-- This module contains a number of default definitions.
-- local rainbow_delimiters = require 'rainbow-delimiters'

-- @type rainbow_delimiters.config
-- require('rainbow-delimiters.setup').setup{}
-- require('rainbow-delimiters.setup').setup {
--   strategy = {
--     [''] = rainbow_delimiters.strategy['global'],
--     vim = rainbow_delimiters.strategy['local'],
--   },
--   query = {
--     [''] = 'rainbow-delimiters',
--     lua = 'rainbow-blocks',
--   },
--   priority = {
--     [''] = 110,
--     lua = 210,
--   },
--   highlight = {
--     'RainbowDelimiterRed',
--     'RainbowDelimiterYellow',
--     'RainbowDelimiterBlue',
--     'RainbowDelimiterOrange',
--     'RainbowDelimiterGreen',
--     'RainbowDelimiterViolet',
--     'RainbowDelimiterCyan',
--   },
-- }

--Map blankline
-- vim.g.indent_blankline_char = '┊'
-- vim.g.indent_blankline_filetype_exclude = { 'help', 'packer' }
-- vim.g.indent_blankline_buftype_exclude = { 'terminal', 'nofile' }
-- vim.g.indent_blankline_char_highlight = 'LineNr'
-- vim.g.indent_blankline_show_trailing_blankline_indent = false
-- vim.g.indent_blankline_show_first_indent_level = false
-- local highlight = { "NonText", "Whitespace", char='▏'}
-- local hooks = require "ibl.hooks"
-- hooks.register(
--   hooks.type.WHITESPACE,
--   hooks.builtin.hide_first_space_indent_level
-- )
local highlight = { "NonText", "Whitespace", }
require("ibl").setup {
  indent = { highlight = highlight, char='▏'},
  whitespace = {
    highlight = hightlight,
    remove_blankline_trail = true,
  },
  scope = {
    enabled = true, show_end = false, show_exact_scope = true,
    
  },
}

-- local highlight = {
--     "CursorColumn",
--     "Whitespace",
-- }
-- require("ibl").setup {
--     indent = { highlight = highlight, char = "" },
--     whitespace = {
--         highlight = highlight,
--         remove_blankline_trail = false,
--     },
--     scope = { enabled = false },
-- }

-- require("ibl").setup()

-- Gitsigns
-- require('gitsigns').setup {
--   signs = {
--     add = { hl = 'GitGutterAdd', text = '+' },
--     change = { hl = 'GitGutterChange', text = '~' },
--     delete = { hl = 'GitGutterDelete', text = '_' },
--     topdelete = { hl = 'GitGutterDelete', text = '‾' },
--     changedelete = { hl = 'GitGutterChange', text = '~' },
--   },
-- }
require('gitsigns').setup {
  signs = {
    add = { text = '+' },
    change = { text = '~' },
    delete = { text = '_' },
    topdelete = { text = '‾' },
    changedelete = { text = '~' },
  },
}

-- Telescope
require('telescope').setup {
  defaults = {
    layout_config = {
      horizontal = {
        width = 0.99, -- % of the screen width
        height = 0.90,
        preview_width = 0.5, -- results | preview size %
      },
    },
    mappings = {
      i = {
        ['<C-u>'] = false,
        ['<C-d>'] = false,
      },
    },
  },
}
local km = vim.api.nvim_set_keymap

-- Esc in insert mode (if kb tab cannot be re-assigned).
km('i', 'kk', '<Esc>l', { noremap = true, silent = true })
-- In neovim we can safely remap Esc to any key:
-- nnoremap <Esc> <Tab>
-- ALT+hjkL !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

--Add leader shortcuts
km(
    'n', '<leader>o',
    [[<cmd>lua require('telescope.builtin').buffers()<CR>]],
    { noremap = true, silent = true }
)
km(
    'n', '<leader>sf',
    [[<cmd>lua require('telescope.builtin').find_files({previewer = false})<CR>]],
    { noremap = true, silent = true }
)
km(
    'n', '<leader>sb',
    [[<cmd>lua require('telescope.builtin').current_buffer_fuzzy_find()<CR>]],
    { noremap = true, silent = true }
)
km(
    'n', '<leader>sh',
    [[<cmd>lua require('telescope.builtin').help_tags()<CR>]],
    { noremap = true, silent = true }
)
km(
    'n',
    '<leader>st', [[<cmd>lua require('telescope.builtin').tags()<CR>]],
    { noremap = true, silent = true }
)
km(
    'n', '<leader>sd',
    [[<cmd>lua require('telescope.builtin').grep_string()<CR>]],
    { noremap = true, silent = true }
)
km('n', '<leader>sp', [[<cmd>lua require('telescope.builtin').live_grep()<CR>]], { noremap = true, silent = true })
km('n', '<leader>so', [[<cmd>lua require('telescope.builtin').tags{ only_current_buffer = true }<CR>]], { noremap = true, silent = true })
km('n', '<leader>?', [[<cmd>lua require('telescope.builtin').oldfiles()<CR>]], { noremap = true, silent = true })

-- Treesitter configuration
-- Parsers must be installed manually via :TSInstall
require('nvim-treesitter.configs').setup {
  highlight = {
    enable = true, -- false will disable the whole extension
    -- link = { TSError = 'Normal'}  -- how to disable syntax checking in i?
  },
  incremental_selection = {
    enable = true,
    keymaps = {
      init_selection = 'gnn',
      node_incremental = 'grn',
      scope_incremental = 'grc',
      node_decremental = 'grm',
    },
  },
  indent = {
    enable = true,
    disable = { "go" },
  },
  textobjects = {
    select = {
      enable = true,
      lookahead = true, -- Automatically jump forward to textobj, similar to targets.vim
      keymaps = {
        -- You can use the capture groups defined in textobjects.scm
        ['af'] = '@function.outer',
        ['if'] = '@function.inner',
        ['ac'] = '@class.outer',
        ['ic'] = '@class.inner',
      },
    },
    move = {
      enable = true,
      set_jumps = true, -- whether to set jumps in the jumplist
      goto_next_start = {
        [']m'] = '@function.outer',
        [']]'] = '@class.outer',
      },
      goto_next_end = {
        [']M'] = '@function.outer',
        [']['] = '@class.outer',
      },
      goto_previous_start = {
        ['[m'] = '@function.outer',
        ['[['] = '@class.outer',
      },
      goto_previous_end = {
        ['[M'] = '@function.outer',
        ['[]'] = '@class.outer',
      },
    },
  },
}

-- LSP settings
local on_attach = function(_, bufnr)
  vim.api.nvim_buf_set_option(bufnr, 'omnifunc', 'v:lua.vim.lsp.omnifunc')

  local opts = { noremap = true, silent = true }
  local km = vim.api.nvim_buf_set_keymap
  km(bufnr, 'n', 'gD', '<Cmd>lua vim.lsp.buf.declaration()<CR>', opts)
  km(bufnr, 'n', 'gd', '<Cmd>lua vim.lsp.buf.definition()<CR>', opts)
  km(bufnr, 'n', 'K', '<Cmd>lua vim.lsp.buf.hover()<CR>', opts)
  km(bufnr, 'n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<CR>', opts)
  km(bufnr, 'n', '<C-k>', '<cmd>lua vim.lsp.buf.signature_help()<CR>', opts)
  km(bufnr, 'n', '<leader>wa', '<cmd>lua vim.lsp.buf.add_workspace_folder()<CR>', opts)
  km(bufnr, 'n', '<leader>wr', '<cmd>lua vim.lsp.buf.remove_workspace_folder()<CR>', opts)
  km(bufnr, 'n', '<leader>wl', '<cmd>lua print(vim.inspect(vim.lsp.buf.list_workspace_folders()))<CR>', opts)
  km(bufnr, 'n', '<leader>d', '<cmd>lua vim.lsp.buf.type_definition()<CR>', opts)
  km(bufnr, 'n', '<leader>rn', '<cmd>lua vim.lsp.buf.rename()<CR>', opts)
  km(bufnr, 'n', 'gr', '<cmd>lua vim.lsp.buf.references()<CR>', opts)
  km(bufnr, 'n', '<leader>ca', '<cmd>lua vim.lsp.buf.code_action()<CR>', opts)
  -- km(bufnr, 'v', '<leader>ca', '<cmd>lua vim.lsp.buf.range_code_action()<CR>', opts)
  km(bufnr, 'n', '<leader>e', '<cmd>lua vim.diagnostic.open_float()<CR>', opts)
  km(bufnr, 'n', '[d', '<cmd>lua vim.diagnostic.jump({ count = -1, float = true })<CR>', opts)
  km(bufnr, 'n', ']d', '<cmd>lua vim.diagnostic.jump({ count = 1, float = true })<CR>', opts)
  km(bufnr, 'n', '<leader>q', '<cmd>lua vim.diagnostic.setloclist()<CR>', opts)
  km(bufnr, 'n', '<leader>so', [[<cmd>lua require('telescope.builtin').lsp_document_symbols()<CR>]], opts)
  vim.cmd [[ command! -buffer Format lua vim.lsp.buf.format() ]]
end

-- nvim-cmp supports additional completion capabilities
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = require('cmp_nvim_lsp').default_capabilities(capabilities)

-- Enable the following language servers
local servers = { 'clangd', 'rust_analyzer', 'pyright', 'ts_ls', 'gopls' }
local server_settings = {
  pyright = {
    settings = {
      python = {
        analysis = {
          -- Override the unused-variable rule so it’s never reported
          diagnosticSeverityOverrides = {
            -- reportUnusedVariable = "none",
            reportUnusedVariable = false,
          },
        },
      },
    },
  },
}

for _, server in ipairs(servers) do
  vim.lsp.config(server, vim.tbl_deep_extend('force', {
    on_attach = on_attach,
    capabilities = capabilities,
  }, server_settings[server] or {}))
  vim.lsp.enable(server)
end

-- Example custom server
-- local sumneko_root_path = vim.fn.getenv 'HOME' .. '/.local/bin/sumneko_lua' -- Change to your sumneko root installation
-- local sumneko_binary = sumneko_root_path .. '/bin/linux/lua-language-server'

-- Make runtime files discoverable to the server
local runtime_path = vim.split(package.path, ';')
table.insert(runtime_path, 'lua/?.lua')
table.insert(runtime_path, 'lua/?/init.lua')

vim.diagnostic.config({
  virtual_lines = false,
  virtual_text = {
    spacing = 2,  -- how much space between code and text
    prefix  = '●',  -- (optional) icon before the message
    -- Only show warnings and errors as virtual text
    -- severity = { min = vim.diagnostic.severity.WARN },
  },
  underline = false,
})

-- require('lspconfig').sumneko_lua.setup {
--   cmd = { sumneko_binary, '-E', sumneko_root_path .. '/main.lua' },
--   on_attach = on_attach,
--   capabilities = capabilities,
--   settings = {
--     Lua = {
--       runtime = {
--         -- Tell the language server which version of Lua you're using (most likely LuaJIT in the case of Neovim)
--         version = 'LuaJIT',
--         -- Setup your lua path
--         path = runtime_path,
--       },
--       diagnostics = {
--         -- Get the language server to recognize the `vim` global
--         globals = { 'vim' },
--       },
--       workspace = {
--         -- Make the server aware of Neovim runtime files
--         library = vim.api.nvim_get_runtime_file('', true),
--       },
--       -- Do not send telemetry data containing a randomized but unique identifier
--       telemetry = {
--         enable = false,
--       },
--     },
--   },
-- }

-- Set completeopt to have a better completion experience
vim.o.completeopt = 'menuone,noselect'

-- luasnip setup
local luasnip = require 'luasnip'

-- Combine luasnip with nvim-cmp.
local has_words_before = function()
  local line, col = unpack(vim.api.nvim_win_get_cursor(0))
  return col ~= 0 and vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1]:sub(col, col):match("%s") == nil
end

-- nvim-cmp setup
local cmp = require 'cmp'
cmp.setup {
  snippet = {
    expand = function(args)
      require('luasnip').lsp_expand(args.body)
    end,
  },
  completion = {
    autocomplete = false,
  },
  mapping = {
    ['<C-p>'] = cmp.mapping.select_prev_item(),
    ['<C-n>'] = cmp.mapping.select_next_item(),
    ['<C-d>'] = cmp.mapping.scroll_docs(-4),
    ['<C-f>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<C-e>'] = cmp.mapping.close(),
    ['<CR>'] = cmp.mapping.confirm {
      behavior = cmp.ConfirmBehavior.Replace,
      select = true,
    },
    ["<Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      elseif luasnip.expand_or_jumpable() then
        luasnip.expand_or_jump()
      elseif has_words_before() then
        cmp.complete()
      else
        fallback()
      end
    end, { "i", "s" }),

    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif luasnip.jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { "i", "s" }),
  },
  sources = {
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
  },
}

-- nvim-autopairs setup
require('nvim-autopairs').setup{}


-- MN translation of vimrc to init.lua --------------------------------------

-- Tab settings (use `:h et` to see is it bound to the buffer).
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.tabstop = 2
-- Set relative line numbers and no number.
-- vim.wo.nonumber = true
vim.api.nvim_command('set nonumber')
vim.api.nvim_command('set rnu')

-- Set cursor line
vim.wo.cursorline = true
vim.wo.cursorlineopt = 'line' -- 'line' 'number'
vim.api.nvim_command([[ au BufLeave * setlocal nocursorcolumn ]])

-- Get some room when scrolling on the edges of the screen.
vim.opt.scrolloff = 3

-- New splits are going below and right.
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Make backspaces more powerful.
vim.opt.backspace = 'indent,start,eol'

-- Conceal cursor for markdown.
vim.wo.concealcursor = 'nc'
vim.wo.conceallevel = 2

-- Markdown specifics.
vim.g.vim_markdown_folding_disabled = 1
vim.g.vim_markdown_strikethrough = 1
vim.g.vim_markdown_json_frontmatter = 1

vim.api.nvim_exec(
  [[
  augroup Markdown
    autocmd!
    autocmd FileType markdown setlocal spell
    " autocmd BufNewFile,BufRead *.md setlocal spell
    au BufNewFile,BufFilePre,BufRead *.md set filetype=markdown tw=80 fo+=t
    au BufNewFile,BufFilePre,BufRead *.md set colorcolumn=80
    au BufNewFile,BufFilePre,BufRead *.md set conceallevel=2
    au BufNewFile,BufFilePre,BufRead *.md set ts=2 softtabstop=2 expandtab
    au BufNewFile,BufFilePre,BufRead *.md set nonumber rnu
  augroup end
]],
  false
)

-- FE specifics.
vim.api.nvim_exec(
  [[
  augroup FE
    autocmd!
    au BufNewFile,BufFilePre,BufRead *.html set filetype=htmldjango tw=80 fo+=t
    au BufNewFile,BufFilePre,BufRead *.md set colorcolumn=80
    au BufNewFile,BufFilePre,BufRead *.md set ts=2 softtabstop=2 expandtab
  augroup end
]],
  false
)

vim.api.nvim_exec(
  [[
  augroup GoLang
    autocmd!
    au BufNewFile,BufFilePre,BufRead *.go set ts=4 softtabstop=4 sw=4 expandtab
  augroup end
]],
  false
)

-- Folding with a tree-sitter.
vim.opt.foldmethod = 'expr'
vim.opt.foldexpr = 'nvim_treesitter#foldexpr()'

-- Color column.
vim.opt.colorcolumn = '79'

-- Give me some fenced codeblock goodness (works by default?).
-- vim.cmd [[
-- let g.markdown_fenced_languages = [ 'html', 'javascript', 'css', 'lua', 'vim', 'python' ]
-- ]]

-- Jump to the last position when reopening a file.
vim.cmd [[
if has("autocmd")
  au BufReadPost * if line("'\"") > 0 && line("'\"") <= line("$")
        \| exe "normal! g'\"" | endif
endif
]]

-- nvim-terminal setup.
vim.o.hidden = true

require('nvim-terminal').setup({
    window = {
        -- Do `:h :botright` for more information
        -- NOTE: width or height may not be applied in some "pos"
        position = 'botright',

        -- Do `:h split` for more information
        split = 'sp',

        -- Width of the terminal
        width = 50,

        -- Height of the terminal
        height = 47,
        -- height = math.floor(vim.o.lines * 0.5),
    },

    -- keymap to disablesb all the default keymaps
    disable_default_keymaps = false,

    -- keymap to toggle open and close terminal window
    toggle_keymap = '<M-t>',

    -- increase the window width by when you hit the keymap
    window_height_change_amount = 2,

    -- increase the window height by when you hit the keymap
    window_width_change_amount = 2,

    -- keymap to increase the window width
    increase_width_keymap = '<leader><leader>+',

    -- keymap to decrease the window width
    decrease_width_keymap = '<leader><leader>-',

    -- keymap to increase the window height
    increase_height_keymap = '<leader>=',

    -- keymap to decrease the window height
    decrease_height_keymap = '<leader>-',

    terminals = {
        -- keymaps to open nth terminal
        {keymap = '<leader>1'},
        {keymap = '<leader>2'},
        {keymap = '<leader>3'},
        {keymap = '<leader>4'},
        {keymap = '<leader>5'},
    },
})

-- nvim-ts-rainbow setup.
-- require('nvim-treesitter.configs').setup {
  -- rainbow = {
    -- enable = true,
    -- Also highliht non-bracket delimiters like html tags, boolean or table.
    -- extended_mode = true,
    -- max_file_lines = nil, -- Do not enable for files with more than n lines
    -- colors = {}, -- table of hex strings
    -- termcolors = {} -- table of colour name strings
  -- }
-- }

-- nvim-colorizer setup.
-- require('colorizer').setup()
-- require 'colorizer'.setup {
--   css = { rgb_fn = true; RRGGBBAA = true; };
--   'javascript';
--   html = { mode = 'foreground'};
-- }

-- vim-hexokinase setup.
vim.g.Hexokinase_highlighters = {'virtual'}

-- TODO: Do I need: wildmenu, wildmode, nospell, redrawtime?
-- py/md specifics?

-- Set completeopt to have a better completion experience
vim.o.completeopt='menuone,noinsert,noselect'

-- Changed default timeout for key combos from 1000 to 333ms.
vim.opt.timeoutlen = 333

-- New line after comment does not start as a comment line.
vim.o.formatoptions = 'jcql'

-- Easy split-jumps with <leader> key.
local keymap = vim.api.nvim_set_keymap
local opts = { noremap = true } -- no recursive mapping
keymap('n', '<leader>j', '<C-w>j', opts)
keymap('n', '<leader>k', '<C-w>k', opts)
keymap('n', '<leader>h', '<C-w>h', opts)
keymap('n', '<leader>l', '<C-w>l', opts)
keymap('n', '<leader>w', '<C-w>w', opts)

-- Escape the terminal!
keymap('t', '<M-t>', '<C-\\><C-n>', opts)

-- Use arrow keys in terminal mode for auto completion.
keymap('t', '<C-k>', '<Up>', {})
keymap('t', '<C-j>', '<Down>', {})
keymap('t', '<C-h>', '<Left>', {})
keymap('t', '<C-l>', '<Right>', {})

-- Use arrow keys in command mode for auto completion.
keymap('c', '<C-K>', '<Up>', {})
keymap('c', '<C-J>', '<Down>', {})
keymap('c', '<C-H>', '<Left>', {})
keymap('c', '<C-L>', '<Right>', {})

-- Mainstream shortcut for save (could help with split keyboard?).
keymap('n', '<C-s>', ':w<CR>', {})
keymap('i', '<C-s>', '<Esc>:w<CR>a', {})

-- Put a new line before or after to current line in normal mode.
-- keymap('n', 'oo', "m'o<Esc>``", opts)
-- keymap('n', 'OO', "m'O<Esc>``", opts)
keymap('n', 'oo', "]<Space>", {})
keymap('n', 'OO', "[<Space>", {})

-- Comment in / out line.
keymap('n', '<C-_>', 'gcc<Esc>', {}) -- ctrl + forward slash
keymap('n', '<leader>/', 'gcc<Esc>', {})
keymap('v', '<leader>/', 'gcc<Esc>', {})

-- Jupyter default bindings are coliding with Telescope's mappings.
keymap('n', '<leader>x', '<C-s><Plug>JupyterExecute', {})
keymap('n', '<leader>X', '<C-s><Plug>JupyterExecuteAll', {})

-- Toggle lsp diagnostics
-- Commands are defined in after/plugin/lsp_diagnostics.lua, overriding the
-- stale toggle-lsp-diagnostics.nvim commands on newer Neovim versions.
keymap('n', '<leader>td',  '<cmd>ToggleDiag<CR>', {})

-- nvim-treesitter-context fine tune.
require'treesitter-context'.setup{
    -- Enable this plugin (Can be enabled/disabled later via commands)
    enable = true,
    -- How many lines the window should span. Values <= 0 mean no limit.
    max_lines = 0,
    -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
    trim_scope = 'outer',
    -- Minimum editor window height to enable context. Values <= 0 mean no limit
    min_window_height = 0,
    -- Match patterns for TS nodes. These get wrapped to match at word boundaries.
    patterns = {
        -- For all filetypes
        -- Note that setting an entry here replaces all other patterns for this entry.
        -- By setting the 'default' entry below, you can control which nodes you want to
        -- appear in the context window.
        default = {
            'class',
            'function',
            'method',
            'for',
            'while',
            'if',
            'switch',
            'case',
            'interface',
            'struct',
            'enum',
        },
        -- Patterns for specific filetypes
        -- If a pattern is missing, *open a PR* so everyone can benefit.
        -- python = {
        --     'def',
        -- },
        tex = {
            'chapter',
            'section',
            'subsection',
            'subsubsection',
        },
        haskell = {
            'adt'
        },
        rust = {
            'impl_item',

        },
        terraform = {
            'block',
            'object_elem',
            'attribute',
        },
        scala = {
            'object_definition',
        },
        vhdl = {
            'process_statement',
            'architecture_body',
            'entity_declaration',
        },
        markdown = {
            'section',
        },
        elixir = {
            'anonymous_function',
            'arguments',
            'block',
            'do_block',
            'list',
            'map',
            'tuple',
            'quoted_content',
        },
        json = {
            'pair',
        },
        typescript = {
            'export_statement',
        },
        yaml = {
            'block_mapping_pair',
        },
    },
    exact_patterns = {
        -- Example for a specific filetype with Lua patterns
        -- Treat patterns.rust as a Lua pattern (i.e "^impl_item$" will
        -- exactly match "impl_item" only)
        -- rust = true,
    },

    -- [!] The options below are exposed but shouldn't require your attention,
    --     you can safely ignore them.

    zindex = 20, -- The Z-index of the context window
    mode = 'cursor',  -- Line used to calculate context. Choices: 'cursor', 'topline'
    -- Separator between context and content. Should be a single character string, like '-'.
    -- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
    separator = nil,
}

-- Styling
-- Catppuccino fine tune (check help for more options)
require("catppuccin").setup({
    flavour = "mocha", -- latte, frappe, macchiato, mocha
    background = { -- :h background
        light = "latte",
        dark = "mocha",
    },
    transparent_background = false,
    term_colors = false,
    dim_inactive = {
        enabled = true,
        shade = "dark",
        percentage = 0.15,
    },
    no_italic = false, -- Force no italic
    no_bold = false, -- Force no bold
    styles = {
        comments = { "italic" },
        conditionals = { "italic" },
        loops = {},
        functions = {},
        keywords = {},
        strings = {},
        variables = {},
        numbers = {},
        booleans = {},
        properties = {},
        types = {},
        operators = {},
    },
    color_overrides = {},
    custom_highlights = {},
    integrations = {
        cmp = true,
        gitsigns = true,
        nvimtree = true,
        telescope = true,
        notify = false,
        mini = false,
        -- For more plugins integrations please scroll down (https://github.com/catppuccin/nvim#integrations)
    },
})

-- setup must be called before loading
vim.cmd.colorscheme "catppuccin"

-- Fine tune colorcode.
-- Load and setup function to choose plugin and language highlights
-- require('lush')(require('codeschool').setup({
--   plugins = {
--     "buftabline",
--     "coc",
--     "fzf",
--     "gitgutter",
--     "gitsigns",
--     "lsp",
--     "lspsaga",
--     "nerdtree",
--     "netrw",
--     "nvimtree",
--     "neogit"
--     "signify",
--     "startify",
--     "syntastic",
--     "telescope",
--     "treesitter"
--   },
--   langs = {
--     "c",
--     "clojure",
--     "coffeescript",
--     "csharp",
--     "css",
--     "elixir",
--     "golang",
--     "haskell",
--     "html",
--     "java",
--     "js",
--     "json",
--     "jsx",
--     "lua",
--     "markdown",
--     "moonscript",
--     "objc",
--     "ocaml",
--     "purescript",
--     "python",
--     "ruby",
--     "rust",
--     "scala",
--     "typescript",
--     "viml",
--     "xml"
--   }
-- }))

-- Fine tune modus theme.
vim.g.modus_yellow_comments = 1
vim.g.modus_green_strings = 1
vim.g.modus_faint_syntax = 1
vim.g.modus_cursorline_intense = 0

-- Fine tune rose-pine.
-- Toggle variant
-- vim.api.nvim_set_keymap('n', '<c-m>', [[<cmd>lua require('rose-pine.functions').toggle_variant()<cr>]], { noremap = true, silent = true })

-- Fine tune everforest.
vim.g.everforest_transparent_background = 0
vim.g.everforest_ui_contrast = 'low'
vim.g.everforest_background = 'hard'
vim.g.everforest_show_eob = 1
-- vim.g.everforest_diagnostic_line_highlight = 1
-- vim.g.everforest_diagnostic_text_highlight = 0
-- vim.g.everforest_diagnostic_virtual_text = 'grey'
-- vim.g.everforest_current_word = 'bold'

-- Fine tune edge.
vim.g.edge_transparent_background = 0

-- Fine tune ayu.
-- vim.cmd [[ let ayucolor="light" ]]
vim.cmd [[ let ayucolor="mirage" ]]

--Set statusbar
vim.g.lightline = {
  -- colorscheme = 'everforest',
  -- colorscheme = 'one',
  -- colorscheme = 'gruvbox',
  -- colorscheme = 'edge',
  -- colorscheme = 'PaperColor',
  -- colorscheme = 'ayu_light',
  colorscheme = 'ayu_mirage',
  -- colorscheme = 'onedark',
  -- colorscheme = 'catppuccin',
  active = { left = { { 'mode', 'paste' }, { 'gitbranch', 'readonly', 'filename', 'modified' } } },
  -- component_function = { gitbranch = 'fugitive#head' },
  component_function = { gitbranch = 'fugitive#Head' },
  -- component_function = { gitbranch = 'FugitiveHead' },
}

vim.o.background = 'light'
-- vim.o.background = 'dark'
-- vim.cmd [[colorscheme everforest]]
-- vim.cmd [[colorscheme space-nvim]]
vim.cmd [[colorscheme modus-operandi]]
-- vim.cmd [[colorscheme edge]]
-- vim.cmd [[colorscheme one-nvim]]
-- vim.cmd [[colorscheme modus-vivendi]]
-- vim.cmd [[colorscheme catppuccin]]
-- vim.cmd [[colorscheme ayu]]

-- Quick and dirty, dealing with error color (red->gray).
-- vim.api.nvim_exec([[ hi DiagnosticError guifg=azure4 ]], False)
-- vim.api.nvim_exec([[ hi DiagnosticWarn guifg=azure3 ]], False)
-- vim.api.nvim_exec([[ hi DiagnosticInfo guifg=azure2 ]], False)
-- vim.api.nvim_exec([[ hi DiagnosticHint guifg=azure1 ]], False)

-- vim.api.nvim_exec([[ hi Folded guibg=azure2 ]], False)

-- Using statusline, -- INSERT -- is not needed anymore
vim.cmd [[ set noshowmode ]]

