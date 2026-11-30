--[[

=====================================================================
==================== READ THIS BEFORE CONTINUING ====================
=====================================================================
========                                    .-----.          ========
========         .----------------------.   | === |          ========
========         |.-""""""""""""""""""-.|   |-----|          ========
========         ||                    ||   | === |          ========
========         ||   KICKSTART.NVIM   ||   |-----|          ========
========         ||                    ||   | === |          ========
========         ||                    ||   |-----|          ========
========         ||:Tutor              ||   |:::::|          ========
========         |'-..................-'|   |____o|          ========
========         `"")----------------(""`   ___________      ========
========        /::::::::::|  |::::::::::\  \ no mouse \     ========
========       /:::========|  |==hjkl==:::\  \ required \    ========
========      '""""""""""""'  '""""""""""""'  '""""""""""'   ========
========                                                     ========
=====================================================================
=====================================================================

What is Kickstart?

  Kickstart.nvim is *not* a distribution.

  Kickstart.nvim is a starting point for your own configuration.
    The goal is that you can read every line of code, top-to-bottom, understand
    what your configuration is doing, and modify it to suit your needs.

    Once you've done that, you can start exploring, configuring and tinkering to
    make Neovim your own! That might mean leaving Kickstart just the way it is for a while
    or immediately breaking it into modular pieces. It's up to you!

    If you don't know anything about Lua, I recommend taking some time to read through
    a guide. One possible example which will only take 10-15 minutes:
      - https://learnxinyminutes.com/docs/lua/

    After understanding a bit more about Lua, you can use `:help lua-guide` as a
    reference for how Neovim integrates Lua.
    - :help lua-guide
    - (or HTML version): https://neovim.io/doc/user/lua-guide.html

Kickstart Guide:

  TODO: The very first thing you should do is to run the command `:Tutor` in Neovim.

    If you don't know what this means, type the following:
      - <escape key>
      - :
      - Tutor
      - <enter key>

    (If you already know the Neovim basics, you can skip this step.)

  Once you've completed that, you can continue working through **AND READING** the rest
  of the kickstart init.lua.

  Next, run AND READ `:help`.
    This will open up a help window with some basic information
    about reading, navigating and searching the builtin help documentation.

    This should be the first place you go to look when you're stuck or confused
    with something. It's one of my favorite Neovim features.

    MOST IMPORTANTLY, we provide a keymap "<space>sh" to [s]earch the [h]elp documentation,
    which is very useful when you're not exactly sure of what you're looking for.

  I have left several `:help X` comments throughout the init.lua
    These are hints about where to find more information about the relevant settings,
    plugins or Neovim features used in Kickstart.

   NOTE: Look for lines like this

    Throughout the file. These are for you, the reader, to help you understand what is happening.
    Feel free to delete them once you know what you're doing, but they should serve as a guide
    for when you are first encountering a few different constructs in your Neovim config.

If you experience any errors while trying to install kickstart, run `:checkhealth` for more info.

I hope you enjoy your Neovim journey,
- TJ

P.S. You can delete this when you're done too. It's your config now! :)
--]]

-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Set to true if you have a Nerd Font installed
vim.g.have_nerd_font = true

-- [[ Setting options ]]
-- See `:help vim.opt`
-- NOTE: You can change these options as you wish!
--  For more options, you can see `:help option-list`

-- Make line numbers default
vim.opt.number = true
-- You can also add relative line numbers, to help with jumping.
--  Experiment for yourself to see if you like it!
-- vim.opt.relativenumber = true

-- Enable mouse mode, can be useful for resizing splits for example!
vim.opt.mouse = 'a'

-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false

-- Sync clipboard between OS and Neovim.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.opt.clipboard = 'unnamedplus'

-- Enable break indent
vim.opt.breakindent = true

-- Save undo history
vim.opt.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = 'yes:1'

-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
-- Displays which-key popup sooner
vim.opt.timeoutlen = 300

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- Preview substitutions live, as you type!
vim.opt.inccommand = 'split'

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 10

-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Set highlight on search, but clear on pressing <Esc> in normal mode
vim.opt.hlsearch = true
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.keymap.set('i', 'kj', '<Esc>')

-- Diagnostic keymaps
vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, { desc = 'Go to previous [D]iagnostic message' })
vim.keymap.set('n', ']d', vim.diagnostic.goto_next, { desc = 'Go to next [D]iagnostic message' })
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Show diagnostic [E]rror messages' })
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
vim.keymap.set('t', 'kj', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Obsidian keybinds
vim.keymap.set('n', '<leader>os', '<cmd>ObsidianSearch<cr>', { desc = '[O]bsidian [S]earch' })
vim.keymap.set('n', '<leader>so', '<cmd>ObsidianSearch<cr>', { desc = '[S]earch [O]bsidian' })
vim.keymap.set('n', '<leader>on', '<cmd>ObsidianNew<cr>', { desc = '[O]bsidian [N]ew' })
vim.keymap.set('n', '<leader>oq', '<cmd>ObsidianYesterday<cr>', { desc = '[O]bsidian Yesterday' })
vim.keymap.set('n', '<leader>ow', '<cmd>ObsidianToday<cr>', { desc = '[O]bsidian Today' })
vim.keymap.set('n', '<leader>oe', '<cmd>ObsidianTomorrow<cr>', { desc = '[O]bsidian Tomorrow' })
vim.keymap.set('n', '<leader>oW', '<cmd>ObsidianDailies<cr>', { desc = '[O]bsidian Dailies' })
vim.keymap.set('n', '<leader>ot', '<cmd>ObsidianTemplate<cr>', { desc = '[O]bsidian [T]emplate' })

-- vim.keymap.set('n', '<leader>bd', '<cmd>w<cr><cmd>bd<cr>', { desc = '[B]uffer (write and) [D]elete' })
-- vim.keymap.set('n', '<leader>on', '<cmd>ObsidianNew<cr>', { desc = '[O]bsidian [N]ew' })

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<A-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<A-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<A-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<A-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

vim.keymap.set('n', '<C-w>L', '<cmd>vertical resize +5<cr>', { desc = 'Resize right' })
vim.keymap.set('n', '<C-w>H', '<cmd>vertical resize -5<cr>', { desc = 'Resize left' })
vim.keymap.set('n', '<C-w>K', '<cmd>resize +5<cr>', { desc = 'Resize up' })
vim.keymap.set('n', '<C-w>J', '<cmd>resize -5<cr>', { desc = 'Resize down' })

vim.keymap.set('n', '<C-h>', '10h', { desc = 'Move x steps' })
vim.keymap.set('n', '<C-l>', '10l', { desc = 'Move x steps' })
vim.keymap.set('n', '<C-j>', '10j', { desc = 'Move x steps' })
vim.keymap.set('n', '<C-k>', '10k', { desc = 'Move x steps' })

vim.keymap.set('v', '<C-h>', '10h', { desc = 'Move x steps' })
vim.keymap.set('v', '<C-l>', '10l', { desc = 'Move x steps' })
vim.keymap.set('v', '<C-j>', '10j', { desc = 'Move x steps' })
vim.keymap.set('v', '<C-k>', '10k', { desc = 'Move x steps' })

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.highlight.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

-- [[ Install `lazy.nvim` plugin manager ]]
--    See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not vim.loop.fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath }
end ---@diagnostic disable-next-line: undefined-field
vim.opt.rtp:prepend(lazypath)

