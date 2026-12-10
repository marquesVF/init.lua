-- nvim-treesitter `main` branch API (requires Neovim >= 0.12).
-- The old `require 'nvim-treesitter.configs'.setup { highlight = {...} }`
-- API belongs to the frozen `master` branch and is incompatible with 0.12.
local languages = {
    "c",
    "bash",
    "html",
    "javascript",
    "json",
    "lua",
    "markdown",
    "markdown_inline",
    "python",
    "query",
    "rust",
    "tsx",
    "typescript",
    "vim",
    "vimdoc",
}

-- nvim-treesitter's `main` branch compiles parsers with the external
-- `tree-sitter` CLI. Do not start a failed installation for every parser when
-- it is absent; install it with `brew install tree-sitter-cli` (or npm) and
-- restart Neovim.
if vim.fn.executable("tree-sitter") == 1 then
    -- Install parsers asynchronously (no-op if already installed).
    -- Use :TSInstall <language> for individual languages, :TSUpdate to update.
    require("nvim-treesitter").install(languages)
else
    vim.notify_once(
        "nvim-treesitter requires the `tree-sitter` CLI to install parsers. "
            .. "Install it with: brew install tree-sitter-cli",
        vim.log.levels.WARN
    )
end

-- Enable native tree-sitter highlighting, falling back to regex syntax
-- highlighting when no parser/queries are available for a filetype.
vim.api.nvim_create_autocmd("FileType", {
    callback = function(ev)
        local ok = pcall(vim.treesitter.start, ev.buf)
        if ok then
            -- Native tree-sitter based indenting where available (experimental).
            vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        else
            -- Fallback to Vim's old regex syntax highlighting.
            vim.bo[ev.buf].syntax = "on"
        end
    end,
})

