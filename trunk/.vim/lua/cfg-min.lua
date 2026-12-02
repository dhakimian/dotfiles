-- -- Disable Global Default LSP keybindings in favor of my own
-- vim.keymap.del('n', 'grn')
-- vim.keymap.del('n', 'gra')
-- vim.keymap.del('n', 'grr')
-- vim.keymap.del('n', 'gri')
-- vim.keymap.del('n', 'grt')

vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(args)
	local buf_keymap_opts = { noremap=true, silent=true, buffer=args.buf }
	-- vim.keymap.set('n', 'gr', vim.lsp.buf.references, buf_keymap_opts)
	end
})

vim.lsp.enable('intelephense')
vim.lsp.enable('bashls')
vim.lsp.enable('vimls')
vim.lsp.enable('lua_ls')
vim.lsp.enable('tsserver')
