-- Paq: package manager
-- installation instructions:
-- https://github.com/savq/paq-nvim/blob/cdde12dfbe/README.md#installation
require 'paq' {

  'savq/paq-nvim'; -- paq-nvim manages itself


  -- features
  'goolord/alpha-nvim';                 -- startup screen
  'gpanders/editorconfig.nvim';         -- integrate with `.editorconfig` files
 {url='https://codeberg.org/andyg/leap.nvim'}; -- character-based cursor navigation
  'godlygeek/tabular';                  -- align columns of text
  'olacin/telescope-cc.nvim';           -- Conventional Commit integration
 {'piersolenski/telescope-import.nvim', -- autocomplete import statements (depends on ripgrep?)
    build = function() require('telescope').load_extension('import') end};
  'folke/which-key.nvim';               -- manage keyboard shortcuts...


  -- behavior tweaks
  'jdhao/better-escape.vim';           -- sidestep `timeoutlen` when using insert-mode shortcuts to exit insert-mode
  'echasnovski/mini.nvim';             -- more text objects
  'jeffkreeftmeijer/vim-numbertoggle'; -- tweak line numbers in non-active windows
  'stevearc/quicker.nvim';             -- quickfix window workflow improvements + eye candy
  'nvim-treesitter/nvim-treesitter-context'; -- show nesting context when it's scrolled offscreen
  'svban/YankAssassin.vim';            -- control cursor behavior while yanking


  -- files / buffers / navigation
  'famiu/bufdelete.nvim';     -- delete buffer but don't modify window splits
  'ghillb/cybu.nvim';         -- buffers navigation
  'axkirillov/easypick.nvim'; -- helper for creating custom Telescope pickers
  'ibhagwan/fzf-lua';         -- fuzzy file finder functions                   -- \\ -- \g -- <C-p> -- <C-s>
  'airblade/vim-rooter';      -- keep vim working directory set to project root (nextreport confuses this...)
  'chrisbra/Recover.vim';     -- add Compare to swapfile actions
  'nanozuki/tabby.nvim';      -- tabline niceties
  'kyazdani42/nvim-tree.lua'; -- file browser                                  -- \<Tab>


  -- git stuff
  'APZelos/blamer.nvim';       -- show contributor info in virtualtext
  'rhysd/conflict-marker.vim'; -- merge conflict eye candy
  'tpope/vim-fugitive';        -- general functions
  'ruifm/gitlinker.nvim';      -- copy link to current line of code
  'lewis6991/gitsigns.nvim';   -- status sigils in the sign column, and next/prev hunk nav functions


  -- text manipulation
  'nicwest/vim-camelsnek';                        -- camelcase / snake_case conversion functions
  'numToStr/Comment.nvim';                        -- commenting shortcuts
  {url='https://gitlab.com/gi1242/vim-emoji-ab'}; -- helpers for inserting emoji characters 😜
  'cohama/lexima.vim';                            -- matched-pair character closing
  'tpope/vim-surround';                           -- mappings for converting matched-pair characters


  -- language-specific features…
  ---- …CSV
  'hat0uma/csvview.nvim';            -- text objects; colors
  ---- …Elixir
  'mhanberg/elixir.nvim';            -- install elixirls and more
  ---- …HTML
  'windwp/nvim-ts-autotag';          -- auto-close tags (treesitter)
  ---- …JavaScript
  'vuki656/package-info.nvim';       -- version info for contents of `package.json` files
  'axelvc/template-string.nvim';     -- autoconvert quotes to backticks if you type ${} in the string (treesitter)
  ---- …Liquid (templating used by Jekyll)
  'tpope/vim-liquid';                -- Jekyll posts (templating language within markdown)
  ---- …LISP / Scheme / Racket / etc
  'julienvincent/nvim-paredit';      -- s-expression editing facilitation
  ---- …Markdown / MDX
  'rhysd/vim-gfm-syntax';            -- syntax highlighting for Git-Flavored Markdown
  'davidmh/mdx.nvim';                -- MDX syntax highlighting (markdown + embedded JSX/TSX via treesitter)
  ---- …OCaml
  'Halbaroth/ocp-indent.nvim';
  ---- …query languages
  'neo4j-contrib/cypher-vim-syntax'; -- cypher (Neo4j)
  ---- …Raku (aka Perl 6)
  'Raku/vim-raku';


  -- eye candy
  'ribru17/bamboo.nvim';             -- colorscheme
  'catgoose/nvim-colorizer.lua';     -- color eye-candy (maintained fork; norcalli's is abandoned & uses deprecated vim.tbl_flatten)
  'rhysd/conflict-marker.vim';       -- highlight Git Merge Conflict markers/contents
  'WilsonOh/emoji_picker-nvim';      -- emoji UX
  'voldikss/vim-floaterm';           -- terminal eyecandy
  'nvim-lualine/lualine.nvim';       -- status line


  -- LSP server / linter / formatter / etc
  'hrsh7th/nvim-cmp';                -- completion
  'hrsh7th/cmp-buffer';              -- something for nvim-cmp
  'hrsh7th/cmp-nvim-lsp';            -- "LSP source for nvim-cmp"
  'mfussenegger/nvim-lint';          -- linter
  'neovim/nvim-lspconfig';           -- per-server LSP settings (its `lsp/*.lua` files); nvim 0.12's `vim.lsp.enable()` needs these
  'arkav/lualine-lsp-progress';      -- show LSP server status in lualine
  'mason-org/mason.nvim';            -- LSP plugins manager
  'mason-org/mason-lspconfig.nvim';  -- auto-installs (via Mason) the LSP servers enabled below
  'nvimtools/none-ls.nvim';          -- customizable language server for LSP … require'null-ls'


  -- meta / dependencies
  'junegunn/fzf';                              -- fuzzy file finder core
  'MunifTanjim/nui.nvim';                      -- UI toolkit; prereq for: package-info
  'nvim-lua/plenary.nvim';                     -- helper functions; prereq for: diffview, gitsigns, memento, startup, data-viewer…
  'nvim-telescope/telescope.nvim';             -- list searcher; prereq for: startup, telescope-import, …
  {'nvim-treesitter/nvim-treesitter',          -- parser installer + queries (needs `brew install tree-sitter-cli`)
    branch = 'main',
    -- parsers must match the plugin's pinned versions, so update them whenever the plugin updates
    build = function() vim.cmd('TSUpdate') end};
  'nvim-tree/nvim-web-devicons';               -- icon characters; prereq for: alpha-nvim, lualine, nvim-tree
}


-- requring which-key here will allow registration of mappings alongside each plugin's config…
local mappings = require'which-key'


-- alpha config
require'alpha'.setup(require'alpha.themes.startify'.config)


-- bamboo config
require('bamboo').setup({
  transparent = 'true',
  code_style = {
    comments = 'italic',
    keywords = 'bold',
    functions = 'none',
    strings = 'none',
    variables = 'none'
  },
})
require('bamboo').load()

-- soften diff highlights after bamboo resets them
-- DiffText is the character-level highlight (most jarring): underline only, no background
-- DiffAdd/Change/Delete are line-level: very dark tints instead of saturated colors
vim.api.nvim_set_hl(0, 'DiffText',   { underline = true })
vim.api.nvim_set_hl(0, 'DiffAdd',    { bg = '#1a2e10' })
vim.api.nvim_set_hl(0, 'DiffChange', { bg = '#0e1a28' })
vim.api.nvim_set_hl(0, 'DiffDelete', { bg = '#281010' })


-- better-escape config
vim.g.better_escape_interval = 100
vim.g.better_escape_shortcut = { 'jk'; 'kj' }


-- blamer config
vim.cmd [[
  let g:blamer_prefix = '    '
  let g:blamer_show_in_insert_modes = 0
]]
mappings.add({
  {',gb', '<CMD>BlamerToggle<CR>'},
})




-- colorizer config
-- catgoose fork uses a single config table (norcalli's old two-arg `setup({fts}, {opts})` is gone).
-- `user_default_options` is the fork's supported compat format — a 1:1 translation of the old options.
require 'colorizer'.setup({
  filetypes = { 'css', 'html', 'javascript', 'rust', 'typescript' },
  user_default_options = {
    css    = true,  -- shorthand: enables names + all hex/rgb/hsl parsers
    css_fn = true,  -- shorthand: enables rgb()/hsl() function parsing
  },
})


-- conflict-marker config
vim.cmd [[
  " Include text after begin and end markers
  let g:conflict_marker_begin = '^<<<<<<<\+ .*$'
  let g:conflict_marker_common_ancestors = '^|||||||\+ .*$'
  let g:conflict_marker_end   = '^>>>>>>>\+ .*$'
  highlight ConflictMarkerBegin guibg=#2f7366
  highlight ConflictMarkerOurs guibg=#2e5049
  highlight ConflictMarkerTheirs guibg=#344f69
  highlight ConflictMarkerEnd guibg=#2f628e
  highlight ConflictMarkerCommonAncestorsHunk guibg=#754a81
]]


-- Comment config
local comment_filetypes = require('Comment.ft')
comment_filetypes.racket = { '#;%s', '#| %s |#' }
-- Raku: `#` to end of line, and "embedded comments" `#`( … )` for blocks
-- (any bracket pair works; parens are the conventional choice)
comment_filetypes.raku = { '#%s', '#`(%s)' }
-- Crystal only has `#` line comments (Neovim sets no commentstring for it)
comment_filetypes.crystal = { '#%s' }

-- Crystal indentation: Neovim has no indent rules for Crystal, so use
-- nvim-treesitter's treesitter-based indenting with the rules in
-- nvim/queries/crystal/indents.scm.
--
-- `indentkeys` says when to re-indent the line being typed:
--   - `=end`, `=else`, …: as soon as the line starts with that word, so it
--     snaps back out to line up with its block
--   - `*<CR>`: on Enter, before moving to the next line. Needed for `elsif`
--     and `when`, which can't be placed until the rest of the line is typed
--     (the code doesn't parse yet when the word itself is finished).
-- (Vim's Ruby list also has `.` and `:`, but those re-indent mid-statement,
-- while the code doesn't parse yet, and put lines in the wrong place.)
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'crystal',
  callback = function(args)
    vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    vim.bo[args.buf].indentkeys = '0{,0},0),0],!^F,o,O,*<CR>,=end,=else,=elsif,=when,=in,=ensure,=rescue'

    -- Make <Esc> a plain <Esc> in Crystal buffers. lexima maps it, per
    -- buffer and on every InsertEnter, so that on leaving insert mode it can
    -- delete and re-type the `end`s it added (that's what lets `.` repeat a
    -- multi-line insert). While re-typing, the outer blocks have no `end`
    -- yet, the code can't be parsed, and both the `end`s and the last typed
    -- line get mis-indented. The cost: `.` won't repeat an insert that added
    -- an `end`, in Crystal files only. This autocmd is created after
    -- lexima's, so it runs after it and the mapping sticks.
    vim.api.nvim_create_autocmd('InsertEnter', {
      buffer = args.buf,
      callback = function()
        vim.keymap.set('i', '<Esc>', '<Esc>', { buffer = args.buf, nowait = true })
      end,
    })
  end,
})
require('Comment').setup({
  -- Workaround for a Comment.nvim bug on Neovim 0.12+ (the plugin's last
  -- release predates it): `vim.treesitter.get_parser()` now returns nil
  -- instead of raising an error when a buffer has no treesitter parser.
  -- Comment.nvim guards that call with `pcall`, so it carries on with nil and
  -- crashes ("[Comment.nvim] nil"), breaking commenting in every filetype
  -- with no installed parser (e.g. Raku). A commentstring returned from
  -- `pre_hook` skips the plugin's treesitter lookup, so supply one ourselves
  -- whenever there's no parser; with a parser, return nil and let the plugin
  -- do its usual language-at-cursor detection (e.g. JS inside HTML).
  pre_hook = function(comment_context)
    local parser = vim.treesitter.get_parser(0, nil, { error = false })
    if parser ~= nil then
      return nil
    end
    local filetype = vim.bo.filetype
    local configured_commentstring = comment_filetypes.get(filetype, comment_context.ctype)
    if configured_commentstring ~= nil then
      return configured_commentstring
    end
    local is_linewise = comment_context.ctype == require('Comment.utils').ctype.linewise
    if is_linewise and vim.bo.commentstring ~= '' then
      return vim.bo.commentstring
    end
    -- Same error the plugin would raise itself (it reads `.msg`).
    error({ msg = filetype .. " doesn't support block comments!" })
  end,
})


-- cmp config
local cmp = require'cmp'
cmp.setup {
  sources = {
    {name = 'nvim_lsp'},
    {name = 'buffer'},
  },
  mapping = {
    ['<Tab>'] = cmp.mapping.confirm({select = true}),
    ['<C-e>'] = cmp.mapping.close(),
    ['<C-n>'] = cmp.mapping.select_next_item(),
    ['<C-p>'] = cmp.mapping.select_prev_item(),
  },
  enabled = function()
    -- h/t `u/Miserable-Ad-7341` https://www.reddit.com/r/neovim/comments/skkp1r/comment/hvocxmj/
    local in_prompt = vim.api.nvim_buf_get_option(0, 'buftype') == 'prompt'
    if in_prompt then  -- this will disable cmp in the Telescope window (taken from the default config)
      return false
    end
    local context = require('cmp.config.context')
    return not(context.in_treesitter_capture('comment') == true or context.in_syntax_group('Comment'))
  end,
}


-- csvview config
require('csvview').setup()


-- easypick config
local easypick = require 'easypick'
easypick.setup({
  pickers = {
    {
      name = 'conflicts',
      command = 'git conflicting',
      previewer = easypick.previewers.file_diff(),
    },
  }
})
mappings.add({
  {',cc', '<CMD>Easypick conflicts<CR>', desc='git merge conflict resolver UX'},
})


-- vim-emoji-ab config
vim.cmd [[
  au FileType html,php,markdown,mmd,text,mail,gitcommit runtime macros/emoji-ab.vim
]]


-- emoji_picker setup
require('emoji_picker').setup()
mappings.add{
  {'<LEADER>e', [[<CMD>s/:\([^:]\+\):/\=gh_emoji#for(submatch(1), submatch(0))/g<CR>]], desc='replace comma-delimited emoji names in current line with the eponymous emoji character', mode='n'},
  {'<LEADER>e', '<CMD>EmojiPicker<CR>', desc='open Emoji picker', mode='i'},
}


-- floaterm config
vim.api.nvim_create_autocmd(
  { 'VimEnter', },
  { command = 'highlight FloatermNC guibg=gray', }
)
mappings.add{
  {'<LEADER>t', '<CMD>FloatermToggle<CR>', desc='open/close floating terminal window'},
  { mode='t',
    {'<LEADER>t', '<CMD>FloatermToggle<CR>',           desc='open/close floating terminal window'},
    {'<C-Space>', [[<C-\><C-n>]],                      desc='exit terminal-insert mode' },
    {'<C-t>',     [[<C-\><C-n><CMD>FloatermNew<CR>]],  desc='new terminal' },
    {'<C-[>',     [[<C-\><C-n><CMD>FloatermPrev<CR>]], desc='previous terminal' },
    {'<C-]>',     [[<C-\><C-n><CMD>FloatermNext<CR>]], desc='next terminal' },
  }
}


-- fugitive (Git) config
mappings.add{
  {',g', group='git'},
  {',ga', ':Git commit --amend', desc='amend git commit',  prefix=',g', silent=false},
  {',gc', '<CMD>Git commit<CR>', desc='git commit',        prefix=',g'},
  {',gg', '<CMD>silent Git<CR>', desc='show status window',prefix=',g'},
  {',gl', '<CMD>Git lg<CR>',     desc='show git log',      prefix=',g'},
  {',gp', ':Git push',           desc='git push',          prefix=',g', silent=false},
  {',gP', ':Git push --force',   desc='git force push',    prefix=',g', silent=false},
}


-- fzf-lua config
require('fzf-lua').setup{
  defaults = {
    formatter = 'path.filename_first', -- doesn't work for live_grep_native 😞
  },
  files = {
    -- dirname_first (path before filename) matches the natural typing order for fuzzy queries
    -- that mix path components with filename (e.g. "componentstsx" finds src/components/Button.tsx)
    -- filename_first reverses this: the fuzzy match would fail because "tsx" appears before "components"
    formatter = 'path.dirname_first',
  },
  live_grep_native = {
    formatter = 'path.dirname_first', -- https://github.com/ibhagwan/fzf-lua/issues/1362#issuecomment-2256360989
  },
}
-- ...if these stop working with no error message, try upgrading fzf: `brew upgrade fzf`
mappings.add({
  {'<Leader>\\', function () require"fzf-lua".buffers({formatter="path.filename_first"}) end, desc='fuzzy-search all open buffers'},
  {'<Leader>g',  function () require"fzf-lua".live_grep_native() end, desc='fuzzy-search all file contents in project'},
  {',r',         function () require"fzf-lua".live_grep_native() end, desc='fuzzy-search all file contents in project'},
  {'<C-p>',      function () require"fzf-lua".files() end,            desc='fuzzy-search all filenames in project'},
  {'<C-s>',      function () require"fzf-lua".grep_cword() end,       desc='fuzzy-grep within buffer for word under cursor'}, -- h/t https://robots.thoughtbot.com/faster-grepping-in-vim
  {'<C-s>',      function () require"fzf-lua".grep_visual() end,      desc='fuzzy-grep within buffer for selection', mode='v'} -- h/t https://robots.thoughtbot.com/faster-grepping-in-vim
})


-- gitlinker config
require('gitlinker').setup {
  mappings = nil,
}
mappings.add{
  {',gu',           function () require'gitlinker'.get_buf_range_url('n') end, desc='Github permalink Url to current line'},
  {',gu', mode='v', function () require'gitlinker'.get_buf_range_url('v') end, desc='Github permalink Url to selection'},
}


-- gitsigns config
require('gitsigns').setup{
  word_diff = true,
}
-- gitsigns word-diff inline highlights default to `reverse=true` which inverts
-- whatever syntax color happens to be under the text (causing random peach/white/orange).
-- Replace with consistent, muted tint backgrounds instead.
vim.api.nvim_set_hl(0, 'GitSignsAddInline',    { bg = '#1a2e10' })
vim.api.nvim_set_hl(0, 'GitSignsChangeInline', { bg = '#28220e' })
vim.api.nvim_set_hl(0, 'GitSignsDeleteInline', { bg = '#281010' })
mappings.add({
  {'<LEADER>i', function() require"gitsigns".toggle_word_diff() end,  desc='toggle git Diff to show in-line edits'},
  {'gj',        function() require"gitsigns.actions".next_hunk() end, desc='jump to modified hunk below cursor position'},
  {'gk',        function() require"gitsigns.actions".prev_hunk() end, desc='jump to modified hunk above cursor position'},
  {'gu',        function() require"gitsigns".reset_hunk() end,        desc='undo hunk modification at cursor position'},
})


-- leap config
vim.keymap.set({ 'n', 'x', 'o' }, 's', '<Plug>(leap)')
vim.keymap.set('n', 'S', '<Plug>(leap-from-window)')


-- lexima config
-- \%# represents the cursor position
vim.cmd [[
  " javascript
  call lexima#add_rule({ 'char': '=', 'at':  ')\%#', 'input': ' => ',                                            'filetype': ['javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'svelte'] })
  call lexima#add_rule({ 'char': '{', 'at':  ')\%#', 'input': ' => {',                'input_after': '}', 'filetype': ['javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'svelte'] })
  call lexima#add_rule({ 'char': '(', 'at': 'cl\%#', 'input': '<BS><BS>console.log(', 'input_after': ')', 'filetype': ['javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'svelte'] })
  " lisps
  call lexima#add_rule({ 'char': "'",                                                    'filetype': ['lisp', 'scheme', 'racket']})
  call lexima#add_rule({ 'char': '`',                                                    'filetype': ['lisp', 'scheme', 'racket']})
  call lexima#add_rule({ 'char': ' ', 'at': '(λ\%#)', 'input': ' [', 'input_after': ']   ', 'filetype': ['lisp', 'scheme', 'racket'] })
  " markdown: suppress the default [ ] -> [  ] space-padding expansion so checkbox list items work cleanly
  call lexima#add_rule({ 'char': '<Space>', 'at': '\[\%#]', 'filetype': 'markdown' })
  " crystal: pressing Enter after a line that opens a block adds the matching
  " `end` below the cursor (lexima ships these "endwise" rules for Ruby, not
  " Crystal). Adapted from lexima's Ruby rules, plus Crystal's extra block
  " keywords. Lexima skips it when a matching `end` is already there.
  "   - `abstract def` and lib `fun` declarations have no body, so no `end`
  "   - `private`/`protected`/`abstract` prefixes are allowed
  "   - lines that already contain `end` (one-liners) are skipped
  call lexima#add_rule(lexima#endwise_rule#make_rule('^\%(.*\<abstract\s\+def\>\)\@!\s*\%(\%(private\|protected\)\s\+\)\?\%(abstract\s\+\)\?\%(module\|class\|struct\|enum\|lib\|union\|annotation\|macro\|def\|if\|unless\|while\|until\|case\|select\)\>\%(.*[^.:@$]\<end\>\)\@!.*\%#$', 'end', 'crystal', []))
  call lexima#add_rule(lexima#endwise_rule#make_rule('^\s*begin\s*\%#$', 'end', 'crystal', []))
  call lexima#add_rule(lexima#endwise_rule#make_rule('\%(^\s*#.*\)\@<!\<do\%(\s*|.*|\)\?\s*\%#$', 'end', 'crystal', []))
]]


-- mini.ai setup
require('mini.ai').setup()


-- lsp config
vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      diagnostics = {
        globals = { 'vim' }
      }
    }
  }
})
vim.lsp.config('superhtml', {
  filetypes = { 'html' }
})
vim.lsp.config('ts_ls', {
  filetypes = { "typescript", "typescriptreact", "typescript.tsx", "svelte" },
  cmd = { "typescript-language-server", "--stdio" }
})
-- Svelte tweaks, h/t @TGlide https://github.com/TGlide/nvim-config/blob/39eaf5706c8d/lua/thomasgen/lazy/lsp.lua#L105-L110
local lsp_capabilities = vim.lsp.protocol.make_client_capabilities()
lsp_capabilities.workspace.didChangeWatchedFiles = false
vim.lsp.config('svelte', {
  capabilities = lsp_capabilities,
  settings = {
    typescript = {
      tsdk = vim.fn.getcwd() .. '/node_modules/typescript/lib',
    },
  },
})

-- require('lspconfig').tailwindcss.setup({
--   filetypes = {
--     'css', 'scss',
--     'html', 'svelte',
--     'typescript', 'javascript',
--   },
--   settings = {
--     tailwindCSS = {
--       includeLanguages = {
--         svelte = 'html',  -- treat Svelte templates like HTML for class completions
--       },
--     },
--   },
-- })


vim.lsp.config('tailwindcss', {
  filetypes = {'css', 'scss', 'html', 'svelte', 'typescript', 'javascript'},
  settings = {
    tailwindCSS = {
      includeLanguages = { svelte = 'html' },
    },
  },
})
vim.lsp.enable('tailwindcss')

vim.lsp.config('cssls', {
  settings = {
    css = { lint = { unknownAtRules = 'ignore' } },
  },
})
vim.lsp.enable('cssls')

vim.lsp.config('syntaqlite', {
  cmd = { 'syntaqlite', 'lsp' },
  filetypes = { 'sql' },
  root_markers = { 'syntaqlite.toml', '.git' },
})

-- Astro: markdown is included because astro-ls type-checks the frontmatter of `.md` files in
-- Astro content collections. But astro-ls can't start without the project's own TypeScript
-- (`node_modules/typescript/lib`), so attaching it to *every* markdown file (a README in a repo
-- with no TypeScript) fails with "The `typescript.tsdk` init option is required". So: start it
-- for a markdown file only inside an Astro project, i.e. below an `astro.config.*` file.
-- `.astro` files keep the default root detection.
local astro_config_files = {
  'astro.config.mjs', 'astro.config.js', 'astro.config.ts', 'astro.config.mts', 'astro.config.cjs',
}
vim.lsp.config('astro', {
  filetypes = { 'astro', 'markdown' },
  root_dir = function(bufnr, on_dir)
    if vim.bo[bufnr].filetype == 'markdown' then
      local astro_project_root = vim.fs.root(bufnr, astro_config_files)
      if astro_project_root then on_dir(astro_project_root) end
      return -- not calling on_dir means: don't start astro-ls for this buffer
    end
    on_dir(vim.fs.root(bufnr, { 'package.json', 'tsconfig.json', 'jsconfig.json', '.git' }))
  end,
})

-- Crystal: ignore crystalline's "semantic token" colors and let treesitter do all the coloring.
-- crystalline only re-analyzes a file when it's saved, so after any edit the token positions it
-- sent are stale and Neovim paints them onto the wrong words (`def` colored as a type, `end` as a
-- method, a name half one color and half another). Even when fresh they add nothing treesitter
-- doesn't already color, and its string token covers `#{…}` interpolation as one plain span.
-- Diagnostics, hover, go-to-definition, etc. are unaffected.
vim.lsp.config('crystalline', {
  on_init = function(client)
    client.server_capabilities.semanticTokensProvider = nil
  end,
})

vim.lsp.enable({
  'astro',
  'bashls',
  'crystalline', -- Crystal; `brew install crystalline` (see note in mason-lspconfig below)
  'eslint', -- ni -g vscode-langservers-extracted
  'graphql',
  'html',
  'jsonls',
  'lua_ls',
  -- 'raku_navigator',
  'superhtml',
  'syntaqlite',
  'ts_ls',
  'svelte',
})

vim.api.nvim_create_user_command('UpdateAll', function()
  vim.cmd('PaqSync')
  vim.cmd('MasonUpdate')
  vim.cmd('TSUpdate')
end, { desc = 'Update Paq plugins, Mason tools, and Treesitter parsers' })


-- local null_ls = require("null-ls")
-- local markdownlint = { -- https://github.com/jose-elias-alvarez/null-ls.nvim/blob/db09b6c691def00/README.md#parsing-cli-program-output
--   method = null_ls.methods.DIAGNOSTICS,
--   filetypes = { "markdown" },
--   -- null_ls.generator creates an async source that spawns the command with the given arguments and options
--   generator = null_ls.generator({
--     command = "markdownlint",
--     args = { "--stdin" },
--     to_stdin = true,
--     from_stderr = true,
--     -- choose an output format (raw, json, or line)
--     format = "line",
--     check_exit_code = function(code, stderr)
--       local success = code <= 1
--       if not success then
--         -- can be noisy for things that run often (e.g. diagnostics), but can be useful for things that run on demand (e.g. formatting)
--         print(stderr)
--       end
--       return success
--     end,
--     -- use helpers to parse the output from string matchers, or parse it manually with a function
--     on_output = require("null-ls.helpers").diagnostics.from_patterns({
--       {
--         pattern = [[:(%d+):(%d+) [%w-/]+ (.*)]],
--         groups = { "row", "col", "message" },
--       },
--       {
--         pattern = [[:(%d+) [%w-/]+ (.*)]],
--         groups = { "row", "message" },
--       },
--     }),
--   }),
-- }
-- null_ls.register(markdownlint)


-- lualine config
local function show_macro_recording()
  local recording_register = vim.fn.reg_recording()
  if recording_register == "" then
    return ""
  else
    return " 🔴  Recording @" .. recording_register
  end
end
require'lualine'.setup{
  options = {
    component_separators = {'…', '…'},
    globalstatus = true, -- one-line "global status line"
    icons_enabled = true,
    -- section_separators = '',
    theme = 'bamboo',
  },
  extensions = {
    'nvim-tree'
  },
  sections = {
    lualine_a = {'mode'},
    lualine_b = {
      {'filename', path=3},
      {'macro-recording', fmt=show_macro_recording},
      'lsp_progress'
    },
    lualine_c = {'searchcount'},
    lualine_x = {'diagnostics'},
    lualine_y = {'branch', 'filetype'},
    lualine_z = {'location', 'progress'}
  },
  inactive_sections = {
    lualine_a = {'diff'},
    lualine_b = {'branch'},
    lualine_c = {{'filename', path = 1}},
    lualine_x = {},
    lualine_y = {},
    lualine_z = {'progress', 'location'}
  },
}


-- mason config
require('mason').setup()

-- mason-lspconfig: make sure the servers enabled via `vim.lsp.enable` are actually installed,
-- so a fresh checkout self-provisions instead of erroring with "language server … not installed".
-- `automatic_enable = false` keeps install and enable separate: this block ONLY installs;
-- the explicit `vim.lsp.enable({...})` calls above remain the single source of truth for what's on.
-- ensure_installed uses lspconfig server names (mason-lspconfig maps them to Mason package names).
require('mason-lspconfig').setup({
  automatic_enable = false,
  ensure_installed = {
    'astro',
    'bashls',
    'cssls',
    'cucumber_language_server',
    'eslint',                 -- these four (eslint/html/jsonls/cssls) all come from vscode-langservers-extracted
    'graphql',
    'html',
    'jsonls',
    'lua_ls',
    'superhtml',
    'svelte',
    'tailwindcss',
    'ts_ls',
    -- 'syntaqlite' omitted on purpose — it's a local/custom server, not in the Mason registry (installed separately).
    -- 'crystalline' omitted on purpose — it compiles Crystal code with a copy of the compiler built
    -- into it, so it has to match the installed Crystal version. Mason's download is a prebuilt
    -- binary for one Crystal release; Homebrew's is rebuilt against Homebrew's `crystal`, though
    -- it can lag behind (Dec 2026: crystalline 0.20 was still built for Crystal 1.21 after
    -- Crystal 1.22 landed). Install with `brew install crystalline`; if it misbehaves after a
    -- Crystal upgrade, `brew upgrade crystalline`.
  },
})

-- Clod requested this be "somewhere after the mason setup" to get ESLint errors to show inline in almost-dead-dot-net:
require('lint').linters_by_ft = {
  javascript = { 'eslint' },
  javascriptreact = { 'eslint' },
  typescript = { 'eslint' },
  typescriptreact = { 'eslint' },
  svelte = { 'eslint' },
}
vim.api.nvim_create_autocmd({ 'BufWritePost', 'InsertLeave', 'BufEnter' }, {
  callback = function()
    local eslint_config = vim.fs.find(
      { '.eslintrc', '.eslintrc.js', '.eslintrc.cjs', '.eslintrc.json', 'eslint.config.js', 'eslint.config.mjs' },
      { upward = true, path = vim.fn.expand('%:p:h') }
    )
    if #eslint_config > 0 then
      require('lint').try_lint()
    end
  end,
})

-- Crystal: lint with Ameba (https://github.com/crystal-ameba/ameba).
-- nvim-lint's built-in definition runs `bin/ameba`, which only exists in
-- projects that add Ameba as a dev dependency and build it with `shards`.
-- Prefer that project-pinned copy when present; otherwise fall back to a
-- globally installed `ameba` (brew tap crystal-ameba/ameba && brew install
-- ameba). Ameba reads the saved file from disk, not the buffer, so it only
-- runs on open and save. If neither copy exists, skip quietly.
require('lint').linters.ameba.cmd = function()
  if vim.fn.executable('bin/ameba') == 1 then
    return 'bin/ameba'
  end
  return 'ameba'
end
-- Crystal: report the compiler's own errors (syntax and type errors) by running
-- `crystal build --no-codegen` on the file. That type-checks the whole program
-- without producing a binary, so it catches exactly what `crystal run` would.
-- This is here because crystalline (the Crystal LSP) didn't report any errors
-- when tested (Dec 2026, crystalline 0.22 + Crystal 1.22): its build logged
-- "Completed successfully" even for a file with an obvious type error. It also
-- needs a `shard.yml` at the project root, which quick scripts like Advent of
-- Code solutions don't have. crystalline stays on for hover, go-to-definition, etc.
--
-- `-f json` makes the compiler print errors (on stderr) as a JSON list. The
-- list is a trace: earlier entries are call sites ("instantiating 'foo(Int32)'")
-- leading to the real error, which is the last entry. If the real error is in
-- another file (e.g. a spec calling broken code in solution.cr), it's shown at
-- the last place in this file that leads to it, naming the other file.
-- Like Ameba, it reads the saved file from disk, so it runs on open and save.
require('lint').linters.crystal_build = {
  name = 'crystal_build',
  cmd = 'crystal',
  args = { 'build', '--no-codegen', '--no-color', '-f', 'json' }, -- nvim-lint appends the file path
  stdin = false,
  stream = 'stderr',
  ignore_exitcode = true, -- exit code 1 just means "there were errors"
  parser = function(output, bufnr)
    local ok, trace = pcall(vim.json.decode, output)
    if not ok or type(trace) ~= 'table' or #trace == 0 then
      return {}
    end
    local this_file = vim.fs.normalize(vim.api.nvim_buf_get_name(bufnr))
    local real_error = trace[#trace]

    -- Where to show it: at the error itself if it's in this file; otherwise at
    -- the last trace entry in this file (the call that leads to the error).
    local shown_at, message = nil, real_error.message
    if vim.fs.normalize(real_error.file) == this_file then
      shown_at = real_error
    else
      for i = #trace, 1, -1 do
        if vim.fs.normalize(trace[i].file) == this_file then
          shown_at = trace[i]
          break
        end
      end
      message = string.format('%s:%d: %s', vim.fn.fnamemodify(real_error.file, ':~:.'), real_error.line, real_error.message)
    end
    if not shown_at then
      return {} -- error is entirely in other files; it'll show when you open them
    end

    local column = math.max(shown_at.column - 1, 0)
    local width = type(shown_at.size) == 'number' and shown_at.size > 0 and shown_at.size or 1
    return { {
      lnum = shown_at.line - 1,
      col = column,
      end_col = column + width,
      severity = vim.diagnostic.severity.ERROR,
      source = 'crystal',
      message = message,
    } }
  end,
}

vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufWritePost' }, {
  pattern = '*.cr',
  callback = function(args)
    local lint = require('lint')
    if vim.fn.executable('crystal') == 1 then
      -- Run from the file's folder, so relative `require`s resolve as they would with `crystal run`.
      local file_folder = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(args.buf), ':p:h')
      lint.try_lint('crystal_build', { cwd = file_folder })
    end
    local ameba_available = vim.fn.executable('bin/ameba') == 1 or vim.fn.executable('ameba') == 1
    if ameba_available then
      lint.try_lint('ameba')
    end
  end,
})