-- [[ Configure and install plugins ]]
--
--  To check the current status of your plugins, run
--    :Lazy
--
--  You can press `?` in this menu for help. Use `:q` to close the window
--
--  To update plugins you can run
--    :Lazy update
--
-- NOTE: Here is where you install your plugins.
require('lazy').setup({
  -- NOTE: Plugins can be added with a link (or for a github repo: 'owner/repo' link).
  'tpope/vim-sleuth', -- Detect tabstop and shiftwidth automatically

  -- NOTE: Plugins can also be added by using a table,
  -- with the first argument being the link and the following
  -- keys can be used to configure plugin behavior/loading/etc.
  --
  -- Use `opts = {}` to force a plugin to be loaded.
  --
  --  This is equivalent to:
  --    require('Comment').setup({})

  -- "gc" to comment visual regions/lines
  { 'numToStr/Comment.nvim', opts = {} },

  {
    'catgoose/nvim-colorizer.lua',
    -- config = function()
    --   require('colorizer').setup()
    -- end,
    opts = { '*' },
  },

  -- Here is a more advanced example where we pass configuration
  -- options to `gitsigns.nvim`. This is equivalent to the following Lua:
  --    require('gitsigns').setup({ ... })
  --
  -- See `:help gitsigns` to understand what the configuration keys do
  { -- Adds git related signs to the gutter, as well as utilities for managing changes
    'lewis6991/gitsigns.nvim',
    opts = {
      signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
      },
    },
  },

  -- NOTE: Plugins can also be configured to run Lua code when they are loaded.
  --
  -- This is often very useful to both group configuration, as well as handle
  -- lazy loading plugins that don't need to be loaded immediately at startup.
  --
  -- For example, in the following configuration, we use:
  --  event = 'VimEnter'
  --
  -- which loads which-key before all the UI elements are loaded. Events can be
  -- normal autocommands events (`:help autocmd-events`).
  --
  -- Then, because we use the `config` key, the configuration only runs
  -- after the plugin has been loaded:
  --  config = function() ... end

  { -- Useful plugin to show you pending keybinds.
    'folke/which-key.nvim',
    event = 'VimEnter', -- Sets the loading event to 'VimEnter'
    config = function() -- This is the function that runs, AFTER loading
      require('which-key').setup()

      -- Document existing key chains
      require('which-key').add {
        {
          { '', group = '[S]earch' },
          { '', desc = '<leader>w_', hidden = true },
          { '', desc = '<leader>s_', hidden = true },
          { '', desc = '<leader>r_', hidden = true },
          { '', group = '[R]ename' },
          { '', group = '[W]orkspace' },
          { '', group = '[C]ode' },
          { '', desc = '<leader>c_', hidden = true },
          { '', desc = '<leader>d_', hidden = true },
          { '', group = '[D]ocument' },
        },
      }
    end,
  },

  -- NOTE: Plugins can specify dependencies.
  --
  -- The dependencies are proper plugin specifications as well - anything
  -- you do for a plugin at the top level, you can do for a dependency.
  --
  -- Use the `dependencies` key to specify the dependencies of a particular plugin

  { -- Fuzzy Finder (files, lsp, etc)
    'nvim-telescope/telescope.nvim',
    event = 'VimEnter',
    tag = 'v0.2.1',
    dependencies = {
      'nvim-lua/plenary.nvim',
      { -- If encountering errors, see telescope-fzf-native README for installation instructions
        'nvim-telescope/telescope-fzf-native.nvim',

        -- `build` is used to run some command when the plugin is installed/updated.
        -- This is only run then, not every time Neovim starts up.
        build = 'make',

        -- `cond` is a condition used to determine whether this plugin should be
        -- installed and loaded.
        cond = function()
          return vim.fn.executable 'make' == 1
        end,
      },
      { 'nvim-telescope/telescope-ui-select.nvim' },
      { 'smartpde/telescope-recent-files' },

      -- Useful for getting pretty icons, but requires a Nerd Font.
      { 'nvim-tree/nvim-web-devicons', enabled = vim.g.have_nerd_font },
    },
    config = function()
      -- Telescope is a fuzzy finder that comes with a lot of different things that
      -- it can fuzzy find! It's more than just a "file finder", it can search
      -- many different aspects of Neovim, your workspace, LSP, and more!
      --
      -- The easiest way to use Telescope, is to start by doing something like:
      --  :Telescope help_tags
      --
      -- After running this command, a window will open up and you're able to
      -- type in the prompt window. You'll see a list of `help_tags` options and
      -- a corresponding preview of the help.
      --
      -- Two important keymaps to use while in Telescope are:
      --  - Insert mode: <c-/>
      --  - Normal mode: ?
      --
      -- This opens a window that shows you all of the keymaps for the current
      -- Telescope picker. This is really useful to discover what Telescope can
      -- do as well as how to actually do it!

      -- [[ Configure Telescope ]]
      -- See `:help telescope` and `:help telescope.setup()`
      local actions = require 'telescope.actions'
      require('telescope').setup {
        -- You can put your default mappings / updates / etc. in here
        --  All the info you're looking for is in `:help telescope.setup()`
        --
        -- defaults = {
        --   mappings = {
        --     i = { ['<c-enter>'] = 'to_fuzzy_refine' },
        --   },
        -- },
        --
        -- Border chars config recommended by gruvbox-baby
        -- borderchars = {
        --   prompt = { '─', ' ', ' ', ' ', '─', '─', ' ', ' ' },
        --   results = { ' ' },
        --   preview = { ' ' },
        -- },
        -- pickers = {}
        extensions = {
          ['ui-select'] = {
            require('telescope.themes').get_dropdown(),
          },
        },
        defaults = {
          preview = {
            filesize_limit = 5, -- MB
          },
          mappings = {
            -- ['q'] = require('telescope.actions').close
            n = {
              ['q'] = 'close',
              ['L'] = 'select_default',

              ['<C-l>'] = 'select_default',
              ['<C-h>'] = 'close',

              ['<l>'] = 'select_default',
              ['<h>'] = 'close',

              ['<C-k>'] = 'move_selection_previous',
              ['<C-j>'] = 'move_selection_next',
              ['<C-q>'] = actions.smart_send_to_qflist + actions.open_qflist,
            },
            i = {
              ['<C-q>'] = actions.smart_send_to_qflist + actions.open_qflist,
            },
          },
        },
        pickers = {
          buffers = {
            show_all_buffers = true,
            sort_lastused = true,
            -- ignore_current_buffer = true,
            sort_mru = true,
            mappings = {
              i = {
                ['<c-d>'] = 'delete_buffer',
              },
              n = {
                ['<c-d>'] = 'delete_buffer',
              },
            },
          },
        },
      }

      -- Enable Telescope extensions if they are installed
      pcall(require('telescope').load_extension, 'fzf')
      pcall(require('telescope').load_extension, 'ui-select')
      pcall(require('telescope').load_extension, 'recent_files')

      -- See `:help telescope.builtin`
      local builtin = require 'telescope.builtin'
      -- vim.keymap.set('n', '<C-d>', actions.delete_buffer { desc = 'Delete marked buffer' })
      vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
      vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' })
      vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = '[S]earch [F]iles' })
      vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = '[S]earch [S]elect Telescope' })
      vim.keymap.set('n', '<leader>sw', builtin.grep_string, { desc = '[S]earch current [W]ord' })
      vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch by [G]rep' })
      vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = '[S]earch [D]iagnostics' })
      vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = '[S]earch [R]esume' })
      vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
      vim.keymap.set('n', '<leader><leader>', '<cmd>Telescope buffers<cr><esc>', { desc = '[ ] Find existing buffers' })
      vim.keymap.set('n', '<C-space>', '<cmd>Telescope buffers<cr><esc>', { desc = '[ ] Find existing buffers' })

      -- vim.keymap.set('n', '<C-q>', actions.smart_send_to_qflist + actions.open_qflist, { desc = 'Smart send to quickfix list' })
      -- vim.keymap.set('i', '<C-q>', actions.smart_send_to_qflist + actions.open_qflist, { desc = 'Smart send to quickfix list' })
      -- Slightly advanced example of overriding default behavior and theme
      vim.keymap.set('n', '<leader>/', function()
        -- You can pass additional configuration to Telescope to change the theme, layout, etc.
        builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
          winblend = 1,
          previewer = false,
        })
      end, { desc = '[/] Fuzzily search in current buffer' })

      -- It's also possible to pass additional configuration options.
      --  See `:help telescope.builtin.live_grep()` for information about particular keys
      vim.keymap.set('n', '<leader>s/', function()
        builtin.live_grep {
          grep_open_files = true,
          prompt_title = 'Live Grep in Open Files',
        }
      end, { desc = '[S]earch [/] in Open Files' })

      -- Shortcut for searching your Neovim configuration files
      vim.keymap.set('n', '<leader>sn', function()
        builtin.find_files { cwd = vim.fn.stdpath 'config' }
      end, { desc = '[S]earch [n]eovim files' })

      vim.keymap.set('n', '<leader>sN', function()
        builtin.live_grep { cwd = vim.fn.stdpath 'config' }
      end, { desc = '[S]earch [N]eovim files (live grep)' })

      -- Search files with no_ignore=True
      vim.keymap.set('n', '<leader>sF', function()
        builtin.find_files { no_ignore = true, follow = true, hidden = true }
      end, { desc = '[S]earch [F]iles (include .gitignored)' })

      vim.keymap.set('n', '<leader>sG', function()
        builtin.live_grep { no_ignore = true, follow = true, hidden = true }
      end, { desc = '[S]earch by [G]rep (include .gitignored)' })
    end,
  },

  { -- LSP Configuration & Plugins
    'neovim/nvim-lspconfig',
    dependencies = {
      -- Automatically install LSPs and related tools to stdpath for Neovim
      'williamboman/mason.nvim',
      'williamboman/mason-lspconfig.nvim',
      'WhoIsSethDaniel/mason-tool-installer.nvim',

      -- Useful status updates for LSP.
      -- NOTE: `opts = {}` is the same as calling `require('fidget').setup({})`
      { 'j-hui/fidget.nvim', opts = {} },

      -- `neodev` configures Lua Lrequire'lspconfig'.qmlls.setup{}SP for your Neovim config, runtime and plugins
      -- used for completion, annotations and signatures of Neovim apis
      { 'folke/neodev.nvim', opts = {} },
    },
    config = function()
      -- local border = {
      --   { '╭', 'FloatBorder' },
      --   { '─', 'FloatBorder' },
      --   { '╮', 'FloatBorder' },
      --   { '│', 'FloatBorder' },
      --   { '╯', 'FloatBorder' },
      --   { '─', 'FloatBorder' },
      --   { '╰', 'FloatBorder' },
      --   { '│', 'FloatBorder' },
      -- }
      --
      -- -- To instead override globally
      -- local orig_util_open_floating_preview = vim.lsp.util.open_floating_preview
      -- function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
      --   opts = opts or {}
      --   opts.border = opts.border or border
      --   return orig_util_open_floating_preview(contents, syntax, opts, ...)
      -- end

      -- Brief aside: **What is LSP?**
      --
      -- LSP is an initialism you've probably heard, but might not understand what it is.
      --
      -- LSP stands for Language Server Protocol. It's a protocol that helps editors
      -- and language tooling communicate in a standardized fashion.
      --
      -- In general, you have a "server" which is some tool built to understand a particular
      -- language (such as `gopls`, `lua_ls`, `rust_analyzer`, etc.). These Language Servers
      -- (sometimes called LSP servers, but that's kind of like ATM Machine) are standalone
      -- processes that communicate with some "client" - in this case, Neovim!
      --
      -- LSP provides Neovim with features like:
      --  - Go to definition
      --  - Find references
      --  - Autocompletion
      --  - Symbol Search
      --  - and more!
      --
      -- Thus, Language Servers are external tools that must be installed separately from
      -- Neovim. This is where `mason` and related plugins come into play.
      --
      -- If you're wondering about lsp vs treesitter, you can check out the wonderfully
      -- and elegantly composed help section, `:help lsp-vs-treesitter`
      --  This function gets run when an LSP attaches to a particular buffer.
      --    That is to say, every time a new file is opened that is associated with
      --    an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
      --    function will be executed to configure the current buffer
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('kickstart-lsp-attach', { clear = true }),
        callback = function(event)
          -- NOTE: Remember that Lua is a rel programming language, and as such it is possible
          -- to define small helper and utility functions so you don't have to repeat yourself.
          --
          -- In this case, we create a function that lets us more easily define mappings specific
          -- for LSP related items. It sets the mode, buffer and description for us each time.
          local map = function(keys, func, desc)
            vim.keymap.set('n', keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
          end
          local mapi = function(keys, func, desc)
            vim.keymap.set('i', keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
          end

          -- Jump to the definition of the word under your cursor.
          --  This is where a variable was first declared, or where a function is defined, etc.
          --  To jump back, press <C-t>.
          map('gd', require('telescope.builtin').lsp_definitions, '[G]oto [D]efinition')

          -- Find references for the word under your cursor.
          map('gr', require('telescope.builtin').lsp_references, '[G]oto [R]eferences')

          -- Jump to the implementation of the word under your cursor.
          --  Useful when your language has ways of declaring types without an actual implementation.
          map('gI', require('telescope.builtin').lsp_implementations, '[G]oto [I]mplementation')

          -- Jump to the type of the word under your cursor.
          --  Useful when you're not sure what type a variable is and you want to see
          --  the definition of its *type*, not where it was *defined*.
          map('<leader>D', require('telescope.builtin').lsp_type_definitions, 'Type [D]efinition')

          -- Fuzzy find all the symbols in your current document.
          --  Symbols are things like variables, functions, types, etc.
          map('<leader>ds', function()
            require('telescope.builtin').lsp_document_symbols { symbol_width = 35 }
          end, '[D]ocument [S]ymbols')

          -- Fuzzy find all the symbols in your current workspace.
          --  Similar to document symbols, except searches over your entire project.
          map('<leader>ws', require('telescope.builtin').lsp_dynamic_workspace_symbols, '[W]orkspace [S]ymbols')

          -- Rename the variable under your cursor.
          --  Most Language Servers support renaming across files, etc.
          map('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')

          -- Execute a code action, usually your cursor needs to be on top of an error
          -- or a suggestion from your LSP for this to activate.
          map('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction')

          -- Opens a popup that displays documentation about the word under your cursor
          --  See `:help K` for why this keymap.
          map('K', function()
            vim.lsp.buf.hover { border = 'rounded' }
          end, 'Hover Documentation')
          mapi('<C-k>', vim.lsp.buf.signature_help, 'Hover documentation')

          -- WARN: This is not Goto Definition, this is Goto Declaration.
          --  For example, in C this would take you to the header.
          map('gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')

          map('gh', '<cmd>LspClangdSwitchSourceHeader<cr>', '[G]oto switch source [h]eader')

          -- The following two autocommands are used to highlight references of the
          -- word under your cursor when your cursor rests there for a little while.
          --    See `:help CursorHold` for information about when this is executed
          --
          -- When you move your cursor, the highlights will be cleared (the second autocommand).
          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if client and client.server_capabilities.documentHighlightProvider then
            vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
              buffer = event.buf,
              callback = vim.lsp.buf.document_highlight,
            })

            vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
              buffer = event.buf,
              callback = vim.lsp.buf.clear_references,
            })
          end
        end,
      })

      -- LSP servers and clients are able to communicate to each other what features they support.
      --  By default, Neovim doesn't support everything that is in the LSP specification.
      --  When you add nvim-cmp, luasnip, etc. Neovim now has *more* capabilities.
      --  So, we create new capabilities with nvim cmp, and then broadcast that to the servers.
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities = vim.tbl_deep_extend('force', capabilities, require('cmp_nvim_lsp').default_capabilities())

      vim.lsp.config('*', { capabilities = capabilities })

      -- Enable the following language servers
      --  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
      --
      --  Add any additional override configuration in the following tables. Available keys are:
      --  - cmd (table): Override the default command used to start the server
      --  - filetypes (table): Override the default list of associated filetypes for the server
      --  - capabilities (table): Override fields in capabilities. Can be used to disable certain LSP features.
      --  - settings (table): Override the default settings passed when initializing the server.
      --        For example, to see the options for `lua_ls`, you could go to: https://luals.github.io/wiki/settings/
      ---@type table<string, vim.lsp.Config>
      local servers = {
        clangd = {
          cmd = { '/home/jdev/.local/share/nvim/mason/bin/clangd', '--header-insertion=never' },
        },
        -- gopls = {},

        -- Enable ty for type checking
        ty = {
          settings = {
            ty = {
              completions = { autoImport = false },
            },
          },
        },

        -- Enable ruff for linting/formatting
        ruff = {
          settings = {
            ruff = {
              fixAll = true,
              lint = {
                ignore = { 'F401' },
              },
            },
          },
        },
        -- pyright = {
        --   enabled = true,
        --   python = {
        --     analysis = {
        --       typeCheckingMode = 'off',
        --     },
        --   },
        -- },
        svelte = {},
        tailwindcss = {},
        -- rust_analyzer = {},
        -- ... etc. See `:help lspconfig-all` for a list of all the pre-configured LSPs
        --
        -- Some languages (like typescript) have entire language plugins that can be useful:
        --    https://github.com/pmizio/typescript-tools.nvim
        --
        -- But for many setups, the LSP (`tsserver`) will work just fine
        -- ts_ls = {},

        -- Special Lua Config, as recommended by neovim help docs
        lua_ls = {
          on_init = function(client)
            client.server_capabilities.documentFormattingProvider = false -- Disable formatting (formatting is done by stylua)

            if client.workspace_folders then
              local path = client.workspace_folders[1].name
              if path ~= vim.fn.stdpath 'config' and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then
                return
              end
            end

            client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
              runtime = {
                version = 'LuaJIT',
                path = { 'lua/?.lua', 'lua/?/init.lua' },
              },
              workspace = {
                checkThirdParty = false,
                -- NOTE: this is a lot slower and will cause issues when working on your own configuration.
                --  See https://github.com/neovim/nvim-lspconfig/issues/3189
                library = vim.tbl_extend('force', vim.api.nvim_get_runtime_file('', true), {
                  '${3rd}/luv/library',
                  '${3rd}/busted/library',
                }),
              },
            })
          end,
          ---@type lspconfig.settings.lua_ls
          settings = {
            Lua = {
              format = { enable = false }, -- Disable formatting (formatting is done by stylua)
            },
          },
        },
      }

      -- Ensure the servers and tools above are installed
      --  To check the current status of installed tools and/or manually install
      --  other tools, you can run
      --    :Mason
      --
      --  You can press `g?` for help in this menu.
      require('mason').setup()
      require('mason-lspconfig').setup {}

      -- You can add other tools here that you want Mason to install
      -- for you, so that they are available from within Neovim.
      local ensure_installed = vim.tbl_keys(servers or {})
      vim.list_extend(ensure_installed, {
        'stylua', -- Used to format Lua code
        'clangd',
        'clang-format',
        'ty',
        'ruff',
        'debugpy',
        -- 'pyright',
      })
      require('mason-tool-installer').setup { ensure_installed = ensure_installed }

      for name, server in pairs(servers) do
        vim.lsp.config(name, server)
        vim.lsp.enable(name)
      end
      -- vim.lsp.config['qmlls'].setup {}
    end,
  },

  { -- Autoformat
    'stevearc/conform.nvim',
    lazy = false,
    keys = {
      {
        '<leader>F',
        function()
          require('conform').format { async = true, lsp_fallback = true }
        end,
        mode = '',
        desc = '[F]ormat buffer',
      },
    },
    opts = {
      notify_on_error = true,
      format_on_save = function(bufnr)
        -- Disable "format_on_save lsp_fallback" for languages that don't
        -- have a well standardized coding style. You can add additional
        -- languages here or re-enable it for the disabled ones.
        local disable_filetypes = { c = true, cpp = true }
        return {
          timeout_ms = 500,
          lsp_fallback = not disable_filetypes[vim.bo[bufnr].filetype],
        }
      end,
      formatters_by_ft = {
        lua = { 'stylua' },
        -- Conform can also run multiple formatters sequentially
        -- python = { 'isort', 'black' },
        python = { 'ruff', 'ruff_format' },
        c = { 'clang_format' },
        cpp = { 'clang_format' },
        -- markdown = { 'markdownlint' },
        --
        -- You can use a sub-list to tell conform to run *until* a formatter
        -- is found.
        javascript = { 'prettier' },
        typescript = { 'prettierd' },
        css = { 'prettierd' },
        svelte = { 'prettierd' },
      },
      formatters = {
        black = {
          prepend_args = { '--preview', '--enable-unstable-feature', 'string_processing' },
        },

        clang_format = {
          prepend_args = { '--style=file', '--fallback-style=LLVM' },
        },
      },
    },
    config = function(_, opts)
      require('conform').setup(opts)

      -- require('conform').formatters_by_ft.markdown = {
      --   prepend_args = { '--disable', 'MD013' },
      -- }
    end,
  },

  { -- Autocompletion
    'hrsh7th/nvim-cmp',
    version = 'v0.0.2',
    event = 'InsertEnter',
    dependencies = {
      -- Snippet Engine & its associated nvim-cmp source
      {
        'L3MON4D3/LuaSnip',
        build = (function()
          -- Build Step is needed for regex support in snippets.
          -- This step is not supported in many windows environments.
          -- Remove the below condition to re-enable on windows.
          if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
            return
          end
          return 'make install_jsregexp'
        end)(),
        dependencies = {
          -- `friendly-snippets` contains a variety of premade snippets.
          --    See the README about individual language/framework/plugin snippets:
          --    https://github.com/rafamadriz/friendly-snippets
          {
            'rafamadriz/friendly-snippets',
            config = function()
              require('luasnip.loaders.from_vscode').lazy_load()
              require('luasnip').filetype_extend('typescript', { 'tsdoc' })
              require('luasnip').filetype_extend('javascript', { 'jsdoc' })
              require('luasnip').filetype_extend('lua', { 'luadoc' })
              require('luasnip').filetype_extend('python', { 'pydoc' })
              require('luasnip').filetype_extend('rust', { 'rustdoc' })
              require('luasnip').filetype_extend('cs', { 'csharpdoc' })
              require('luasnip').filetype_extend('java', { 'javadoc' })
              require('luasnip').filetype_extend('c', { 'cdoc' })
              require('luasnip').filetype_extend('cpp', { 'cppdoc' })
              require('luasnip').filetype_extend('php', { 'phpdoc' })
              require('luasnip').filetype_extend('kotlin', { 'kdoc' })
              require('luasnip').filetype_extend('ruby', { 'rdoc' })
              require('luasnip').filetype_extend('sh', { 'shelldoc' })
            end,
          },
        },
      },
      'saadparwaiz1/cmp_luasnip',

      -- Adds other completion capabilities.
      --  nvim-cmp does not ship with all sources by default. They are split
      --  into multiple repos for maintenance purposes.
      'hrsh7th/cmp-nvim-lsp',
      'hrsh7th/cmp-path',
    },
    config = function()
      -- See `:help cmp`
      local cmp = require 'cmp'
      local luasnip = require 'luasnip'
      luasnip.config.setup {}

      cmp.setup {
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        window = {
          completion = {
            border = { '╭', '─', '╮', '│', '╯', '─', '╰', '│' },
            winhighlight = 'Normal:CmpPmenu,FloatBorder:CmpBorder,CursorLine:PmenuSel,Search:None',
          },
          documentation = {
            border = { '╭', '─', '╮', '│', '╯', '─', '╰', '│' },
            winhighlight = 'Normal:CmpPmenu,FloatBorder:CmpBorder,CursorLine:PmenuSel,Search:None',
          },
        },
        completion = { completeopt = 'menu,menuone,noinsert' },

        -- For an understanding of why these mappings were
        -- chosen, you will need to read `:help ins-completion`
        --
        -- No, but seriously. Please read `:help ins-completion`, it is really good!
        mapping = cmp.mapping.preset.insert {
          -- Select the [n]ext item
          ['<C-n>'] = cmp.mapping.select_next_item(),
          -- ['<Tab>'] = cmp.mapping.select_next_item(),
          -- Select the [p]revious item
          ['<C-p>'] = cmp.mapping.select_prev_item(),
          -- ['<S-Tab>'] = cmp.mapping.select_prev_item(),

          -- Scroll the documentation window [b]ack / [f]orward
          ['<C-u>'] = cmp.mapping.scroll_docs(-4),
          ['<C-d>'] = cmp.mapping.scroll_docs(4),

          -- Accept ([y]es) the completion.
          --  This will auto-import if your LSP supports it.
          --  This will expand snippets if the LSP sent a snippet.
          ['<C-y>'] = cmp.mapping.confirm { select = true },
          ['<Tab>'] = cmp.mapping.confirm { behavior = cmp.ConfirmBehavior.Insert, select = true },

          -- Manually trigger a completion from nvim-cmp.
          --  Generally you don't need this, because nvim-cmp will display
          --  completions whenever it has completion options available.
          ['<C-Space>'] = cmp.mapping.complete {},

          -- Think of <c-l> as moving to the right of your snippet expansion.
          --  So if you have a snippet that's like:
          --  function $name($args)
          --    $body
          --  end
          --
          -- <c-l> will move you to the right of each of the expansion locations.
          -- <c-h> is similar, except moving you backwards.
          ['<C-l>'] = cmp.mapping(function()
            if luasnip.expand_or_locally_jumpable() then
              luasnip.expand_or_jump()
            end
          end, { 'i', 's' }),
          ['<C-h>'] = cmp.mapping(function()
            if luasnip.locally_jumpable(-1) then
              luasnip.jump(-1)
            end
          end, { 'i', 's' }),

          -- For more advanced Luasnip keymaps (e.g. selecting choice nodes, expansion) see:
          --    https://github.com/L3MON4D3/LuaSnip?tab=readme-ov-file#keymaps
        },
        sources = {
          { name = 'nvim_lsp' },
          { name = 'luasnip' },
          { name = 'path' },
          { name = 'color_names' },
          { name = 'css-variables' },
          { name = 'nvim-html-css' },
        },
      }
    end,
  },

  -- { 'ellisonleao/gruvbox.nvim', priority = 1000, config = true },

  -- {
  --   'luisiacc/gruvbox-baby',
  --   priority = 1000,
  --   init = function()
  --     vim.g.gruvbox_baby_function_style = 'NONE'
  --     -- vim.g.gruvbox_baby_telescope_theme = 1
  --     vim.g.gruvbox_baby_transparent_mode = 1
  --     -- vim.g.gruvbox_baby_keyword_style = 'NONE'
  --     vim.cmd.colorscheme 'gruvbox-baby'
  --     vim.opt.cursorline = false
  --   end,
  -- },

  {
    'ellisonleao/gruvbox.nvim',
    priority = 1000,
    config = function()
      require('gruvbox').setup {
        bold = false,
        transparent_mode = true,
        italic = {
          strings = false,
          comments = true,
          operators = false,
          folds = true,
          emphasis = true,
        },
        contrast = '',

        overrides = {
          ['@function'] = { fg = '#eebd35' },
          ['@function.call'] = { fg = '#eebd35' },
          ['@function.builtin'] = { fg = '#eebd35' },
          ['@function.method'] = { fg = '#eebd35' },
          ['@function.method.call'] = { fg = '#eebd35' },
          ['Function'] = { fg = '#eebd35' },

          ['@string'] = { fg = '#98971a' },
          ['@character'] = { fg = '#98971a' },
          ['String'] = { fg = '#98971a' },

          ['@variable'] = { fg = '#7fa2ac' },
          ['@variable.builtin'] = { fg = '#458588' },
          ['@variable.python'] = { fg = '#ebdbb2' },

          ['@constant'] = { fg = '#d4879c' },
          ['@constant.builtin'] = { fg = '#d4879c' },
          ['Constant'] = { fg = '#d4879c' },

          ['@type'] = { fg = '#8ec07c' },
          ['@type.builtin'] = { fg = '#458588' },
          ['@constructor'] = { fg = '#8ec07c' },
          ['Type'] = { fg = '#8ec07c' },

          ['@number'] = { fg = '#b16286' },
          ['@number.float'] = { fg = '#fabd2f' },
          ['Number'] = { fg = '#b16286' },

          ['@boolean'] = { fg = '#d65d0e' },
          ['Boolean'] = { fg = '#d65d0e' },

          ['Comment'] = { fg = '#665c54', italic = true },
          ['@comment'] = { fg = '#665c54', italic = true },

          ['@variable.parameter'] = { fg = '#458588' },
          ['@variable.member'] = { fg = '#7fa2ac' },
          ['@field'] = { fg = '#7fa2ac' },
          ['@property'] = { fg = '#458588' },
          ['@module'] = { fg = '#7fa2ac' },
          ['@namespace'] = { fg = '#7fa2ac' },

          ['@keyword'] = { fg = '#fb4934', italic = true },
          ['@keyword.function'] = { fg = '#fb4934', italic = true },
          ['@keyword.return'] = { fg = '#fb4934', italic = true },
          ['@keyword.conditional'] = { fg = '#fb4934' },
          ['@keyword.repeat'] = { fg = '#fb4934' },
          ['@keyword.exception'] = { fg = '#fb4934' },
          ['@keyword.import'] = { fg = '#fb4934' },
          pythonImport = { fg = '#fb4934' },
          pythonInclude = { fg = '#fb4934' },

          ['@attribute.python'] = { fg = '#d65d0e' },

          ['@lsp.type.function'] = { fg = '#eebd35' },
          ['@lsp.type.method'] = { fg = '#eebd35' },
          ['@lsp.type.variable'] = { fg = '#7fa2ac' },
          ['@lsp.type.parameter'] = { fg = '#458588' },
          ['@lsp.type.property'] = { fg = '#458588' },
          ['@lsp.type.class'] = { fg = '#8ec07c' },
          ['@lsp.type.enum'] = { fg = '#8ec07c' },
          ['@lsp.type.enumMember'] = { fg = '#8ec07c' },
          ['@lsp.type.interface'] = { fg = '#8ec07c' },
          ['@lsp.type.struct'] = { fg = '#8ec07c' },
          ['@lsp.type.type'] = { fg = '#8ec07c' },
          ['@lsp.type.typeParameter'] = { fg = '#8ec07c' },
          ['@lsp.type.namespace'] = { fg = '#8ec07c' },
          ['@lsp.type.decorator'] = { fg = '#d65d0e' },
          ['@lsp.type.macro'] = { fg = '#d65d0e' },
        },
      }
      vim.cmd 'colorscheme gruvbox'
    end,
  },

  -- { -- You can easily change to a different colorscheme.
  --   -- Change the name of the colorscheme plugin below, and then
  --   -- change the command in the config to whatever the name of that colorscheme is.
  --   --
  --   -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
  --   'folke/tokyonight.nvim',
  --   priority = 1000, -- Make sure to load this before all the other start plugins.
  --   init = function()
  --     -- Load the colorscheme here.
  --     -- Like many other themes, this one has different styles, and you could load
  --     -- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
  --     vim.cmd.colorscheme 'tokyonight-night'
  --     -- vim.cmd.colorscheme 'gruvbox'
  --
  --     -- You can configure highlights by doing something like:
  --     vim.cmd.hi 'Comment gui=none'
  --   end,
  -- }

  -- Highlight todo, notes, etc in comments
  { 'folke/todo-comments.nvim', event = 'VimEnter', dependencies = { 'nvim-lua/plenary.nvim' }, opts = { signs = false } },

  { -- Collection of various small independent plugins/modules
    'echasnovski/mini.nvim',
    config = function()
      -- Better Around/Inside textobjects
      --
      -- Examples:
      --  - va)  - [V]isually select [A]round [)]paren
      --  - yinq - [Y]ank [I]nside [N]ext [']quote
      --  - ci'  - [C]hange [I]nside [']quote
      --
      require('mini.ai').setup { n_lines = 500 }
      require('mini.files').setup {
        windows = { preview = true, width_preview = 75, width_focus = 30 },
        -- mappings = {
        -- },
      }

      -- Add/delete/replace surroundings (brackets, quotes, etc.)
      --
      -- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
      -- - sd'   - [S]urround [D]elete [']quotes
      -- - sr)'  - [S]urround [R]eplace [)] [']
      -- local surround_prefix = '<C-a>'
      local surround_prefix = 's'
      require('mini.surround').setup {
        mappings = {
          add = surround_prefix .. 'a', -- Add surrounding in Normal and Visual modes
          delete = surround_prefix .. 'd', -- Delete surrounding
          find = surround_prefix .. 'f', -- Find surrounding (to the right)
          find_left = surround_prefix .. 'F', -- Find surrounding (to the left)
          highlight = surround_prefix .. 'h', -- Highlight surrounding
          replace = surround_prefix .. 'r', -- Replace surrounding
          update_n_lines = surround_prefix .. 'n', -- Update `n_lines`

          suffix_last = 'l', -- Suffix to search with "prev" method
          suffix_next = 'n', -- Suffix to search with "next" method

          -- add = 'sa', -- Add surrounding in Normal and Visual modes
          -- delete = 'sd', -- Delete surrounding
          -- find = 'sf', -- Find surrounding (to the right)
          -- find_left = 'sF', -- Find surrounding (to the left)
          -- highlight = 'sh', -- Highlight surrounding
          -- replace = 'sr', -- Replace surrounding
          -- update_n_lines = 'sn', -- Update `n_lines`
          --
          -- suffix_last = 'l', -- Suffix to search with "prev" method
          -- suffix_next = 'n', -- Suffix to search with "next" method
        },
      }

      vim.api.nvim_set_keymap('n', 's', '', { noremap = true })

      -- -- Simple and easy statusline.
      -- --  You could remove this setup call if you don't like it,
      -- --  and try some other statusline plugin
      -- local statusline = require 'mini.statusline'
      --
      -- -- set use_icons to true if you have a Nerd Font
      -- statusline.setup { use_icons = vim.g.have_nerd_font }
      --
      -- -- You can configure sections in the statusline by overriding their
      -- -- default behavior. For example, here we set the section for
      -- -- cursor location to LINE:COLUMN
      -- ---@diagnostic disable-next-line: duplicate-set-field
      -- statusline.section_location = function()
      --   return '%2l:%-2v'
      -- end

      -- ... and there is more!
      --  Check out: https://github.com/echasnovski/mini.nvim
    end,
  },
  { -- Highlight, edit, and navigate code
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    -- tag = 'v0.10.0',
    build = ':TSUpdate',
    opts = {
      ensure_installed = { 'bash', 'html', 'luadoc', 'typescript', 'svelte' },
      -- Autoinstall languages that are not installed
      auto_install = true,
      highlight = {
        enable = true,
        -- Some languages depend on vim's regex highlighting system (such as Ruby) for indent rules.
        --  If you are experiencing weird indenting issues, add the language to
        --  the list of additional_vim_regex_highlighting and disabled languages for indent.
        additional_vim_regex_highlighting = { 'ruby' },
      },
      -- indent = {
      --   enable = true,
      --   disable = { 'ruby' },
      -- },
    },
    config = function(_, opts)
      -- [[ Configure Treesitter ]] See `:help nvim-treesitter`

      -- ---@diagnostic disable-next-line: missing-fields
      require('nvim-treesitter').setup(opts)

      -- There are additional nvim-treesitter modules that you can use to interact
      -- with nvim-treesitter. You should go explore a few and see what interests you:
      --
      --    - Incremental selection: Included, see `:help nvim-treesitter-incremental-selection-mod`
      --    - Show your current context: https://github.com/nvim-treesitter/nvim-treesitter-context
      --    - Treesitter + textobjects: https://github.com/nvim-treesitter/nvim-treesitter-textobjects
    end,
  },

  {
    'nvim-treesitter/nvim-treesitter-context',
    opts = {
      enable = true, -- Enable this plugin (Can be enabled/disabled later via commands)
      max_lines = 0, -- How many lines the window should span. Values <= 0 mean no limit.
      min_window_height = 0, -- Minimum editor window height to enable context. Values <= 0 mean no limit.
      line_numbers = true,
      multiline_threshold = 20, -- Maximum number of lines to show for a single context
      trim_scope = 'outer', -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
      mode = 'cursor', -- Line used to calculate context. Choices: 'cursor', 'topline'
      -- Separator between context and content. Should be a single character string, like '-'.
      -- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
      separator = nil,
      zindex = 20, -- The Z-index of the context window
      on_attach = nil, -- (fun(buf: integer): boolean) return false to disable attaching
    },
  },

  -- The following two comments only work if you have downloaded the kickstart repo, not just copy pasted the
  -- init.lua. If you want these files, they are in the repository, so you can just download them and
  -- place them in the correct locations.

  -- NOTE: Next step on your Neovim journey: Add/Configure additional plugins for Kickstart
  --
  --  Here are some example plugins that I've included in the Kickstart repository.
  --  Uncomment any of the lines below to enable them (you will need to restart nvim).
  --
  require 'kickstart.plugins.debug',
  require 'kickstart.plugins.indent_line',
  require 'kickstart.plugins.lint',

  -- NOTE: The import below can automatically add your own plugins, configuration, etc from `lua/custom/plugins/*.lua`
  --    This is the easiest way to modularize your config.
  --
  --  Uncomment the following line and add your plugins to `lua/custom/plugins/*.lua` to get going.
  --    For additional information, see `:help lazy.nvim-lazy.nvim-structuring-your-plugins`
  { import = 'custom.plugins' },
}, {
  ui = {
    -- If you are using a Nerd Font: set icons to an empty table which will use the
    -- default lazy.nvim defined Nerd Font icons, otherwise define a unicode icons table
    icons = vim.g.have_nerd_font and {} or {
      cmd = '⌘',
      config = '🛠',
      event = '📅',
      ft = '📂',
      init = '⚙',
      keys = '🗝',
      plugin = '🔌',
      runtime = '💻',
      require = '🌙',
      source = '📄',
      start = '🚀',
      task = '📌',
      lazy = '💤 ',
    },
  },
})

