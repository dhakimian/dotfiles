local capabilities = vim.lsp.protocol.make_client_capabilities()
-- Only show virtual text for WARN and ERROR diagnostics (details can still be viewed with keymaps below)
vim.diagnostic.config({virtual_text = {severity = {min=vim.diagnostic.severity.WARN}}})

-- Disable Global Default LSP keybindings in favor of my own
vim.keymap.del('n', 'grn')
vim.keymap.del('n', 'gra')
vim.keymap.del('n', 'grr')
vim.keymap.del('n', 'gri')
vim.keymap.del('n', 'grt')
-- Mappings.
-- See `:help vim.diagnostic.*` for documentation on any of the below functions
local keymap_opts = { noremap=true, silent=true }
--vim.keymap.set('n', '<space>d', '<cmd>lua vim.diagnostic.open_float()<CR>', keymap_opts)
--vim.keymap.set('n', '[d', '<cmd>lua vim.diagnostic.goto_prev()<CR>', keymap_opts)
--vim.keymap.set('n', ']d', '<cmd>lua vim.diagnostic.goto_next()<CR>', keymap_opts)
--vim.keymap.set('n', '<space>dl', '<cmd>lua vim.diagnostic.setloclist()<CR>', keymap_opts)
vim.keymap.set('n', '<leader>d', vim.diagnostic.open_float, keymap_opts)
vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, keymap_opts)
vim.keymap.set('n', ']d', vim.diagnostic.goto_next, keymap_opts)
vim.keymap.set('n', '[e', '<cmd>lua vim.diagnostic.goto_prev({severity=vim.diagnostic.severity.ERROR})<CR>', keymap_opts)
vim.keymap.set('n', ']e', '<cmd>lua vim.diagnostic.goto_next({severity=vim.diagnostic.severity.ERROR})<CR>', keymap_opts)
vim.keymap.set('n', '<leader>dl', vim.diagnostic.setloclist, keymap_opts)
vim.keymap.set('n', '<leader>a', vim.lsp.buf.code_action, keymap_opts)

-- Use an on_attach function to only map the following keys
-- after the language server attaches to the current buffer
vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(args)
		--- -- Unset 'formatexpr'
		--- vim.bo[args.buf].formatexpr = nil
		--- -- Unset 'omnifunc'
		--- vim.bo[args.buf].omnifunc = nil
		--- -- Unmap K
		--- vim.keymap.del('n', 'K', { buffer = args.buf })

		-- Auto-display signature help through the use of a plugin
		local lsp_sig_cfg = {
			--doc_lines = 10,
			doc_lines = 0, -- signature help in normal mode (<C-k> as defined below) will still show doc lines
			--floating_window_off_x = 0,
			--floating_window_off_y = 0,
			hint_enable = false,
			handler_opts = {
				border = "none"   -- double, rounded, single, shadow, none
			},
			--auto_close_after = 2,  -- affects the manual floating window, not the automatic one...
			toggle_key = '<C-l>' -- <C-k> in insert mode is already used for digraphs
		}
		require 'lsp_signature'.on_attach(lsp_sig_cfg, args.buf)

		-- Mappings.
		-- See `:help vim.lsp.*` for documentation on any of the below functions
		local buf_keymap_opts = { noremap=true, silent=true, buffer=args.buf }
		vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, buf_keymap_opts)
		vim.keymap.set('n', 'gd', vim.lsp.buf.definition, buf_keymap_opts)
		vim.keymap.set('n', 'K', vim.lsp.buf.hover, buf_keymap_opts)
		vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, buf_keymap_opts)
		vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, buf_keymap_opts)
		vim.keymap.set('n', '<space>wa', vim.lsp.buf.add_workspace_folder, buf_keymap_opts)
		vim.keymap.set('n', '<space>wr', vim.lsp.buf.remove_workspace_folder, buf_keymap_opts)
		vim.keymap.set('n', '<space>wl', function()
			print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
		end, buf_keymap_opts)
		vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, buf_keymap_opts)
		vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, buf_keymap_opts)
		vim.keymap.set('n', '<space>ca', vim.lsp.buf.code_action, buf_keymap_opts)
		vim.keymap.set('n', 'gr', vim.lsp.buf.references, buf_keymap_opts)
		vim.keymap.set('n', '<space>=', function()
			vim.lsp.buf.format { async = true }
		end, buf_keymap_opts)

	end
})

-------------------------
-- Don't forget to update `filetypes_allowlist` in ~/.vim/lua/vim-illuminate-cfg.lua if adding a server.
-------------------------

vim.lsp.config('luals', {
	cmd = { 'lua-language-server' }, -- Command and arguments to start the server.
	filetypes = { 'lua' }, -- Filetypes to automatically attach to.
	root_markers = { { '.luarc.json', '.luarc.jsonc' }, '.git' },
	settings = {
		Lua = {
			--diagnostics = {
			--	globals = { 'vim' },
			--},
			runtime = {
				version = 'LuaJIT',
			},
			workspace = {
				checkThirdParty = false,
				library = {
					vim.env.VIMRUNTIME
				}
			}
		}
	}
})
vim.lsp.enable('luals')

