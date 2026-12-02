-- Workspace IDs: Omarchy gives each monitor its own block of ten workspaces.
-- Laptop = real 1-10, LG ultrawide = real 11-20 (bar shows both as 1-10).
-- Super+1/6 -> laptop, Super+2..5 -> LG (see workspaces.lua).
local function laptop(slot) return tostring(slot) end
local function lg(slot) return tostring(10 + slot) end

-- Ghostty class names must contain a dot (GTK app ID rules), otherwise
-- Ghostty ignores --class and every terminal opens as com.mitchellh.ghostty.

-- Workspace 1 (laptop): terminal + WiFiman
hl.window_rule({
	match = { class = "^local\\.ws1term$" },
	workspace = laptop(1),
})

hl.window_rule({
	match = { class = "^wifiman-desktop$" },
	workspace = laptop(1),
})

-- Workspace 2 (LG): Codegrinder terminal
hl.window_rule({
	match = { class = "^local\\.ws2term$" },
	workspace = lg(2),
})

-- Workspace 3 (LG): Telegram, ~WebBBQ~, Slack
hl.window_rule({
	match = { class = "^org\\.telegram\\.desktop$" },
	workspace = lg(3) .. " silent",
})

-- hl.window_rule({
--     match = { class = "^local\\.ws3term$" },
--     workspace = lg(3),
-- })

hl.window_rule({
	match = { class = "^(Slack|slack)$" },
	workspace = lg(3),
})

-- Workspace 4 (LG): Obsidian and work browser
hl.window_rule({
	match = { class = "^md\\.obsidian\\.Obsidian$" },
	workspace = lg(4),
})

hl.window_rule({
	match = { class = "^brave-work$" },
	workspace = lg(4),
})

-- Workspace 5 (LG): personal work
hl.window_rule({
	match = { class = "^local\\.ws5term$" },
	workspace = lg(5),
})

hl.window_rule({
	match = { class = "^ws2chromium$" },
	workspace = lg(5),
})

hl.window_rule({
	match = { class = "^brave-personal$" },
	workspace = lg(5),
})

-- Startup applications
hl.on("hyprland.start", function()
	hl.exec_cmd('uwsm-app -- brave --class=brave-work --profile-directory="Default"')
	hl.exec_cmd("uwsm-app -- ghostty --class=local.ws1term")
	hl.exec_cmd("uwsm-app -- ghostty --class=local.ws2term")
	-- hl.exec_cmd("uwsm-app -- alacritty --class local.ws3term") -- WebBBQ
	hl.exec_cmd("uwsm-app -- ghostty --class=local.ws5term")
	hl.exec_cmd("uwsm-app -- wifiman-desktop")

	-- Optional Chromium windows
	-- hl.exec_cmd("uwsm-app -- chromium --class=ws2chromium")
	-- hl.exec_cmd("uwsm-app -- chromium --class=ws5chromium")

	hl.exec_cmd('uwsm-app -- brave --class=brave-personal --profile-directory="Profile 1"')
	hl.exec_cmd("uwsm-app -- /usr/bin/Telegram")
	hl.exec_cmd("uwsm-app -- slack")
	hl.exec_cmd("uwsm-app -- obsidian")
end)
