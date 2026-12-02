local null_ls = require("null-ls")

null_ls.setup({
	sources = {
		--null_ls.builtins.diagnostics.php, --pretty sure this is just redundant with intelephense
		--null_ls.builtins.diagnostics.phpcs.with({ --the default standards here don't quite work for me.. need to work on a custom one
		--	extra_args = { "--standard=PSR12", "--tab-width=4", "--exclude=Generic.WhiteSpace.DisallowTabIndent" }
		--})
	}
})
