local specs = {
	-- basic plugins
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		config = function()
			-- avante 侧栏底色与编辑区 Normal 对齐；标题为纯色块样式（rounded=false，无半圆符号）
			local function avante_bg(c)
				return {
					AvanteSidebarNormal = { link = "Normal" },
					AvanteSidebarWinSeparator = { fg = c.surface1, bg = c.base },
					AvanteSidebarWinHorizontalSeparator = { fg = c.surface1, bg = c.base },
					-- 色块标题：深字浅底，与 catppuccin 集成默认配色一致
					AvanteTitle = { fg = c.base, bg = c.lavender, bold = true },
					AvanteSubtitle = { fg = c.base, bg = c.peach, bold = true },
					AvanteThirdTitle = { fg = c.base, bg = c.blue, bold = true },
				}
			end
			require("catppuccin").setup({
				custom_highlights = avante_bg,
			})
			-- avante 自带的 REVERSED_* 会在 ColorScheme 后重设并把 bg 写死成 NormalFloat，
			-- 这里在其之后再覆盖一次，保证标题栏两侧弧形与侧栏底色一致
			vim.api.nvim_create_autocmd("ColorScheme", {
				callback = function()
					vim.schedule(function()
						local ok, palette = pcall(require, "catppuccin.palettes.get_palette")
						if not ok then return end
						for name, hl in pairs(avante_bg(palette)) do
							vim.api.nvim_set_hl(0, name, hl)
						end
					end)
				end,
			})
		end,
	},
	{
		"folke/noice.nvim",
		-- Neovide 等 GUI 用 ext_cmdline 接管命令行/消息 UI，与 noice 互斥
		enabled = not vim.g.neovide,
		event = "VeryLazy",
		opts = {
			lsp = {
				progress = { enabled = false },
				override = {
					["vim.lsp.util.convert_input_to_markdown_lines"] = true,
					["vim.lsp.util.stylize_markdown"] = true,
				},
			},
			presets = {
				bottom_search = true, -- use a classic bottom cmdline for search
				command_palette = true, -- position the cmdline and popupmenu together
				long_message_to_split = true, -- long messages will be sent to a split
				inc_rename = false, -- enables an input dialog for inc-rename.nvim
				lsp_doc_border = false, -- add a border to hover docs and signature help
			},
		},
		dependencies = {
			-- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
			"MunifTanjim/nui.nvim",
		},
	},
	{
		"gbprod/yanky.nvim",
		dependencies = { "kkharji/sqlite.lua" },
		opts = {
			ring = {
				storage = "sqlite",
			},
		},
		keys = {
			{
				"y",
				"<Plug>(YankyYank)",
				mode = { "n", "x" },
				desc = "yank",
			},
			{
				"p",
				"<Plug>(YankyPutAfter)",
				mode = { "n" },
				desc = "paste after cursor",
			},
			{
				"P",
				"<Plug>(YankyPutBefore)",
				mode = { "n" },
				desc = "paste before cursor",
			},
			{
				"gp",
				"<Plug>(YankyGPutAfter)",
				mode = { "n" },
				desc = "put after, cursor at end",
			},
			{
				"gP",
				"<Plug>(YankyGPutBefore)",
				mode = { "n" },
				desc = "put before, cursor at end",
			},
			{
				"<c-n>",
				"<Plug>(YankyCycleForward)",
				mode = { "n" },
				desc = "cycle yank history forward",
			},
			{
				"<c-p>",
				"<Plug>(YankyCycleBackward)",
				mode = { "n" },
				desc = "cycle yank history backward",
			},
			{
				"<leader>p",
				function()
					Snacks.picker.yanky()
				end,
				mode = { "n", "x" },
				desc = "Yank History",
			},
		},
	},
	{
		"nvim-lualine/lualine.nvim",
		dependencies = "nvim-tree/nvim-web-devicons",
		opts = {
			options = { theme = "auto" },
		},
	},
	-- bufferline for buffer tab line
	{
		"akinsho/bufferline.nvim",
		version = "*",
		dependencies = "nvim-tree/nvim-web-devicons",
		opts = { options = { separator_style = "slant" } }, -- enable bufferline
	},
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			spec = {
				{ "<leader>f", group = "find" },
				{ "<leader>s", group = "search" },
				{ "<leader>g", group = "git" },
				{ "<leader>u", group = "ui/toggle" },
				{ "<leader>a", group = "ai/avante" },
				{ "<leader>b", group = "buffer" },
				{ "<leader>c", group = "code" },
				{ "<leader>R", group = "replace" },
				{ "<leader>t", group = "translate" },
			},
		},
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Buffer Local Keymaps (which-key)",
			},
			{
				"<leader>q",
				"<cmd>q<CR>",
				mode = { "n" },
				desc = "exit",
			},
			{
				"<leader>w",
				"<cmd>w<CR>",
				mode = { "n" },
				desc = "save current changed",
			},
			{
				"<leader>W",
				"<cmd>w<CR><cmd>q<CR>",
				mode = { "n" },
				desc = "Save and quit",
			},
			{
				"<leader>Q",
				"<cmd>qa!<CR>",
				mode = { "n" },
				desc = "force exit without save",
			},
		},
	},
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		---@type snacks.Config
		opts = {
			-- your configuration comes here
			-- or leave it empty to use the default settings
			-- refer to the configuration section below
			animate = { enabled = true, duration = 20, easing = "linear" },
			bigfile = {
			enabled = true,
			notify = true, -- show notification when big file detected
			size = 1.5 * 1024 * 1024, -- 1.5MB file size threshold
			line_length = 1000, -- average line length threshold (minified files)
		},
			image = { enabled = true },
			dashboard = { enabled = true },
			explorer = { enabled = true },
			indent = { enabled = true, only_current = true, only_scope = true },
			input = { enabled = true, },
			notifier = { enabled = true },
			picker = {
				enabled = true,
				sources = {
					projects = {
						-- top-level dirs containing multiple projects
						dev = { "~/WorkSpace" },
						-- patterns to detect project root directories
						patterns = { ".git", "_darcs", ".hg", ".bzr", ".svn", "package.json", "Makefile" },
						-- also include project dirs of recently opened files
						recent = true,
						-- max depth to search in dev directories
						max_depth = 3,
						win = {
							input = {
								keys = {
									-- 内置默认占用 <c-e>/<c-f>/<c-g>/<c-r>/<c-t>/<c-w>，
									-- 与 vim 滚动/翻页/窗口/寄存器习惯冲突，全部禁用
									["<c-e>"] = false,
									["<c-f>"] = false,
									["<c-g>"] = false,
									["<c-r>"] = false,
									["<c-t>"] = false,
									["<c-w>"] = false,
									-- 换到 alt 系：切 cwd 并打开对应 picker
									["<a-e>"] = { { "tcd", "picker_explorer" }, mode = { "n", "i" } },
									["<a-f>"] = { { "tcd", "picker_files" }, mode = { "n", "i" } },
									["<a-g>"] = { { "tcd", "picker_grep" }, mode = { "n", "i" } },
									["<a-r>"] = { { "tcd", "picker_recent" }, mode = { "n", "i" }, nowait = true },
									["<a-w>"] = { { "tcd" }, mode = { "n", "i" } }, -- 仅切 cwd
								},
							},
						},
					},
				},
			},
			quickfile = { enabled = true },
			scope = { enabled = true },
			statuscolumn = { enabled = true },
			scroll = { enabled = true },
			words = { enabled = true },
			terminal = {
				enabled = true,
			},
		},
		keys = {
			-- Top Pickers & Explorer
			{
				"<leader><space>",
				function()
					Snacks.picker.smart()
				end,
				desc = "Smart Find Files",
			},
			{
				"<leader>,",
				function()
					Snacks.picker.buffers()
				end,
				desc = "Buffers",
			},
			{
				"<leader>/",
				function()
					Snacks.picker.grep()
				end,
				desc = "Grep",
			},
			{
				"<leader>:",
				function()
					Snacks.picker.command_history()
				end,
				desc = "Command History",
			},
			{
				"<leader>sn",
				function()
					Snacks.picker.notifications()
				end,
				desc = "Notification History",
			},
			{
				"<leader>e",
				function()
					Snacks.explorer()
				end,
				desc = "File Explorer",
			},
			{
				"<leader>fc",
				function()
					Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
				end,
				desc = "Find Config File",
			},
			{
				"<leader>ff",
				function()
					Snacks.picker.files()
				end,
				desc = "Find Files",
			},
			{
				"<leader>fg",
				function()
					Snacks.picker.git_files()
				end,
				desc = "Find Git Files",
			},
			{
				"<leader>fp",
				function()
					Snacks.picker.projects()
				end,
				desc = "Projects",
			},
			{
				"<leader>fr",
				function()
					Snacks.picker.recent()
				end,
				desc = "Recent",
			},
			-- git
			{
				"<leader>gb",
				function()
					Snacks.picker.git_branches()
				end,
				desc = "Git Branches",
			},
			{
				"<leader>gl",
				function()
					Snacks.picker.git_log()
				end,
				desc = "Git Log",
			},
			{
				"<leader>gL",
				function()
					Snacks.picker.git_log_line()
				end,
				desc = "Git Log Line",
			},
			{
				"<leader>gs",
				function()
					Snacks.picker.git_status()
				end,
				desc = "Git Status",
			},
			{
				"<leader>gS",
				function()
					Snacks.picker.git_stash()
				end,
				desc = "Git Stash",
			},
			{
				"<leader>gd",
				function()
					Snacks.picker.git_diff()
				end,
				desc = "Git Diff (Hunks)",
			},
			{
				"<leader>gf",
				function()
					Snacks.picker.git_log_file()
				end,
				desc = "Git Log File",
			},
			-- Grep
			{
				"<leader>sb",
				function()
					Snacks.picker.lines()
				end,
				desc = "Buffer Lines",
			},
			{
				"<leader>sg",
				function()
					Snacks.picker.grep_word()
				end,
				desc = "Grep word/selection (read-only)",
				mode = { "n", "x" },
			},
			-- search
			{
				'<leader>s"',
				function()
					Snacks.picker.registers()
				end,
				desc = "Registers",
			},
			{
				"<leader>s/",
				function()
					Snacks.picker.search_history()
				end,
				desc = "Search History",
			},
			{
				"<leader>sd",
				function()
					Snacks.picker.diagnostics()
				end,
				desc = "Diagnostics",
			},
			{
				"<leader>sD",
				function()
					Snacks.picker.diagnostics_buffer()
				end,
				desc = "Buffer Diagnostics",
			},
			{
				"<leader>sh",
				function()
					Snacks.picker.help()
				end,
				desc = "Help Pages",
			},
			{
				"<leader>sj",
				function()
					Snacks.picker.jumps()
				end,
				desc = "Jumps",
			},
			{
				"<leader>sk",
				function()
					Snacks.picker.keymaps()
				end,
				desc = "Keymaps",
			},
			{
				"<leader>sl",
				function()
					Snacks.picker.loclist()
				end,
				desc = "Location List",
			},
			{
				"<leader>sm",
				function()
					Snacks.picker.marks()
				end,
				desc = "Marks",
			},
			{
				"<leader>sM",
				function()
					Snacks.picker.man()
				end,
				desc = "Man Pages",
			},
			{
				"<leader>sP",
				function()
					Snacks.picker.lazy()
				end,
				desc = "Search Plugin Specs",
			},
			{
				"<leader>sq",
				function()
					Snacks.picker.qflist()
				end,
				desc = "Quickfix List",
			},
			{
				"<leader>sR",
				function()
					Snacks.picker.resume()
				end,
				desc = "Resume",
			},
			{
				"<leader>su",
				function()
					Snacks.picker.undo()
				end,
				desc = "Undo History",
			},
			{
				"<leader>uC",
				function()
					Snacks.picker.colorschemes()
				end,
				desc = "Colorschemes",
			},
			-- LSP
			{
				"gd",
				function()
					Snacks.picker.lsp_definitions()
				end,
				desc = "Goto Definition",
			},
			{
				"gD",
				function()
					Snacks.picker.lsp_declarations()
				end,
				desc = "Goto Declaration",
			},
			{
				"grr",
				function()
					Snacks.picker.lsp_references()
				end,
				desc = "References (picker)",
			},
			{
				"gri",
				function()
					Snacks.picker.lsp_implementations()
				end,
				desc = "Implementation (picker)",
			},
			{
				"grt",
				function()
					Snacks.picker.lsp_type_definitions()
				end,
				desc = "Type Definition (picker)",
			},
			{
				"gai",
				function()
					Snacks.picker.lsp_incoming_calls()
				end,
				desc = "C[a]lls Incoming",
			},
			{
				"gao",
				function()
					Snacks.picker.lsp_outgoing_calls()
				end,
				desc = "C[a]lls Outgoing",
			},
			{
				"gO",
				function()
					Snacks.picker.lsp_symbols()
				end,
				desc = "Document Symbols (picker)",
			},
			{
				"<leader>sS",
				function()
					Snacks.picker.lsp_workspace_symbols()
				end,
				desc = "LSP Workspace Symbols",
			},
			-- Other
			{
				"<leader>z",
				function()
					Snacks.zen()
				end,
				desc = "Toggle Zen Mode",
			},
			{
				"<leader>Z",
				function()
					Snacks.zen.zoom()
				end,
				desc = "Toggle Zoom",
			},
			{
				"<leader>.",
				function()
					Snacks.scratch()
				end,
				desc = "Toggle Scratch Buffer",
			},
			{
				"<leader>bs",
				function()
					Snacks.scratch.select()
				end,
				desc = "Select Scratch Buffer",
			},
			{
				"<leader>bd",
				function()
					Snacks.bufdelete()
				end,
				desc = "Delete Buffer",
			},
			{
				"<leader>fR",
				function()
					Snacks.rename.rename_file()
				end,
				desc = "Rename File",
			},
			{
				"<leader>gg",
				function()
					Snacks.lazygit()
				end,
				desc = "Lazygit",
			},
			{
				"<leader>un",
				function()
					Snacks.notifier.hide()
				end,
				desc = "Dismiss All Notifications",
			},
			{
				"<c-/>",
				function()
					Snacks.terminal()
				end,
				desc = "Toggle Terminal",
			},
		},
		init = function()
			vim.api.nvim_create_autocmd("User", {
				pattern = "VeryLazy",
				callback = function()
					-- Setup some globals for debugging (lazy-loaded)
					_G.dd = function(...)
						Snacks.debug.inspect(...)
					end
					_G.bt = function()
						Snacks.debug.backtrace()
					end

					-- Override print to use snacks for `:=` command
					if vim.fn.has("nvim-0.11") == 1 then
						vim._print = function(_, ...)
							dd(...)
						end
					else
						vim.print = _G.dd
					end

					-- Create some toggle mappings
					Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
					Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
					Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
					Snacks.toggle.diagnostics():map("<leader>ud")
					Snacks.toggle.line_number():map("<leader>ul")
					Snacks.toggle
						.option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 })
						:map("<leader>uc")
					Snacks.toggle.treesitter():map("<leader>uT")
					Snacks.toggle
						.option("background", { off = "light", on = "dark", name = "Dark Background" })
						:map("<leader>ub")
					Snacks.toggle.inlay_hints():map("<leader>uh")
					Snacks.toggle.indent():map("<leader>ug")
					Snacks.toggle.dim():map("<leader>uD")
				end,
			})
		end,
	},
	{
		"kylechui/nvim-surround",
		version = "*", -- Use for stability; omit to use `main` branch for the latest features
		event = "VeryLazy",
		config = function()
			require("nvim-surround").setup()
		end,
	},
	{
		"windwp/nvim-autopairs",
		event = "VeryLazy",
		config = function()
			require("plugin.autopairs")
		end,
	},
	{
		"folke/flash.nvim",
		event = "VeryLazy",
		---@type Flash.Config
		opts = {},
		keys = {
			{
				"s",
				mode = { "n", "x", "o" },
				function()
					require("flash").jump()
				end,
				desc = "Flash",
			},
			{
				"S",
				mode = { "n", "o" }, -- x 模式留给 nvim-surround 的 S（visual 加环绕）
				function()
					require("flash").treesitter()
				end,
				desc = "Flash Treesitter",
			},
			{
				"r",
				mode = "o",
				function()
					require("flash").remote()
				end,
				desc = "Remote Flash",
			},
			{
				"R",
				mode = { "o", "x" },
				function()
					require("flash").treesitter_search()
				end,
				desc = "Treesitter Search",
			},
			{
				"<c-s>",
				mode = { "c" },
				function()
					require("flash").toggle()
				end,
				desc = "Toggle Flash Search",
			},
		},
	},
	{
		"JuanZoran/Trans.nvim",
		build = function()
			require("Trans").install()
		end,
		lazy = true,
		keys = {
			{ "<leader>te", mode = { "n", "x" }, "<Cmd>Translate<CR>", desc = " Translate" },
			{ "<leader>ti", "<Cmd>TranslateInput<CR>", desc = " Translate From Input" },
		},
		dependencies = { "kkharji/sqlite.lua" },
		config = true,
	},
	{
		"nvim-pack/nvim-spectre",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		keys = {
			{ "<leader>Ro", mode = { "n" }, "<Cmd>lua require('spectre').open()<CR>", desc = "Replace (Spectre)" },
			{
				"<leader>Rw",
				mode = { "n", "v" },
				"<Cmd>lua require('spectre').open_visual({select_word=true})<CR>",
				desc = "Replace current word",
			},
			{
				"<leader>Rp",
				mode = { "n" },
				"<Cmd>lua require('spectre').open_file_search({select_word=true})<CR>",
				desc = "Replace in current file",
			},
		},
		config = function()
			require("spectre").setup()
		end,
	},

	---- LSP Plugins
	{
		"nvim-treesitter/nvim-treesitter", -- Syntax Highlight
		branch = "main",
		build = ":TSUpdate",
		lazy = false,
		dependencies = {
			"nvim-treesitter/nvim-treesitter-context",
		},
	},
	{
		"mason-org/mason.nvim",
		build = ":MasonUpdate",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"mason-org/mason-lspconfig.nvim",
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = { "lua_ls", "rust_analyzer", "jsonls", "bashls", "ruff", "pylsp", "marksman" },
				-- LSP 统一由 lua/lspconfig.lua 里的 vim.lsp.enable() 管理，
				-- 关闭 v2 的自动启用，避免与手动配置竞争
				automatic_enable = false,
			})
		end,
	},
	{
		"neovim/nvim-lspconfig",
	},
	{
		"saghen/blink.cmp",
		-- optional: provides snippets for the snippet source
		-- blink-cmp-avante：avante 输入框的 @/斜杠/# 补全（README 推荐，原生 blink 源）
		dependencies = {
			"rafamadriz/friendly-snippets",
			"Kaiser-Yang/blink-cmp-avante",
		},

		-- use a release tag to download pre-built binaries
		version = "1.*",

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
			keymap = { preset = "default" },

			appearance = {
				-- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
				-- Adjusts spacing to ensure icons are aligned
				nerd_font_variant = "mono",
			},

			-- (Default) Only show the documentation popup when manually triggered
			completion = {
				documentation = { auto_show = false },
				ghost_text = {
					enabled = true,
				},
				menu = {
					draw = {
						columns = {
							{ "kind_icon" },
							{ "label", gap = 1 },
							{ "source_name" },
						},
					},
				},
			},

			-- Default list of enabled providers defined so that you can extend it
			-- elsewhere in your config, without redefining it, due to `opts_extend`
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
				-- avante README 推荐：输入框内 @ 提及 / 斜杠命令 / # 快捷指令 / 文件补全
				per_filetype = {
					AvanteInput = { "avante", "buffer" },
				},
				providers = {
					avante = {
						module = "blink-cmp-avante",
						name = "Avante",
						opts = {},
					},
				},
			},

			-- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
			-- You may use a lua implementation instead by using `implementation = "lua"` or fallback to the lua implementation,
			-- when the Rust fuzzy matcher is not available, by using `implementation = "prefer_rust"`
			--
			-- See the fuzzy documentation for more information
			fuzzy = { implementation = "prefer_rust_with_warning" },
		},
		opts_extend = { "sources.default" },

		cmdline = {
			completion = { menu = { auto_show = true } },
		},
	},
	{
		"rachartier/tiny-inline-diagnostic.nvim",
		event = "VeryLazy",
		priority = 1000,
		config = function()
			require("tiny-inline-diagnostic").setup({
				options = {
					multilines = {
						enabled = true,
					},
					show_source = {
						enabled = true,
					},
				},
			})
			vim.diagnostic.config({ virtual_text = false }) -- Disable default virtual text
		end,
	},
	{
		"lewis6991/gitsigns.nvim",
		config = function()
			require("gitsigns").setup({
				current_line_blame = true,
				current_line_blame_opts = {
					virt_text = true,
					virt_text_pos = "eol", -- 'eol' | 'overlay' | 'right_align'
					delay = 500,
					ignore_whitespace = false,
					virt_text_priority = 100,
				},
				on_attach = function(bufnr)
					local gs = require("gitsigns")
					local function map(mode, l, r, desc)
						vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
					end

					-- 导航：diff 模式下让位给原生 ]c/[c
					map("n", "]c", function()
						if vim.wo.diff then
							vim.cmd.normal({ "]c", bang = true })
						else
							gs.nav_hunk("next")
						end
					end, "Next Hunk")
					map("n", "[c", function()
						if vim.wo.diff then
							vim.cmd.normal({ "[c", bang = true })
						else
							gs.nav_hunk("prev")
						end
					end, "Prev Hunk")

					-- Hunk 级（小写）：visual 下支持行级 stage/reset
					map("n", "<leader>ga", gs.stage_hunk, "Stage Hunk")
					map("n", "<leader>gr", gs.reset_hunk, "Reset Hunk")
					map("v", "<leader>ga", function()
						gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
					end, "Stage Selection")
					map("v", "<leader>gr", function()
						gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
					end, "Reset Selection")
					map("n", "<leader>gp", gs.preview_hunk, "Preview Hunk")
					map("n", "<leader>gi", gs.preview_hunk_inline, "Preview Hunk Inline")
					map("n", "<leader>gB", function()
						gs.blame_line({ full = true })
					end, "Blame Line (Full)")

					-- Buffer 级（大写）
					map("n", "<leader>gA", gs.stage_buffer, "Stage Buffer")
					map("n", "<leader>gR", gs.reset_buffer, "Reset Buffer")
					map("n", "<leader>gD", gs.diffthis, "Diff Buffer (vs Index)")

					-- Hunk text object
					map({ "o", "x" }, "ih", gs.select_hunk, "Select Hunk")
				end,
			})
		end,
	},
	{
		"stevearc/conform.nvim",
		event = "VeryLazy",
		config = function()
			require("plugin.conform")
		end,
	},
	{
		"mfussenegger/nvim-lint",
		event = "VeryLazy",
		config = function()
			require("plugin.nvim-lint")
		end,
	},
	{
		"yetone/avante.nvim",
		build = "make",
		event = "VeryLazy",
		version = false,
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons",
			-- 上游新增的必需依赖（:Avante 命令解析）
			{ "ColinKennedy/mega.cmdparse", dependencies = { "ColinKennedy/mega.logging" } },
			{
				-- 图片粘贴支持（可选）
				"HakonHarnes/img-clip.nvim",
				event = "VeryLazy",
				opts = {
					default = {
						embed_image_as_base64 = false,
						prompt_for_file_name = false,
						drag_and_drop = { insert_mode = true },
					},
				},
			},
		},
		-- 离线包默认 provider=claude（claude-agent-acp -> Claude Code CLI，均随包内置）；
		-- 宿主机默认 opencode（内置 acp_providers.opencode，复用现有 opencode 配置）；
		-- :AvanteSwitchProvider 可切换 codex 等其它 acp_providers
		opts = {
			provider = vim.fn.filereadable(vim.fn.stdpath("config") .. "/.coding-portable") == 1 and "claude" or "opencode",
			instructions_file = "avante.md",
			-- README 推荐：selector/input 用 snacks（native 有已知问题），输入框/选择器风格与视频一致
			selector = { provider = "snacks" },
			input = {
				provider = "snacks",
				provider_opts = { title = "Avante Input", icon = " " },
			},
			windows = {
				width = 30,
				-- rounded=false：不用  半圆 powerline 符号（字体渲染会与文字重叠），改用纯色块标题
				sidebar_header = { enabled = true, align = "center", rounded = false },
			},
			acp_providers = {
				claude = {
					command = "claude-agent-acp",
					args = {},
					env = {
						NODE_NO_WARNINGS = "1",
						-- 复用已装的 Claude CLI 与 ~/.claude 配置；离线包由 install.sh
						-- 提供 claude/claude-agent-acp shim（$CODING_HOME/bin，已在 PATH）
						CLAUDE_CODE_EXECUTABLE = vim.fn.exepath("claude") ~= "" and vim.fn.exepath("claude") or nil,
						ANTHROPIC_AUTH_TOKEN = os.getenv("ANTHROPIC_AUTH_TOKEN"),
						ANTHROPIC_BASE_URL = os.getenv("ANTHROPIC_BASE_URL"),
					},
				},
				-- codex-acp（@agentclientprotocol/codex-acp，装在 ~/.local/bin）；
				-- CODEX_PATH 指向本机已装的官方 codex CLI：默认会拉起 npm 包内置的 codex，
				-- 其客户端标识会被 cnagent 网关拒绝（400 we only serve the official codex client）
				-- 复用 ~/.codex/config.toml（cnagent provider）与登录态，:AvanteSwitchProvider 选 codex 切换
				-- 注意：npm 更新 codex-acp 后需重打 CODEX_CLIENT_NAME 补丁（见 ~/.local/bin/codex-acp-repatch）
				codex = {
					command = vim.fn.exepath("codex-acp") ~= "" and vim.fn.exepath("codex-acp") or "codex-acp",
					args = {},
					env = {
						HOME = os.getenv("HOME"),
						PATH = os.getenv("PATH"),
						CODEX_PATH = vim.fn.exepath("codex") ~= "" and vim.fn.exepath("codex") or nil,
						-- cnagent 网关按客户端名过滤；codex-acp dist/index.js 已打 CODEX_CLIENT_NAME
						-- 覆盖补丁（npm 更新后重跑 ~/.local/bin/codex-acp-repatch），伪装成官方 CLI
						CODEX_CLIENT_NAME = "codex_cli_rs",
						OPENAI_API_KEY = os.getenv("OPENAI_API_KEY"),
						ANTHROPIC_AUTH_TOKEN = os.getenv("ANTHROPIC_AUTH_TOKEN"),
						CODEX_HOME = os.getenv("CODEX_HOME"),
					},
				},
			},
		},
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		opts = {
			-- 上游要求加 markdown.Avante（侧栏 buffer 实际是该复合 filetype）
			file_types = { "markdown", "markdown.Avante", "Avante" },
		},
		ft = { "markdown", "Avante" },
		config = function(_, opts)
			require("render-markdown").setup(vim.tbl_deep_extend("force", opts, {
				completions = { lsp = { enabled = true } },
				render_modes = true,
				latex = { enabled = false },
			}))
		end,
	},
}

