
-- [[ Configure Treesitter ]]
-- See `:help nvim-treesitter`
-- Defer Treesitter setup after first render to improve startup time of 'nvim {filename}'
require('nvim-treesitter').setup({
  install_dir = vim.fn.stdpath('data') .. '/site',
})

vim.api.nvim_create_autocmd('FileType', {
  desc = 'Start treesitter highlighting (re-applied after :e reloads)',
  callback = function(ev)
    local lang = vim.treesitter.language.get_lang(ev.match)
    if lang and pcall(vim.treesitter.start, ev.buf, lang) then
      if lang ~= 'roc' then
        vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
    else
      -- no parser/queries for this filetype: fall back to regex syntax
      vim.bo[ev.buf].syntax = ev.match
    end
  end,
})