-- package-info config
require('package-info').setup{
  highlights = {
    up_to_date = {fg='#333333'},
    outdated = {fg='#11aaee'},
    invalid = {fg='#dd4220'},
  },
  hide_unstable_versions = true,
  hide_up_to_date = true,
  icons = {
    style = {
      outdated = ' // new version: ',
      invalid = ' // INVALID! '
    },
  },
}


-- quicker config
local q = require'quicker'
local expand_opts = { before = 2, after = 2, add_to_existing = true }
q.setup{
  keys = {
    { '>', function() q.expand(expand_opts) end, desc = 'expand quickfix context', },
    { '<', function() q.collapse() end,          desc = 'collapse quickfix context', },
  },
}


-- rooter config
vim.cmd [[
  let g:rooter_patterns = ['.git', '.editorconfig']
]]


-- tabby config
local theme_tabby = {
  fill = 'TabLineFill', -- Also you can do this: fill = { fg='#f2e9de', bg='#907aa9', style='italic' }
  head = 'TabLine',
  current_tab = 'TabLineSel',
  tab = 'TabLine',
  win = 'TabLine',
  tail = 'TabLine',
}
require('tabby').setup({
  line = function(line)
    return {
      line.tabs().foreach(function(tab)
        local hl = tab.is_current() and theme_tabby.current_tab or theme_tabby.tab
        return {
          line.sep('', hl, theme_tabby.fill),
          tab.is_current() and ' ' or ' ',
          tab.number(),
          tab.name(),
          tab.close_btn(''),
          line.sep('', hl, theme_tabby.fill),
          hl = hl,
          margin = ' ',
        }
      end),
      line.spacer(),
      line.wins_in_tab(line.api.get_current_tab()).foreach(function(win)
        return {
          line.sep('', theme_tabby.win, theme_tabby.fill),
          win.is_current() and '' or '', -- ...what's this do?
          win.buf_name(),
          line.sep('', theme_tabby.win, theme_tabby.fill),
          hl = theme_tabby.win,
          margin = ' ',
        }
      end),
      {
        line.sep('', theme_tabby.tail, theme_tabby.fill),
        { '  ', hl = theme_tabby.tail },
      },
      hl = theme_tabby.fill,
    }
  end,
  -- option = {}, -- setup modules' option,
})