vim.keymap.set('n', [[<C-\>]], 'gcc', { remap = true, desc = 'Toggle comments in visual mode' })
vim.keymap.set('i', [[<C-\>]], '<Esc>gcci', { remap = true, desc = 'Toggle comments in visual mode' })
vim.keymap.set('v', [[<C-\>]], 'gc', { remap = true, desc = 'Toggle comments in visual mode' })

vim.keymap.set('i', '<S-Tab>', '<C-d>', { remap = false })
vim.keymap.set('n', '<leader><Tab>', '>>', { remap = false })
vim.keymap.set('n', '<S-Tab>', '<<', { remap = false })

vim.keymap.set('v', '<Tab>', '>gv', { remap = false })
vim.keymap.set('v', '<S-Tab>', '<gv', { remap = false })

vim.keymap.set('v', '<Tab>', '>gv', { remap = false })
vim.keymap.set('v', '<S-Tab>', '<gv', { remap = false })

-- vim.keymap.set('n', '<C-A-l>', '<cmd>bn<cr>', { remap = false })
-- vim.keymap.set('n', '<C-A-h>', '<cmd>bp<cr>', { remap = false })
vim.keymap.set('n', '<C-A-l>', '<C-i>', { remap = false })
vim.keymap.set('n', '<C-A-h>', '<C-o>', { remap = false })
vim.keymap.set('n', '<C-A-k>', '<cmd>bn<cr>', { remap = false })
vim.keymap.set('n', '<C-A-j>', '<cmd>bp<cr>', { remap = false })

