-- Omarchy gives each monitor its own workspaces 1-10 (laptop = real 1-10,
-- LG = real 11-20; see /usr/share/omarchy/default/hypr/monitor-workspaces.lua).
-- Pin specific keys to specific monitors:
--   Super+1, Super+6 -> laptop
--   Super+2..5       -> LG ultrawide (falls back to the focused monitor when it's unplugged)
-- Super+7..0 keep Omarchy's default (focused monitor).

local LAPTOP = "eDP-2"
local LG = "DP-1"

local keymap = {
	[1] = LAPTOP,
	[2] = LG,
	[3] = LG,
	[4] = LG,
	[5] = LG,
	[6] = LAPTOP,
}

-- The named monitor if it's plugged in, otherwise the focused one.
local function monitor_for(name)
	return hl.get_monitor(name) or hl.get_active_monitor()
end

for slot, name in pairs(keymap) do
	local key = "code:" .. tostring(slot + 9)
	local go_there = o.workspaces.focus(slot, name)
	local go_here = o.workspaces.focus(slot)

	o.rebind("SUPER + " .. key, "Switch to workspace " .. slot, function()
		if hl.get_monitor(name) then
			go_there()
		else
			go_here()
		end
	end)

	local function move(follow)
		return function()
			local window = hl.get_active_window()
			local monitor = monitor_for(name)
			if not window or not monitor then
				return
			end
			local id = o.workspaces.workspace_id(monitor, slot)
			hl.dispatch(hl.dsp.window.move({
				workspace = tostring(id),
				follow = follow,
				window = "address:" .. window.address,
			}))
		end
	end

	o.rebind("SUPER + SHIFT + " .. key, "Move window to workspace " .. slot, move(true))
	o.rebind("SUPER + SHIFT + ALT + " .. key, "Move window silently to workspace " .. slot, move(false))
end
