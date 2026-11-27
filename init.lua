vim.loader.enable()

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end

vim.opt.rtp:prepend(lazypath)

local modules = {
	"options",
	"plugins",
}

-- vscode-neovim 模式：LSP / 补全由 VS Code 提供，跳过
if not vim.g.vscode then
	table.insert(modules, "lspconfig")
end

for key, value in pairs(modules) do
	package.loaded[value] = nil
	require(value)
end

if vim.g.vscode then
	-- vscode 模式：加载转发到 VS Code 命令的专属键位，
	-- 主题/状态栏等 UI 配置无意义，直接返回
	require("vscode_keymaps")
	return
end

if vim.g.neovide then
	require("neovide")
end

vim.cmd.colorscheme("catppuccin")
