-------------------------
---- AC / BATTERY MODE ---
-------------------------

-- Switch refresh rate and effects when the charger is plugged in or removed.
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Expanding-functionality/

local AC_PATH = "/sys/class/power_supply/ACAD/online"

local function on_ac()
	local f = io.open(AC_PATH, "r")
	if not f then
		return true
	end
	local v = f:read("*l")
	f:close()
	return v == "1"
end

local function apply(ac)
	hl.monitor({
		output = "eDP-1",
		mode = ac and "1920x1080@144" or "1920x1080@60",
		position = "0x0",
		scale = 1,
	})
	hl.config({
		["decoration.blur.enabled"] = ac,
		["decoration.shadow.enabled"] = ac,
		["animations.enabled"] = ac,
	})
end

local lastAc = on_ac()
apply(lastAc)

hl.timer(function()
	local ac = on_ac()
	if ac ~= lastAc then
		lastAc = ac
		apply(ac)
		hl.notification.create({
			text = ac and "AC: performance mode" or "Battery: power saving mode",
			timeout = 3000,
			icon = "ok",
		})
	end
end, { timeout = 5000, type = "repeat" })
