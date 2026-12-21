return
{
  'saghen/blink.cmp',

  -- use a release tag to download pre-built binaries
  version = '1.*',
  -- AND/OR build from source
  -- build = 'cargo build --release',
  -- If you use nix, you can build from source with:
  -- build = 'nix run .#build-plugin',

  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    -- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
    -- 'super-tab' for mappings similar to vscode (tab to accept)
    -- 'enter' for enter to accept
    -- 'none' for no mappings
    --
    -- All presets have the following mappings:
    -- C-space: Open menu or open docs if already open
    -- C-n/C-p or Up/Down: Select next/previous item
    -- C-e: Hide menu
    -- C-k: Toggle signature help (if signature.enabled = true)
    --
    -- See :h blink-cmp-config-keymap for defining your own keymap
    keymap = {
      preset = 'default',
      -- Tab/S-Tab cycle the completion menu; with a snippet active they jump
      -- placeholders; otherwise they insert a literal tab (blank-line indent).
      ['<Tab>'] = { 'select_next', 'snippet_forward', 'fallback' },
      ['<S-Tab>'] = { 'select_prev', 'snippet_backward', 'fallback' },
      -- Enter accepts only an explicitly selected item; otherwise a plain newline.
      ['<CR>'] = { 'accept', 'fallback' },
      -- Esc closes the popup when open; otherwise behaves like normal-mode Esc.
      ['<Esc>'] = { 'cancel', 'fallback' },
      -- PageUp/PageDown scroll the documentation pane while it's open;
      -- otherwise they keep their normal behavior.
      ['<PageUp>'] = { 'scroll_documentation_up', 'fallback' },
      ['<PageDown>'] = { 'scroll_documentation_down', 'fallback' },
    },

    appearance = {
      -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
      -- Adjusts spacing to ensure icons are aligned
      nerd_font_variant = 'mono'
    },

    completion = {
      -- Documentation auto-shows for the item you've selected (Tab/C-n) —
      -- it hangs off the select event, so it never appears while typing
      -- with nothing selected. Showing is instant (0ms); blink enforces a
      -- 50ms floor on updates when moving between items (lower = lag),
      -- and a failed config assert aborts blink's entire setup.
      documentation = { auto_show = true, auto_show_delay_ms = 0, update_delay_ms = 50 },
      -- Don't auto-highlight/preview-insert the first item: the popup stays
      -- out of the way of typing (and Enter remains a plain newline).
      list = { selection = { preselect = false } },
    },

    -- Signature help: function parameters while typing inside a call.
    -- Auto-shows on trigger characters like "(" (blink's trigger defaults);
    -- C-k toggles it manually.
    signature = { enabled = true },

    -- Default list of enabled providers defined so that you can extend it
    -- elsewhere in your config, without redefining it, due to `opts_extend`
    -- No 'snippets' source: snippet templates aren't used. LSP-provided
    -- snippet items still expand via blink's default vim.snippet engine.
    sources = {
      default = { 'lsp', 'path', 'buffer' },
    },

    -- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
    -- You may use a lua implementation instead by using `implementation = "lua"` or fallback to the lua implementation,
    -- when the Rust fuzzy matcher is not available, by using `implementation = "prefer_rust"`
    --
    -- See the fuzzy documentation for more information
    fuzzy = { implementation = "prefer_rust_with_warning" }
  },
  opts_extend = { "sources.default" }
}