-- telescope-import
require("telescope").setup({
  extensions = {
    import = {
      -- Add imports to the top of the file keeping the cursor in place
      insert_at_top = true,
    },
  },
})
local git_hunks = function() -- h/t Peter Gundel https://www.petergundel.de/git/neovim/telescope/2023/03/22/git-jump-in-neovim-with-telescope.html
  require("telescope.pickers").new({
    finder = require("telescope.finders").new_oneshot_job({ "git", "jump", "--stdout", "diff" }, {
      entry_maker = function(line)
        local filename, lnum_string = line:match("([^:]+):(%d+).*")
        if filename:match("^/dev/null") then -- I couldn't find a way to use grep in new_oneshot_job so we have to filter here.
          return nil                         -- return nil if filename is /dev/null because this means the file was deleted.
        end
        return {
          value = filename,
          display = line,
          ordinal = line,
          filename = filename,
          lnum = tonumber(lnum_string),
        }
      end,
    }),
    sorter = require("telescope.sorters").get_generic_fuzzy_sorter(),
    previewer = require("telescope.config").values.grep_previewer({}),
    results_title = "Git hunks",
    prompt_title = "Git hunks",
    layout_strategy = "flex",
  }, {}):find()
end
-- TODO add one for git conflicts...
mappings.add{
  {'<LEADER>gh', git_hunks, {}}
}


