-- vscode-neovim 模式专属键位：仅当 VS Code 嵌入 nvim 时由 init.lua 加载。
-- 注意：模块名不能叫 "vscode"——那是 vscode-neovim 扩展注入的 API 模块
-- （require("vscode").action/.call 等），此处命名为 vscode_keymaps 避免冲突。
-- 键位与普通模式下的 snacks/which-key/LSP 映射保持一一对应。
local ok, vscode = pcall(require, "vscode")
if not ok then
	-- 非 vscode-neovim 环境误加载时直接退出（headless 测试兼容）
	return
end

local map = vim.keymap.set
local action = vscode.action

-- —— 文件 / 搜索（对应 snacks picker）——
map("n", "<leader><space>", function()
	action("workbench.action.quickOpen")
end, { desc = "Quick Open" })
map("n", "<leader>ff", function()
	action("workbench.action.quickOpen")
end, { desc = "Find Files" })
map("n", "<leader>fr", function()
	action("workbench.action.openRecent")
end, { desc = "Recent Files" })
map({ "n", "x" }, "<leader>/", function()
	action("workbench.action.findInFiles")
end, { desc = "Search in Files" })
map({ "n", "x" }, "<leader>sw", function()
	action("workbench.action.findInFiles")
end, { desc = "Search Word" })
map("n", "<leader>e", function()
	action("workbench.view.explorer")
end, { desc = "Explorer" })
map("n", "<leader>,", function()
	action("workbench.action.showAllEditorsByMostRecentlyUsed")
end, { desc = "Editors" })

-- —— LSP（由 VS Code 内置语言服务提供）——
map("n", "gd", function()
	action("editor.action.revealDefinition")
end, { desc = "Goto Definition" })
map("n", "gD", function()
	action("editor.action.revealDeclaration")
end, { desc = "Goto Declaration" })
map("n", "gr", function()
	action("editor.action.goToReferences")
end, { desc = "References" })
map("n", "gI", function()
	action("editor.action.goToImplementation")
end, { desc = "Goto Implementation" })
map("n", "gy", function()
	action("editor.action.goToTypeDefinition")
end, { desc = "Goto Type Definition" })
map("n", "K", function()
	action("editor.action.showHover")
end, { desc = "Hover" })
map("n", "<leader>rn", function()
	action("editor.action.rename")
end, { desc = "Rename Symbol" })
map("n", "<leader>ca", function()
	action("editor.action.quickFix")
end, { desc = "Code Action" })

-- —— 符号 / 诊断 ——
map("n", "<leader>ss", function()
	action("workbench.action.gotoSymbol")
end, { desc = "Buffer Symbols" })
map("n", "<leader>sS", function()
	action("workbench.action.showAllSymbols")
end, { desc = "Workspace Symbols" })
map("n", "<leader>sd", function()
	action("workbench.actions.view.problems")
end, { desc = "Problems" })
map("n", "]d", function()
	action("editor.action.marker.next")
end, { desc = "Next Diagnostic" })
map("n", "[d", function()
	action("editor.action.marker.prev")
end, { desc = "Prev Diagnostic" })

-- —— 格式化（n: 整个文档, x: 选区）——
map({ "n", "x" }, "<leader>cf", function()
	action(vim.fn.mode() == "n" and "editor.action.formatDocument" or "editor.action.formatSelection")
end, { desc = "Format" })

-- —— 文件操作（对应 which-key 的 <leader>w <leader>q <leader>Q <leader>bd）——
map("n", "<leader>w", function()
	action("workbench.action.files.save")
end, { desc = "Save" })
map("n", "<leader>q", function()
	action("workbench.action.closeActiveEditor")
end, { desc = "Close Editor" })
map("n", "<leader>Q", function()
	action("workbench.action.closeAllEditors")
end, { desc = "Close All Editors" })
map("n", "<leader>bd", function()
	action("workbench.action.closeActiveEditor")
end, { desc = "Delete Buffer" })
map("n", "<leader>cR", function()
	action("workbench.action.files.rename")
end, { desc = "Rename File" })

-- —— git（替代 gitsigns / lazygit）——
map("n", "<leader>gg", function()
	action("workbench.view.scm")
end, { desc = "Source Control" })
map("n", "<leader>gb", function()
	action("git.checkout")
end, { desc = "Checkout Branch" })
map("n", "<leader>gl", function()
	action("timeline.focus")
end, { desc = "File History" })

-- —— 界面 ——
map("n", "<leader>z", function()
	action("workbench.action.toggleZenMode")
end, { desc = "Zen Mode" })
map("n", "<c-/>", function()
	action("workbench.action.terminal.toggleTerminal")
end, { desc = "Toggle Terminal" })
map("n", "<leader>n", function()
	action("notifications.showList")
end, { desc = "Notifications" })

-- insert 模式 jj 退出（沿用原 vscodevim 习惯）
map("i", "jj", "<Esc>", { desc = "Exit Insert Mode" })
