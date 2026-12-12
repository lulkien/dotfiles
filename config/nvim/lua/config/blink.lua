require("blink.cmp").setup({
	-- Agentic prompt buffer has its own slash-command/file-picker completion.
	enabled = function()
		return not vim.tbl_contains({ "AgenticInput", "AgenticChat" }, vim.bo.filetype)
	end,

	keymap = {
		["<C-space>"] = {
			"show",
			"show_documentation",
			"hide_documentation",
		},
		["<C-e>"] = { "hide", "fallback" },
		["<CR>"] = { "accept", "fallback" },
		["<C-y>"] = { "accept", "fallback" },

		["<Tab>"] = { "snippet_forward", "fallback" },
		["<S-Tab>"] = { "snippet_backward", "fallback" },

		["<Up>"] = { "select_prev", "fallback" },
		["<Down>"] = { "select_next", "fallback" },
		["<C-p>"] = { "select_prev", "fallback_to_mappings" },
		["<C-n>"] = { "select_next", "fallback_to_mappings" },

		["<C-b>"] = { "scroll_documentation_up", "fallback" },
		["<C-f>"] = { "scroll_documentation_down", "fallback" },

		["<C-k>"] = { "show_signature", "hide_signature", "fallback" },
	},

	appearance = {
		use_nvim_cmp_as_default = true,
		nerd_font_variant = "mono",
	},

	completion = {
		menu = {
			border = "rounded",
			draw = {
				columns = {
					{ "label", "label_description", gap = 1 },
					{ "kind_icon", "kind", "source_name", gap = 1 },
				},
				treesitter = { "lsp" },
			},
		},
		ghost_text = {
			enabled = false,
		},
		documentation = {
			auto_show = true,
			auto_show_delay_ms = 300,
		},
	},

	signature = { enabled = true },

	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
	},

	fuzzy = { implementation = "prefer_rust_with_warning" },
})