-- template-string config
require('template-string').setup {
  filetypes = {
    'html',
    'javascript',
    'javascriptreact',
    'python',
    'svelte',
    'typescript',
    'typescriptreact',
    'vue',
  },
}


--[[ -- tiny-inline-diagnostic config
require('tiny-inline-diagnostic').setup {
  blend = {
    factor = 0.4,
  },
} ]]



-- tree config
require'nvim-tree'.setup {
  actions = {
    open_file = {
      quit_on_open = true,
    },
  },
  renderer = {
    add_trailing = true,
  },
  update_focused_file = {
    enable      = true,
    update_cwd  = false,
  },
}
mappings.add({
  {'<LEADER><TAB>', '<CMD>NvimTreeToggle<CR>', desc='toggle NvimTree' },
})


-- treesitter config
--
-- nvim-treesitter's `main` branch only installs parsers + queries; enabling
-- features is left to nvim's built-in treesitter. Folding is already enabled
-- globally in options.lua via `vim.treesitter.foldexpr()`.

-- Crystal isn't in nvim-treesitter's parser list, so register the community
-- grammar ourselves (the method nvim-treesitter's README gives for parsers
-- it doesn't list). The grammar repo ships its own Neovim queries
-- (highlights, folds, injections, context) in `queries/nvim`, which get
-- installed alongside the parser. The revision is pinned so `:TSUpdate`
-- doesn't pick up grammar changes unannounced; bump it by hand.
vim.api.nvim_create_autocmd('User', {
  pattern = 'TSUpdate',
  callback = function()
    require('nvim-treesitter.parsers').crystal = {
      install_info = {
        url = 'https://github.com/crystal-lang-tools/tree-sitter-crystal',
        revision = '50ca9e6fcfb16a2cbcad59203cfd8ad650e25c49', -- main, 2025-10-12
        queries = 'queries/nvim',
      },
    }
  end,
})

require('nvim-treesitter').install {
  'awk',
  'bash',
  'clojure',
  'comment',
  'commonlisp',
  'crystal', -- custom registration, above
  'css',
  'csv',
  'dockerfile',
  'elixir',
  'elm',
  'erlang',
  'go',
  'graphql',
  'html',
  'java',
  'javascript',
  'jsdoc',
  'json',
  'lua',
  'markdown',
  'php',
  'python',
  'racket',
  'ruby',
  'scheme',
  'scss',
  'svelte',
  'tsx',
  'typescript',
  'vim',
  'xml',
  'yaml',
  'zig',
}

-- Highlighting: start treesitter for any filetype with an available parser.
-- (pcall because `vim.treesitter.start()` errors when there's no parser.)
vim.api.nvim_create_autocmd('FileType', {
  callback = function(args)
    -- Skip large buffers, where treesitter highlighting gets sluggish
    if vim.api.nvim_buf_line_count(args.buf) > 9999 then return end
    pcall(vim.treesitter.start, args.buf)
  end,
})


-- ts-autotag config
require('nvim-ts-autotag').setup()


-- vim-liquid config
--
-- vim-liquid auto-detects any .md file with `---` frontmatter as `liquid.markdown`,
-- but most frontmatter today is Astro/Hugo/etc. — not Liquid templates. This resets
-- .md files back to plain `markdown` after vim-liquid's ftdetect fires, and provides
-- a `:Liquid` command to explicitly opt in for files that actually are Liquid templates.
--
-- The language.register call is still needed: when `:Liquid` sets ft=liquid.markdown,
-- nvim's treesitter would split the compound filetype on `.`, take "liquid", and fail
-- to find a parser. Registering it here maps liquid.markdown → markdown treesitter.
vim.treesitter.language.register('markdown', 'liquid.markdown')

vim.api.nvim_create_autocmd({'BufRead', 'BufNewFile'}, {
  pattern = '*.md',
  callback = function()
    if vim.bo.filetype == 'liquid.markdown' then
      vim.bo.filetype = 'markdown'
    end
  end,
})

vim.api.nvim_create_user_command('Liquid', function()
  vim.bo.filetype = 'liquid.markdown'
end, { desc = 'Enable Liquid template syntax for this buffer' })


-- treesitter-context config
--
-- Markdown is disabled here as a workaround for a nvim 0.12 bug:
--   nvim/neovim#39032 — "not planned" to fix in nvim core
--   nvim-treesitter/nvim-treesitter#8618 — closed
--
-- Root cause: nvim 0.12's bundled markdown highlight queries use `(#set! conceal_lines "")`
-- on fenced-code-block delimiter nodes. When treesitter-context calls
-- `root_tree:parse(range, callback)` on a markdown buffer, the async injection
-- parse hits a nil node and crashes with:
--   "attempt to call method 'range' (a nil value)" at languagetree.lua:215
--
-- Markdown doesn't benefit from scope-context lines (no deeply nested scopes),
-- so skipping it is no real loss.
--
-- (nvim-treesitter was archived around April 2026, but has since been unarchived
-- and is maintained again on its `main` branch, which this config now uses.)
require('treesitter-context').setup({
  -- Show only the first line of each context entry. Otherwise a function whose
  -- parameters are spread over several lines fills the context window with its
  -- whole signature. The plugin can't collapse the middle (e.g. into
  -- `def f( ... ) : T`) because each context line is a copy of one buffer line,
  -- so cutting to the first line is the closest it gets. Applies to every
  -- language and every multi-line header (e.g. a long `if` condition, too).
  multiline_threshold = 1,
  on_attach = function(buf)
    return vim.bo[buf].filetype ~= 'markdown'
  end,
})
