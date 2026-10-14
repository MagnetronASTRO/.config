hs.application.enableSpotlightForNameSearches(true)

local function focusWindowByTitle(appName, titlePattern)
	local app = hs.application.launchOrFocus(appName)
	hs.timer.doAfter(0.1, function()
		local wins = hs.application.find(appName):allWindows()
		for _, win in ipairs(wins) do
			if win:title():find(titlePattern) then
				win:focus()
				return
			end
		end
	end)
end

-- App switching
local apps = {
	[1] = "iTerm",
	[2] = "Google Chrome",
	[3] = "Safari",
	[4] = "DBeaver",
	[5] = "Parallels Mac VM",
}

for i, appName in ipairs(apps) do
	hs.hotkey.bind({ "option" }, tostring(i), function()
		local app = hs.application.find(appName)
		if app and app:isFrontmost() then
			app:hide()
		elseif app then
			app:activate()
		else
			hs.application.launchOrFocus(appName)
		end
	end)
end

-- Chrome: specific windows by profile title
hs.hotkey.bind({ "option" }, "2", function()
	focusWindowByTitle("Google Chrome", "Personal") -- matches window title containing "Personal"
end)

hs.hotkey.bind({ "option" }, "6", function()
	focusWindowByTitle("Google Chrome", "Work") -- matches window title containing "Work"
end)

-- Window snapping
local function snapWindow(position)
	local win = hs.window.focusedWindow()
	local screen = win:screen():frame()
	local positions = {
		left = { x = 0, y = 0, w = screen.w / 2, h = screen.h },
		right = { x = screen.w / 2, y = 0, w = screen.w / 2, h = screen.h },
		full = { x = 0, y = 0, w = screen.w, h = screen.h },
		top = { x = 0, y = 0, w = screen.w, h = screen.h / 2 },
		bottom = { x = 0, y = screen.h / 2, w = screen.w, h = screen.h / 2 },
	}
	local f = positions[position]
	win:setFrame(hs.geometry(f.x, f.y, f.w, f.h))
end

hs.hotkey.bind({ "option", "cmd" }, "left", function()
	snapWindow("left")
end)
hs.hotkey.bind({ "option", "cmd" }, "right", function()
	snapWindow("right")
end)
hs.hotkey.bind({ "option", "cmd" }, "up", function()
	snapWindow("full")
end)
hs.hotkey.bind({ "option", "cmd" }, "down", function()
	snapWindow("bottom")
end)