vim.keymap.set({ 'v', 'n' }, 'gn', '<cmd>bn<cr>', { remap = true })
vim.keymap.set({ 'v', 'n' }, 'gp', '<cmd>bp<cr>', { remap = true })

vim.keymap.set({ 'v', 'n' }, '<C-e>', '<cmd>lua MiniFiles.open()<cr>', { remap = true })
-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
--
--
--
-- Auto save when leaving buffer or focus
vim.api.nvim_create_autocmd({ 'BufLeave', 'FocusLost' }, {
  callback = function()
    if vim.bo.modified and not vim.bo.readonly and vim.fn.expand '%' ~= '' and vim.bo.buftype == '' then
      vim.api.nvim_command 'silent update'
    end
  end,
})

vim.filetype.add {
  extension = {
    qrc = 'xml',
    ts = 'xml',
  },
}

vim.api.nvim_create_autocmd({ 'FileType' }, {
  group = vim.api.nvim_create_augroup('FormatOptions', { clear = true }),
  pattern = { '*' },
  callback = function()
    vim.opt_local.fo:remove 'o'
    vim.opt_local.fo:remove 'r'
  end,
})
-- m.opt.formatoptions:remove 'o'

-- vim.o.formatoptions:remove {'c', 'r', 'o'}
--

-- wk.register({ p = { name = "Perf Profiling" } }, { prefix = "<leader>u" })