-- vscode-neovim 模式：禁用 VS Code 已提供能力或依赖 nvim 浮窗 UI 的插件，
-- 仅保留编辑增强类（flash / nvim-surround / yanky / treesitter 解析器；注释用原生 gc/gcc）
if vim.g.vscode then
	local disabled_in_vscode = {
		"catppuccin", -- 主题由 VS Code 渲染
		"noice.nvim", -- cmdline / 消息 UI
		"lualine.nvim", -- 状态栏不可见
		"bufferline.nvim", -- 标签栏不可见
		"which-key.nvim", -- 浮窗不渲染
		"snacks.nvim", -- dashboard/picker/notifier 等 UI
		"nvim-autopairs", -- VS Code 自带括号补全
		"Trans.nvim", -- 依赖浮窗
		"nvim-spectre", -- 用 VS Code 全局替换替代
		"mason.nvim", -- LSP 由 VS Code 管理
		"mason-lspconfig.nvim",
		"nvim-lspconfig",
		"avante.nvim", -- AI 侧栏浮窗不渲染，AI 用 VS Code 扩展/终端
		"blink-cmp-avante", -- 随 avante 一并禁用
		"blink.cmp", -- 补全由 VS Code 提供
		"tiny-inline-diagnostic.nvim", -- 诊断由 VS Code 渲染
		"gitsigns.nvim", -- git 标记由 VS Code 提供
		"conform.nvim", -- 格式化由 VS Code 处理
		"nvim-lint", -- lint 由 VS Code 处理
		"render-markdown.nvim", -- markdown 预览由 VS Code 提供
	}

	for _, spec in ipairs(specs) do
		local name = spec.name or (spec[1] and spec[1]:match("[^/]+$"))
		if vim.tbl_contains(disabled_in_vscode, name) then
			spec.cond = false
		end
	end
end

require("lazy").setup(specs)