vim.lsp.config('intelephense', {
	settings = {
		intelephense = {
			environment = {
				phpVersion = '8.5.6',
				includePaths = { os.getenv('HOME') .. '/work/dev-includes/vendor/' }
			}
		}
	}
})
vim.lsp.enable('intelephense')

vim.lsp.enable('bashls')
vim.lsp.enable('vimls')
vim.lsp.config('eslint', {
	-- Modified version of the root_dir function as an attempt to work with envysion structure
	root_dir = function(bufnr, on_dir)
		local root_markers = { '.eslintrc', '.eslintrc.js', '.eslintrc.json', '.eslintrc.cjs'  }
		-- Give the root markers equal priority by wrapping them in a table
		root_markers = vim.fn.has('nvim-0.11.3') == 1 and { root_markers, { '.git' } }
		or vim.list_extend(root_markers, { '.git' })
		local project_root = vim.fs.root(bufnr, root_markers)-- or vim.fn.getcwd()
		on_dir(project_root)
	end,
	--root_markers = { '.eslintrc', '.eslintrc.js', '.eslintrc.json', '.eslintrc.cjs', 'package.json', '.git' },
	settings = {
		workingDirectory = {
			mode = 'location'
		}
	}
})
vim.lsp.enable('eslint')
vim.lsp.enable('ts_ls')
vim.lsp.enable('metals')

--require('sonarqube').setup({})
----vim.lsp.config('sonarqube', {
----	lsp = {
----		cmd = {
----			"/usr/bin/java",
----			"-jar",
----			"/Users/MWQ786/.local/share/nvim/sonarqube/extension/server/sonarlint-ls.jar",
----			"-stdio",
----			"-analyzers",
----			"/Users/MWQ786/.local/share/nvim/sonarqube/extension/analyzers/sonargo.jar",
----			"/Users/MWQ786/.local/share/nvim/sonarqube/extension/analyzers/sonarhtml.jar",
----			"/Users/MWQ786/.local/share/nvim/sonarqube/extension/analyzers/sonariac.jar",
----			"/Users/MWQ786/.local/share/nvim/sonarqube/extension/analyzers/sonarjava.jar",
----			"/Users/MWQ786/.local/share/nvim/sonarqube/extension/analyzers/sonarjavasymbolicexecution.jar",
----			"/Users/MWQ786/.local/share/nvim/sonarqube/extension/analyzers/sonarjs.jar",
----			"/Users/MWQ786/.local/share/nvim/sonarqube/extension/analyzers/sonarphp.jar",
----			"/Users/MWQ786/.local/share/nvim/sonarqube/extension/analyzers/sonarpython.jar",
----			"/Users/MWQ786/.local/share/nvim/sonarqube/extension/analyzers/sonartext.jar",
----			"/Users/MWQ786/.local/share/nvim/sonarqube/extension/analyzers/sonarxml.jar",
----		},
----		-- capabilities = require("cmp_nvim_lsp").default_capabilities(),
----		log_level = "OFF",
----		--handlers = {
----		--	-- Custom handler to show rule description
----		--	-- The `res` argument contains various keys containing html that can be rendered in your favourite neovim html plugin 
----		--	-- Alternatively, open the rule in the browser using your favourite sonarqube rule website (example below)
----		--	["sonarlint/showRuleDescription"] = function(err, res, ctx, cfg)
----		--		local uri = "https://rules.sonarsource.com/%s/RSPEC-%s"
----		--		local lang = res.languageKey
----		--		local spec = string.match(res.key, "S(%d+)")
----		--		vim.ui.open(string.format(uri, lang, spec))
----		--	end,
----		--},
----	},
----	rules = { enabled = true },
----	--csharp = {
----	--	enabled = true,
----	--	omnisharpDirectory = "/path/to/omnisharp",
----	--	csharpOssPath = "/path/to/analyzers/sonarcsharp.jar",
----	--	csharpEnterprisePath = "/path/to/analyzers/csharpenterprise.jar",
----	--},
----	go = {
----		enabled = true,
----	},
----	html = {
----		enabled = true,
----	},
----	iac = {
----		-- Docker analysis only works on 'Dockerfile'
----		-- All supported files: https://github.com/SonarSource/sonar-iac
----		enabled = true,
----	},
----	java = {
----		enabled = true,
----		await_jdtls = true
----	},
----	javascript = {
----		enabled = true, -- Requires node >= 18.17.0
----		clientNodePath = vim.fn.exepath("node")
----	},
----	php = {
----		enabled = true,
----	},
----	python = {
----		enabled = true,
----	},
----	text = {
----		enabled = false,
----	},
----	xml = {
----		enabled = false,
----	},
----})
----vim.lsp.enable('sonarqube')