vim.keymap.set('n', '<leader>ups', function()
  vim.cmd [[
		:profile start /tmp/nvim-profile.log
		:profile func *
		:profile file *
	]]
end, { desc = 'Profile Start' })

vim.keymap.set('n', '<leader>upe', function()
  vim.cmd [[
		:profile stop
		:e /tmp/nvim-profile.log
	]]
end, { desc = 'Profile End' })

vim.keymap.set('i', '<C-e>', '<End>', { noremap = true })

vim.keymap.set('v', 'p', 'P')

vim.filetype.add {
  extension = {
    ts = 'typescript',
  },
}

vim.opt.cmdheight = 0

-- Move through quickfix and loc lists, cycle and endpoints
local function qf_nav(direction)
  local loc_open = vim.fn.getloclist(0, { winid = 0 }).winid ~= 0
  local qf_open = vim.fn.getqflist({ winid = 0 }).winid ~= 0

  local cmds = loc_open and { next = 'lnext', prev = 'lprevious', first = 'lfirst', last = 'llast' }
    or qf_open and { next = 'cnext', prev = 'cprevious', first = 'cfirst', last = 'clast' }
    or nil

  if not cmds then
    return
  end

  local ok, err = pcall(vim.cmd, direction == 'down' and cmds.next or cmds.prev)
  if not ok then
    if err:match 'E553' then
      vim.cmd(direction == 'down' and cmds.first or cmds.last)
    end
  end
end

vim.keymap.set('n', '<CA-j>', function()
  qf_nav 'down'
end, { desc = 'Next qf/loc item' })
vim.keymap.set('n', '<CA-k>', function()
  qf_nav 'up'
end, { desc = 'Prev qf/loc item' })

vim.keymap.set(
  'n',
  '<leader>hg',
  ':Gitsigns toggle_deleted<CR>:Gitsigns toggle_linehl<CR>:Gitsigns toggle_word_diff<CR>:Gitsigns setloclist<CR>',
  { desc = 'Toggle a collection of Gitsigns diff functionality' }
)
vim.keymap.set('n', '<leader>hb', ':Gitsigns blame_line<CR>', { desc = 'Blame Line' })

vim.keymap.set('n', '<leader>nt', ':Noice telescope<CR>', { desc = 'Noice telescope' })
vim.keymap.set('n', '<leader>nl', ':Noice last<CR>', { desc = 'Noice last' })
