local home = os.getenv("HOME")
local data = os.getenv("XDG_DATA_HOME") or (home .. "/.local/share")
local state = os.getenv("XDG_STATE_HOME") or (home .. "/.local/state")
local dotfiles = home .. "/.dotfiles"

-- General
rex.bind("cmd+k", "com.superlogical.terminal.clear")
rex.bind("cmd+s", "session.switch")

-- tmux-style prefix (matches tmux/.tmux.conf)
rex.bind("ctrl+f>ctrl+f", "pane.send_key", { key = "ctrl+f" })
rex.bind("ctrl+f>r", "client.config.reload")
rex.bind("ctrl+f>shift+/", "client.palette.toggle")

-- Panes
for key, direction in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
	rex.bind("ctrl+f>" .. key, "pane.focus", { direction = direction })
	rex.bind("ctrl+f>shift+" .. key, "pane.resize", { direction = direction })
end
rex.bind("ctrl+f>shift+5", "pane.split.right")
rex.bind("ctrl+f>shift+'", "pane.split.down")
rex.bind("ctrl+f>z", "pane.zoom")
rex.bind("ctrl+f>x", "pane.close")
rex.bind("ctrl+f>[", "pane.copy_mode.enter")

-- Tabs (tmux windows)
rex.bind("ctrl+f>c", "client.tab.new")
rex.bind("ctrl+f>n", "client.tab.next")
rex.bind("ctrl+f>p", "client.tab.previous")
rex.bind("ctrl+f>,", "client.tab.rename")
for i = 1, 9 do
	rex.bind("ctrl+f>" .. i, "client.tab.goto", { index = i })
end

-- Sessions
rex.bind("ctrl+f>s", "session.switch")
rex.bind("ctrl+f>shift+4", "session.rename")

-- Floating shell in the current directory (tmux display-popup)
rex.action({
	name = "popup_shell",
	title = "Popup Shell",
	description = "Open a floating zsh in the focused pane's directory.",
	category = "Panes",
	run = function(ctx)
		local options = { command = { "zsh" } }
		local res = rex.block.call("com.superlogical.terminal", "pwd", {
			session_id = ctx.session_id,
			block_id = ctx.block_id,
		})
		if res and res.pwd then
			options.cwd = res.pwd:gsub("^file://[^/]*", "")
		end
		local _, err = rex.session.new_layer({
			bounds = { 0.1, 0.1, 0.8, 0.8 },
			layout = rex.layout.block({ flavor = "com.superlogical.terminal.shell", options = options }),
			focus = true,
		})
		if err then
			error(err, 0)
		end
	end,
})
rex.bind("ctrl+f>t", "popup_shell")

-- Appearance (Catppuccin Macchiato, matches ghostty/.config/ghostty/config)
rex.action({
	name = "apply_appearance",
	title = "Apply Dotfiles Appearance",
	description = "Import Catppuccin Macchiato and apply font, border and selection settings.",
	category = "Appearance",
	run = function()
		rex.client.queue(
			"client.theme.import",
			{ path = dotfiles .. "/ghostty/.config/ghostty/themes/catppuccin-macchiato.conf" }
		)
		rex.client.queue("client.theme.change", { name = "catppuccin-macchiato" })
		rex.client.queue("client.setting.terminal.typography.size", { value = 9 })
		rex.client.queue("client.setting.interface.active_panes.active_border", { value = true })
		rex.client.queue("client.setting.interface.active_panes.active_border_color", { value = "magenta" })
		rex.client.queue("client.setting.interface.inactive_panes.content_opacity", { value = 0.85 })
		rex.client.queue("client.setting.terminal.selection.copy_on_select", { value = true })
	end,
})
rex.bind("ctrl+f>shift+a", "apply_appearance")

-- Program Resume: trust nvim-osc7577 session files (opencode has a built-in rule)
rex.set("resume.trust", {
	nvim = {
		command = { "nvim", "-S", rex.match.under(state .. "/nvim/osc7577") },
		flags = { ["-S"] = { "drop", values = 1 } },
	},
})

-- ctrl+h/j/k/l across nvim splits and Rex panes (baggiponte/rex-navigator.nvim)
local ok, err = pcall(function()
	dofile(data .. "/nvim/lazy/rex-navigator.nvim/rex/navigator.lua").setup()
end)
if not ok then
	rex.log("warn", "rex-navigator not loaded: " .. tostring(err))
end
