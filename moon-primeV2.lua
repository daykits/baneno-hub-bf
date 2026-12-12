--[[
  Deobf By deobt
]]

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local WS = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")

if not game:IsLoaded() then game.Loaded:Wait() end
local LP = Players.LocalPlayer
while not LP do task.wait() LP = Players.LocalPlayer end

local genv = (getgenv and getgenv()) or _G

-- while the Roblox menu (Esc) is open the farm loops and the fast click rest, so the game does not freeze behind it
genv.MoonMenuOpen = false
pcall(function()
	local gsv = game:GetService("GuiService")
	genv.MoonMenuOpen = gsv.MenuIsOpen == true
	gsv.MenuOpened:Connect(function() genv.MoonMenuOpen = true end)
	gsv.MenuClosed:Connect(function() genv.MoonMenuOpen = false end)
end)

if genv.MoonHubV2Stop then
	pcall(genv.MoonHubV2Stop)
	genv.MoonHubV2Stop = nil
end
-- old windows that the stop hook could not reach (older versions, loader): every Moon Hub gui left in the usual places is removed
pcall(function()
	local roots = { LP:FindFirstChild("PlayerGui") }
	pcall(function() roots[#roots + 1] = game:GetService("CoreGui") end)
	pcall(function() if gethui then roots[#roots + 1] = gethui() end end)
	for _, rt in ipairs(roots) do
		for _, g in ipairs(rt:GetChildren()) do
			if g:IsA("ScreenGui") and (string.sub(g.Name, 1, 10) == "MoonHubV2_" or string.sub(g.Name, 1, 14) == "MoonHubLoader_") then
				pcall(function() g:Destroy() end)
			end
		end
	end
end)
pcall(function() if genv.MoonHubLoaderGui then genv.MoonHubLoaderGui:Destroy() genv.MoonHubLoaderGui = nil end end)

-- team selection: the Choose Team window is answered both through the remote and by pressing its button
genv.MoonChooseTeam = function(name)
	name = name or "Pirates"
	pcall(function() RS.Remotes.CommF_:InvokeServer("SetTeam", name) end)
	pcall(function()
		local pg = LP:FindFirstChild("PlayerGui")
		local main = pg and pg:FindFirstChild("Main")
		local ct = main and main:FindFirstChild("ChooseTeam")
		if not ct then return end
		local holder = ct:FindFirstChild(name, true)
		local btn = holder and (holder:IsA("TextButton") and holder or holder:FindFirstChildWhichIsA("TextButton", true))
		if not btn then return end
		if getconnections then
			for _, c in ipairs(getconnections(btn.Activated)) do pcall(function() c:Fire() end) end
			for _, c in ipairs(getconnections(btn.MouseButton1Click)) do pcall(function() c:Fire() end) end
		end
		if firesignal then
			pcall(firesignal, btn.Activated)
			pcall(firesignal, btn.MouseButton1Click)
		end
	end)
end
-- only when you really have no team (not just while the game is still loading it)
task.spawn(function()
	task.wait(5)
	local misses = 0
	for _ = 1, 60 do
		if LP.Team ~= nil then return end
		misses = misses + 1
		if misses >= 3 then genv.MoonChooseTeam(genv.MoonHubTeam or "Pirates") end
		task.wait(2)
	end
end)

local function rgb(r, g, b) return Color3.fromRGB(r, g, b) end

-- ============================================================================
--  UI LIBRARY
-- ============================================================================
local Lib = (function()
	local L = { Flags = {}, Tabs = {}, Version = "V2", Current = nil, Controls = {}, MenuKey = "LeftControl" }

	local C = {
		bg = rgb(15, 16, 27), side = rgb(8, 9, 16), accent = rgb(150, 104, 255), accent2 = rgb(96, 92, 240),
		text = rgb(238, 240, 252), dim = rgb(138, 144, 172), off = rgb(62, 66, 90),
		good = rgb(74, 222, 128), bad = rgb(255, 92, 104), warn = rgb(255, 196, 64), white = rgb(255, 255, 255),
	}
	L.C = C
	local FB, FM, FR, FX = Enum.Font.GothamBold, Enum.Font.GothamMedium, Enum.Font.Gotham, Enum.Font.GothamBlack

	-- interface style (changed from the Settings tab)
	local Style = { animSpeed = 1, ease = nil, winT = 0.06, rowT = 0.95, rowHoverT = 0.92, radius = 12, anim = true, textAdd = 0, family = "Gotham", rowIcons = false, descs = false, sheen = true, lockDrag = false }
	L.Style = Style
	local FAMILIES = {
		Gotham = { R = FR, M = FM, B = FB, X = FX },
		["Source Sans"] = { R = Enum.Font.SourceSans, M = Enum.Font.SourceSansSemibold, B = Enum.Font.SourceSansBold, X = Enum.Font.SourceSansBold },
		Ubuntu = { R = Enum.Font.Ubuntu, M = Enum.Font.Ubuntu, B = Enum.Font.Ubuntu, X = Enum.Font.Ubuntu },
		Roboto = { R = Enum.Font.Roboto, M = Enum.Font.Roboto, B = Enum.Font.Roboto, X = Enum.Font.Roboto },
		Nunito = { R = Enum.Font.Nunito, M = Enum.Font.Nunito, B = Enum.Font.Nunito, X = Enum.Font.Nunito },
		Arial = { R = Enum.Font.Arial, M = Enum.Font.Arial, B = Enum.Font.ArialBold, X = Enum.Font.ArialBold },
		Code = { R = Enum.Font.Code, M = Enum.Font.Code, B = Enum.Font.Code, X = Enum.Font.Code },
	}
	L.FamilyNames = { "Gotham", "Source Sans", "Ubuntu", "Roboto", "Nunito", "Arial", "Code" }
	local ROLE = {}
	for _, fam in pairs(FAMILIES) do
		ROLE[fam.R] = ROLE[fam.R] or "R"
		ROLE[fam.M] = ROLE[fam.M] or "M"
		ROLE[fam.B] = ROLE[fam.B] or "B"
		ROLE[fam.X] = ROLE[fam.X] or "X"
	end
	ROLE[Enum.Font.Gotham], ROLE[Enum.Font.GothamMedium], ROLE[Enum.Font.GothamBold], ROLE[Enum.Font.GothamBlack] = "R", "M", "B", "X"
	ROLE[Enum.Font.SourceSans], ROLE[Enum.Font.SourceSansSemibold], ROLE[Enum.Font.SourceSansBold] = "R", "M", "B"
	local TXT = { TextLabel = true, TextButton = true, TextBox = true }

	local binds = {}
	function L.bind(fn)
		binds[#binds + 1] = fn
		pcall(fn)
	end
	local THEMES = {
		Moon = { rgb(150, 104, 255), rgb(96, 92, 240) },
		["Full Black"] = { rgb(232, 232, 238), rgb(108, 108, 118) },
		["Full White"] = { rgb(255, 255, 255), rgb(206, 206, 216) },
		Water = { rgb(56, 189, 248), rgb(37, 99, 235) },
		Ocean = { rgb(34, 211, 238), rgb(20, 184, 166) },
		Rose = { rgb(244, 114, 182), rgb(219, 39, 119) },
		Emerald = { rgb(52, 211, 153), rgb(16, 185, 129) },
		Sunset = { rgb(251, 146, 60), rgb(239, 68, 68) },
		Gold = { rgb(251, 191, 36), rgb(217, 119, 6) },
		Mono = { rgb(226, 232, 240), rgb(100, 116, 139) },
		Crimson = { rgb(248, 113, 113), rgb(185, 28, 28) },
		Lime = { rgb(163, 230, 53), rgb(77, 124, 15) },
		Sakura = { rgb(251, 207, 232), rgb(190, 120, 190) },
		Midnight = { rgb(129, 140, 248), rgb(67, 56, 202) },
		Aqua = { rgb(94, 234, 212), rgb(14, 116, 144) },
		Violet = { rgb(192, 132, 252), rgb(126, 34, 206) },
		Nebula = { rgb(232, 121, 249), rgb(99, 102, 241) },
		Cyber = { rgb(250, 232, 60), rgb(236, 72, 153) },
		Toxic = { rgb(190, 242, 100), rgb(21, 128, 61) },
		Ice = { rgb(186, 230, 253), rgb(56, 130, 246) },
		Ember = { rgb(253, 186, 116), rgb(194, 65, 12) },
		Candy = { rgb(249, 168, 212), rgb(96, 165, 250) },
		Blood = { rgb(239, 68, 68), rgb(127, 29, 29) },
		Mint = { rgb(167, 243, 208), rgb(13, 148, 136) },
		Amber = { rgb(252, 211, 77), rgb(180, 83, 9) },
		Galaxy = { rgb(167, 139, 250), rgb(30, 64, 175) },
		Peach = { rgb(254, 202, 160), rgb(244, 114, 94) },
		Steel = { rgb(148, 163, 184), rgb(51, 65, 85) },
		Neon = { rgb(0, 255, 170), rgb(0, 140, 255) },
		Plum = { rgb(216, 130, 200), rgb(112, 26, 117) },
		Sky = { rgb(125, 211, 252), rgb(14, 165, 233) },
		Dracula = { rgb(189, 147, 249), rgb(255, 121, 198) },
		Nord = { rgb(136, 192, 208), rgb(94, 129, 172) },
		Matcha = { rgb(180, 210, 130), rgb(86, 130, 70) },
		Lavender = { rgb(204, 190, 250), rgb(139, 120, 220) },
		Coral = { rgb(255, 146, 130), rgb(220, 80, 90) },
		Cherry = { rgb(255, 110, 140), rgb(160, 20, 70) },
		Forest = { rgb(110, 190, 120), rgb(30, 90, 60) },
		Turquoise = { rgb(64, 224, 208), rgb(0, 120, 150) },
		Honey = { rgb(255, 214, 102), rgb(214, 140, 40) },
		Graphite = { rgb(170, 176, 190), rgb(70, 78, 96) },
		Aurora = { rgb(120, 255, 190), rgb(150, 110, 255) },
		Vaporwave = { rgb(255, 130, 220), rgb(90, 200, 255) },
		Lava = { rgb(255, 160, 60), rgb(200, 30, 30) },
		Orchid = { rgb(230, 140, 230), rgb(120, 60, 180) },
	}
	L.ThemeNames = { "Moon", "Full Black", "Full White", "Ocean", "Rose", "Emerald", "Sunset", "Crimson", "Custom" }
	function L.SetAccent(c1, c2)
		C.accent, C.accent2 = c1, c2 or c1
		for _, fn in ipairs(binds) do pcall(fn) end
	end
	function L.SetTheme(name)
		if name == "Custom" then
			local r, g, b = L.Flags.CustomR or 150, L.Flags.CustomG or 104, L.Flags.CustomB or 255
			local c2 = rgb(math.floor(r * 0.65), math.floor(g * 0.65), math.floor(b * 0.85))
			if L.Flags.GradOn == true then c2 = rgb(L.Flags.CustomR2 or 96, L.Flags.CustomG2 or 92, L.Flags.CustomB2 or 240) end
			THEMES.Custom = { rgb(r, g, b), c2 }
		end
		local t = THEMES[name] or THEMES.Moon
		C.accent, C.accent2 = t[1], t[2]
		-- Full Black also makes the window pure black; any other theme goes back to the window color that was picked
		pcall(function()
			if L.SetBackground then L.SetBackground(name == "Full Black" and "Black" or (L.Flags.Background or "Default")) end
		end)
		for _, fn in ipairs(binds) do pcall(fn) end
	end

	local function New(class, props, parent)
		local o = Instance.new(class)
		for k, v in pairs(props or {}) do o[k] = v end
		if TXT[class] then
			o:SetAttribute("bs", o.TextSize)
			local role = ROLE[o.Font]
			if role then o:SetAttribute("role", role) end
			if role and Style.family ~= "Gotham" then o.Font = FAMILIES[Style.family][role] end
			if Style.textAdd ~= 0 then o.TextSize = o.TextSize + Style.textAdd end
		end
		if parent then o.Parent = parent end
		return o
	end
	function L.Restyle(root)
		local fam = FAMILIES[Style.family] or FAMILIES.Gotham
		for _, o in ipairs(root:GetDescendants()) do
			if TXT[o.ClassName] then
				local role = o:GetAttribute("role") or ROLE[o.Font]
				if role then o.Font = fam[role] end
				local bs = o:GetAttribute("bs")
				if not bs then bs = o.TextSize - Style.textAdd o:SetAttribute("bs", bs) end
				o.TextSize = bs + Style.textAdd
			end
		end
	end
	local function Corner(o, r) return New("UICorner", { CornerRadius = UDim.new(0, r) }, o) end
	local function Stroke(o, color, th, tr) return New("UIStroke", { Color = color or C.white, Thickness = th or 1, Transparency = tr or 0.9, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, o) end
	local function Grad(o, c1, c2, rot) return New("UIGradient", { Color = ColorSequence.new(c1, c2), Rotation = rot or 0 }, o) end
	local function tw(o, t, props, style, dir)
		if not Style.anim then
			for k, v in pairs(props) do pcall(function() o[k] = v end) end
			return { Cancel = function() end }
		end
		local tween = TweenService:Create(o, TweenInfo.new(t / math.max(0.25, Style.animSpeed or 1), style or Style.ease or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
		tween:Play()
		return tween
	end
	local function Text(parent, text, x, y, w, h, size, color, font, align)
		return New("TextLabel", {
			BackgroundTransparency = 1, Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), Font = font or FM, TextSize = size or 12,
			TextColor3 = color or C.text, Text = text, TextXAlignment = align or Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		}, parent)
	end
	L.New, L.Corner, L.Stroke, L.Grad, L.tw, L.Text = New, Corner, Stroke, Grad, tw, Text

	-- ---------------------------------------------------------------- icons (Lucide set)
	local IC = {
		frag = "rbxassetid://105488377886707", beli = "rbxassetid://118293739093087",
		user = "rbxassetid://10747373176", key = "rbxassetid://10723416652", clock = "rbxassetid://10709805144", shield = "rbxassetid://10734951367",
		check = "rbxassetid://10709790644", copy = "rbxassetid://10709812159", eye = "rbxassetid://10723346959", heart = "rbxassetid://10723406885",
		star = "rbxassetid://10734966248", crown = "rbxassetid://10709818626", refresh = "rbxassetid://10734933222", finger = "rbxassetid://10723375250",
		settings = "rbxassetid://10734950309", power = "rbxassetid://10734930466", link = "rbxassetid://10723426722", code = "rbxassetid://10709810463",
		users = "rbxassetid://10747373426", bell = "rbxassetid://10709775704", gauge = "rbxassetid://10723395708", cloud = "rbxassetid://10709805477",
		palette = "rbxassetid://10734910430", save = "rbxassetid://10734941499", rocket = "rbxassetid://10734934585", wrench = "rbxassetid://10747383470",
		cpu = "rbxassetid://10709813383", layers = "rbxassetid://10723424505", keyboard = "rbxassetid://10723416765", repeatI = "rbxassetid://10734933966",
		flask = "rbxassetid://10734883986", bug = "rbxassetid://10709782845", sun = "rbxassetid://10734974297", hourglass = "rbxassetid://10723407498",
		wifi = "rbxassetid://10747382504", flame = "rbxassetid://10723376114", monitor = "rbxassetid://10734896881", send = "rbxassetid://10734943902", inf = "rbxassetid://10723415766",
	}
	L.Icons = IC
	-- hand drawn symbols (dots on an 18 x 18 grid), used for the tab icons that have no line icon in the set
	local SYM = {}
	local function seg(pts, x1, y1, x2, y2)
		local n = math.max(1, math.floor(math.sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2) / 1.15))
		for i = 0, n do pts[#pts + 1] = { x1 + (x2 - x1) * i / n, y1 + (y2 - y1) * i / n } end
	end
	do
		local m = {}
		local ox, oy, orr, ix, iy, ir = 9, 9.5, 7.6, 12.6, 6.6, 6.3
		for i = 0, 47 do
			local t = i / 48 * math.pi * 2
			local x, y = ox + math.cos(t) * orr, oy + math.sin(t) * orr
			if math.sqrt((x - ix) ^ 2 + (y - iy) ^ 2) >= ir - 0.2 then m[#m + 1] = { x, y } end
		end
		for i = 0, 47 do
			local t = i / 48 * math.pi * 2
			local x, y = ix + math.cos(t) * ir, iy + math.sin(t) * ir
			if math.sqrt((x - ox) ^ 2 + (y - oy) ^ 2) <= orr then m[#m + 1] = { x, y } end
		end
		SYM.moon = m
		local a = {}
		for i = 0, 27 do
			local t = i / 28 * math.pi * 2
			a[#a + 1] = { 9 + math.cos(t) * 5.6, 10.6 + math.sin(t) * 5.2 }
		end
		seg(a, 9, 5.4, 10, 2.6)
		seg(a, 10.4, 3.4, 13.4, 2.4)
		SYM.apple = a
		local w = {}
		for _, y0 in ipairs({ 5.2, 9.4, 13.6 }) do
			for x = 2, 16, 0.95 do w[#w + 1] = { x, y0 + 1.5 * math.sin((x - 2) * 0.8) } end
		end
		SYM.wave = w
		local v = {}
		seg(v, 2, 16, 6.8, 7)
		seg(v, 11.2, 7, 16, 16)
		seg(v, 2, 16, 16, 16)
		seg(v, 6.8, 7, 11.2, 7)
		seg(v, 9, 9.5, 9, 13)
		v[#v + 1] = { 9, 4.4 } v[#v + 1] = { 10.4, 2.8 } v[#v + 1] = { 8.2, 2.2 }
		SYM.volcano = v
		local s = {}
		seg(s, 3, 15, 14.5, 3.5)
		seg(s, 15, 15, 3.5, 3.5)
		seg(s, 2.5, 12, 6, 15.5)
		seg(s, 12, 15.5, 15.5, 12)
		SYM.swords = s
	end
	local function drawSymbol(parent, name, color, px)
		local pts = SYM[name]
		if not pts then return end
		local k = (px or 18) / 18
		local d = math.max(1.5, 1.8 * k)
		for _, q in ipairs(pts) do
			local f = New("Frame", { Name = "Dot", Position = UDim2.fromOffset(q[1] * k - d / 2, q[2] * k - d / 2), Size = UDim2.fromOffset(d, d), BackgroundColor3 = color, BorderSizePixel = 0 }, parent)
			Corner(f, d)
		end
	end
	L.DrawSymbol = drawSymbol
	local function paintIcon(img, color)
		-- the Frag and Money icons are coloured pictures: they keep their own colours instead of the theme tint
		if IC.logos and IC.logos[img.Image] then color = Color3.new(1, 1, 1) end
		img.ImageColor3 = color
		for _, c in ipairs(img:GetChildren()) do
			if c.Name == "Dot" then c.BackgroundColor3 = color end
		end
	end
	L.PaintIcon = paintIcon
	-- an icon spec is either an asset id or "sym:<name>" (drawn symbol)
	local function applyIcon(img, spec)
		if type(spec) == "string" and string.sub(spec, 1, 4) == "sym:" then
			img.Image = ""
			drawSymbol(img, string.sub(spec, 5), img.ImageColor3, 18)
		else
			img.Image = spec or ""
			if IC.logos and IC.logos[img.Image] then img.ImageColor3 = Color3.new(1, 1, 1) end   -- tab logos keep their own colours
		end
	end
	L.ApplyIcon = applyIcon
	IC.leviathan = "rbxassetid://72899632069334"
	IC.fishLogo = "rbxassetid://120434068436048"
	IC.shopLogo = "rbxassetid://122336277334577"
	IC.volcanoLogo, IC.mirageLogo, IC.raceLogo, IC.kitsuneLogo = IC.flame, IC.cloud, IC.users, IC.flame
	IC.fruitLogo = IC.heart
	IC.tfarm, IC.tgauge, IC.tlayers, IC.trepeat = IC.repeatI, IC.gauge, IC.layers, IC.repeatI
	IC.chome, IC.cworld, IC.csea, IC.ctools, IC.cmoon = IC.user, IC.link, IC.wifi, IC.eye, IC.cloud
	IC.wave1, IC.wave2, IC.wave3, IC.dungeonLogo, IC.teleLogo = IC.wifi, IC.wifi, IC.wifi, IC.shield, IC.link
	-- these pictures travel inside the script and are loaded from a local file; without that support the asset ids stay
	do
		local maker = getcustomasset or getsynasset
		local FILES = {
			leviathan = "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",
			fish = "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",
			shop = "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAMAAAD04JH5AAAAkFBMVEX///////////////////////////////8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAYmdRIAAAAMHRSTlMA/NEvjk6wcgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABQ6qtfAAAERUlEQVR42u1a2ZakIAzVLPD/fzxVArKYBKjR6p455KEXUbmEm1W2bcmSJUuWLFmyZMkSVZBfgm9hcg7GZd/38Ov1g8JbPpne7TeK4+n595vFTwKA4tmgWCdLZy+yzOmAjom9DyT4mEVv/rCnsIx5BeBtfIbZTeCDOAeBo+CEFI/5Q/jQgZsA4PcnhCcpcL/4H55/WAdhflfYXjKp+D+9JVxvrx7Xk/GW5jphCYEAKDgmgUZOshYnrDa81Y1awGW7SNEgSABYmssN0iD4YBKvKnfjmBuBMRqAuFdeQpUAsMwiLy4COu7N7eKaNM/IMgAUV8EDNCB5o7xGYW9Q43qdujTgXVa16su9MqD43h4NUNGR37XYRAoAlGeKWQbOETBeJ3XLSOOS2+Zo4BQFsa44pwHwyjOWN/DamNO9KGgLQoVNkQY4QYA4IIPWNarYs74JCIqzU19lgU76pGFLVwmgKzM7t7kheSbdR5Bhu2wEWZVuIjTDPMAI5BYAPf5Kk+ncZMt9WgAMp3PdBEPNlgLiKsFyK0NaNXhmp1Kx9jEHWdUO9kJHkZ56M3snfXusGMIVVjDrAzCnEOc4K0PXj6JmtFcXibn4BDO1V3LZRgPCKiLFlLgS5gfF2mJmofhDbvQmh1tKJBJdF6dRkuY47VM0BWxjmLRGziRGgYiUr4UbHV5H8TSj6mG+JkbQrsJDWUzF1UJ6C7vSOBIXKEJAqgww3gtpOL3aSXx2/lWHs3dtMZet4V2PtcVmZiOUo3yhYzkMI/V4VisLo0WG78xCVHq5021arqYR2lEyF1BR4tpxk4JkU5NDaxW+gkBoPX7pyjFZD28tt16zix7cH1sIThx9PR6LdS++/9XtBOiVRgcCz593p3Cg8qNeZfpk+3cIAP7vACwO7D8MAH85AExfEL4EgGMvzoHW9jta4nTtUKcebWzwfgiAhz9G5Ch86dEHmFSxvAtA+GJgCxohqYkbjwKwPrIMAuAWAKQPIu7sxr5+tA1Y7u8Z9vLvKwDMURM7bd0SwPsjy/mF4SBjVQLMAqDDGKrYx2wBgE4vcwgAlgCORARygMcq06gA+GcANBmEq5OZ7wCAqorkxwFwC6Ccv+k1fwVAmd6CYQUKAP5bAL4YTj7kzPoeAVBzwBW6TH+fJdIXAOQE9ZwfC2f6CIDGEZ1u3KWbYPsJAM5JRPweAE+nI8AOAHwEAJ8hv+eIuIm3nwI47qXrDb7jB7B97FYAW3tF0AA0IPFWDVDfE6Lz240A6pMJPp7LOJPdR2JB1c+t0tt0Pign5fu9AKqk1M0mpXcDGD/FsD0DYFgF/mYAefxVXFEh4USMP49PxIu8PQZgUn4rAF4APraCWbEqo8HaMPSIiCzuB/rnq9keQpPxIuFDfnykp+LxkvwvBLpHWB4W+vopOqVXsH31GNvwkTpuKESySEPW/fmmJ7uQS5YsWbJkyZIlS/5N+QMxqCSV6/E4dgAAAABJRU5ErkJggg==",
			beli = "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAMAAAD04JH5AAAAkFBMVEU66wY66wY66wY66wY66wY66wY66wY66wYAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAqq/3wAAAAMHRSTlMA/tJwry5LjgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA2f9D6AAACI0lEQVR42u1bWXYCMQybOF7uf+My0I9SMllea6mvxAfAInZsSYTj2LHjZ2HubsbKXlXKPUSdkT/Kl2AgkK8AlA1A3h4AvQTBBlA3gA1gA9gA8EyklqdRfCMmUCpSGqEVhKFKuQoENeqkv+/lbAhaRpG6GE3KOMS4+RMv5Wz+LATz+ZMQLOQvxRj9nwugLuWv5AIksPTrA2ggE1AHSnzOXfu2nRLGsY+mvoWk3sEYj3yLTJk21eaPSZWS3yfbPLJW0csd8Eu2YBAWALcDNH/QrAGItz8Beg8UY5qSjCZ43YVga9SQ3HtyG4MRBJD9T9bgnAbGvIhoCAZWYXNdANHjY16OqoPj1fBkEXBDQVm+yJQ8k8pGgGEpfY3u3E4EdYL3dTngOgysIn4ZELfBlI2g7xhBEHQPAbMg/boZUbrl2rkPNkvByYaroaBM0YQWj+1DqAeZsmMFvHJr0CYqlSzf0Q6CMC9ieyIJ20IBA3A2APt7ABKaMGKlBJrRZ3WhCWvKVa/zw/jXGYH2vpfn7wLvnixgEErvkzV/F0XPlQJsY+8o0CY31uRlJ/F4T20egmDFTfYtZ2DMkrWnAwkdsJy/Qv2AglkDC5HhWlbyA5qRNYXQpabc/NNlcI4lgrIJR48Z8+WYhZDt8lshLn4/Q4pRD1Wh/pT8qgSOg/yy2t7+BDaADYANQDaAgzyIGACcDeCJojH+5XO+Jr6t5TOC9sffHf8gPgBL0Q/+zzlLAAAAAABJRU5ErkJggg==",
			frag = "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAMAAAD04JH5AAAAkFBMVEWjYvmjYvmjYvmjYvmjYvmjYvmjYvmjYvkAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADx2SB0AAAAMHRSTlMA/i3RskyObQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADMZjvkAAAB9ElEQVR42u1b7YqEMAy0+Xz/Nz4R7vAWXYuYmULN74UZm2SSdJtlee21h008Y7XMdBE0uIdp25vaSgOH/h/8zywh8CfoGwMufGv1JxDtqwn18+sJ+AV8UzJ+CzJ+bQxKIxPQDgLOy7/yGOxxQKkO9jigMgm8B78yBLoOoNXhZxd+YQzaF9RIXy3DCkPgPAVs53YheADSAJ2LkMJ6QOV0H1chgDr/MxVSGP5JDDqOQIBlr0+GDEhAuSG4LNwcHICADElAkVcB7CRI/AzUQQCZhcEmYORKcExA2EpcS8Btb8fdgH1YgrpwzFx4h0DgB7HBCGR5/UVOxncICPo2ZDgC+OuQQgJ5A1/RN3LDETA2gWCXgkeFMHSzfv+vv328Q5JfO+QR8mmzTaZ0Aj7RZOrs65kckoCyB0NdZr8hM7YMxERCKGwhdDaBZCtxDElAhaxDrxAaWwaCLQN0Ajn9H3Yyez+krwxMlIX0JFD2WDTmw4Vge8DJSdjYOaDsAwhuHQCGQDauB7JxPRCMh7s9b9hLPeDbioacrk+UV8LtC2nPVvv+LQzy4/nGXN6o74W0kfcnuI/3e0IgF24IGKf44S6GyBtElyEgrPILK4JB9f9FCJjQOlBcD+Kk9bHLDQJYE556hO7QHd61Fwuz7eWAWQBXaF+byH4Ax00Sl3OGDrgAAAAASUVORK5CYII=",
			volcano = "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAMAAAD04JH5AAAAkFBMVEX///////////////////////////////8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAYmdRIAAAAMHRSTlMA+y7QkK9PbgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACtQeQmAAAHgUlEQVR42u1byWLjMAhNWf//j0crAklO01bOXOJLJxnHklge8MCPx+f6XJ/rc528QESIMV2s8P7lhb78hfTmPcTlyxb0ncf/2l309vWT8gVAlLF+5veuzzK+Un6nDOr6sjMKeZv94WL0Wr5+mwA2TscX3x/TvBIzU/X/nctBsYJ8F53XBBAGj9vehB6X7oWdvb9xuOegFAT7sVSrv8mFd+bAcB6Xmtt3xWpBoIRBs5aQBEqMorM7qOsPt+OLE8JwAOCTWsCo9CriIusnJ9SvY6hAcf1ythr/heG7Hehx2Mm+jiZZ+BYvD1kA+YPhBiN2SRGeAUaKj9HlmWBGqZtf/t0MOQpSFrWKpoyAcIUnOWMEPD0YX1OVhYbjG7iOFjipHM5IgEwFAPDUpGA6sJyxAW1GKPzt8zh6CJ3xgqZJ8tHgyV4h/vAEFFboC+K90EXcAB0LBnPoqcGOthvg8xmiNJzB4BaqpRKD2V4NDunrUIKoU35TnM0EizxZy0NL2FY8FYra+mhJYHB2DkrmvCKczcmgVUCgbVUK5wKvdKp2MdJGOJWLlAWJbEPsD90/ZKGrrxqP2L/Hd+ka8WCAZpuiYiJKJnqoPKG5AqBoWLKECThbnS2BiMP6S/ipOtOzGwiAQ2oSt1pJpx2dLE+HBCQXfKquUBn1R6cJQI8X6GYDFNF4eDo1ooSI+OtYHhzDAPX1h/nTcDWeiKrDZXENO7rgCubPELH6HoaG53I4p0VF2bYWaOEq8Q5SwNXlS5lOV3XhcWaiRDZe6EF4HyHMw7g5FcncnO09OwAMRGzeSDVMfgspCIKBlYF8csfW4DsJaay4ED3/bhnkUlg64ZL4l6QQ0e/JssPByJ3Y4/8dwHutAebAEqbww2+wAhN2SXQ7J9+YCL7fCmr+R4GfqSVR2kr+nvheerwAYMYBFi5o37AehgvcqoRalsPakqFWKibJyI1KkIr33Q54MLQl/4fK3OB9UQHr2XikGV3eVPeR/0fkNiVIe7Cz9F5u99QcTQR6kwA0El3aAkLfgNwpAm2PZRd49cvMgkYxehMethpcysNbNq5NHbaBRxYI3SICGQKgVAR0v8SCSmAnFvNTuSEIVQtIi/flciWcDa8TMZD3BDOZfhID8nI56liNQAYLeU+UEvUUleB8htjxTeuSZKEBavGbs1QoCpAqhsMFSTcrKAvY4WBYpVQzxPZ/ayP5QBYKjYCimPRgd0R2rQM5ycmMBpXQTAJZtYxVAtARwLp6h3jZqnVoJ9alNwzd7wY33Gi5v9vilGKw/wQd96WvJI4+pCMDDLqub4caxiF2cPQE7glQjvkFh49oOcmgptTXaAfIYfVPaCcW55ylQnh0L+y7ysnaTn+/D0GBow3dkMbHD11TyJv/agWd40sGVU+f8nC/EpQlqGx0KA3NNqoI/giBMsoBFBhGbsVpAyI1OxGwiKx/8sSWZhoBlcoPXjjy5hdjHbEt60gk/1AGaftbgH0Ym/GFLQNzvZkiI22y1997ouGIg9SuanB4UBtI5U+7SfvPqfvqb2bKqJu847+kHabCLEY4NJa45WtYRQC/HGsjCwHofRwdUacTHdx3IGI4SC4u/SwyjiGsgbL5n+A4ohgSdEQiGGYCHhrkpyG4/1oCM4+dKoVwO48WzfTtb+ZHnIgH8kB5eitGKGB8PzsHp+ephHkdEXggqDsps2vAc0DYnglBOKVvJ8FPYrMGxyPTtPcunhs1aIXJTCvLT2OzLyycpGsLCk3Ys856eQqe0xXGbv/6EoeW2iDeyaHORkkwrJp70TrVQaUmmXtWoq1j9kJsHixsuJHGqWyBaWK3QwN4MQMFur6azzMSHbZ8J7ATHC5n0LIhaqQd20yPCPYItumqPL4bvSMRJ3RyW8S5ka6hhc/NCsg/az4gPY1+0hJqhCUny59kite4arAVsamlhn6UMWc1/GTSVgdUiLX/poQCgwB0sSpsO7fhFePWKbcUy5nwAhBih6/Np0CbWbRi0Duybto01Q78Gm7uc8T0zQ6WDqNuJrQ5CHwHLGTUsRtdKdaBRLDUWtsCbDLJ5DfWClmqMt139xc7D+xuA0W5Qv8oAHL5l8wjORea3FSk8XiyRCaZYNIQiR1JnNe8OtRjhxQUEdRtbCmZpsFk6f0Q8Rui9PBwJt4AOYfhGtj52Oi/Xg3oVUJmxVofgmEjAJ5gHILiMSh+mvluU1kwFAbbJKmYdG7a0zqo0NwroY/sR2pchl4Ne7GK5vJ8qV2WJ4PSvCaeEO+BNk2ivP5+akPR8zFxG5WeYIl2uS3tJ81nJw6T4vgsVFXuq01ryHOvrBm7bqfRdZ0QsyHwXQov6yscAbv3emtwksYpQpNtHQK3HKrHbM4jGG0QKLXH6veTZ1SIzKZbIuicCqVcaHoBoBbYIvD62zppIzyG42Xy+ha37YUayi/Y5EvIjdTjD987gnXbvkFZF9GnN03vHbQn4uvzFKD88vPD6wPXbzr9fJ4iZ7PFtZMxaD61btZpxgR5ktlv2qz5r0MkcVLUlJ5tOnVKl/k0KO+8aDYyyLb2H963+1yf63N9rl9c/wAkYyWFitHJXgAAAABJRU5ErkJggg==",
			mirage = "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",
			race = "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAMAAAD04JH5AAAAkFBMVEX///////////////////////////////8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAYmdRIAAAAMHRSTlMA+y5QctCwjwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA50f7KAAAGBElEQVR42u1bSWLsKAwta7z/jRs8MggsUvDTi7BKqpzw0IT0JH8+f+tvfbOQhRB+EQBtcYnibwGA7Vwsv4RBt3sxLdulp2jekkWLzOE4oJr/Hrds6RIAcv17oc6XCxWRKHqrjG23Q8bnGZmvh1zMrFB/K8Elb3OgZc5mi0GuTZFXCWHfQlNtM5b48AlM+dfTAp5+gMSEsCuBc5vEBTqIcgVlQxGSaJ6WGEK6Az4QGEqA8RdegIASIQcIUvocnZ6QqYGm6yDR+gOBKhHdaqDZOpAUkuZ6kFREV+TA2bEoc2/IAw9nN8GJYGI8YOOqeQLPJXYoEMjs3AfMT4+gIDlCmm0GbN62ILcaILOC6wqDxSJ4hKD7jtQz3CUieIQg0Sq547urRHALgaXYLw9fk0QQRVoliNjIyXiFCML/w9oWn/sBjFxlqgjiDtpBQFUAhcnhMJ7I8G+xdICTM2W5zoiGZk8EXAmNpyeHGO0BW8kzVHYz8U6iew9tykAryDq9RuH9p5YdVCkzz8/QDwTS8AUoZQbzixTetcBmmVTHY1pRJuFudWp+q4UOdEmhRseP1AiXqW/IZwmCkBHHm5Dzsv0wxPxp/iwqVvVMy6Qq1CT/fXateOdBkQ3Yq2J+eKoiF9s9AxdSBhQVwWmpJrkvyoqCPRFCUETYGJBU5GQOTuGQKhEucINPXSMKQYvQ4HXUUcKJFCikZDR4FYuI5VYHf1NRKlEIiyi8jLQ4qTTYPUGCVfC/gBAMsNgpbCVnKIjGyYtZxAsFSWqVqfPDYyyLGWXIKEW1jEU//4K7Fo1yJ9NrlyKQhLYBaKCj1fvjm3xgafuE2/9eFXibnx30WJwCgJwRapESzqBfFa6h0fDcFLgtyE9SBXN9PM0odlkWDc5oKM2WBj0JkqxzAssGIYuCsswRsGlfmpatuMwMO4UwpyLgRTrQ4xqkl5LyfBAW9VC5FeoBIWQOeD+Ja6JAVpF0jVVX3YN0X8z9kD3fCCDPfnvp13itBICYdY9johVzfihu+8cCRV+k5Q3HIdG6Mq0zmkKWeu0VGWBFztD2JiwaT/yjlyFXTcz7Ic3ELA6ax0lJOZcWu+j3AHRg+7KpjW1XczZTnhalQlhJDbTPM+yfXaUHq8nZcWa3YwQuSClcbhw1ImmGpkQIQkUj2Kd9lrjg6YvAaGSA2yzpre9QK/+WrP6kLX+yhkFhJ4II5uw3quf8Ct/2Ym8mJ+aF0YqYN48FlmWcbC8J96gji+evWK/hJP2iBwnyGjGq7eWhNeDBoz8nEMrjg8NwkiPD1yUlX0yRMQHTmQ27nvyumorxh3evCzcqvg7eQel+Xa9tRaDco+EzwFRyZe6t7ifq7lH8JtJgUgMAjFtCbQWELEHYZdOwoR+AsRv3wuY5v9UnAWWgfap200t7V+ZriFQ/OQV1bSOvmTa+ISA3K4J1ouJpusGLiN0tdDBue1fbEVo7ENQjRm8uSL6C25w0M+z//pa8taVxNnHGWqhx0QgfYBXX3lLePuSRF4PTBMw+u7fzbEuK949k5BBoqQW95Ex9JHZwd10puukcq9ijPYK4GzamCsRZ8Jsd6gjqCJQ8NjP5k9Z7CwBvg/cATwYwlEsb954bgHYA6AjJJD+0gQNpnnDpYH/CiqduQu2g/kT6kwQOKdIXgShO04HnjupJQBy+2Y5imO83OL5iJhbOQ5z3CORX0ugIkRivB/hC4X1ncY5glBQ2qBty6eDeqBC6ep2oHYtchvSIGo3hDRpm/LE1U/4y2hRqlJKtPE408gbQOYkBRJlpuljqZ2H9YgQN8wmSvdrgeQEmWVB/6SV3sr9A/Lw1+o6cPIg/n6Uw3g3x8iuUD16QdrvuwHwz1kmPPnW++2O3Q8YqvqNX31iLJgQBogxTXAYCciC3Rlvxmrke65em3JI4RQisyQBPOlgl/SK7NR/DF6eDzlfZYikktSuE49PPmoWx01UMr2FnUTC35I0vvj7XeIwvia66TdFd/CN6cl7rIHC88wHYlGezd0LzAVgzUy0NgKm0GfNkoUfSXap6j0uUj/7ai7l/63+//gPUTyBDtAZNDgAAAABJRU5ErkJggg==",
			kitsune = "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",
			fruit = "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",
			wave1 = "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAMAAAD04JH5AAAAkFBMVEX///////////////////////////////8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAYmdRIAAAAMHRSTlMA+9Atj05srwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAD5d5T2AAAB1UlEQVR42u2YyXLEIAxEx1r//48jgw3C5UxSGUMu/S5ZKikJ0WqJeb0AAAAAAAAAAAAAAAAAAPARzCYUuCj/Q3iVLSG2OLxRi031W5KVp+/hI7BprQbpqvhD8Utor199jfao1d7dacxkXXzXKn3WQY0LhFDi29B3bD0DXhD/TmytCrNl4HdV3g1pUQmi1ufxefAEUdV6EVMdiTfiZgTWk/J0EVNlSNQaoQlB873L3AoYtXMSd1Xm5pepItQ0BYoLRTeequBF04jpYsJnMWjThVOgHL/bsETsbUUCdQhS3z/CAOoYcl5RgfuZ20aBLbl9+8aeppswy9tZV1LQ2dWXNzavU0tQRs0PCxfPcmE+jKdfvnm/lJSVTcjAzk7PG2+xviJ9qg2Yr4n4+eVnX3uvaojmJ9NYxyTX5ioUc/387RPcOXErPecNRWs72v5fpXpPLyd7tCiyy6hQGxamzsNdoea/kZkcuiF/7PixeJvUpe/eCeIPLj/qk6/V/g4xvp9QNP1haO6iyRm8yTC9CHp1mGVePur1gsup5RzP5ke/BvsvyeaNhPIYbhNwb7pjKKf3+rzBrMkVwoUiF86m7fFxidh/fFoCAAAAAAAAAAAAAAAAAIC/8gUpugfFWd3y9gAAAABJRU5ErkJggg==",
			wave2 = "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAMAAAD04JH5AAAAkFBMVEX///////////////////////////////8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAYmdRIAAAAMHRSTlMA+88uT65tjwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADxIT85AAACfElEQVR42u2Z2Y7DIAxFW6///8dDSiBs6aJCqpHueRo102DM9YJ7uwEAAAAAAAAAAAAAAP43zCwbzL9YXUzvGXW71gh2ureoXbe83oeQ/2R5UpPsEL/A+f3GgwW3W/p88UHY/cz7kh7pyvVPDj/akP9YFxCN9IlobMqq4y/jXtI2xZWusYApBzw/S0qrgiHt32WcGOvokFXn/2xrvvQQ9JW+Q12ihS6wF9uXNkB1gQDsVXYmd8+GzBeA1BvmNj0m+yQawJMPoDh+ttrF1rpcZ4uAy/VjvJXr9cvRZA/osd6ecbyJPussnilCyVGdAq16+0jyZnMVWC+/NwGhHGzdqGV386KmzPb3+6jw6WaV55NfUohj6WE67wQ8Fyu7phMiDZS9AJFFD/jyPpScq/x/2KFbt6hrt68+OuOqF+CF29fT3Fb0AgtE4O/UV7ZVfYC8vbP9bjK3D0hV3t/31UwXJHU5f3JaPvv+q3z2nKjVJU3RYZg6HH0NtUtYUxakV4zNkd1jeesjMthnZVquPCQTbgVHWuluAFU9yPeyykk2NDxkivcvjDGk6bh7jepBfMrSh570KTvKySfWg2J/0QQeuTCMDQJJy99emfe5hCm1UeGdUmVQub+sUuZPqoHYoDjQvPnVcf3+5C0hVDYjQqrQgZreSmrhm1XXcc0E7HB67UOyl16a3ovY7nrqpqBsMipZNFKIyJez4G4MzI8SVYRC0RC1WttkMNcxhbpjREg/tOTqXycqh/Ni3WxsU4iN2naa155I0sMjqKppbcoOnQlTR8dBeNsPA12vRKUgqwPR1QN8ri1Ksg3Jeks/9pPfMAAAAAAAAAAAAAAAAJ/zB6QnDEejnu/ZAAAAAElFTkSuQmCC",
			wave3 = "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",
			shield = "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAMAAAD04JH5AAAAkFBMVEX///////////////////////////////8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAYmdRIAAAAMHRSTlMA/NCvME+QbwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADg281NAAAEYElEQVR42u1bWYKkIAxVst3/xqNVNS0iZEHUWYrf7oJndh7JNH3Xd51biM8eL8xCz51PMC8rCT55/BvCA8InTvPPSrcrAvPjXwvoVuGXx7/FQHcJH+b6AiG80fSq62IpLLJPs75SuswaSOT49VAxB+ArVIFS+3bASW5QxRJxq6KH14fWoS2qGAICkUi4esJ2gDT8YtXFKWUgSdPl9uEXuWmUEYNAXD94+WRZshyAYvJQbooo0HaMBLCkzUUctB7RtvL10Ne5uq81tEsCoDvogmMB0sobZHm4I+ojuzZJVfzs+qml0X2WbK1a+gbzd6tjeWqPJVdY8bImRDPEQqDwUSzys1kIwGp0UX9uho/Pll4ALwfqrXZwdauGS7kAOHVu5jCu2Nfx/3ILkVfMIBxU9P9EN9BUkCWyO+poDcB1NTbC3yGBCwGkvwOA/MMS+GOMsJYL/g8A6WEA8jiArbDSsuENAOBxAKLVhHwZTacC4C4AyJELIF8AIPTv4wGsV8JEgwBABwD+cARhABXQ0gEA31JziwA0AFumgqhIGUcA2G74bgAUZWoHA4j/AlQGKbxdRg3JWAAYscDZb4dbVV61GomR7wgFXRcCoAZqlx+WrJTHE7aaVAwAGFDnz544DoAtT6zwDzZs8QJIaJIwQfKqMPM6AHIDkAj3VBUbGX9H1fradFYCcfltPYFmdk0ad6uzTwqLtwFoGJkNAPkMj4mWn4uuSwHwcaktaoksWyHVo8TL5L7rftT2J1NHpMjPt0iL9S0zSUo2wIgAFi1gjCAqwytXGWD7yex9eN0GJJkAxCqMLQpYdQK2k92WLEChgLkzDIAehvZa0tLR8kiWOgKha3N21iSNxxXypUL2ZBkjH5FEkyHCHAIw+1OrDzK6KthMtOS+ahuudUz25Cr0HPVNqBhxFnwS4UshUJZ7ZZtpCiKtDKa82Gsrya1UV3apSAvcSMV/N+IASy1usSZ3oW+W8dilLM+NE3z/SIFNJXTfE5cLZN5tE0r5nYd9HEnEBcRPezitwHOPmiOutYsvdjgkO2DkqdPFf+U/IEdTGw/VaeEIjnuy9arOc8ACjyLwU3YeBWD8R+lkLxLOQQs82OE5BLkBRPo+JQ16wIG58z00LzbgRN9nlEerc0CMZ19oOlS5K7z55CNd1x67qhfOn4+n9Nejhd350KHF/X08vMP+/D4bTu32QVuDaYAVS4EAO/UH3c1AVHCxXfHnVDopbsHOT9m3PjMOeW8PNLATjJF/VQuOgC7zyPMPreRW33bRdw84svXmd1BHpTyCefT5FYK4TQYXHBpM06DGbvBMMmDZA8143UzBMSphSd8lmKYrmi8adPQR4ughgyM/mbVXH3uJLxi0qDRNfxRxJHATX9wPuVPEkbUEvGyyzDPiAVdOfqH9anP1wBMaPdtyx4Rf+93wplmr1vvVjUN3tXGre2f+qHQIuH3wcheYEjwx97llf8bnZl4h3TLjp3gEyPRd33Vq/QLm0h8rZF+V9wAAAABJRU5ErkJggg==",
			portal = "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",
			tfarm = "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",
			tgauge = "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",
			tlayers = "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAMAAAD04JH5AAAAkFBMVEX///////////////////////////////8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAYmdRIAAAAMHRSTlMA/S6vTtCQbgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA0xZodAAAEGUlEQVR42u1b25brIAhtEeH///h0stqTRFDAqHmJjzPVvUWuSl6vZzzjGZcGEsF96ED5/RkJ79r8+zfuoIDpfRyrKRTwGwVeB88SfiUFzu/ayLwePqWVFEDAf5wALKMAVAj854OwpABL4ddQaMJvFPLMg/j63H1oAYDnUWAH/EQpeOG33xYHhWvh/wYNdU0QhdfUFYepXnbmHmIeDtl9xLZLKfQE6wvwG4UkffaVeN/h2colIrnjlbkDlhEH2O/XMW5EI+E1N2Kd5WD4MIXix4NSXXeUmgOveCZ95TKnwJnphEJhdmJneaazjGhFMcPV/U+BV9zCgQHEQ94Ig9CyiDS9qsyaCA4EGO4gwPPLCu0IoGIE09Sg9HRHwRR5XIL5ZW0+YaAo9mFqZSUB7F9Mhdec5bBwpCwM3pufARTkoi0dRyErwrHwpokpx4XjrpNcTmYYBXmbxdCttHEKlCNnb5TZcQrqFhAjASPlbgo1swdkzyF84xWB0GCfa2p4Hcj2Qeyon2mCgn2MAn63u99qLSmcEJPmGNp+Qfz8v90BJTvlPfnM35GLNeu6IL3OvtmzZPQ1qFIWgI8Cp7bXKShA03C4vC0xKUinJ1lCrmOc/kcOz3BeX/iNSmF1Ssy5ko/UjE27Ka9lM+jxz/nwZ19NqFPAHHMXO12UErRKUnFviGFXATthlpWZXZQ2Hmxc8EddR600NClAg4INf5ybK0psBh1gHd4MNEWExvrtAMbD9ZujERob9xOOuMfBCw22TIXDoXfXhbjE1BkUp/CXtDjKuNJT1OQlCgg7JQfEMHzrBiYY/bvemQ1TRRpaIQqf4dgRpGEUJDz0FZN912YgCwN/RRf2Mo6SOFKaQMr50tuXzI0zbUbreXb7WBaAVN8ABZlEfsME26FmswLUk1xnaVTPYb8eobHOd26mfgrinfvXWYKHwqDWbUJS4BiMUuKZHf2Fwcll7soSeQGkptYXFFqTuWlR1Btxi9Kr6jXINGrNmDB7JHVciXR8e6KWfvngi5VASYjqeg6NPpWQtbBy0ujKrLDyrlRG0GZLFzffCzKEbv02KcR2X7muJ7fDLSkQdcMfzYADPh9TvS5qzhV6+lKLUwcFSB3wRpLBMZ+vSaGpwGBmeqLyDlK4CO+/CNIptOG9m+um0G7l5OyXVZgCcErGxWGKdVbB2LJAqD4vy8nV3fBrZVkgs5P+h56edgZ/fPYV1HjtrarjxeVCWTCqo6+bwrieRswdgoz2TgUbuWFNH1zv5dWETjCFAnl/Oa4Vq6y32NUyhhM7qxXFxsmtWEY/Gi5o8W/0oxX/mtaHU9PxQjgzW7E0CrgOXqWQZvbeON+ml3/tVClMMt76oVVe+KHVug9r3Adx0zeHP+945yePyMQ3wj/jGc8YMv4BZPIf1RwsHUQAAAAASUVORK5CYII=",
			trepeat = "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAMAAAD04JH5AAAAkFBMVEX///////////////////////////////8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAYmdRIAAAAMHRSTlMA/C7Pr2+PTwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABaKCT9AAAEyElEQVR42u1bWZKjMAwFrfe/8UBCEi+SLScmdNVEX1Pd0+hha3laWJaf/OQnbwkoixDhISTCCt9Srky4WrLhOB0FMK1tQdHz1He1PzCccg4guIaFdL76dUyQG/eop6u/Cds3wduvZPDu3dfcPHB3QxeC8bD7u4xYiaLpcZvjP58Ce1ywnBPV1r9y/PSpNnLvDsGIEASW/vgdlKdP3Dk8rZyFrcfRW68fDDJK3iHo64dv3P5AfCljxoEb1jEA+fEPhjfG+hrSHwWeJg1bgodEIVChf9Uh/a+wtvkb73n4GQiI/EycQqDCnrp+SPXrw6bazT+md1gR9AAvA/r57l69VEiWj5Qesd0FR/yQ8tfXcCLWtimt+PBFjN6/hGmAl4i1MH7o+6Gkx680mASJ/fO8oev6YeL/4ql/0FEMnQIb4UAj+lHMPMh7Jjzk5pYVjDJq3a9B0gNx/VAbNkZOIoSaKXOdVSi7Yc8NAF3t7URY5uLyHgQhO2IMBICRNHyvGLB1CMUZD7CvAa6v5CeQAoD5S/ic5qv0qDE0ABgXMF5lpKcgPgANecB7FUZiC9Y1+PkQ49VFuJBAcNRIh4K8dfpWBqipOTmBAAJlxYCQS7/ECQTUqSneBcBLDAC0CopxK/D1P4JN8wBoOe39PQCZC8qZ+p1QSF/Tb4dC+J5+G4BM1C+9J1kAztC/7mXLxmE0K6E2FmUA0Hn6tUUhUx4JJmo6Q78tYN0ALvMuoCcWbPxiQ08s2FNanAB2x6osEg0iMLO/6ZUMJsOGSQ7gQtmwbGj4XtK4XJiWy0QmGeBnAOBiAHqh/t0GeLkWAF2qf6tllp/8d6KXuv0t/18LgC4GwOu1kUdPzL1BA7gWAF0MgB369VhKeIxEj5JiPkGy+Ke2OOTkxQQyCLjGhhEw8QJyE4huBqBOu4DMBCBczHwOAK26KAyA5xVuZADY7f4QIWscwtMMoHyWU5ftBUUyreNlYuVsdSe0/Uc8zwCrIqShgefZH/i3iZ2Njzn60Z/e99vXk/VTsH1NEwNQc3hvA3i2exEm68dY+5pnNa6rZBPtn9MsBNxoTzVHiZOCkHQjqjvSpwn9y3oVamSSJx9PMGquo0OTPPmMDBhdQ/Tb18+7UWeb4KMZZnODKA+FYu9/Dc8RzaapNIgivU6dnVscmKSm+1wvaoEtR6Hk3+zZcRBCtlUn0iN1SaeSLWflsV2CfPsXtT+NeAUChzTl1tRcKIBipVAAsDsNeAJgz1yAY8tbXGzy7XaLfVYNBwBtGKyKtdOS7NNYe6W754YC+vHfsbkQai4VtTaKbgYbC+cYK4XGt7oSD6Lo9ty2P+VnLg1PZLTw4DatkfzqtbGDAYyBfTIoiVCHVnFBGNO/ZMPRqKld612SHq3T8qbS6GcFP3swlbcS0oUeiBYNODBOv290HyJSzIPSVwjQWiNUyUf7NKmlRGg1Gsma23uK8ZWuOHGEFp2KQ8hpoMSZM3QoRWyrrQiYGi8dIDAMpw6Gcq08zmXRsZSaV/n9sjo+TOlIW03ELRHmPczdI3GduAu2BPqYt83yXcicUePMUaQOfGQ08/R7ZGD4G59vfewkcNW3buEN3LMw4Lna218cIol+85vLIxXvs43Wdx4/+clP/rr8A4x3IRw1+/uTAAAAAElFTkSuQmCC",
			chome = "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAMAAAD04JH5AAAAkFBMVEX///////////////////////////////8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAYmdRIAAAAMHRSTlMA/M8vsExvjwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAInKltAAADR0lEQVR42u1b6ZrCIAyUnO//xqtVK1ICtBxVl/m37dcyyeSCrpfLxMTERB2Q8czlGZxzxKdZT+4OPdH8O+gMHdT5kOHrk3vHYBkQXAgYKQO7GOQM+Rk9LQbFouf+xe0yWAbP/bTJxwGxKLHFdJwMFI85XwYelH1slcWOMjAkwo02sdFTfkrf7pMNmnOyL5D0672pMKN+gVDYe6VXPoppGtplkrtkf7C+gtihIt2zfwmM0NfSOh/t9OIoq9YyqGmQmiHfUgZTfn8QSMqAreSX1FAGnB4a6rM/bD6bgSwhA7co/hi/A2SGvFQHgl38yVtUS2SguuIfZj+8Wca2pVoRCFzgftxQTcjArYq/Rq6LLQMdCwS7klD0upcutgzaoPev8m8sVbPyvMiV1iSErPyRV5XIUNYaOC+/ZHhXySBZ+c2U0oJsoPLwA6P4Sgn5kCSXVgQzpaXoeVsG7w4XPW/Ir+UeVNM2za8PHI1jkD0d1B4SjHz01o+PXmV5bGcdp0c1zo1esr+O645A4Ezv3dPPXk4InWa3BrFGr2NbLbFMVeOGGvLL0fH65W01qEF0fYq2GKoaqCge0r4LOM72mVEHRzo2WidujYWo/Fo92KthWKiBpGaMqq3N6oR3Kx5Xw9ygyuSLxmK0hVNAALZBAc3OOdiZkod/y6ZctDligNAJmxiA9wvS+LgtHBfZWQYDI6KA60bgqqnIWo0xc/zfhYDxduhKgKIvf8svPIEAJo4bQDsQAE4dqQTTMPbwAF6YkhsUJgAgwZckjQiApzmLSMHn5n4E9pXPXyFAH0Lg8nsEro2DFyCOJICiSteMjVVXUDQJUCMCRmdJHUU1JSAuB2xIQK0KlQJ1JZB3QCTYoCeBa/uA3H9SdCCgquKlH94hRhC0JwDJpwYQoORT3JOATgL/jADtI4ADCNBxAtqQAOwjQP+HAJwtwSTw2QRkEhhGQNoR0EOF6LcJlLTjTyXAk8BvEDiyL8BvJIC/RcA1JMCp1o7jPICPjfmyK+fb+a+IPj+FkD4hyw7+kAcep6t0B6zwDyLcPmDlT0hqAd9FwPjKUgOq/hnPUAfcvvlWU3gG7i2M9cgn6OUo+pZfa1aZWE7MAlwmJiYmyvAHPl4dJH5joVIAAAAASUVORK5CYII=",
			cworld = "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",
			csea = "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",
			ctools = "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",
			cmoon = "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAMAAAD04JH5AAAAkFBMVEX///////////////////////////////8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAYmdRIAAAAMHRSTlMA/dAur1CRbwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAyz+/3AAADmUlEQVR42u1bXVfsIAxcyNf//8e3Xt1KK5RAmfQcjzz44K5mSCYhwPB6/Y2/MTtITJXzNlLafrCyBho33cyeRtaomVeMb+YtaOpcs56SUoR5aVhPWSLMW8P6Nv0Q86k55JHZM7/dHxB9OZnPbPTSLyABzOdTxP+7nMPCr6d0//R4mH3K1XTjKP9bPdvD4q/1YmNB/C/dX5Z6+vod2r60at0XLouzfyz1QQSQ1kr3/iDO/snVMQGQ5kprIQEo7FM9MyTIPjcqA7YEU7vTeDsAWwJyu9OxCAdw0/87Ngqp/9wkh4YQMLfBSQgBqMnOHBIAeT0SAbpstRVPQb7cauAjYOnKRkAE8uVex+A5oNd7PUZTgNJ1kDOaAny92SQ0BXoOEHQr1HHAG4A85YB3EhA6BaTzBXQNyJ0QZfQybB2EGR0BegjAu9vkXowYHAF5CkA/AmAAjjMXKAfIseVkZB1wUAC7GntOfaAdoefYzZCrYXas9ch9ISXH7ATYFHs4uKNEtuPXBANeD6jLu8ADanYBMBwJfAAEd0SbfWdvuDuq5APAsBg4ARgsD5wAcDHwAlBUDJwkdLTOqD0BmobszXADuUDdJSZjipE/vzRB7gv8nqUMqQXkn5cmCA+z/79mSBDYzy1JiEzQgchyAmSCDVR5SgDthIwE1hKABkMFRgEIdIhZeT0CG0rv74s9ptVaAbp5tQq6qhi43PZKc6hFbRpWl+iMMik3iaXj+pZRLRtpzW97bs0obIbUfFZ3NA17tBSZJKMhXRgvqfEHlVN2QRBuLzo0UV34KCqVrh7zstzwhEBQUlVqVtWiFnpM69xb07zWbvNDBcT33C/rLU9ltlQUvqwmtMuPzxibtYsmVZpNtWmuf5D7qT3achqngSGIdbYudz7KUB1bULmxxNAlhqzkkuDoPbEu1WXfmwiWdveKs9mZ3vt80D7/TAfXcfAhE+613UREU2cQ5SIngJNAGhKSyuuRjo9vtlu3O86CiGsQyKhHy3VeF4qTbUrQy8uk6TYlKbz7fGK2ttKaFxRFt2B3VO2zTriV0Udd/cwesGgT5jZwfOsliywgss2/JTr0afMcOrd7Tghkyx4h/ex5Tbp9yfFveP0DHxVqv8Dj5W+wSNNV270v/2Ufsngxq0H4bLo3ILo/OkS+gKOhrnv18dEcBF5+vUn9xr/gCEjo4XMDGyFfXHatyzNvTjsVAoCCy6z/KAxRtv/Gbxv/AEvoFDaDdecuAAAAAElFTkSuQmCC"
		}
		local ABC = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
		local VAL = {}
		for i = 1, #ABC do VAL[string.byte(ABC, i)] = i - 1 end
		local function decode(s)
			local out, acc, bits = {}, 0, 0
			for i = 1, #s do
				local v = VAL[string.byte(s, i)]
				if v then
					acc = acc * 64 + v
					bits = bits + 6
					if bits >= 8 then
						bits = bits - 8
						local div = 2 ^ bits
						out[#out + 1] = string.char(math.floor(acc / div))
						acc = acc % div
					end
				end
			end
			return table.concat(out)
		end
		local slot = { leviathan = "leviathan", fish = "fishLogo", shop = "shopLogo", beli = "beli", frag = "frag",
			volcano = "volcanoLogo", mirage = "mirageLogo", race = "raceLogo", kitsune = "kitsuneLogo", fruit = "fruitLogo",
			tfarm = "tfarm", tgauge = "tgauge", tlayers = "tlayers", trepeat = "trepeat", chome = "chome", cworld = "cworld", csea = "csea", ctools = "ctools", cmoon = "cmoon",
			wave1 = "wave1", wave2 = "wave2", wave3 = "wave3", shield = "dungeonLogo", portal = "teleLogo" }
		if maker and writefile then
			pcall(function()
				if makefolder and isfolder then
					if not isfolder("MoonHub") then makefolder("MoonHub") end
					if not isfolder("MoonHub/icons") then makefolder("MoonHub/icons") end
				end
			end)
			for name, b64 in pairs(FILES) do
				pcall(function()
					local path = "MoonHub/icons/" .. name .. "_v2.png"
					writefile(path, decode(b64))
					local asset = maker(path)
					if type(asset) == "string" and asset ~= "" then IC[slot[name]] = asset end
				end)
			end
		end
	end
	IC.logos = { [IC.frag] = true, [IC.beli] = true }   -- coloured pictures: the theme does not tint them
	IC.big = {}
	for _, k in ipairs({ "leviathan", "fishLogo", "shopLogo", "volcanoLogo", "mirageLogo", "raceLogo", "kitsuneLogo", "fruitLogo", "tfarm", "tgauge", "tlayers", "trepeat", "csea", "wave1", "wave2", "wave3", "dungeonLogo", "teleLogo" }) do
		if string.sub(tostring(IC[k]), 1, 13) ~= "rbxassetid://" or k == "leviathan" or k == "fishLogo" or k == "shopLogo" then IC.big[IC[k]] = true end
	end
	IC.fruit, IC.sea, IC.volcano, IC.moon, IC.swords, IC.gear = IC.heart, IC.wifi, IC.flame, IC.cloud, IC.repeatI, IC.settings
	local ROWIC = { sea = IC.wifi, volcano = IC.flame, fruit = IC.heart, swords = IC.repeatI, dice = IC.star, bone = IC.layers, egg = IC.star,
		dragon = IC.flame, boat = IC.wifi, haki = IC.shield, boss = IC.crown, boltE = IC.rocket, cake = IC.star }
	local RULES = {
		{ "menu key", "keyboard" }, { "keyboard", "keyboard" }, { "key", "key" }, { "cooldown", "hourglass" }, { "next spin", "hourglass" }, { "time", "clock" },
		{ "fast attack", "rocket" }, { "hyper", "rocket" }, { "attack", "rocket" }, { "click", "finger" }, { "speed", "gauge" }, { "stat", "gauge" },
		{ "haki", "haki" }, { "armament", "haki" }, { "buso", "haki" }, { "observation", "eye" }, { "instinct", "eye" }, { "v3", "sun" }, { "v4", "power" },
		{ "dragon", "dragon" }, { "lava", "volcano" }, { "volcan", "volcano" }, { "golem", "volcano" }, { "bone", "bone" }, { "egg", "egg" }, { "magnet", "volcano" }, { "island", "volcano" }, { "prehistoric", "volcano" }, { "dough", "cake" }, { "cake", "cake" }, { "tyrant", "boltE" },
		{ "boat", "boat" }, { "sail", "boat" }, { "sea", "sea" }, { "zone", "sea" }, { "terror", "sea" }, { "shark", "sea" },
		{ "gacha", "dice" }, { "random fruit", "dice" }, { "fruit", "fruit" }, { "store", "save" }, { "collect", "finger" }, { "sniper", "star" }, { "buy", "star" },
		{ "elite", "boss" }, { "boss", "boss" }, { "priority", "layers" }, { "bring", "layers" }, { "height", "layers" },
		{ "weapon", "wrench" }, { "tool", "wrench" }, { "afk", "power" }, { "farm", "swords" }, { "mob", "swords" }, { "quest", "swords" }, { "level", "swords" },
		{ "theme", "palette" }, { "color", "palette" }, { "accent", "palette" }, { "font", "code" }, { "text", "code" }, { "blur", "eye" }, { "glass", "eye" },
		{ "transparen", "eye" }, { "opacity", "eye" }, { "scale", "monitor" }, { "size", "monitor" }, { "round", "monitor" }, { "anim", "rocket" },
		{ "notif", "bell" }, { "reset", "refresh" }, { "status", "cpu" }, { "plan", "crown" },
	}
	local function autoIcon(text)
		local s = string.lower(text or "")
		for _, r in ipairs(RULES) do
			if string.find(s, r[1], 1, true) then return ROWIC[r[2]] or IC[r[2]] end
		end
	end

	-- ---------------------------------------------------------------- saved settings
	local FOLDER = "MoonHub"
	local OLDFILE = FOLDER .. "/Main_V2.json"
	local FILE = FOLDER .. "/Main_V2_" .. tostring(LP.UserId) .. ".json"   -- every account keeps its own settings
	local FS = (writefile and readfile and isfile) and true or false
	-- the saved settings of every account that used the hub: { { label =, path =, id = }, ... }
	function L.AccountFiles()
		local out = {}
		pcall(function()
			if not (listfiles and isfolder and isfolder(FOLDER)) then return end
			for _, pth in ipairs(listfiles(FOLDER)) do
				local id = string.match(pth, "Main_V2_(%d+)%.json$")
				if id then
					local nm
					pcall(function() local d = HttpService:JSONDecode(readfile(pth)) nm = d and d._AccName end)
					out[#out + 1] = { id = id, path = pth, label = (nm and tostring(nm) or "Account") .. " (" .. id .. ")" .. (id == tostring(LP.UserId) and " - this account" or "") }
				end
			end
		end)
		table.sort(out, function(a, b) return a.label < b.label end)
		return out
	end
	function L.Load()
		if not FS then return end
		pcall(function()
			if makefolder and isfolder and not isfolder(FOLDER) then makefolder(FOLDER) end
			local src = isfile(FILE) and FILE or (isfile(OLDFILE) and OLDFILE or nil)   -- the first run of an account starts from the old shared file
			if src then
				local t = HttpService:JSONDecode(readfile(src))
				if type(t) == "table" then for k, v in pairs(t) do L.Flags[k] = v end end
				-- the new interface is the default: the old saved choice of the classic window is dropped once
				if L.Flags.UIStyle == "Old UI (Fluent)" then L.Flags.UIStyle = "New UI" end
			end
		end)
	end
	local saving = false
	function L.Save()
		if not FS or saving then return end
		saving = true
		task.delay(0.5, function()
			saving = false
			pcall(function()
				if makefolder and isfolder and not isfolder(FOLDER) then makefolder(FOLDER) end
				L.Flags._AccName = LP.Name
				writefile(FILE, HttpService:JSONEncode(L.Flags))
			end)
		end)
	end

	-- ---------------------------------------------------------------- root gui
	local gui = New("ScreenGui", { Name = "MoonHubV2_" .. tostring(math.random(1000, 9999)), ResetOnSpawn = false, DisplayOrder = 9998, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling })
	pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
	local okP = pcall(function() gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") end)
	if not okP or not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end
	L.Gui = gui

	-- ---------------------------------------------------------------- toasts
	local toastHolder = New("Frame", { AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -16, 1, -16), Size = UDim2.fromOffset(280, 300), BackgroundTransparency = 1 }, gui)
	New("UIListLayout", { Padding = UDim.new(0, 8), VerticalAlignment = Enum.VerticalAlignment.Bottom, HorizontalAlignment = Enum.HorizontalAlignment.Right, SortOrder = Enum.SortOrder.LayoutOrder }, toastHolder)
	local FL = nil
	function L.Notify(title, msg, dur)
		if L.Flags.Notify == false then return end
		if FL then
			pcall(function() FL.lib:Notify({ Title = tostring(title), Content = tostring(msg), Duration = dur or 4 }) end)
			return
		end
		local t = New("CanvasGroup", { Size = UDim2.fromOffset(270, 58), BackgroundColor3 = C.bg, BackgroundTransparency = 0.05, GroupTransparency = 1 }, toastHolder)
		Corner(t, 12)
		Stroke(t, C.accent, 1, 0.7)
		local tbar = New("Frame", { Size = UDim2.new(0, 3, 1, -20), Position = UDim2.fromOffset(8, 8), BackgroundColor3 = C.accent, BorderSizePixel = 0 }, t)
		Corner(tbar, 2)
		Text(t, title, 20, 8, 240, 16, 13, C.text, FB)
		Text(t, msg, 20, 27, 240, 18, 11, C.dim, FR)
		-- time bar: shrinks while the toast is on screen
		local life = New("Frame", { Position = UDim2.new(0, 10, 1, -5), Size = UDim2.new(1, -20, 0, 2), BackgroundColor3 = C.accent, BackgroundTransparency = 0.35, BorderSizePixel = 0 }, t)
		Corner(life, 1)
		do
			local low = string.lower(tostring(title) .. " " .. tostring(msg))
			local tone
			if string.find(low, "could not", 1, true) or string.find(low, "cannot", 1, true) or string.find(low, "not found", 1, true) or string.find(low, "failed", 1, true) or string.find(low, "locked", 1, true) or string.find(low, "error", 1, true) or string.find(low, "taking damage", 1, true) then
				tone = Color3.fromRGB(240, 90, 100)
			elseif string.find(low, "saved", 1, true) or string.find(low, "loaded", 1, true) or string.find(low, "copied", 1, true) or string.find(low, "resumed", 1, true) or string.find(low, "deleted", 1, true) or string.find(low, "imported", 1, true) then
				tone = Color3.fromRGB(80, 210, 140)
			elseif string.find(low, "appeared", 1, true) or string.find(low, "spawned", 1, true) or string.find(low, "full moon", 1, true) or string.find(low, "is open", 1, true) then
				tone = Color3.fromRGB(255, 190, 80)
			end
			if tone then tbar.BackgroundColor3 = tone life.BackgroundColor3 = tone end
		end
		local pop = New("UIScale", { Scale = 0.86 }, t)
		tw(pop, 0.45, { Scale = 1 }, Enum.EasingStyle.Back)
		tw(t, 0.35, { GroupTransparency = 0 }, Enum.EasingStyle.Sine)
		if Style.anim then pcall(function() TweenService:Create(life, TweenInfo.new(dur or 4, Enum.EasingStyle.Linear), { Size = UDim2.new(0, 0, 0, 2) }):Play() end) end
		task.delay(dur or 4, function()
			pcall(function()
				tw(t, 0.4, { GroupTransparency = 1 }, Enum.EasingStyle.Sine)
				task.wait(0.45)
				t:Destroy()
			end)
		end)
	end

	-- ---------------------------------------------------------------- window
	local WW, WH = 760, 500
	local win = New("CanvasGroup", {
		Name = "Window", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(WW, WH),
		BackgroundColor3 = C.bg, BackgroundTransparency = 0.06, GroupTransparency = 1, Visible = false, Active = true,
	}, gui)
	local winCorner = Corner(win, 16)
	local winStroke = Stroke(win, C.white, 1.4, 0.35)
	do   -- border fades from the theme color into the background
		local edge = New("UIGradient", { Rotation = 55, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.5, 0.82), NumberSequenceKeypoint.new(1, 0.35) }) }, winStroke)
		L.bind(function() edge.Color = ColorSequence.new(C.accent, C.accent2) end)
	end
	-- subtle top sheen as a child frame (a gradient directly on a CanvasGroup would tint every child)
	local sheen = New("Frame", { Name = "Sheen", Size = UDim2.fromScale(1, 1), BackgroundColor3 = C.accent, BackgroundTransparency = 0, BorderSizePixel = 0, Active = false, ZIndex = 0 }, win)
	New("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.9), NumberSequenceKeypoint.new(0.6, 1), NumberSequenceKeypoint.new(1, 1) }) }, sheen)
	L.bind(function() sheen.BackgroundColor3 = C.accent end)
	local wscale = New("UIScale", { Scale = 1 }, win)
	local function fit()
		local cam = WS.CurrentCamera
		if not cam then return end
		local v = cam.ViewportSize
		wscale.Scale = math.clamp(math.min((v.X - 20) / WW, (v.Y - 20) / WH), 0.5, 1) * (L.UserScale or 1)
	end
	fit()
	if WS.CurrentCamera then WS.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fit) end
	L.Window, L.Scale, L.Fit = win, wscale, fit
	L.rowCorners = {}
	L.cards = {}

	-- left rail (categories)
	local side = New("Frame", { Size = UDim2.fromOffset(76, WH), BackgroundColor3 = C.side, BackgroundTransparency = 0.4, BorderSizePixel = 0 }, win)
	New("Frame", { Position = UDim2.fromOffset(76, 0), Size = UDim2.fromOffset(1, WH), BackgroundColor3 = C.white, BackgroundTransparency = 0.93, BorderSizePixel = 0 }, win)

	local logo = New("Frame", { Position = UDim2.fromOffset(21, 12), Size = UDim2.fromOffset(34, 34), BackgroundColor3 = C.white, BorderSizePixel = 0 }, side)
	Corner(logo, 10)
	local logoGrad = Grad(logo, C.accent, C.accent2, 45)
	L.bind(function() logoGrad.Color = ColorSequence.new(C.accent, C.accent2) end)
	local logoLetter = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }, logo)
	drawSymbol(logoLetter, "moon", C.white, 34)
	local logoImg = New("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Crop, Visible = false }, logo)
	Corner(logoImg, 10)
	local LOGO_B64 = [==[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]==]
	local function b64dec(data)
		local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
		local map = {}
		for i = 1, 64 do map[string.sub(chars, i, i)] = i - 1 end
		local out, bits, nbits = {}, 0, 0
		for i = 1, #data do
			local v = map[string.sub(data, i, i)]
			if v then
				bits = bits * 64 + v
				nbits = nbits + 6
				if nbits >= 8 then
					nbits = nbits - 8
					local p = 2 ^ nbits
					local byte = math.floor(bits / p)
					bits = bits - byte * p
					out[#out + 1] = string.char(byte)
				end
			end
		end
		return table.concat(out)
	end
	pcall(function()
		local maker = getcustomasset or getsynasset
		local path = FOLDER .. "/Main_logo.jpg"
		if FS and maker then
			if makefolder and isfolder and not isfolder(FOLDER) then makefolder(FOLDER) end
			if not isfile(path) then writefile(path, b64dec(LOGO_B64)) end
			if isfile(path) then
				logoImg.Image = maker(path)
				logoImg.Visible, logoLetter.Visible = true, false
			end
		end
	end)
	Text(win, "Moon Hub", 90, 10, 88, 20, 17, C.text, FB)
	Text(win, L.Version, 178, 14, 40, 14, 10, C.dim, FM)
	local planTag = Text(win, "", 90, 32, 140, 14, 10, C.dim, FB)
	L.PlanTag = planTag
	-- categories go down the rail, the tabs of the open category are pills at the top
	local function strip(parent, x, y, w, h, dir)
		local f = New("ScrollingFrame", { Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = UDim2.new(), ClipsDescendants = true, ScrollingDirection = dir }, parent)
		if dir == Enum.ScrollingDirection.X then
			f.InputChanged:Connect(function(i)
				if i.UserInputType == Enum.UserInputType.MouseWheel then
					f.CanvasPosition = Vector2.new(math.max(0, f.CanvasPosition.X - i.Position.Z * 60), 0)
				end
			end)
		end
		return f
	end
	local groupHolder = strip(side, 6, 56, 64, WH - 56 - 62, Enum.ScrollingDirection.Y)
	local tabHolder = strip(win, 88, 58, WW - 98, 38, Enum.ScrollingDirection.X)
	local hl = New("Frame", { Size = UDim2.fromOffset(80, 34), BackgroundColor3 = C.white, BackgroundTransparency = 0.45, BorderSizePixel = 0, Visible = false }, tabHolder)
	Corner(hl, 17)
	local hlGrad = Grad(hl, C.accent, C.accent2, 0)
	local hlStroke = Stroke(hl, C.accent, 1.5, 0)
	L.bind(function()
		hlGrad.Color = ColorSequence.new(C.accent, C.accent2) hlStroke.Color = C.accent
		if L.Current then L.PaintIcon(L.Current.icon, C.text) end
		if L.relayout then L.relayout() end
	end)

	-- user card + version
	local card = New("Frame", { Position = UDim2.fromOffset(12, WH - 58), Size = UDim2.fromOffset(52, 52), BackgroundColor3 = C.white, BackgroundTransparency = 0.94, BorderSizePixel = 0, ClipsDescendants = true }, side)
	Corner(card, 12)
	local cardStroke = Stroke(card, C.white, 1, 0.92)
	-- Discord nameplate (collectible) as the background of the card, with a shade so the text stays readable
	local cPlate = New("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Crop, ImageTransparency = 0.05, Visible = false, ZIndex = 1 }, card)
	Corner(cPlate, 12)
	local cShade = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45, BorderSizePixel = 0, Visible = false, ZIndex = 2 }, card)
	Corner(cShade, 12)
	New("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0.55), NumberSequenceKeypoint.new(1, 0.9) }) }, cShade)
	local av = New("ImageLabel", { Position = UDim2.fromOffset(9, 10), Size = UDim2.fromOffset(32, 32), BackgroundColor3 = C.off, BackgroundTransparency = 0.3, Image = "", BorderSizePixel = 0, ScaleType = Enum.ScaleType.Crop, ZIndex = 3 }, card)
	Corner(av, 16)
	task.spawn(function()
		local okT, img = pcall(function() return Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100) end)
		if okT and not (L.Card and L.Card.fixed) then av.Image = img end
	end)
	-- avatar decoration (the frame Discord draws around the photo)
	local cDeco = New("ImageLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(25, 26), Size = UDim2.fromOffset(40, 40), BackgroundTransparency = 1, Image = "", Visible = false, ZIndex = 5 }, card)
	local dot = New("Frame", { Position = UDim2.fromOffset(32, 33), Size = UDim2.fromOffset(10, 10), BackgroundColor3 = C.good, BorderSizePixel = 0, ZIndex = 6 }, card)
	Corner(dot, 5)
	Stroke(dot, C.side, 1.8, 0)
	-- Discord font (gg sans is not in Roblox: BuilderSans is the closest one)
	local DFN, DFM, DFS = Enum.Font.BuilderSansBold, Enum.Font.BuilderSansMedium, Enum.Font.BuilderSans
	local cardName = Text(card, LP.DisplayName, 50, 8, 100, 17, 13, C.text, DFN)
	cardName.ZIndex = 4
	local cardSub = Text(card, "@" .. LP.Name, 50, 26, 104, 15, 11, C.dim, DFM)
	cardSub.ZIndex = 4
	cardName.Visible, cardSub.Visible = false, false   -- the rail only has room for the photo; click it for the full profile
	-- server tag (guild tag) chip, right after the name
	local cTag = New("Frame", { Position = UDim2.fromOffset(100, 9), Size = UDim2.fromOffset(40, 15), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45, BorderSizePixel = 0, Visible = false, ZIndex = 4 }, card)
	Corner(cTag, 5)
	local cTagStroke = Stroke(cTag, C.white, 1, 0.75)
	local cTagIcon = New("ImageLabel", { Position = UDim2.fromOffset(4, 2), Size = UDim2.fromOffset(11, 11), BackgroundTransparency = 1, Image = "", Visible = false, ZIndex = 5 }, cTag)
	local cTagTx = Text(cTag, "", 4, 0, 32, 15, 10, C.text, DFN, Enum.TextXAlignment.Center)
	cTagTx.ZIndex = 5
	L.Card = { name = cardName, sub = cardSub, avatar = av, deco = cDeco, plate = cPlate, shade = cShade, tag = cTag, tagText = cTagTx, tagIcon = cTagIcon, tagStroke = cTagStroke, stroke = cardStroke, dot = dot, font = DFN, fontM = DFM }
	function L.Card.layout()
		local hasTag = cTag.Visible
		local txt = cTagTx.Text
		local w = 0
		pcall(function() w = game:GetService("TextService"):GetTextSize(txt, 10, DFN, Vector2.new(200, 15)).X end)
		local iconW = cTagIcon.Visible and 13 or 0
		local tw = math.clamp(w + iconW + 9, 18, 54)
		cTag.Size = UDim2.fromOffset(tw, 15)
		cTag.Position = UDim2.fromOffset(152 - tw, 9)
		cTagIcon.Position = UDim2.fromOffset(4, 2)
		cTagTx.Position = UDim2.fromOffset(4 + iconW, 0)
		cTagTx.Size = UDim2.fromOffset(tw - 8 - iconW, 15)
		cardName.Size = UDim2.fromOffset((hasTag and (152 - tw - 50 - 4) or 100), 17)
		cardSub.Size = UDim2.fromOffset(104, 15)
	end
	L.Card.btn = New("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 9 }, card)
	do
		local cScale = New("UIScale", { Scale = 1 }, card)
		L.Card.btn.MouseEnter:Connect(function() tw(cScale, 0.18, { Scale = 1.03 }, Enum.EasingStyle.Back) tw(cardStroke, 0.18, { Transparency = 0.6 }) end)
		L.Card.btn.MouseLeave:Connect(function() tw(cScale, 0.18, { Scale = 1 }) tw(cardStroke, 0.18, { Transparency = 0.92 }) end)
		L.Card.btn.MouseButton1Down:Connect(function() tw(cScale, 0.08, { Scale = 0.97 }) end)
		L.Card.btn.MouseButton1Up:Connect(function() tw(cScale, 0.12, { Scale = 1.03 }) end)
	end
	L.Win = win

	-- top bar
	local bar = New("Frame", { Size = UDim2.fromOffset(WW, 58), BackgroundTransparency = 1, Active = true }, win)
	local function barBtn(txt, xOff, hover)
		local b = New("TextButton", { Position = UDim2.new(1, xOff, 0, 16), Size = UDim2.fromOffset(26, 26), BackgroundTransparency = 1, Text = txt, Font = FM, TextSize = 20, TextColor3 = C.dim, AutoButtonColor = false }, bar)
		b.MouseEnter:Connect(function() tw(b, 0.15, { TextColor3 = hover or C.text }) end)
		b.MouseLeave:Connect(function() tw(b, 0.15, { TextColor3 = C.dim }) end)
		return b
	end
	local btnClose = barBtn("\u{00D7}", -40, C.bad)
	local btnMin = barBtn("\u{2013}", -72)

	local search = New("Frame", { Position = UDim2.fromOffset(244, 13), Size = UDim2.fromOffset(WW - 244 - 88, 32), BackgroundColor3 = C.white, BackgroundTransparency = 0.94, BorderSizePixel = 0 }, bar)
	Corner(search, 16)
	local searchStroke = Stroke(search, C.white, 1, 0.9)
	local mg = New("Frame", { Position = UDim2.fromOffset(14, 10), Size = UDim2.fromOffset(10, 10), BackgroundTransparency = 1 }, search)
	Corner(mg, 5)
	Stroke(mg, C.dim, 1.5, 0)
	New("Frame", { Position = UDim2.fromOffset(22, 21), Size = UDim2.fromOffset(6, 1.6), Rotation = 45, BackgroundColor3 = C.dim, BorderSizePixel = 0 }, search)
	local box = New("TextBox", {
		Position = UDim2.fromOffset(36, 0), Size = UDim2.new(1, -44, 1, 0), BackgroundTransparency = 1, Text = "", PlaceholderText = "Search everything...",
		PlaceholderColor3 = C.dim, TextColor3 = C.text, Font = FM, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false,
	}, search)
	box.Focused:Connect(function() tw(searchStroke, 0.2, { Transparency = 0.5, Color = C.accent }) end)
	box.FocusLost:Connect(function() tw(searchStroke, 0.2, { Transparency = 0.9, Color = C.white }) end)

	-- dragging
	do
		local drag, ds, sp
		bar.InputBegan:Connect(function(i)
			if Style.lockDrag then return end
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				drag, ds, sp = true, i.Position, win.Position
				i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then drag = false end end)
			end
		end)
		UIS.InputChanged:Connect(function(i)
			if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				local d = i.Position - ds
				win.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
			end
		end)
	end

	-- pages
	local pages = New("Frame", { Position = UDim2.fromOffset(86, 100), Size = UDim2.fromOffset(WW - 96, WH - 100 - 10), BackgroundTransparency = 1, ClipsDescendants = true }, win)

	-- floating help shown by the "?" of an option
	local tip = New("TextLabel", { Visible = false, BackgroundColor3 = C.bg, BackgroundTransparency = 0.02, BorderSizePixel = 0, Font = FM, TextSize = 12, TextColor3 = C.text, TextWrapped = true, Text = "", ZIndex = 60, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top }, win)
	Corner(tip, 8)
	local tipStroke = Stroke(tip, C.accent, 1, 0.45)
	New("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 7) }, tip)
	local tipOwner
	local function hideTip(owner)
		if owner == nil or owner == tipOwner then tip.Visible, tipOwner = false, nil end
	end
	local function showTip(btn, text)
		local sc = math.max(0.1, wscale.Scale)
		local h = 30
		pcall(function() h = game:GetService("TextService"):GetTextSize(text, 12 + Style.textAdd, Enum.Font.GothamMedium, Vector2.new(244, 1000)).Y + 16 end)
		local rel = (btn.AbsolutePosition - win.AbsolutePosition) / sc
		local x = math.clamp(rel.X - 20, 6, WW - 266)
		local y = rel.Y + 20
		if y + h > WH - 6 then y = rel.Y - h - 4 end
		tip.Position, tip.Size, tip.Text = UDim2.fromOffset(x, y), UDim2.fromOffset(260, h), text
		tip.BackgroundColor3, tip.TextColor3, tipStroke.Color = C.bg, C.text, C.accent
		tip.Visible, tipOwner = true, btn
	end

	-- ---------------------------------------------------------------- tabs
	-- q = the search that is active ("" = none): only the rows that matched it (r.hit, set by runSearch) stay on the page
	local function filterRows(tab, q)
		q = q or ""
		local searching = q ~= ""
		local anyHit = (tab.hits or 0) > 0
		for _, r in ipairs(tab.rows) do
			if not searching then
				r.frame.Visible = not (r.sec ~= nil and r.sec.collapsed == true)
			else
				r.frame.Visible = (r.hit == true) or (not anyHit and tab.nameHit == true)
			end
		end
		for _, s in ipairs(tab.sections) do
			local any = false
			for _, r in ipairs(s.items) do if r.frame.Parent and r.frame.Visible then any = true break end end
			s.card.Visible = any
			if s.head then s.head.Visible = not searching end
			s.holder.Visible = (not searching) or any
		end
	end

	local function select(tab, instant)
		if L.Current == tab and not instant then return end
		local prev = L.Current
		L.Current = tab
		hideTip()
		if (L.SearchQ or "") == "" then box.Text = "" end   -- a search in progress stays typed while you move between the tabs it found
		if prev then
			prev.page.Visible = false
			prev.label.TextColor3 = C.accent:Lerp(Color3.new(1, 1, 1), 0.5) L.PaintIcon(prev.icon, C.text)
			filterRows(prev, "")
		end
		tab.label.TextColor3 = C.text L.PaintIcon(tab.icon, C.text)
		if tab.group then tab.group.last = tab end
		L.relayout()
		tab.page.Position = UDim2.fromOffset(0, instant and 0 or 10)
		tab.page.Visible = true
		if not instant then tw(tab.page, 0.2, { Position = UDim2.fromOffset(0, 0) }) end
		filterRows(tab, L.SearchQ or "")
		-- keep the picked tab inside the visible part of the row
		task.defer(function()
			local view = tabHolder.AbsoluteWindowSize.X / math.max(0.1, wscale.Scale)
			local x0, w = tab.x or 0, tab.w or 0
			local cp = tabHolder.CanvasPosition.X
			if x0 < cp then cp = x0 elseif view > 0 and x0 + w > cp + view then cp = x0 + w - view end
			tabHolder.CanvasPosition = Vector2.new(math.max(0, cp), 0)
		end)
	end

	function L.SelectTab(name)
		for _, tb in ipairs(L.Tabs) do
			if string.lower(tb.name) == string.lower(tostring(name)) then select(tb) return true end
		end
		return false
	end

	local lastGroup = nil
	L.Groups = {}
	local TS = game:GetService("TextService")
	local function textW(t, size)
		local w = #t * size * 0.62
		pcall(function() w = TS:GetTextSize(t, size + Style.textAdd, Enum.Font.GothamBold, Vector2.new(1000, 40)).X end)
		return math.ceil(w)
	end
	-- lays the two navigation rows out again
	function L.relayout()
		local sq = (L.SearchQ or "") ~= ""
		local cur = L.Current
		local open = (cur and cur.group) or L.Groups[1]
		local gy, x = 0, 0
		for _, g in ipairs(L.Groups) do
			-- while searching only the categories that hold a match stay
			local gv = true
			if sq then
				gv = false
				for _, tb in ipairs(g.tabs) do if tb.show then gv = true break end end
			end
			g.btn.Visible = gv
			if gv then
				g.btn.Position = UDim2.fromOffset(0, gy)
				gy = gy + 47
			end
			local on = g == open
			g.label.TextColor3 = on and C.text or C.dim
			L.PaintIcon(g.icon, on and C.accent or C.dim)
			g.btn.BackgroundColor3 = C.accent
			g.btn.BackgroundTransparency = on and 0.84 or 1
			for _, tb in ipairs(g.tabs) do
				local vis
				if sq then vis = tb.show == true else vis = g == open end
				tb.btn.Visible = vis
				if vis then
					local w = textW(tb.label.Text, 12) + 56
					tb.x, tb.w = x, w
					tb.btn.Position, tb.btn.Size = UDim2.fromOffset(x + 1, 1), UDim2.fromOffset(w, 34)
					tb.btn.BackgroundTransparency = (tb == cur) and 1 or 0.93
					if tb ~= cur then tb.label.TextColor3 = C.accent:Lerp(Color3.new(1, 1, 1), 0.5) end
					tb.label.Size = UDim2.fromOffset(w - 46, 34)
					x = x + w + 6
				end
			end
		end
		groupHolder.CanvasSize = UDim2.fromOffset(0, gy)
		tabHolder.CanvasSize = UDim2.fromOffset(x + 2, 0)
		if cur and cur.btn.Visible then
			hl.Visible = true
			hl.Position, hl.Size = UDim2.fromOffset((cur.x or 0) + 1, 1), UDim2.fromOffset(cur.w or 80, 34)
		else
			hl.Visible = false
		end
	end

	-- ---------------------------------------------------------------- search the whole script (forgives typing mistakes)
	local function norm(t) return (string.gsub(string.lower(tostring(t or "")), "[^%w%s]", " ")) end
	local function lev(a, b, mx)
		local la, lb = #a, #b
		if math.abs(la - lb) > mx then return mx + 1 end
		local prev, cur = {}, {}
		for j = 0, lb do prev[j] = j end
		for i = 1, la do
			cur[0] = i
			local rowMin = i
			local ca = string.byte(a, i)
			for j = 1, lb do
				local v = math.min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + ((ca == string.byte(b, j)) and 0 or 1))
				cur[j] = v
				if v < rowMin then rowMin = v end
			end
			if rowMin > mx then return mx + 1 end
			prev, cur = cur, prev
		end
		return prev[lb]
	end
	-- one typed word against a row: it is inside the text, or it is close (by a letter or two) to a word or to the start of one
	local function tokHit(tok, text, ws)
		if string.find(text, tok, 1, true) then return true end
		local n = #tok
		local tol = n <= 3 and 0 or (n <= 6 and 1 or 2)
		if tol == 0 then return false end
		for _, w in ipairs(ws) do
			if lev(tok, w, tol) <= tol then return true end
			if #w > n and (lev(tok, string.sub(w, 1, n), tol) <= tol or lev(tok, string.sub(w, 1, n + 1), tol) <= tol) then return true end
		end
		return false
	end
	local function rowMatches(toks, compact, rec)
		if not rec.nrm then
			rec.nrm = norm(rec.key)
			rec.ws = {}
			for w in string.gmatch(rec.nrm, "%S+") do rec.ws[#rec.ws + 1] = w end
			rec.cmp = (string.gsub(rec.nrm, "%s", ""))
		end
		if compact ~= "" and string.find(rec.cmp, compact, 1, true) then return true end
		for _, t in ipairs(toks) do
			if not tokHit(t, rec.nrm, rec.ws) then return false end
		end
		return true
	end
	local function runSearch(q)
		local qn = norm(q)
		local toks = {}
		for w in string.gmatch(qn, "%S+") do toks[#toks + 1] = w end
		local compact = (string.gsub(qn, "%s", ""))
		local active = #toks > 0
		L.SearchQ = active and q or ""
		for _, tb in ipairs(L.Tabs) do
			tb.hits, tb.nameHit = 0, false
			if active then
				for _, r in ipairs(tb.rows) do
					r.hit = rowMatches(toks, compact, r)
					if r.hit then tb.hits = tb.hits + 1 end
				end
				tb.nrec = tb.nrec or { key = tb.name }
				tb.nameHit = rowMatches(toks, compact, tb.nrec)
			end
			tb.show = active and (tb.hits > 0 or tb.nameHit) or false
			pcall(function() tb.label.Text = (active and tb.hits > 0) and (tb.name .. " (" .. tb.hits .. ")") or tb.name end)
		end
	end
	-- scrolling list with a search box, shared by Dropdown and Multi: at most 6 options show at once, the rest scrolls; from 6 options up there is a search box (it forgives typos too)
	local PICK_VIS, PICK_MIN = 6, 6
	local function pickerParts(r, y0)
		y0 = y0 or 56
		local sbox = New("TextBox", { Position = UDim2.fromOffset(12, y0), Size = UDim2.new(1, -24, 0, 28), BackgroundColor3 = C.white, BackgroundTransparency = 0.94, Text = "", PlaceholderText = "Search...",
			PlaceholderColor3 = C.dim, TextColor3 = C.text, Font = FM, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, BorderSizePixel = 0, Visible = false }, r)
		Corner(sbox, 8)
		New("UIPadding", { PaddingLeft = UDim.new(0, 10) }, sbox)
		local plist = New("ScrollingFrame", { Position = UDim2.fromOffset(12, y0), Size = UDim2.new(1, -24, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
			ScrollBarImageColor3 = C.accent, CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y }, r)
		local P = { box = sbox, list = plist }
		-- sets the size of the list for n options and returns the height the row needs when it is open (below its 54 px head)
		function P.geom(n)
			local sh = n >= PICK_MIN and 34 or 0
			sbox.Visible = sh > 0
			plist.Position = UDim2.fromOffset(12, y0 + sh)
			plist.Size = UDim2.new(1, -24, 0, math.min(n, PICK_VIS) * 30)
			return sh + math.min(n, PICK_VIS) * 30 + 8
		end
		function P.filter(order, btns)
			local qn = norm(sbox.Text)
			local toks = {}
			for w in string.gmatch(qn, "%S+") do toks[#toks + 1] = w end
			local compact = (string.gsub(qn, "%s", ""))
			local k = 0
			for _, v in ipairs(order) do
				local bt = btns[v]
				if bt then
					local show = #toks == 0 or rowMatches(toks, compact, { key = string.lower(tostring(v)) })
					bt.Visible = show
					if show then
						bt.Position = UDim2.fromOffset(0, k * 30)
						k = k + 1
					end
				end
			end
			plist.CanvasSize = UDim2.fromOffset(0, k * 30)
			plist.CanvasPosition = Vector2.new(0, 0)
		end
		return P
	end
	box:GetPropertyChangedSignal("Text"):Connect(function()
		runSearch(box.Text)
		L.relayout()
		local sq = L.SearchQ or ""
		if sq ~= "" and L.Current and not L.Current.show then
			for _, tb in ipairs(L.Tabs) do
				if tb.show then select(tb) break end
			end
		end
		if L.Current then filterRows(L.Current, sq) end
	end)

	-- ---------------------------------------------------------------- real Fluent UI (Old UI option)
	local FLUENT_URL = "https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"
	local flTried = false
	local function fluentInit()
		if FL then return FL end
		if flTried then return nil end
		flTried = true
		if L.Flags.UIStyle ~= "Old UI" then return nil end
		local okL, lib = pcall(function() return loadstring(game:HttpGet(FLUENT_URL))() end)
		if not okL or type(lib) ~= "table" or not lib.CreateWindow then return nil end
		local okW, win = pcall(function()
			local mk = Enum.KeyCode.LeftControl
			pcall(function() mk = Enum.KeyCode[L.MenuKey or "LeftControl"] or mk end)
			return lib:CreateWindow({
				Title = "Moon Hub", SubTitle = tostring(L.Version or ""), TabWidth = 150,
				Size = UDim2.fromOffset(600, 470), Acrylic = false, Theme = "Dark", MinimizeKey = mk,
			})
		end)
		if not okW or not win then return nil end
		FL = { lib = lib, win = win, tabs = {}, n = 0 }
		local flRef = FL
		function L.FlDestroy()
			flRef.dead = true
			pcall(function() flRef.lib:Destroy() end)
		end
		task.spawn(function()
			while FL == flRef and not flRef.dead do
				for _, t in ipairs(flRef.tabs) do
					if not t.flushed then
						local okV, vis = pcall(function() return t.ft.Container.Visible end)
						if okV and vis then
							t.flushed = true
							task.spawn(t.flush)
						end
					end
				end
				task.wait(0.1)
			end
		end)
		return FL
	end

	local FL_SYM = { ["sym:apple"] = IC.heart, ["sym:wave"] = IC.wifi, ["sym:volcano"] = IC.flame, ["sym:moon"] = IC.cloud, ["sym:swords"] = IC.repeatI }
	local function fluentTab(fl, name, icon)
		local ic = icon
		if type(ic) == "string" and string.sub(ic, 1, 4) == "sym:" then ic = FL_SYM[ic] end
		if type(ic) ~= "string" then ic = "" end
		local okA, ft = pcall(function() return fl.win:AddTab({ Title = name, Icon = ic }) end)
		if not okA or not ft then ft = fl.win:AddTab({ Title = name, Icon = "" }) end
		local tab = { name = name, rows = {} }
		-- elements are queued and created when the tab is first shown (every element makes Fluent restyle everything that exists)
		local lazy = ft.Container ~= nil
		local queue, started, done = {}, false, false
		local function enqueue(fn)
			if not lazy then
				pcall(fn)
				fl.n = fl.n + 1
				if fl.n % 8 == 0 then task.wait() end
				return
			end
			if done then pcall(fn) return end
			queue[#queue + 1] = fn
		end
		local function flush()
			if started then return end
			started = true
			local i = 1
			while i <= #queue do
				pcall(queue[i])
				i = i + 1
				if i % 4 == 0 then task.wait() end
			end
			done = true
		end
		fl.tabs[#fl.tabs + 1] = { ft = ft, flush = flush }
		local function snap(v, mn, mx, step)
			v = math.clamp(tonumber(v) or mn, mn, mx)
			step = step or 1
			return mn + math.floor((v - mn) / step + 0.5) * step
		end
		local function reg(id, kind, def, title, desc, extra, obj)
			local c = { kind = kind, def = def, tabName = name, title = title, desc = desc, set = function(v) obj.Set(v) end, get = obj.Get, ai = true }
			for k, v in pairs(extra or {}) do c[k] = v end
			L.Controls[id] = c
		end
		function tab:Section(text) enqueue(function() ft:AddSection(tostring(text)) end) end
		function tab:Toggle(id, title, desc, default, cb)
			local state = L.Flags[id]
			if state == nil then state = default and true or false end
			L.Flags[id] = state
			local el
			local muted = false
			enqueue(function()
				el = ft:AddToggle(id, { Title = title, Description = desc or "", Default = state })
				el:OnChanged(function(v)
					state = v and true or false
					L.Flags[id] = state
					L.Save()
					if cb and not muted then task.spawn(cb, state) end
				end)
			end)
			local obj = {}
			function obj.Get() return state end
			function obj.Set(v, silent)
				v = v and true or false
				muted = true
				pcall(function() el:SetValue(v) end)
				muted = false
				state = v
				L.Flags[id] = v
				L.Save()
				if cb and not silent then task.spawn(cb, v) end
			end
			reg(id, "toggle", default, title, desc, nil, obj)
			return obj
		end
		function tab:Slider(id, title, desc, mn, mx, default, step, cb)
			local v = L.Flags[id]
			if type(v) ~= "number" then v = default end
			v = snap(v, mn, mx, step)
			L.Flags[id] = v
			local rounding = 0
			if step and step < 1 then rounding = #tostring(step):gsub("^%d*%.", "") end
			local el
			local muted = false
			enqueue(function()
				el = ft:AddSlider(id, { Title = title, Description = desc or "", Default = v, Min = mn, Max = mx, Rounding = rounding })
				el:OnChanged(function(x)
					v = snap(x, mn, mx, step)
					L.Flags[id] = v
					L.Save()
					if cb and not muted then task.spawn(cb, v) end
				end)
			end)
			local obj = {}
			function obj.Get() return v end
			function obj.Set(nv, silent)
				nv = snap(nv, mn, mx, step)
				muted = true
				pcall(function() el:SetValue(nv) end)
				muted = false
				v = nv
				L.Flags[id] = nv
				L.Save()
				if cb and not silent then task.spawn(cb, nv) end
			end
			reg(id, "slider", default, title, desc, { min = mn, max = mx }, obj)
			return obj
		end
		function tab:Dropdown(id, title, desc, values, default, cb)
			local cur = L.Flags[id]
			if table.find(values, cur) == nil then cur = default or values[1] end
			L.Flags[id] = cur
			local el
			local muted = false
			enqueue(function()
				el = ft:AddDropdown(id, { Title = title, Description = desc or "", Values = values, Multi = false, Default = table.find(values, cur) or 1 })
				el:OnChanged(function(x)
					if type(x) ~= "string" then return end
					cur = x
					L.Flags[id] = cur
					L.Save()
					if cb and not muted then task.spawn(cb, cur) end
				end)
			end)
			local obj = {}
			function obj.Get() return cur end
			function obj.SetValues(nv)
				if type(nv) ~= "table" then return end
				values = nv
				pcall(function() if el then el:SetValues(nv) end end)
			end
			function obj.Set(nv, silent)
				if table.find(values, nv) == nil then return end
				muted = true
				pcall(function() el:SetValue(nv) end)
				muted = false
				cur = nv
				L.Flags[id] = nv
				L.Save()
				if cb and not silent then task.spawn(cb, nv) end
			end
			reg(id, "dropdown", default, title, desc, { values = values }, obj)
			return obj
		end
		function tab:Multi(id, title, desc, values, defaults, cb)
			local sel = L.Flags[id]
			if type(sel) ~= "table" then
				sel = {}
				for _, d in ipairs(defaults or {}) do sel[d] = true end
			end
			L.Flags[id] = sel
			local el
			local muted = false
			enqueue(function()
				local list = {}
				for _, x in ipairs(values) do if sel[x] then list[#list + 1] = x end end
				el = ft:AddDropdown(id, { Title = title, Description = desc or "", Values = values, Multi = true, Default = list })
				el:OnChanged(function(m)
					local n = {}
					if type(m) == "table" then for k, on in pairs(m) do if on == true then n[k] = true end end end
					sel = n
					L.Flags[id] = sel
					L.Save()
					if cb and not muted then task.spawn(cb, sel) end
				end)
			end)
			local obj = {}
			function obj.Get() return sel end
			function obj.Set(t)
				t = type(t) == "table" and t or {}
				local m = {}
				for _, x in ipairs(values) do m[x] = t[x] == true end
				muted = true
				pcall(function() el:SetValue(m) end)
				muted = false
				sel = {}
				for k, on in pairs(m) do if on then sel[k] = true end end
				L.Flags[id] = sel
				L.Save()
			end
			return obj
		end
		function tab:Input(id, title, desc, placeholder, default, cb)
			local cur = L.Flags[id]
			if type(cur) ~= "string" then cur = default or "" end
			L.Flags[id] = cur
			local el
			enqueue(function()
				el = ft:AddInput(id, { Title = title, Description = desc or "", Default = cur, Placeholder = placeholder or "", Numeric = false, Finished = true,
					Callback = function(t)
						cur = tostring(t or "")
						L.Flags[id] = cur
						L.Save()
						if cb then task.spawn(cb, cur) end
					end })
			end)
			local obj = {}
			function obj.Get() return cur end
			function obj.Set(t)
				cur = tostring(t or "")
				pcall(function() el:SetValue(cur) end)
				L.Flags[id] = cur
				L.Save()
			end
			return obj
		end
		function tab:Button(title, desc, cb)
			enqueue(function() ft:AddButton({ Title = title, Description = desc or "", Callback = function() if cb then task.spawn(cb) end end }) end)
		end
		function tab:Info(title, desc)
			local el
			local curText = desc or ""
			enqueue(function() el = ft:AddParagraph({ Title = title, Content = curText }) end)
			local obj = {}
			function obj.Set(text)
				text = tostring(text or "")
				curText = text
				pcall(function()
					if el.SetDesc then el:SetDesc(text) elseif el.SetValue then el:SetValue(text) end
				end)
			end
			return obj
		end
		function tab:Raw()
			pcall(function() ft:AddParagraph({ Title = name, Content = "This page is only available in the New UI. Switch the Interface Style in Script Settings and run the script again." }) end)
			return Instance.new("Frame")
		end
		return tab
	end

	L.FavState = {}
	function L.FavSet(key, on, silent)
		local st = L.FavState[key]
		if not st or not st.method then return end
		on = on == true
		st.on = on
		L.Flags[key] = on
		st.star.TextColor3 = on and Color3.fromRGB(255, 196, 35) or Color3.fromRGB(120, 120, 138)
		local fav = L.FavTab
		if on and not st.mirror and fav then
			local saved = st.id and L.Controls[st.id]
			L.FavBuild = { key = key }
			local ok = pcall(fav[st.method], fav, table.unpack(st.args, 1, st.args.n))
			local b = L.FavBuild
			L.FavBuild = nil
			if st.id and saved then L.Controls[st.id] = saved end -- programmatic set() keeps hitting the original
			if ok and b.row then
				st.mirror = { frame = b.row, rec = b.rec, obj = b.obj }
				if st.id then st.last = L.Flags[st.id] end
			end
		elseif not on and st.mirror then
			pcall(function() st.mirror.frame:Destroy() end)
			local g = st.mirror.rec and st.mirror.rec.sec
			if g then
				for i, rr in ipairs(g.items) do
					if rr == st.mirror.rec then table.remove(g.items, i) g.col.n = g.col.n - 1 break end
				end
				g.card.Visible = (not g.collapsed) and #g.items > 0
			end
			for i, rr in ipairs(fav.rows) do
				if rr == st.mirror.rec then table.remove(fav.rows, i) break end
			end
			st.mirror = nil
		end
		if not silent then pcall(L.Save) end
	end
	-- keeps the original and its copy showing the same value (whichever one the user touched)
	task.spawn(function()
		while gui and gui.Parent do
			task.wait(0.3)
			for _, st in pairs(L.FavState) do
				if st.mirror and st.id and st.obj and st.mirror.obj then
					local v = L.Flags[st.id]
					if v ~= st.last then
						st.last = v
						pcall(st.obj.Set, v, true)
						pcall(st.mirror.obj.Set, v, true)
					end
				end
			end
		end
	end)

	function L.AddTab(name, icon, group)
		local fl = fluentInit()
		if fl then
			local okT, ftab = pcall(fluentTab, fl, name, icon)
			if okT and ftab then return ftab end
		end
		local tab = { name = name, rows = {}, sections = {}, order = 0 }
		if group and group ~= lastGroup then
			lastGroup = group
			local g = { name = group, tabs = {} }
			local CAT = { Main = { "Main", IC.chome }, Farm = { "Farm", IC.tfarm }, World = { "World", IC.cworld }, Sea = { "Sea", IC.csea }, Fruit = { "Fruit", IC.fruitLogo },
				Shop = { "Shop", IC.shopLogo }, ["Visual & Tools"] = { "Tools", IC.ctools }, ["Moon Hub"] = { "Hub", IC.cmoon } }
			local cat = CAT[group] or { group, IC.chome }
			g.btn = New("TextButton", { Size = UDim2.fromOffset(64, 44), BackgroundColor3 = C.accent, BackgroundTransparency = 1, Text = "", AutoButtonColor = false, BorderSizePixel = 0 }, groupHolder)
			Corner(g.btn, 12)
			g.icon = New("ImageLabel", { Position = UDim2.fromOffset(22, 6), Size = UDim2.fromOffset(20, 20), BackgroundTransparency = 1, Image = "", ImageColor3 = C.dim }, g.btn)
			applyIcon(g.icon, cat[2])
			g.label = Text(g.btn, cat[1], 0, 28, 64, 12, 10, C.dim, FM, Enum.TextXAlignment.Center)
			g.btn.MouseEnter:Connect(function() tw(g.label, 0.15, { TextColor3 = C.text }) end)
			g.btn.MouseLeave:Connect(function()
				if not (L.Current and L.Current.group == g) then tw(g.label, 0.15, { TextColor3 = C.dim }) end
			end)
			g.btn.MouseButton1Click:Connect(function()
				local target = g.last or g.tabs[1]
				if target then select(target) end
			end)
			L.Groups[#L.Groups + 1] = g
			L.curGroup = g
		end
		local b = New("TextButton", { Size = UDim2.fromOffset(80, 34), BackgroundColor3 = C.white, BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 2 }, tabHolder)
		local isz = (IC.big and IC.big[icon]) and 28 or 20   -- the hub's own pictures are drawn larger than the line icons
		if isz == 28 and (icon == IC.wave1 or icon == IC.wave2 or icon == IC.wave3) then isz = 32 end   -- wide pictures
		tab.icon = New("ImageLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(23, 17), Size = UDim2.fromOffset(isz, isz), BackgroundTransparency = 1, Image = "", ImageColor3 = C.text, ZIndex = 2 }, b)
		tab.btn = b
		Corner(b, 17)
		if L.curGroup then tab.group = L.curGroup table.insert(L.curGroup.tabs, tab) end
		applyIcon(tab.icon, icon)
		tab.label = Text(b, name, 42, 0, 80, 34, 12, C.accent:Lerp(Color3.new(1, 1, 1), 0.5), FM)
		tab.label.ZIndex = 2
		b.MouseEnter:Connect(function()
			if L.Current ~= tab then tw(tab.label, 0.15, { TextColor3 = C.text }) tw(b, 0.15, { BackgroundTransparency = 0.9 }) end
		end)
		b.MouseLeave:Connect(function()
			if L.Current ~= tab then tw(b, 0.15, { BackgroundTransparency = 0.93 }) tw(tab.label, 0.15, { TextColor3 = C.accent:Lerp(Color3.new(1, 1, 1), 0.5) }) end
		end)
		b.MouseButton1Click:Connect(function() select(tab) end)

		tab.page = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false, ClipsDescendants = true }, pages)   -- plain Frame: a CanvasGroup per tab is far heavier to render
		tab.scroll = New("ScrollingFrame", {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = C.off,
			CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		}, tab.page)
		tab.scroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function() hideTip() end)
		-- two columns of cards (one full-width column while the tab has a single section)
		local body = New("Frame", { Size = UDim2.new(1, -8, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, tab.scroll)
		local cols = {}
		for i = 1, 2 do
			cols[i] = { n = 0, f = New("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, body) }
			New("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, cols[i].f)
			New("UIPadding", { PaddingLeft = UDim.new(0, 1), PaddingRight = UDim.new(0, 1), PaddingBottom = UDim.new(0, 10) }, cols[i].f)
		end
		cols[2].f.Visible = false
		L.Tabs[#L.Tabs + 1] = tab

		local function nextOrder() tab.order = tab.order + 1 return tab.order end
		local function newGroup(header)
			local col = cols[1]
			if cols[1].n > 0 and cols[2].n <= cols[1].n then
				col = cols[2]
				if not col.f.Visible then
					col.f.Visible = true
					cols[1].f.Size = UDim2.new(0.5, -4, 0, 0)
					col.f.Size = UDim2.new(0.5, -4, 0, 0)
					col.f.Position = UDim2.new(0.5, 4, 0, 0)
				end
			end
			local g = { items = {}, col = col, collapsed = false }
			g.holder = New("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = C.white, BackgroundTransparency = Style.rowT, BorderSizePixel = 0, Visible = header, LayoutOrder = nextOrder() }, col.f)
			L.rowCorners[#L.rowCorners + 1] = Corner(g.holder, Style.radius)
			g.st = Stroke(g.holder, C.accent, 1, 0.78)
			g.st.Enabled = Style.outline ~= false
			local stroke = g.st
			L.bind(function() stroke.Color = C.accent end)
			New("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, g.holder)
			New("UIPadding", { PaddingLeft = UDim.new(0, 3), PaddingRight = UDim.new(0, 3), PaddingBottom = UDim.new(0, 3), PaddingTop = UDim.new(0, 3) }, g.holder)
			if header then
				col.n = col.n + 1
				g.head = New("Frame", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, LayoutOrder = 1 }, g.holder)
			end
			g.card = New("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Visible = false, LayoutOrder = 2 }, g.holder)
			New("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, g.card)
			L.cards[#L.cards + 1] = g
			tab.sections[#tab.sections + 1] = g
			return g
		end

		local function row(title, desc, icon2, h, ctrlW, noStar, tall)
			local g = tab.curSec
			if not g then g = newGroup(false) tab.curSec = g end
			h = h or 44
			ctrlW = ctrlW or 50
			desc = desc or ""
			local r = New("Frame", { Size = UDim2.new(1, 0, 0, h), BackgroundColor3 = C.white, BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true, LayoutOrder = nextOrder() }, g.card)
			L.rowCorners[#L.rowCorners + 1] = Corner(r, Style.radius)
			local ib = New("Frame", { Position = UDim2.fromOffset(8, tall and 6 or math.floor((h - 24) / 2)), Size = UDim2.fromOffset(24, 24), BackgroundColor3 = C.accent, BackgroundTransparency = 0.86, BorderSizePixel = 0, Visible = Style.rowIcons }, r)
			Corner(ib, 7)
			local ibImg = New("ImageLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(14, 14), BackgroundTransparency = 1, Image = "", ImageColor3 = C.accent }, ib)
			applyIcon(ibImg, icon2 or autoIcon(title .. " " .. desc) or tab.iconId)
			L.bind(function() ib.BackgroundColor3 = C.accent paintIcon(ibImg, C.accent) end)   -- paintIcon keeps the Frag / Money pictures in their own colours
			local tl = New("TextLabel", { BackgroundTransparency = 1, Font = FB, TextSize = 12, TextColor3 = C.text, Text = title, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, TextWrapped = true }, r)
			local dl = New("TextLabel", { BackgroundTransparency = 1, Font = FR, TextSize = 10, TextColor3 = C.dim, Text = desc, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd }, r)
			local rec = { frame = r, key = string.lower(title .. " " .. desc), ib = ib, tl = tl, dl = dl }
			-- "?" (description) and the favorite star sit right after the name
			local help, star
			if desc ~= "" then
				help = New("TextButton", { Size = UDim2.fromOffset(14, 14), BackgroundTransparency = 1, Text = "?", Font = FB, TextSize = 9, TextColor3 = C.dim, AutoButtonColor = false, ZIndex = 8 }, r)
				Corner(help, 7)
				Stroke(help, C.dim, 1, 0.35)
				help.MouseEnter:Connect(function() help.TextColor3 = C.text showTip(help, desc) end)
				help.MouseLeave:Connect(function() help.TextColor3 = C.dim hideTip(help) end)
				help.MouseButton1Click:Connect(function() showTip(help, desc) task.delay(4, function() hideTip(help) end) end)
			end
			local function place()
				local x = Style.rowIcons and 40 or 12
				local inline = Style.descs and not tall and desc ~= ""
				local right = x + ctrlW + 56
				if ctrlW == 0 then right = x + 46 end
				dl.Visible = inline
				if tall then
					tl.Position, tl.Size = UDim2.fromOffset(x, 7), UDim2.new(1, -right, 0, 18)
				elseif inline then
					tl.Position, tl.Size = UDim2.fromOffset(x, 5), UDim2.new(1, -right, 0, 18)
				else
					tl.Position, tl.Size = UDim2.fromOffset(x, 4), UDim2.new(1, -right, 0, h - 8)
				end
				dl.Position, dl.Size = UDim2.fromOffset(x, 25), UDim2.new(1, -(x + ctrlW + 22), 0, 13)
				local cy = tall and 16 or (inline and 14 or math.floor(h / 2))
				local ax = x + math.ceil(tl.TextBounds.X) + 5
				if help then help.Position = UDim2.fromOffset(ax, cy - 7) ax = ax + 17 end
				if star then star.Position = UDim2.fromOffset(ax, cy - 9) end
			end
			rec.place = place
			tl:GetPropertyChangedSignal("TextBounds"):Connect(place)
			tab.rows[#tab.rows + 1] = rec
			rec.sec = g
			g.items[#g.items + 1] = rec
			g.col.n = g.col.n + 1
			g.holder.Visible = true
			if g.collapsed then r.Visible = false else g.card.Visible = true end
			r.MouseEnter:Connect(function() tw(r, 0.2, { BackgroundTransparency = Style.rowHoverT }) end)
			r.MouseLeave:Connect(function() tw(r, 0.2, { BackgroundTransparency = 1 }) end)
			-- favorites: a small grey star next to the name (toggles, sliders, dropdowns and buttons).
			-- Pressed = yellow and a live copy of the option also shows in the Favoritos tab (the original stays where it is).
			-- Pressed again, in either place = grey and the copy goes away. Saved between sessions
			local fctx = L.FavCtx
			if not noStar and fctx and L.FavTab and L.FavTab.scroll then
				local GREY, GOLD = Color3.fromRGB(120, 120, 138), Color3.fromRGB(255, 196, 35)
				local isMirror = tab == L.FavTab
				star = New("TextButton", { Size = UDim2.fromOffset(16, 16), BackgroundTransparency = 1, Text = "\u{2605}", Font = Enum.Font.SourceSansBold, TextSize = 15, TextColor3 = isMirror and GOLD or GREY, AutoButtonColor = false, ZIndex = 8 }, r)
				if isMirror then
					if L.FavBuild then L.FavBuild.row, L.FavBuild.rec = r, rec end
					star.MouseButton1Click:Connect(function() L.FavSet(fctx.key, false) end)
				else
					L.FavState[fctx.key] = { key = fctx.key, star = star, rec = rec, on = false }
					star.MouseButton1Click:Connect(function()
						local st = L.FavState[fctx.key]
						if st then L.FavSet(fctx.key, not st.on) end
					end)
				end
			end
			place()
			return r, tl, dl
		end

		function tab:Section(text)
			local g = newGroup(true)
			tab.curSec = g
			local f = g.head
			local mark = New("Frame", { Position = UDim2.fromOffset(8, 8), Size = UDim2.fromOffset(3, 14), BackgroundColor3 = C.accent, BorderSizePixel = 0 }, f)
			Corner(mark, 2)
			local lbl = Text(f, text, 18, 7, 10, 16, 12, C.text, FB)
			lbl.Size = UDim2.new(1, -44, 0, 16)
			local line = New("Frame", { Position = UDim2.fromOffset(8, 29), Size = UDim2.new(1, -16, 0, 1), BackgroundColor3 = C.white, BorderSizePixel = 0 }, f)
			local lg = Grad(line, C.accent, C.accent2, 0)
			lg.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 1) })
			L.bind(function() mark.BackgroundColor3 = C.accent lg.Color = ColorSequence.new(C.accent, C.accent2) end)
			-- click the header to fold or unfold the section (remembered between sessions)
			g.collapsed = L.Flags["_fold_" .. tab.name .. "_" .. text] == true
			local chev = New("TextLabel", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -6, 0, 7), Size = UDim2.fromOffset(16, 16), BackgroundTransparency = 1, Text = "\u{25BE}", Font = FB, TextSize = 13, TextColor3 = C.dim, Rotation = g.collapsed and -90 or 0 }, f)
			local hit = New("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 3 }, f)
			hit.MouseEnter:Connect(function() tw(chev, 0.15, { TextColor3 = C.text }) end)
			hit.MouseLeave:Connect(function() tw(chev, 0.15, { TextColor3 = C.dim }) end)
			hit.MouseButton1Click:Connect(function()
				g.collapsed = not g.collapsed
				L.Flags["_fold_" .. tab.name .. "_" .. text] = g.collapsed
				pcall(L.Save)
				tw(chev, 0.2, { Rotation = g.collapsed and -90 or 0 })
				for _, rec in ipairs(g.items) do if not rec.isFav then rec.frame.Visible = not g.collapsed end end
				g.card.Visible = (not g.collapsed) and #g.items > 0
			end)
		end

		function tab:Toggle(id, title, desc, default, cb, icon2)
			local r = row(title, desc, icon2, 44, 50)
			local state = L.Flags[id]
			if state == nil then state = default and true or false end
			L.Flags[id] = state
			local sw = New("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(42, 22), BackgroundColor3 = C.off, Text = "", AutoButtonColor = false, BorderSizePixel = 0 }, r)
			Corner(sw, 11)
			local swStroke = Stroke(sw, C.white, 1, 0.85)
			local sg = Grad(sw, C.accent, C.accent2, 0)
			sg.Enabled = false
			L.bind(function() sg.Color = ColorSequence.new(C.accent, C.accent2) end)
			local knob = New("Frame", { Position = UDim2.fromOffset(3, 3), Size = UDim2.fromOffset(16, 16), BackgroundColor3 = C.white, BorderSizePixel = 0 }, sw)
			Corner(knob, 8)
			local function paint(anim)
				local t = anim and 0.22 or 0
				sg.Enabled = state
				swStroke.Transparency = state and 0.65 or 0.85
				if state then sw.BackgroundColor3 = C.white else sw.BackgroundColor3 = C.off end
				tw(knob, t, { Position = UDim2.fromOffset(state and 23 or 3, 3) }, Enum.EasingStyle.Back)
			end
			paint(false)
			local obj = {}
			function obj.Set(v, silent)
				state = v and true or false
				L.Flags[id] = state
				paint(true)
				L.Save()
				if cb and not silent then task.spawn(cb, state) end
			end
			function obj.Get() return state end
			sw.MouseButton1Click:Connect(function() obj.Set(not state) end)
			L.Controls[id] = { kind = "toggle", def = default, tabName = name, title = title, desc = desc, set = function(v) obj.Set(v) end, get = obj.Get, ai = true }
			return obj
		end

		function tab:Slider(id, title, desc, mn, mx, default, step, cb, icon2)
			local r = row(title, desc, icon2, 56, 46, false, true)
			local v = L.Flags[id]
			if type(v) ~= "number" then v = default end
			L.Flags[id] = v
			local val = New("TextLabel", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0, 16), Size = UDim2.fromOffset(46, 20), BackgroundColor3 = C.white, BackgroundTransparency = 0.92, BorderSizePixel = 0, Font = FB, TextSize = 11, TextColor3 = C.text, Text = tostring(v), TextXAlignment = Enum.TextXAlignment.Center }, r)
			Corner(val, 7)
			local rail = New("Frame", { Position = UDim2.new(0, 16, 0, 38), Size = UDim2.new(1, -32, 0, 6), BackgroundColor3 = C.off, BorderSizePixel = 0 }, r)
			Corner(rail, 3)
			local fill = New("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = C.white, BorderSizePixel = 0 }, rail)
			Corner(fill, 3)
			local fg = Grad(fill, C.accent, C.accent2, 0)
			L.bind(function() fg.Color = ColorSequence.new(C.accent, C.accent2) end)
			local knob = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = C.white, BorderSizePixel = 0, ZIndex = 2 }, rail)
			Corner(knob, 7)
			local knobStroke = Stroke(knob, C.accent, 2, 0)
			L.bind(function() knobStroke.Color = C.accent end)
			local function paint(anim)
				local f = math.clamp((v - mn) / (mx - mn), 0, 1)
				local t = anim and 0.12 or 0
				tw(fill, t, { Size = UDim2.fromScale(f, 1) }, Enum.EasingStyle.Sine)
				tw(knob, t, { Position = UDim2.fromScale(f, 0.5) }, Enum.EasingStyle.Sine)
				val.Text = tostring(v)
			end
			paint(false)
			local function setX(x, anim)
				local f = math.clamp((x - rail.AbsolutePosition.X) / math.max(1, rail.AbsoluteSize.X), 0, 1)
				local nv = mn + math.floor((f * (mx - mn)) / (step or 1) + 0.5) * (step or 1)
				if nv ~= v then
					v = nv
					L.Flags[id] = v
					paint(anim)
					if cb then task.spawn(cb, v) end
				end
			end
			local hit = New("TextButton", { Position = UDim2.new(0, 8, 0, 29), Size = UDim2.new(1, -16, 0, 24), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, r)
			local dragging = false
			hit.InputBegan:Connect(function(i)
				if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
					dragging = true
					setX(i.Position.X, true)
				end
			end)
			UIS.InputChanged:Connect(function(i)
				if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then setX(i.Position.X, false) end
			end)
			UIS.InputEnded:Connect(function(i)
				if dragging and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
					dragging = false
					L.Save()
				end
			end)
			local obj = {}
			function obj.Get() return v end
			function obj.Set(nv, silent)
				nv = math.clamp(tonumber(nv) or v, mn, mx)
				nv = mn + math.floor((nv - mn) / (step or 1) + 0.5) * (step or 1)
				v = nv
				L.Flags[id] = v
				paint(true)
				L.Save()
				if cb and not silent then task.spawn(cb, v) end
			end
			L.Controls[id] = { kind = "slider", def = default, tabName = name, title = title, desc = desc, min = mn, max = mx, set = function(x) obj.Set(x) end, get = obj.Get, ai = true }
			return obj
		end

		function tab:Dropdown(id, title, desc, values, default, cb, icon2)
			local r = row(title, desc, icon2, 44, 126)
			local cur = L.Flags[id]
			local okv = false
			for _, x in ipairs(values) do if x == cur then okv = true end end
			if not okv then cur = default or values[1] end
			L.Flags[id] = cur
			local head = New("TextButton", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 8), Size = UDim2.fromOffset(122, 28), BackgroundColor3 = C.white, BackgroundTransparency = 0.92, Text = "", AutoButtonColor = false, BorderSizePixel = 0 }, r)
			Corner(head, 9)
			Stroke(head, C.white, 1, 0.9)
			local hv = Text(head, cur, 9, 0, 90, 28, 11, C.text, FM)
			local chev = Text(head, "\u{25BE}", 102, 0, 16, 28, 13, C.dim, FB, Enum.TextXAlignment.Center)
			local open = false
			local P = pickerParts(r, 46)
			local list = P.list
			local optH = P.geom(#values)
			local btns = {}
			local function paint()
				for v2, bt in pairs(btns) do
					bt.TextColor3 = (v2 == cur) and C.accent or C.dim
					bt.BackgroundTransparency = (v2 == cur) and 0.9 or 1
				end
				hv.Text = cur
			end
			local function build()
				for _, bt in pairs(btns) do pcall(function() bt:Destroy() end) end
				btns = {}
				for i, v2 in ipairs(values) do
					local bt = New("TextButton", { Position = UDim2.fromOffset(0, (i - 1) * 30), Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = C.white, BackgroundTransparency = 1, Text = v2, Font = FM, TextSize = 12, TextColor3 = C.dim, AutoButtonColor = false, BorderSizePixel = 0 }, list)
					Corner(bt, 8)
					btns[v2] = bt
					bt.MouseEnter:Connect(function() if v2 ~= cur then tw(bt, 0.12, { BackgroundTransparency = 0.94 }) end end)
					bt.MouseLeave:Connect(function() if v2 ~= cur then tw(bt, 0.12, { BackgroundTransparency = 1 }) end end)
					bt.MouseButton1Click:Connect(function()
						cur = v2
						L.Flags[id] = cur
						paint()
						L.Save()
						P.box.Text = ""
						open = false
						tw(r, 0.3, { Size = UDim2.new(1, 0, 0, 44) })
						tw(chev, 0.3, { Rotation = 0 })
						if cb then task.spawn(cb, cur) end
					end)
				end
			end
			build()
			P.filter(values, btns)
			paint()
			P.box:GetPropertyChangedSignal("Text"):Connect(function() P.filter(values, btns) end)
			L.bind(function() paint() end)
			head.MouseButton1Click:Connect(function()
				open = not open
				tw(r, 0.32, { Size = UDim2.new(1, 0, 0, open and (44 + optH) or 44) })
				tw(chev, 0.3, { Rotation = open and 180 or 0 })
			end)
			local obj = {}
			function obj.Get() return cur end
			-- replaces the options (the selected value stays selected even when it is not in the new list)
			function obj.SetValues(nv)
				if type(nv) ~= "table" then return end
				values = nv
				optH = P.geom(#values)
				build()
				P.filter(values, btns)
				paint()
				if open then r.Size = UDim2.new(1, 0, 0, 44 + optH) end
			end
			function obj.Set(nv, silent)
				for _, x in ipairs(values) do
					if x == nv then
						cur = nv
						L.Flags[id] = cur
						paint()
						L.Save()
						if cb and not silent then task.spawn(cb, cur) end
					end
				end
			end
			L.Controls[id] = { kind = "dropdown", def = default, tabName = name, title = title, desc = desc, values = values, set = function(x) obj.Set(x) end, get = obj.Get, ai = true }
			return obj
		end

		function tab:Multi(id, title, desc, values, defaults, cb, icon2)
			local r = row(title, desc, icon2, 44, 126)
			local sel = L.Flags[id]
			if type(sel) ~= "table" then
				sel = {}
				for _, d in ipairs(defaults or {}) do sel[d] = true end
			end
			L.Flags[id] = sel
			local head = New("TextButton", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 8), Size = UDim2.fromOffset(122, 28), BackgroundColor3 = C.white, BackgroundTransparency = 0.92, Text = "", AutoButtonColor = false, BorderSizePixel = 0 }, r)
			Corner(head, 9)
			Stroke(head, C.white, 1, 0.9)
			local hv = Text(head, "None", 9, 0, 90, 28, 11, C.text, FM)
			local chev = Text(head, "\u{25BE}", 102, 0, 16, 28, 13, C.dim, FB, Enum.TextXAlignment.Center)
			local open = false
			local P = pickerParts(r, 46)
			local list = P.list
			local optH = P.geom(#values)
			local btns = {}
			local function paint()
				local n = 0
				for v2, bt in pairs(btns) do
					local on = sel[v2] == true
					if on then n = n + 1 end
					bt.TextColor3 = on and C.accent or C.dim
					bt.BackgroundTransparency = on and 0.9 or 1
					bt.Text = (on and "[x]  " or "[  ]  ") .. v2
				end
				hv.Text = n == 0 and "None" or (n .. " selected")
			end
			for i, v2 in ipairs(values) do
				local bt = New("TextButton", { Position = UDim2.fromOffset(0, (i - 1) * 30), Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = C.white, BackgroundTransparency = 1, Text = v2, Font = FM, TextSize = 12, TextColor3 = C.dim, AutoButtonColor = false, BorderSizePixel = 0, TextXAlignment = Enum.TextXAlignment.Left }, list)
				New("UIPadding", { PaddingLeft = UDim.new(0, 10) }, bt)
				Corner(bt, 8)
				btns[v2] = bt
				bt.MouseButton1Click:Connect(function()
					sel[v2] = (not sel[v2]) or nil
					L.Flags[id] = sel
					paint()
					L.Save()
					if cb then task.spawn(cb, sel) end
				end)
			end
			P.filter(values, btns)
			P.box:GetPropertyChangedSignal("Text"):Connect(function() P.filter(values, btns) end)
			paint()
			L.bind(function() paint() end)
			head.MouseButton1Click:Connect(function()
				open = not open
				tw(r, 0.32, { Size = UDim2.new(1, 0, 0, open and (44 + optH) or 44) })
				tw(chev, 0.3, { Rotation = open and 180 or 0 })
			end)
			local obj = {}
			function obj.Get() return sel end
			function obj.Set(t)
				sel = type(t) == "table" and t or {}
				L.Flags[id] = sel
				paint()
				L.Save()
			end
			return obj
		end

		function tab:Input(id, title, desc, placeholder, default, cb, icon2)
			local r = row(title, desc, icon2, 44, 130)
			local cur = L.Flags[id]
			if type(cur) ~= "string" then cur = default or "" end
			L.Flags[id] = cur
			local box = New("TextBox", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(128, 28), BackgroundColor3 = C.white, BackgroundTransparency = 0.92, Text = cur, PlaceholderText = placeholder or "", PlaceholderColor3 = C.dim, TextColor3 = C.text, Font = FM, TextSize = 12, ClearTextOnFocus = false, BorderSizePixel = 0, TextTruncate = Enum.TextTruncate.AtEnd }, r)
			Corner(box, 8)
			Stroke(box, C.white, 1, 0.9)
			box.FocusLost:Connect(function()
				cur = box.Text
				L.Flags[id] = cur
				L.Save()
				if cb then task.spawn(cb, cur) end
			end)
			local obj = {}
			function obj.Get() return cur end
			function obj.Set(t)
				cur = tostring(t or "")
				box.Text = cur
				L.Flags[id] = cur
				L.Save()
			end
			return obj
		end

		function tab:Button(title, desc, cb, icon2)
			local r = row(title, desc, icon2, 44, 30)
			do
				local go = New("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(26, 26), BackgroundColor3 = C.accent, BackgroundTransparency = 0.82, BorderSizePixel = 0 }, r)
				Corner(go, 14)
				local arrow = Text(go, "\u{203A}", 0, -2, 26, 26, 19, C.text, FB, Enum.TextXAlignment.Center)
				arrow.TextTruncate = Enum.TextTruncate.None
				L.bind(function() go.BackgroundColor3 = C.accent end)
			end
			local hit = New("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 3 }, r)
			hit.MouseButton1Click:Connect(function()
				tw(r, 0.08, { BackgroundTransparency = 0.88 })
				task.delay(0.1, function() tw(r, 0.3, { BackgroundTransparency = 1 }) end)
				if cb then task.spawn(cb) end
			end)
		end

		function tab:Info(title, desc, icon2)
			local r = row(title, desc, icon2, 46, 0, true, true)
			local val = New("TextLabel", { Position = UDim2.fromOffset(Style.rowIcons and 40 or 12, 25), Size = UDim2.new(1, -(Style.rowIcons and 50 or 22), 0, 16), BackgroundTransparency = 1, Font = FM, TextSize = 11, TextColor3 = C.dim, Text = "-", TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd }, r)
			local rec = tab.rows[#tab.rows]
			local base = rec.place
			rec.place = function()
				base()
				val.Position = UDim2.fromOffset(Style.rowIcons and 40 or 12, 25)
				val.Size = UDim2.new(1, -(Style.rowIcons and 50 or 22), 0, 16)
			end
			local obj = {}
			function obj.Set(text, color)
				val.Text = text
				if color then tw(val, 0.2, { TextColor3 = color }) end
			end
			return obj
		end

		function tab:Raw()
			tab.scroll.Visible = false
			return tab.page
		end

		-- favorites: these controls get a star (see row()). The arguments are kept so a copy can be built in the Favoritos tab
		for m, ti in pairs({ Toggle = 2, Slider = 2, Dropdown = 2, Button = 1 }) do
			local orig = tab[m]
			tab[m] = function(self, ...)
				if tab == L.FavTab and not L.FavBuild then return orig(self, ...) end
				local args = table.pack(...)
				local key = (L.FavBuild and L.FavBuild.key) or ("_fav_" .. tab.name .. "|" .. tostring(args[ti]))
				L.FavCtx = { key = key }
				local ok, obj = pcall(orig, self, ...)
				L.FavCtx = nil
				if not ok then error(obj, 0) end
				if L.FavBuild then
					L.FavBuild.obj = obj
				else
					local st = L.FavState[key]
					if st then
						st.method, st.args, st.obj, st.id = m, args, obj, (m ~= "Button") and args[1] or nil
						if L.Flags[key] == true then L.FavSet(key, true, true) end
					end
				end
				return obj
			end
		end

		tab.iconId = icon
		L.relayout()
		if #L.Tabs == 1 then
			-- first tab becomes active when the window is revealed
			L.First = tab
		end
		return tab
	end

	-- ---------------------------------------------------------------- minimize / close / key
	local pill = New("TextButton", {
		Visible = false, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 14), Size = UDim2.fromOffset(318, 62), BackgroundColor3 = C.bg, BackgroundTransparency = 0.06,
		Text = "", AutoButtonColor = false, BorderSizePixel = 0, ClipsDescendants = false,
	}, gui)
	Corner(pill, 28)
	do
	local pillScale = New("UIScale", { Scale = 1 }, pill)
	-- soft colored glow behind the pill
	local pillGlow = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, 18, 1, 18), BackgroundColor3 = C.accent, BackgroundTransparency = 0.82, BorderSizePixel = 0, ZIndex = 0 }, pill)
	Corner(pillGlow, 36)
	local pillGlowG = Grad(pillGlow, C.accent, C.accent2, 0)
	local pillStroke = Stroke(pill, C.white, 1.6, 0)
	local pillG = Grad(pillStroke, C.accent, C.accent2, 0)
	-- inner highlight
	local pillShine = New("Frame", { Position = UDim2.fromOffset(2, 2), Size = UDim2.new(1, -4, 0.5, -2), BackgroundColor3 = C.white, BackgroundTransparency = 0.94, BorderSizePixel = 0 }, pill)
	Corner(pillShine, 26)
	New("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }) }, pillShine)
	-- Discord nameplate behind everything, with a shade so the text stays readable
	local pillPlate = New("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Crop, ImageTransparency = 0.05, Visible = false }, pill)
	Corner(pillPlate, 28)
	local pillShade = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.4, BorderSizePixel = 0, Visible = false }, pill)
	Corner(pillShade, 28)
	New("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.75, 0.5), NumberSequenceKeypoint.new(1, 0.85) }) }, pillShade)
	-- main photo (Discord profile picture when the loader handed it over)
	local pillBadge = New("Frame", { Position = UDim2.fromOffset(8, 9), Size = UDim2.fromOffset(44, 44), BackgroundColor3 = C.accent, BorderSizePixel = 0 }, pill)
	Corner(pillBadge, 22)
	local pillGrad = Grad(pillBadge, C.accent, C.accent2, 45)
	Stroke(pillBadge, C.white, 1, 0.75)
	local pillMoon = New("Frame", { Position = UDim2.fromOffset(10, 10), Size = UDim2.fromOffset(24, 24), BackgroundTransparency = 1 }, pillBadge)
	drawSymbol(pillMoon, "moon", C.white, 24)
	local pillImg = New("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Crop, Visible = false }, pillBadge)
	Corner(pillImg, 22)
	local pillDeco = New("ImageLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(30, 31), Size = UDim2.fromOffset(52, 52), BackgroundTransparency = 1, Image = "", Visible = false, ZIndex = 5 }, pill)
	-- the Roblox account: small round headshot at the corner of the main photo
	local pillRbx = New("ImageLabel", { Position = UDim2.fromOffset(36, 37), Size = UDim2.fromOffset(18, 18), BackgroundColor3 = C.bg, Image = "", BorderSizePixel = 0, ScaleType = Enum.ScaleType.Crop, Visible = false, ZIndex = 3 }, pill)
	Corner(pillRbx, 9)
	Stroke(pillRbx, C.bg, 2, 0)
	task.spawn(function()
		local okT, img = pcall(function() return Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100) end)
		if okT then pillRbx.Image = img end
	end)
	-- top row: moon emoji + the hub name, version and live status on the right
	local pillTopMoon = New("Frame", { Position = UDim2.fromOffset(60, 5), Size = UDim2.fromOffset(20, 20), BackgroundColor3 = C.white, BorderSizePixel = 0 }, pill)
	Corner(pillTopMoon, 10)
	local pillTopGrad = Grad(pillTopMoon, C.accent, C.accent2, 45)
	L.bind(function() pillTopGrad.Color = ColorSequence.new(C.accent, C.accent2) end)
	local pillTopSym = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }, pillTopMoon)
	drawSymbol(pillTopSym, "moon", C.white, 20)
	local pillTopImg = New("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = logoImg.Image, ScaleType = Enum.ScaleType.Crop, Visible = logoImg.Visible }, pillTopMoon)
	Corner(pillTopImg, 10)
	local function syncPillLogo()
		pillTopImg.Image = logoImg.Image
		pillTopImg.Visible = logoImg.Visible
		pillTopSym.Visible = not logoImg.Visible
	end
	syncPillLogo()
	logoImg:GetPropertyChangedSignal("Image"):Connect(syncPillLogo)
	logoImg:GetPropertyChangedSignal("Visible"):Connect(syncPillLogo)
	local pillHub = Text(pill, "Moon Hub", 86, 6, 100, 16, 12, C.accent, FB)
	local pillChip = New("Frame", { Position = UDim2.fromOffset(190, 7), Size = UDim2.fromOffset(34, 15), BackgroundColor3 = C.accent, BackgroundTransparency = 0.8, BorderSizePixel = 0 }, pill)
	Corner(pillChip, 7)
	local pillVer = Text(pillChip, tostring(L.Version or ""), 0, 0, 34, 15, 9, C.text, FB, Enum.TextXAlignment.Center)
	local pillDot = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(240, 14), Size = UDim2.fromOffset(7, 7), BackgroundColor3 = C.good or Color3.fromRGB(80, 220, 130), BorderSizePixel = 0 }, pill)
	Corner(pillDot, 4)
	local pillDotRing = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(240, 14), Size = UDim2.fromOffset(7, 7), BackgroundColor3 = C.good or Color3.fromRGB(80, 220, 130), BackgroundTransparency = 0.5, BorderSizePixel = 0 }, pill)
	Corner(pillDotRing, 8)
	local pillLive = Text(pill, "ONLINE", 249, 7, 60, 14, 9, C.good or Color3.fromRGB(80, 220, 130), FB)
	-- Discord server tag chip after the name
	local pillTag = New("Frame", { Position = UDim2.fromOffset(150, 25), Size = UDim2.fromOffset(40, 16), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45, BorderSizePixel = 0, Visible = false, ZIndex = 4 }, pill)
	Corner(pillTag, 5)
	Stroke(pillTag, C.white, 1, 0.75)
	local pillTagIcon = New("ImageLabel", { Position = UDim2.fromOffset(4, 2), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, Image = "", Visible = false, ZIndex = 5 }, pillTag)
	local pillTagTx = Text(pillTag, "", 4, 0, 32, 16, 10, C.text, FB, Enum.TextXAlignment.Center)
	pillTagTx.ZIndex = 5
	-- the Discord name, with the font, effect and colors chosen in Script Settings
	local pillTitle = Text(pill, LP.DisplayName, 62, 23, 186, 22, 17, C.text, FB)
	local pillNameGrad = New("UIGradient", { Enabled = false }, pillTitle)
	local pillNameStroke = New("UIStroke", { Enabled = false, Thickness = 1.4, Transparency = 0.35, ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual }, pillTitle)
	local NAME_COLORS = {
		White = Color3.fromRGB(236, 238, 245), Green = Color3.fromRGB(37, 214, 105), Blue = Color3.fromRGB(64, 160, 255), Purple = Color3.fromRGB(176, 76, 255),
		Pink = Color3.fromRGB(240, 56, 128), Red = Color3.fromRGB(244, 64, 52), Orange = Color3.fromRGB(255, 142, 42), Gold = Color3.fromRGB(222, 178, 38),
	}
	local NAME_FONTS = { Chunky = "FredokaOne", ["Pricedown-like"] = "LuckiestGuy", Comic = "Bangers", Arcade = "Arcade", ["Bold Sans"] = "GothamBlack", Serif = "Merriweather", Handwritten = "PermanentMarker" }
	L.PillFonts = { "Default", "Chunky", "Pricedown-like", "Comic", "Arcade", "Bold Sans", "Serif", "Handwritten" }
	L.PillColors = { "Auto", "White", "Green", "Blue", "Purple", "Pink", "Red", "Orange", "Gold" }
	L.PillEffects = { "Solid", "Gradient", "Neon", "Prism" }
	local nameSig = nil
	local function applyNameStyle()
		local fl = L.Flags
		local sv = L.NameStyle
		local fname, c1n, c2n, eff = fl.PillNameFont or "Default", fl.PillNameColor or "Auto", fl.PillNameColor2 or "Auto", fl.PillNameEffect or "Solid"
		local sig = table.concat({ tostring(fname), tostring(c1n), tostring(c2n), tostring(eff), tostring(sv), tostring(C.text), tostring(C.accent) }, "|")
		if sig == nameSig then return end
		nameSig = sig
		local font = FB
		local fe = NAME_FONTS[fname]
		if fe then
			local okF, ev = pcall(function() return Enum.Font[fe] end)
			if okF and ev then font = ev end
		elseif fname == "Default" and type(sv) == "table" and sv.font then
			local okF, ev = pcall(function() return Enum.Font[sv.font] end)
			if okF and ev then font = ev end
		end
		pillTitle.Font = font
		local c1 = NAME_COLORS[c1n] or (c1n == "Auto" and type(sv) == "table" and sv.c1) or C.text
		local c2 = NAME_COLORS[c2n] or (c2n == "Auto" and type(sv) == "table" and sv.c2) or C.accent2
		if c1n == "Auto" and eff == "Solid" and type(sv) == "table" and sv.c2 then eff = "Gradient" end
		pillNameGrad.Enabled, pillNameStroke.Enabled = false, false
		pillTitle.TextColor3 = c1
		if eff == "Gradient" then
			pillTitle.TextColor3 = C.white
			pillNameGrad.Color = ColorSequence.new(c1, c2)
			pillNameGrad.Enabled = true
		elseif eff == "Neon" then
			pillNameStroke.Color = c1
			pillTitle.TextColor3 = c1:Lerp(C.white, 0.55)
			pillNameStroke.Enabled = true
		elseif eff == "Prism" then
			pillTitle.TextColor3 = C.white
			pillNameGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 120, 160)), ColorSequenceKeypoint.new(0.35, Color3.fromRGB(255, 220, 120)), ColorSequenceKeypoint.new(0.7, Color3.fromRGB(120, 220, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 140, 255)) })
			pillNameGrad.Enabled = true
		end
	end
	local pillSub = Text(pill, "Click to open", 62, 43, 150, 14, 10, C.dim, FM)
	-- hotkey keycap
	local pillKeyBox = New("Frame", { Position = UDim2.fromOffset(264, 41), Size = UDim2.fromOffset(44, 15), BackgroundColor3 = C.white, BackgroundTransparency = 0.9, BorderSizePixel = 0 }, pill)
	Corner(pillKeyBox, 5)
	Stroke(pillKeyBox, C.white, 1, 0.8)
	local pillKey = Text(pillKeyBox, "", 0, 0, 44, 15, 8, C.dim, FB, Enum.TextXAlignment.Center)
	local function keyLabel()
		local k = tostring(L.MenuKey or "LeftControl")
		k = k:gsub("LeftControl", "LCtrl"):gsub("RightControl", "RCtrl"):gsub("RightShift", "RShift"):gsub("Insert", "Ins")
		pillKey.Text = k
	end
	keyLabel()
	L.bind(function()
		pillG.Color = ColorSequence.new(C.accent, C.accent2) pillGrad.Color = ColorSequence.new(C.accent, C.accent2) pillGlowG.Color = ColorSequence.new(C.accent, C.accent2)
		pillGlow.BackgroundColor3, pillChip.BackgroundColor3 = C.accent, C.accent
		pillHub.TextColor3 = C.accent
		pillVer.TextColor3, pillSub.TextColor3, pillKey.TextColor3 = C.text, C.dim, C.dim
		keyLabel()
	end)
	-- animations: rotating border, breathing glow, pulsing dot (only while the pill is on screen)
	task.spawn(function()
		local rot = 0
		while gui and gui.Parent do
			if pill.Visible then
				rot = (rot + 4) % 360
				pillG.Rotation = rot
				pillGlowG.Rotation = -rot
				local t = os.clock()
				pillGlow.BackgroundTransparency = 0.8 + math.sin(t * 2) * 0.06
				local pulse = (math.sin(t * 3) + 1) / 2
				pillDotRing.Size = UDim2.fromOffset(7 + pulse * 10, 7 + pulse * 10)
				pillDotRing.BackgroundTransparency = 0.45 + pulse * 0.55
				applyNameStyle()
				if pillNameGrad.Enabled and (L.Flags.PillNameEffect == "Prism") then pillNameGrad.Rotation = (rot * 2) % 360 end
				-- main photo and name follow the side card (Discord profile when the loader handed it over, Roblox otherwise)
				local cdv = L.Card
				if cdv then
					if pillImg.Image ~= cdv.avatar.Image then
						pillImg.Image = cdv.avatar.Image
						local has = cdv.avatar.Image ~= ""
						pillImg.Visible, pillMoon.Visible = has, not has
						pillBadge.BackgroundTransparency = has and 1 or 0
					end
					if pillTitle.Text ~= cdv.name.Text then pillTitle.Text = cdv.name.Text end
					local showRbx = L.Flags.PillRoblox == true
					pillRbx.Visible = showRbx and cdv.fixed == true and pillRbx.Image ~= ""
					local subT = showRbx and ("Roblox  @" .. LP.Name) or ((cdv.fixed == true and cdv.sub and cdv.sub.Text ~= "") and cdv.sub.Text or ((math.floor(t / 4) % 2 == 0) and "Click to open" or ("Press " .. pillKey.Text)))
					if pillSub.Text ~= subT then pillSub.Text = subT end
					if cdv.sub and cdv.fixed == true then pillSub.TextColor3 = cdv.sub.TextColor3 else pillSub.TextColor3 = C.dim end
					-- nameplate, avatar decoration and server tag copied from the side card
					local hp = cdv.plate.Image ~= "" and cdv.plate.Visible
					pillPlate.Image = hp and cdv.plate.Image or ""
					pillPlate.Visible, pillShade.Visible = hp, hp
					local hd = cdv.deco.Image ~= "" and cdv.deco.Visible
					pillDeco.Image = hd and cdv.deco.Image or ""
					pillDeco.Visible = hd
					local ht = cdv.tag.Visible and cdv.tagText.Text ~= ""
					pillTag.Visible = ht
					if ht then
						pillTagTx.Text = cdv.tagText.Text
						pillTagTx.TextColor3 = cdv.tagText.TextColor3
						local hi = cdv.tagIcon.Visible and cdv.tagIcon.Image ~= ""
						pillTagIcon.Image = hi and cdv.tagIcon.Image or ""
						pillTagIcon.Visible = hi
						local tw0 = 0
						pcall(function() tw0 = game:GetService("TextService"):GetTextSize(pillTitle.Text, 17, pillTitle.Font, Vector2.new(300, 22)).X end)
						tw0 = math.clamp(tw0, 20, 118)
						pillTitle.Size = UDim2.fromOffset(tw0 + 4, 22)
						local txw = 0
						pcall(function() txw = game:GetService("TextService"):GetTextSize(pillTagTx.Text, 10, Enum.Font.GothamBold, Vector2.new(120, 16)).X end)
						local cw = math.clamp(txw + (hi and 13 or 0) + 9, 20, 56)
						pillTag.Size = UDim2.fromOffset(cw, 16)
						pillTag.Position = UDim2.fromOffset(62 + tw0 + 10, 26)
						pillTagIcon.Position = UDim2.fromOffset(4, 2)
						pillTagTx.Position = UDim2.fromOffset(4 + (hi and 13 or 0), 0)
						pillTagTx.Size = UDim2.fromOffset(cw - 8 - (hi and 13 or 0), 16)
					else
						pillTitle.Size = UDim2.fromOffset(186, 22)
					end
				end
			end
			task.wait(0.03)
		end
	end)
	pill:GetPropertyChangedSignal("Visible"):Connect(function()
		if pill.Visible then
			pillScale.Scale = 0.6
			tw(pillScale, 0.45, { Scale = 1 }, Enum.EasingStyle.Back)
		end
	end)
	pill.MouseEnter:Connect(function()
		tw(pill, 0.2, { BackgroundTransparency = 0 })
		tw(pillScale, 0.2, { Scale = 1.06 }, Enum.EasingStyle.Back)
		tw(pillBadge, 0.2, { Rotation = 12 })
	end)
	pill.MouseLeave:Connect(function()
		tw(pill, 0.2, { BackgroundTransparency = 0.06 })
		tw(pillScale, 0.2, { Scale = 1 })
		tw(pillBadge, 0.2, { Rotation = 0 })
	end)
	pill.MouseButton1Down:Connect(function() tw(pillScale, 0.08, { Scale = 0.95 }) end)
	end
	local shown = false
	function L.SetShown(on)
		if FL then return end
		shown = on
		if L.RefreshBlur then L.RefreshBlur() end
		if on then
			win.Visible = true
			pill.Visible = false
			tw(win, 0.35, { GroupTransparency = 0 }, Enum.EasingStyle.Sine)
			tw(wscale, 0.4, { Scale = wscale.Scale }, Enum.EasingStyle.Back)
		else
			tw(win, 0.25, { GroupTransparency = 1 }, Enum.EasingStyle.Sine)
			task.delay(0.27, function() if not shown then win.Visible = false pill.Visible = true end end)
		end
	end
	btnMin.MouseButton1Click:Connect(function() L.SetShown(false) end)
	pill.MouseButton1Click:Connect(function() L.SetShown(true) end)
	UIS.InputBegan:Connect(function(i, gp)
		-- the game "uses" some keys (gp = true): only ignore the key while typing in a text box
		if i.UserInputType ~= Enum.UserInputType.Keyboard then return end
		if UIS:GetFocusedTextBox() then return end
		local mk = tostring(L.MenuKey or "LeftControl")
		if i.KeyCode.Name == mk and L.Revealed then L.SetShown(not shown) end
	end)
	btnClose.MouseButton1Click:Connect(function()
		L.Close()
	end)
	function L.Close()
		if FL then FL.dead = true pcall(function() FL.lib:Destroy() end) end
		L.BlurOn = false
		if L.RefreshBlur then L.RefreshBlur() end
		if L.OnClose then pcall(L.OnClose) end
		pcall(function() tw(win, 0.25, { GroupTransparency = 1 }, Enum.EasingStyle.Sine) end)
		task.delay(0.3, function() pcall(function() gui:Destroy() end) end)
	end

	-- ---------------------------------------------------------------- style helpers (used by the Settings tab)
	function L.ApplyStyle()
		win.BackgroundTransparency = Style.winT
		winCorner.CornerRadius = UDim.new(0, math.clamp(Style.radius + 4, 8, 28))
		for _, g in ipairs(L.cards) do g.holder.BackgroundTransparency = Style.rowT end
		for _, c in ipairs(L.rowCorners) do c.CornerRadius = UDim.new(0, Style.radius) end
	end
	L.BgNames = { "Default", "Black", "Slate", "Navy", "Wine", "Forest", "Mocha", "Plum", "Graphite" }
	local BGS = {
		Default = { rgb(15, 16, 27), rgb(8, 9, 16) }, Black = { rgb(6, 6, 8), rgb(0, 0, 0) }, Slate = { rgb(22, 26, 34), rgb(13, 16, 22) },
		Navy = { rgb(10, 18, 36), rgb(5, 10, 22) }, Wine = { rgb(30, 12, 20), rgb(18, 6, 12) }, Forest = { rgb(12, 26, 20), rgb(6, 16, 12) },
		Mocha = { rgb(28, 20, 16), rgb(16, 11, 9) }, Plum = { rgb(24, 14, 34), rgb(14, 8, 22) }, Graphite = { rgb(30, 31, 34), rgb(18, 19, 21) },
	}
	function L.SetBackground(name)
		local t = BGS[name] or BGS.Default
		C.bg, C.side = t[1], t[2]
		win.BackgroundColor3 = t[1]
		side.BackgroundColor3 = t[2]
	end
	function L.ApplyRows()
		for _, tb in ipairs(L.Tabs) do
			for _, r in ipairs(tb.rows) do
				r.ib.Visible = Style.rowIcons
				if r.place then r.place() end
			end
		end
		sheen.Visible = Style.sheen
		for _, g in ipairs(L.cards) do g.st.Enabled = Style.outline ~= false end
	end
	function L.ResetPosition()
		win.Position = UDim2.fromScale(0.5, 0.5)
	end

	-- profile: plan pill under the title and the user card (Discord data when the loader handed it over)
	function L.SetProfile(p)
		if p.planLabel then
			planTag.Text = "[ " .. p.planLabel .. " ]"
			planTag.TextColor3 = p.planColor or C.accent
			L.PlanRainbow = p.rainbow and true or false
		end
		if p.name and p.name ~= "" then cardName.Text = p.name end
		if p.sub then cardSub.Text = p.sub end
		if p.subColor then cardSub.TextColor3 = p.subColor end
		if p.avatar then av.Image = p.avatar L.Card.fixed = true end
		local cd = L.Card
		if p.plate ~= nil then
			local has = type(p.plate) == "string" and p.plate ~= ""
			cd.plate.Image = has and p.plate or ""
			cd.plate.Visible, cd.shade.Visible = has, has
		end
		if p.deco ~= nil then
			local has = type(p.deco) == "string" and p.deco ~= ""
			cd.deco.Image = has and p.deco or ""
			cd.deco.Visible = has
		end
		if p.tag ~= nil then
			local has = type(p.tag) == "string" and p.tag ~= ""
			cd.tagText.Text = has and p.tag or ""
			cd.tag.Visible = has
		end
		if p.tagIcon ~= nil then
			local has = type(p.tagIcon) == "string" and p.tagIcon ~= ""
			cd.tagIcon.Image = has and p.tagIcon or ""
			cd.tagIcon.Visible = has
		end
		if p.tag ~= nil or p.tagIcon ~= nil then cd.layout() end
		if p.tagColor then cd.tagText.TextColor3 = p.tagColor end
	end
	RunService.Heartbeat:Connect(function()
		if L.PlanRainbow then planTag.TextColor3 = Color3.fromHSV((os.clock() * 0.3) % 1, 0.72, 1) end
	end)
	function L.SetFont(name)
		Style.family = FAMILIES[name] and name or "Gotham"
		L.Restyle(gui)
	end
	function L.SetTextAdd(n)
		Style.textAdd = n
		L.Restyle(gui)
		if L.relayout then L.relayout() end
	end
	function L.SetUIScale(p)
		L.UserScale = math.clamp(p, 60, 130) / 100
		fit()
	end
	local uiBlur
	function L.RefreshBlur()
		local want = L.BlurOn and shown and L.Revealed
		if want then
			if not uiBlur or not uiBlur.Parent then
				uiBlur = Instance.new("BlurEffect")
				uiBlur.Name, uiBlur.Size = "MoonHubUIBlur", 0
				pcall(function() uiBlur.Parent = Lighting end)
			end
			tw(uiBlur, 0.4, { Size = L.BlurAmt or 14 }, Enum.EasingStyle.Sine)
		elseif uiBlur then
			local b = uiBlur
			uiBlur = nil
			tw(b, 0.4, { Size = 0 }, Enum.EasingStyle.Sine)
			task.delay(0.5, function() pcall(function() b:Destroy() end) end)
		end
	end

	-- ---------------------------------------------------------------- loading screen (blur + rings + progress)
	function L.Loading(titleText)
		local ld = {}
		local blur = Instance.new("BlurEffect")
		blur.Name, blur.Size = "MoonHubBlurV2", 0
		pcall(function()
			for _, o in ipairs(Lighting:GetChildren()) do if o.Name == "MoonHubBlurV2" then o:Destroy() end end
			blur.Parent = Lighting
		end)
		L.Blur = blur
		local dim = New("Frame", { Name = "Dim", Size = UDim2.fromScale(1, 1), BackgroundColor3 = rgb(4, 2, 10), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 0, Active = false }, gui)
		local boxF = New("CanvasGroup", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(300, 250), BackgroundTransparency = 1, GroupTransparency = 1, ZIndex = 5 }, gui)
		local bs = New("UIScale", { Scale = 0.82 }, boxF)
		local glow = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(150, 72), Size = UDim2.fromOffset(120, 120), BackgroundColor3 = C.accent, BackgroundTransparency = 0.82, BorderSizePixel = 0 }, boxF)
		Corner(glow, 60)
		local r1 = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(150, 72), Size = UDim2.fromOffset(98, 98), BackgroundTransparency = 1 }, boxF)
		Corner(r1, 49)
		local s1 = New("UIStroke", { Color = C.white, Thickness = 3, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, r1)
		local g1 = New("UIGradient", { Color = ColorSequence.new(C.accent, C.accent2), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.55, 0.85), NumberSequenceKeypoint.new(1, 1) }) }, s1)
		local r2 = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(150, 72), Size = UDim2.fromOffset(114, 114), BackgroundTransparency = 1 }, boxF)
		Corner(r2, 57)
		local s2 = New("UIStroke", { Color = C.white, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, r2)
		local g2 = New("UIGradient", { Color = ColorSequence.new(C.accent2, C.accent), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.6), NumberSequenceKeypoint.new(1, 0.1) }) }, s2)
		local lg = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(150, 72), Size = UDim2.fromOffset(66, 66), BackgroundColor3 = C.white, BorderSizePixel = 0 }, boxF)
		Corner(lg, 33)
		Grad(lg, C.accent, C.accent2, 45)
		local lgl = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }, lg)
		drawSymbol(lgl, "moon", C.white, 66)
		if logoImg.Visible then
			local li = New("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = logoImg.Image, ScaleType = Enum.ScaleType.Crop }, lg)
			Corner(li, 33)
			lgl.Visible = false
		end
		local title = Text(boxF, titleText or "Moon Hub", 0, 142, 300, 28, 24, C.text, FB, Enum.TextXAlignment.Center)
		title.TextTransparency = 1
		local ver = Text(boxF, L.Version, 0, 168, 300, 14, 11, C.accent, FB, Enum.TextXAlignment.Center)
		ver.TextTransparency = 1
		local stat = Text(boxF, "Starting...", 0, 188, 300, 16, 12, C.dim, FM, Enum.TextXAlignment.Center)
		stat.TextTransparency = 1
		local rail = New("Frame", { Position = UDim2.fromOffset(50, 214), Size = UDim2.fromOffset(200, 5), BackgroundColor3 = C.off, BackgroundTransparency = 0.35, BorderSizePixel = 0 }, boxF)
		Corner(rail, 3)
		local fill = New("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = C.white, BorderSizePixel = 0 }, rail)
		Corner(fill, 3)
		Grad(fill, C.accent, C.accent2, 0)
		local shine = New("Frame", { Size = UDim2.fromScale(0.25, 1), Position = UDim2.fromScale(-0.3, 0), BackgroundColor3 = C.white, BackgroundTransparency = 0.55, BorderSizePixel = 0, ZIndex = 2 }, fill)
		Corner(shine, 3)
		local pct = Text(boxF, "0%", 0, 226, 300, 14, 10, C.dim, FR, Enum.TextXAlignment.Center)
		pct.TextTransparency = 1

		local t0 = os.clock()
		local loop = RunService.Heartbeat:Connect(function()
			local t = os.clock() - t0
			g1.Rotation = (t * 330) % 360
			g2.Rotation = (-t * 170) % 360
			local s = 1 + math.sin(t * 2.6) * 0.07
			glow.Size = UDim2.fromOffset(120 * s, 120 * s)
			glow.BackgroundTransparency = 0.82 + math.sin(t * 2.6) * 0.06
			shine.Position = UDim2.fromScale((((t * 0.9) % 1.6) - 0.4) * 1.2 - 0.3, 0)
		end)

		tw(blur, 0.9, { Size = 22 }, Enum.EasingStyle.Sine)
		tw(dim, 0.9, { BackgroundTransparency = 0.5 }, Enum.EasingStyle.Sine)
		tw(boxF, 0.5, { GroupTransparency = 0 }, Enum.EasingStyle.Sine)
		tw(bs, 0.7, { Scale = 1 }, Enum.EasingStyle.Back)
		task.delay(0.35, function()
			tw(title, 0.5, { TextTransparency = 0 })
			tw(ver, 0.5, { TextTransparency = 0 })
			tw(stat, 0.5, { TextTransparency = 0 })
			tw(pct, 0.5, { TextTransparency = 0 })
		end)

		function ld.step(text, frac, hold)
			stat.Text = text
			tw(fill, 0.45, { Size = UDim2.fromScale(frac, 1) }, Enum.EasingStyle.Quad)
			pct.Text = math.floor(frac * 100 + 0.5) .. "%"
			task.wait(hold or 0.4)
		end
		function ld.finish()
			tw(boxF, 0.4, { GroupTransparency = 1 }, Enum.EasingStyle.Sine)
			tw(bs, 0.45, { Scale = 1.18 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
			task.wait(0.42)
			loop:Disconnect()
			boxF:Destroy()
			if FL then
				tw(blur, 0.8, { Size = 0 }, Enum.EasingStyle.Sine)
				tw(dim, 0.8, { BackgroundTransparency = 1 }, Enum.EasingStyle.Sine)
				shown, L.Revealed = true, true
				task.delay(0.9, function()
					pcall(function() blur:Destroy() end)
					pcall(function() dim:Destroy() end)
				end)
				return
			end
			-- window reveal
			win.Visible = true
			win.GroupTransparency = 1
			local base = wscale.Scale
			wscale.Scale = base * 0.9
			tw(win, 0.55, { GroupTransparency = 0 }, Enum.EasingStyle.Sine)
			tw(wscale, 0.65, { Scale = base }, Enum.EasingStyle.Back)
			tw(blur, 0.8, { Size = 0 }, Enum.EasingStyle.Sine)
			tw(dim, 0.8, { BackgroundTransparency = 1 }, Enum.EasingStyle.Sine)
			shown, L.Revealed = true, true
			if L.RefreshBlur then L.RefreshBlur() end
			if L.First then select(L.First, true) end
			task.delay(0.9, function()
				pcall(function() blur:Destroy() end)
				pcall(function() dim:Destroy() end)
			end)
		end
		return ld
	end

	-- animated border
	local bt0 = os.clock()
	winStroke.Transparency = 0.35   -- static: the pulse ran a property change every frame

	return L
end)()

local QDATA = {
      [1] = {
        { lv = 1, q = "BanditQuest1", i = 1, mob = "Bandit", n = 5, npcn = "Bandit Quest Giver", npc = { 1052, 11, 1558 }, sp = { {1114,12,1590},{1147,12,1677},{928,13,1597},{1204,13,1563},{1281,12,1529},{1255,12,1623},{1210,13,1674},{1001,16,1568} } },
        { lv = 10, q = "JungleQuest", i = 1, mob = "Monkey", n = 6, npcn = "Adventurer", npc = { -1680, 49, 176 }, sp = { {-1451,29,306},{-1638,30,20},{-1526,27,164},{-1610,29,400},{-1759,31,-32},{-1299,18,81},{-1866,30,22} } },
        { lv = 15, q = "JungleQuest", i = 2, mob = "Gorilla", n = 8, npcn = "Adventurer", npc = { -1680, 49, 176 }, sp = { {-1401,26,-464},{-1387,14,-578},{-1198,17,-690},{-1267,14,-462} } },
        { lv = 30, q = "BuggyQuest1", i = 1, mob = "Pirate", n = 8, npcn = "Pirate Adventurer", npc = { -1152, 14, 3863 }, sp = { {-981,30,3967},{-1314,19,3964},{-1123,20,3966},{-1285,18,3887},{-1177,20,4027},{-964,28,4044} } },
        { lv = 40, q = "BuggyQuest1", i = 2, mob = "Brute", n = 8, npcn = "Pirate Adventurer", npc = { -1152, 14, 3863 }, sp = { {-1086,28,4343},{-942,30,4387},{-1350,28,4285},{-1437,28,4357},{-1313,28,4403},{-1095,28,4443} } },
        { lv = 60, q = "DesertQuest", i = 1, mob = "Desert Bandit", n = 8, npcn = "Desert Adventurer", npc = { 922, 5, 4202 }, sp = { {860,8,4540},{1000,8,4490},{903,8,4461},{932,8,4564} } },
        { lv = 75, q = "DesertQuest", i = 2, mob = "Desert Officer", n = 6, npcn = "Desert Adventurer", npc = { 922, 5, 4202 }, sp = { {1524,15,4095},{1544,14,4241},{1616,14,4187},{1608,14,4112} } },
        { lv = 90, q = "SnowQuest", i = 1, mob = "Snow Bandit", n = 7, npcn = "Villager", npc = { 1401, 77, -1311 }, sp = { {1502,78,-1402},{1432,78,-1445},{1520,78,-1511},{1364,78,-1430},{1260,78,-1388} } },
        { lv = 100, q = "SnowQuest", i = 2, mob = "Snowman", n = 8, npcn = "Villager", npc = { 1401, 77, -1311 }, sp = { {1247,98,-1556},{1122,98,-1669},{1150,98,-1540},{1272,98,-1647} } },
        { lv = 120, q = "MarineQuest2", i = 1, mob = "Chief Petty Officer", n = 8, npcn = "Marine", npc = { -4699, 5, 4228 }, sp = { {-4938,11,3996},{-4675,11,4483},{-4651,11,4562},{-4836,16,4466},{-4764,13,4289},{-5002,11,4005},{-4780,14,4420},{-4829,13,4197} } },
        { lv = 150, q = "SkyQuest", i = 1, mob = "Sky Bandit", n = 7, npcn = "Sky Adventurer", npc = { -5406, 410, -694 }, sp = { {-4974,281,-1119},{-5014,281,-972},{-5157,281,-917},{-5222,281,-1069} } },
        { lv = 175, q = "SkyQuest", i = 2, mob = "Dark Master", n = 8, npcn = "Sky Adventurer", npc = { -5406, 410, -694 }, sp = { {-5207,505,-348},{-5411,505,-373},{-5283,505,-221},{-5269,505,-461} } },
        { lv = 190, q = "PrisonerQuest", i = 1, mob = "Prisoner", n = 8, npcn = "Jail Keeper", npc = { 5208, 16, 737 }, sp = { {5458,7,508},{5058,7,567},{5193,7,414},{5279,7,392},{5371,7,459} } },
        { lv = 210, q = "PrisonerQuest", i = 2, mob = "Dangerous Prisoner", n = 8, npcn = "Jail Keeper", npc = { 5208, 16, 737 }, sp = { {5058,9,901},{5295,9,1105},{5123,9,970},{5189,9,1058},{5456,9,956} } },
        { lv = 250, q = "ColosseumQuest", i = 1, mob = "Toga Warrior", n = 7, npcn = "Colosseum Quest Giver", npc = { -1342, 11, -2929 }, sp = { {-1820,9,-2737},{-1533,12,-2781},{-1620,12,-2672},{-1830,9,-2662},{-1695,9,-2633},{-1973,9,-2745} } },
        { lv = 275, q = "ColosseumQuest", i = 2, mob = "Gladiator", n = 8, npcn = "Colosseum Quest Giver", npc = { -1342, 11, -2929 }, sp = { {-1239,12,-3241},{-1213,12,-3379},{-1144,12,-3337},{-1119,12,-3014},{-1162,12,-3097} } },
        { lv = 300, q = "MagmaQuest", i = 1, mob = "Military Soldier", n = 7, npcn = "The Mayor", npc = { -5309, 17, 8483 }, sp = { {-5624,17,8314},{-5266,17,8554},{-5694,17,8329},{-5337,17,8629},{-5418,18,8421} } },
        { lv = 325, q = "MagmaQuest", i = 2, mob = "Military Spy", n = 8, npcn = "The Mayor", npc = { -5309, 17, 8483 }, sp = { {-5952,77,8742},{-5890,77,8723},{-5715,77,8835},{-5809,77,8791} } },
        { lv = 375, q = "FishmanQuest", i = 1, mob = "Fishman Warrior", n = 8, npcn = "King Neptune", npc = { 61406, 24, 1627 }, sp = { {60716,25,1285},{60892,24,1500},{60788,24,1484},{60931,24,1393},{60737,24,1396},{60860,24,1328},{60626,25,1143} } },
        { lv = 400, q = "FishmanQuest", i = 2, mob = "Fishman Commando", n = 7, npcn = "King Neptune", npc = { 61406, 24, 1627 }, sp = { {61993,24,1206},{61888,24,1232},{62013,25,1330},{61808,25,1329},{61995,24,1425},{61873,25,1464} } },
        { lv = 450, q = "SkyExp1Quest", i = 1, mob = "God's Guard", n = 7, npcn = "Mole", npc = { -5949, 5468, 2086 }, sp = { {-4365,1090,-384},{-4227,1088,-568},{-4131,1090,-291},{-4403,1088,-498},{-4235,1089,-267},{-4083,1087,-414} } },
        { lv = 475, q = "SkyExp1Quest", i = 2, mob = "Shanda", n = 9, npcn = "Mole", npc = { -5949, 5468, 2086 }, sp = { {-6040,5468,1734},{-6027,5470,1851},{-5890,5469,1956},{-5879,5470,1864},{-5956,5470,1751} } },
        { lv = 525, q = "SkyExp2Quest", i = 1, mob = "Royal Squad", n = 8, npcn = "Sky Quest Giver 2", npc = { -7033, 5591, 1353 }, sp = { {-6707,5551,1155},{-6805,5550,1084},{-6690,5551,1318},{-6869,5555,1320},{-6921,5551,1192} } },
        { lv = 550, q = "SkyExp2Quest", i = 2, mob = "Royal Soldier", n = 8, npcn = "Sky Quest Giver 2", npc = { -7033, 5591, 1353 }, sp = { {-7176,5541,947},{-6932,5541,842},{-7137,5541,893},{-7138,5541,1051},{-6938,5541,964} } },
        { lv = 625, q = "FountainQuest", i = 1, mob = "Galley Pirate", n = 8, npcn = "Freezeburg Quest Giver", npc = { 5264, 75, 4088 }, sp = { {5453,79,4113},{5328,76,4014},{5430,78,3954},{5840,77,3976},{5708,81,3928},{5671,80,4074} } },
        { lv = 650, q = "FountainQuest", i = 2, mob = "Galley Captain", n = 9, npcn = "Freezeburg Quest Giver", npc = { 5264, 75, 4088 }, sp = { {5774,78,4703},{5386,79,4851},{5595,79,4752},{5685,78,4743},{5410,78,4687},{5900,77,4809},{5782,79,4869} } },
      },
      [2] = {
        { lv = 700, q = "Area1Quest", i = 1, mob = "Raider", n = 8, npcn = "Area 1 Quest Giver", npc = { -430, 72, 1836 }, sp = { {-612,40,2557},{-904,40,2501},{-917,40,2250},{-607,40,2202},{266,40,2497},{476,40,2433},{242,40,2195},{550,40,2190} } },
        { lv = 725, q = "Area1Quest", i = 2, mob = "Mercenary", n = 8, npcn = "Area 1 Quest Giver", npc = { -430, 72, 1836 }, sp = { {-1136,73,1248},{-1085,73,1696},{-914,73,1574},{-987,73,1088},{-1209,73,1073},{-925,73,1788} } },
        { lv = 775, q = "Area2Quest", i = 1, mob = "Swan Pirate", n = 8, npcn = "Area 2 Quest Giver", npc = { 638, 72, 918 }, sp = { {828,73,1327},{1067,73,1081},{1063,73,1400},{824,73,1162},{985,73,1402},{967,73,1181} } },
        { lv = 800, q = "Area2Quest", i = 2, mob = "Factory Staff", n = 8, npcn = "Area 2 Quest Giver", npc = { 638, 72, 918 }, sp = { {692,73,228},{936,73,-71},{386,73,92},{-427,73,-367},{-94,73,-34},{-106,73,-670} } },
        { lv = 875, q = "MarineQuest3", i = 1, mob = "Marine Lieutenant", n = 8, npcn = "Marine Quest Giver", npc = { -2441, 72, -3216 }, sp = { {-3013,71,-2922},{-3259,71,-2991},{-2766,71,-3145},{-2932,71,-2604},{-2584,71,-3040} } },
        { lv = 900, q = "MarineQuest3", i = 2, mob = "Marine Captain", n = 9, npcn = "Marine Quest Giver", npc = { -2441, 72, -3216 }, sp = { {-1805,73,-3313},{-2030,73,-3478},{-1601,73,-3315},{-2104,73,-3259},{-1928,73,-3120} } },
        { lv = 950, q = "ZombieQuest", i = 1, mob = "Zombie", n = 8, npcn = "Graveyard Quest Giver", npc = { -5497, 48, -795 }, sp = { {-5615,49,-938},{-5767,48,-825},{-5762,49,-655},{-5596,49,-524},{-5857,70,-739},{-5512,49,-848} } },
        { lv = 975, q = "ZombieQuest", i = 2, mob = "Vampire", n = 8, npcn = "Graveyard Quest Giver", npc = { -5497, 48, -795 }, sp = { {-6132,9,-1466} } },
        { lv = 1000, q = "SnowMountainQuest", i = 1, mob = "Snow Trooper", n = 8, npcn = "Snow Quest Giver", npc = { 610, 400, -5372 }, sp = { {484,401,-5472},{717,401,-5706},{643,401,-5454},{430,401,-5069},{573,401,-5605},{446,443,-5554},{392,401,-5208} } },
        { lv = 1050, q = "SnowMountainQuest", i = 2, mob = "Winter Warrior", n = 9, npcn = "Snow Quest Giver", npc = { 610, 400, -5372 }, sp = { {1142,429,-5043},{1043,429,-5050},{1206,429,-5397},{1226,429,-5216},{1446,429,-5369},{1372,429,-5195} } },
        { lv = 1100, q = "IceSideQuest", i = 1, mob = "Lab Subordinate", n = 8, npcn = "Ice Quest Giver", npc = { -6231, 81, -4851 }, sp = { {-5766,82,-4250},{-5998,90,-4386},{-5898,82,-4555},{-5693,82,-4628},{-5623,82,-4444} } },
        { lv = 1125, q = "IceSideQuest", i = 2, mob = "Horned Warrior", n = 9, npcn = "Ice Quest Giver", npc = { -6231, 81, -4851 }, sp = { {-6540,29,-5718},{-6446,31,-5858},{-6182,29,-5914},{-6332,29,-5779},{-6421,29,-5591},{-6134,29,-6049} } },
        { lv = 1175, q = "FireSideQuest", i = 1, mob = "Magma Ninja", n = 8, npcn = "Fire Quest Giver", npc = { -5403, 28, -5372 }, sp = { {-5657,34,-5552},{-5846,50,-5671},{-5711,47,-5658},{-5790,29,-5393},{-5811,30,-5576},{-5885,33,-5501} } },
        { lv = 1200, q = "FireSideQuest", i = 2, mob = "Lava Pirate", n = 8, npcn = "Fire Quest Giver", npc = { -5403, 28, -5372 }, sp = { {-5006,28,-4916},{-5082,29,-4796},{-5111,32,-5116},{-5005,28,-5025},{-5218,30,-5000} } },
        { lv = 1250, q = "ShipQuest1", i = 1, mob = "Ship Deckhand", n = 8, npcn = "Rear Crew Quest Giver", npc = { 1041, 121, 32909 }, sp = { {1157,126,32930},{580,126,33124},{1259,126,33032},{1176,126,33119},{1247,126,33218},{580,126,32930},{719,126,33032} } },
        { lv = 1275, q = "ShipQuest1", i = 2, mob = "Ship Engineer", n = 8, npcn = "Rear Crew Quest Giver", npc = { 1041, 121, 32909 }, sp = { {1017,44,33074},{1088,44,32890},{1026,44,32741},{835,44,32721},{729,44,32950},{816,44,33111} } },
        { lv = 1300, q = "ShipQuest2", i = 1, mob = "Ship Steward", n = 8, npcn = "Front Crew Quest Giver", npc = { 974, 125, 33254 }, sp = { {987,126,33367},{1032,126,33512},{919,126,33506},{801,126,33505},{815,126,33376} } },
        { lv = 1325, q = "ShipQuest2", i = 2, mob = "Ship Officer", n = 8, npcn = "Front Crew Quest Giver", npc = { 974, 125, 33254 }, sp = { {1162,180,33446},{1320,180,33295},{1144,180,33113},{658,180,33461},{506,180,33264},{694,180,33113} } },
        { lv = 1350, q = "FrostQuest", i = 1, mob = "Arctic Warrior", n = 8, npcn = "Frost Quest Giver", npc = { 5668, 27, -6486 }, sp = { {6167,28,-6319},{5832,28,-6241},{5995,28,-6324},{6096,28,-6078},{6271,28,-6152} } },
        { lv = 1375, q = "FrostQuest", i = 2, mob = "Snow Lurker", n = 8, npcn = "Frost Quest Giver", npc = { 5668, 27, -6486 }, sp = { {5524,28,-6584},{5443,28,-7031},{5568,28,-6900},{5484,28,-6734},{5764,28,-6671} } },
        { lv = 1425, q = "ForgottenQuest", i = 1, mob = "Sea Soldier", n = 8, npcn = "Forgotten Quest Giver", npc = { -3054, 238, -10143 }, sp = { {-3460,26,-9935},{-2551,28,-9840},{-2840,28,-9814},{-3499,16,-9712},{-3293,6,-9641},{-3240,28,-9814} } },
        { lv = 1450, q = "ForgottenQuest", i = 2, mob = "Water Fighter", n = 8, npcn = "Forgotten Quest Giver", npc = { -3054, 238, -10143 }, sp = { {-3658,239,-10591},{-3512,239,-10347},{-3317,239,-10323},{-3332,239,-10553},{-3396,239,-10745} } },
      },
      [3] = {
        { lv = 1500, q = "PiratePortQuest", i = 1, mob = "Pirate Millionaire", n = 8, npcn = "Pirate Port Quest Giver", npc = { -450, 108, 5951 }, sp = { {-752,56,5638},{-544,57,5654},{-593,56,5512},{-119,56,5649},{-63,56,5804},{-233,57,5758} } },
        { lv = 1525, q = "PiratePortQuest", i = 2, mob = "Pistol Billionaire", n = 8, npcn = "Pirate Port Quest Giver", npc = { -450, 108, 5951 }, sp = { {-853,70,6175},{-740,85,5833},{-667,85,6008},{-903,85,5891},{40,85,6114},{-55,84,5948},{-188,85,6337},{-186,85,6104} } },
        { lv = 1575, q = "DragonCrewQuest", i = 1, mob = "Dragon Crew Warrior", n = 8, npcn = "Dragon Crew Quest Giver", npc = { 6735, 127, -711 }, sp = { {6473,52,-1232},{7218,57,-681},{6710,52,-1139},{6999,54,-519},{6615,52,-979},{6919,58,-941} } },
        { lv = 1600, q = "DragonCrewQuest", i = 2, mob = "Dragon Crew Archer", n = 8, npcn = "Dragon Crew Quest Giver", npc = { 6735, 127, -711 }, sp = { {6762,481,111},{6669,481,329},{6948,483,185},{6819,483,513},{6583,521,505} } },
        { lv = 1625, q = "VenomCrewQuest", i = 1, mob = "Hydra Enforcer", n = 8, npcn = "Hydra Town Quest Giver", npc = { 5214, 1000, 760 }, sp = { {4434,1006,210},{4672,1004,-15},{4547,1003,334},{4456,1008,419},{4463,1005,551},{4582,1003,705} } },
        { lv = 1650, q = "VenomCrewQuest", i = 2, mob = "Venomous Assailant", n = 8, npcn = "Hydra Town Quest Giver", npc = { 5214, 1000, 760 }, sp = { {4453,1221,699},{4449,1222,540},{4443,1237,336},{4880,1094,1104},{4638,1079,882},{4675,1135,996} } },
        { lv = 1700, q = "MarineTreeIsland", i = 1, mob = "Marine Commodore", n = 8, npcn = "Marine Tree Quest Giver", npc = { 2486, 73, -6789 }, sp = { {2368,76,-7795},{2577,76,-7740},{2685,76,-8066},{3222,76,-7821},{2995,76,-8054},{2498,82,-7357} } },
        { lv = 1725, q = "MarineTreeIsland", i = 2, mob = "Marine Rear Admiral", n = 8, npcn = "Marine Tree Quest Giver", npc = { 2486, 73, -6789 }, sp = { {3754,124,-7403},{3465,124,-7182},{3762,124,-6824},{3974,124,-6932},{3920,146,-7175} } },
        { lv = 1775, q = "DeepForestIsland3", i = 1, mob = "Fishman Raider", n = 8, npcn = "Turtle Adventure Quest Giver", npc = { -10582, 331, -8761 }, sp = { {-10223,333,-8482},{-10118,333,-8175},{-10604,333,-8309},{-10392,333,-8212},{-10524,333,-8598},{-10854,333,-8425} } },
        { lv = 1800, q = "DeepForestIsland3", i = 2, mob = "Fishman Captain", n = 8, npcn = "Turtle Adventure Quest Giver", npc = { -10582, 331, -8761 }, sp = { {-11135,332,-9241},{-11073,332,-8610},{-11210,332,-9073},{-10737,332,-8808},{-11108,332,-8843},{-10828,332,-9049} } },
        { lv = 1825, q = "DeepForestIsland", i = 1, mob = "Forest Pirate", n = 8, npcn = "Deep Forest Quest Giver", npc = { -13234, 332, -7625 }, sp = { {-13106,332,-7706},{-13514,332,-8009},{-13280,332,-7898},{-13600,332,-7742},{-13652,332,-7895},{-13346,332,-7631} } },
        { lv = 1850, q = "DeepForestIsland", i = 2, mob = "Mythological Pirate", n = 8, npcn = "Deep Forest Quest Giver", npc = { -13234, 332, -7625 }, sp = { {-13221,519,-6689},{-13320,519,-6785},{-13221,519,-6902},{-13876,469,-7010},{-13456,469,-7040},{-13732,469,-6827} } },
        { lv = 1900, q = "DeepForestIsland2", i = 1, mob = "Jungle Pirate", n = 8, npcn = "Deep Forest Area 2 Quest Giver", npc = { -12680, 390, -9902 }, sp = { {-11902,331,-10432},{-12306,331,-10353},{-12321,331,-10669},{-11612,336,-10489},{-11708,332,-10700},{-11918,332,-10744},{-12142,332,-10420} } },
        { lv = 1925, q = "DeepForestIsland2", i = 2, mob = "Musketeer Pirate", n = 8, npcn = "Deep Forest Area 2 Quest Giver", npc = { -12680, 390, -9902 }, sp = { {-13076,391,-9890},{-13271,472,-9861},{-13556,391,-9736},{-13199,391,-9602},{-13515,403,-9866},{-13338,472,-9699},{-13418,391,-9962} } },
        { lv = 1975, q = "HauntedQuest1", i = 1, mob = "Reborn Skeleton", n = 8, npcn = "Haunted Castle Quest Giver 1", npc = { -9479, 141, 5566 }, sp = { {-8710,141,6113},{-8763,142,6183},{-8812,143,5872},{-8868,141,6035},{-8682,141,5969},{-8826,141,6166},{-8646,141,5851} } },
        { lv = 2000, q = "HauntedQuest1", i = 2, mob = "Living Zombie", n = 8, npcn = "Haunted Castle Quest Giver 1", npc = { -9479, 141, 5566 }, sp = { {-9956,141,5967},{-10205,152,5862},{-10184,153,5742},{-10062,140,6039},{-10293,153,5961},{-10171,141,6160} } },
        { lv = 2025, q = "HauntedQuest2", i = 1, mob = "Demonic Soul", n = 8, npcn = "Haunted Castle Quest Giver 2", npc = { -9517, 172, 6078 }, sp = { {-9566,172,6235},{-9427,172,6048},{-9345,172,6201},{-9254,172,6050},{-9632,172,6053},{-9754,172,6166} } },
        { lv = 2050, q = "HauntedQuest2", i = 2, mob = "Posessed Mummy", n = 8, npcn = "Haunted Castle Quest Giver 2", npc = { -9517, 172, 6078 }, sp = { {-9400,12,6119},{-9759,27,6369},{-9609,6,6362},{-9449,6,6343},{-9759,27,6052} } },
        { lv = 2075, q = "NutsIslandQuest", i = 1, mob = "Peanut Scout", n = 8, npcn = "Peanut Quest Giver", npc = { -2106, 37, -10196 }, sp = { {-2078,13,-9997},{-1865,9,-10086},{-2065,35,-10067},{-1924,37,-10200},{-2250,9,-9949},{-2377,38,-10308},{-2294,37,-10176} } },
        { lv = 2100, q = "NutsIslandQuest", i = 2, mob = "Peanut President", n = 8, npcn = "Peanut Quest Giver", npc = { -2106, 37, -10196 }, sp = { {-2248,87,-10441},{-2312,87,-10609},{-2395,87,-10456},{-1874,37,-10597},{-1996,37,-10497},{-1993,37,-10683} } },
        { lv = 2125, q = "IceCreamIslandQuest", i = 1, mob = "Ice Cream Chef", n = 8, npcn = "Ice Cream Quest Giver", npc = { -819, 65, -10967 }, sp = { {-502,65,-10874},{-797,65,-10791},{-932,65,-11147},{-1109,65,-10931},{-966,65,-10974},{-715,65,-10920} } },
        { lv = 2150, q = "IceCreamIslandQuest", i = 2, mob = "Ice Cream Commander", n = 8, npcn = "Ice Cream Quest Giver", npc = { -819, 65, -10967 }, sp = { {-675,68,-11372},{-770,126,-11160},{-884,70,-11486},{-529,66,-11349},{-658,130,-11216},{-367,65,-11094} } },
        { lv = 2200, q = "CakeQuest1", i = 1, mob = "Cookie Crafter", n = 8, npcn = "Cake Quest Giver 1", npc = { -2022, 37, -12031 }, sp = { {-2246,37,-12127},{-2343,37,-12009},{-2464,37,-12050},{-2499,37,-12165},{-2322,37,-12217},{-2423,37,-12266},{-2213,37,-11969} } },
        { lv = 2225, q = "CakeQuest1", i = 2, mob = "Cake Guard", n = 8, npcn = "Cake Quest Giver 1", npc = { -2022, 37, -12031 }, sp = { {-1471,35,-12437},{-1418,35,-12256},{-1694,35,-12437},{-1736,35,-12249},{-1531,35,-12132} } },
        { lv = 2250, q = "CakeQuest2", i = 1, mob = "Baking Staff", n = 8, npcn = "Cake Quest Giver 2", npc = { -1928, 38, -12841 }, sp = { {-1980,35,-12984},{-1847,35,-13132},{-1774,35,-12850},{-1721,35,-13087},{-1829,35,-12699},{-1759,35,-12995} } },
        { lv = 2275, q = "CakeQuest2", i = 2, mob = "Head Baker", n = 8, npcn = "Cake Quest Giver 2", npc = { -1928, 38, -12841 }, sp = { {-2263,51,-12711},{-2101,51,-12721},{-2369,51,-12808},{-2389,51,-13018},{-2252,51,-13033},{-2151,51,-13033} } },
        { lv = 2300, q = "ChocQuest1", i = 1, mob = "Cocoa Warrior", n = 8, npcn = "Chocolate Quest Giver 1", npc = { 232, 24, -12200 }, sp = { {6,26,-12305},{-125,26,-12346},{168,26,-12239},{-129,26,-12250},{35,26,-12170} } },
        { lv = 2325, q = "ChocQuest1", i = 2, mob = "Chocolate Bar Battler", n = 8, npcn = "Chocolate Quest Giver 1", npc = { 232, 24, -12200 }, sp = { {701,26,-12708},{807,26,-12773},{718,26,-12558},{599,26,-12395},{583,26,-12551},{833,26,-12671} } },
        { lv = 2350, q = "ChocQuest2", i = 1, mob = "Sweet Thief", n = 8, npcn = "Chocolate Quest Giver 2", npc = { 151, 24, -12775 }, sp = { {-78,26,-12766},{-140,26,-12652},{88,26,-12662},{5,26,-12537},{144,26,-12532} } },
        { lv = 2375, q = "ChocQuest2", i = 2, mob = "Candy Rebel", n = 8, npcn = "Chocolate Quest Giver 2", npc = { 151, 24, -12775 }, sp = { {167,26,-13035},{220,27,-12914},{53,27,-12852},{-72,26,-12940},{48,26,-13029} } },
        { lv = 2400, q = "CandyQuest1", i = 1, mob = "Candy Pirate", n = 8, npcn = "Candy Cane Quest Giver", npc = { -1164, 59, -14493 }, sp = { {-1227,36,-14778},{-1256,34,-14507},{-1428,36,-14638},{-1440,32,-14436},{-1333,24,-14327},{-1379,38,-14803} } },
        { lv = 2425, q = "CandyQuest1", i = 2, mob = "Snow Demon", n = 8, npcn = "Candy Cane Quest Giver", npc = { -1164, 59, -14493 }, sp = { {-898,25,-14734},{-785,25,-14632},{-771,14,-14434},{-814,15,-14323},{-936,14,-14552} } },
        { lv = 2450, q = "TikiQuest1", i = 1, mob = "Isle Outlaw", n = 8, npcn = "Tiki Quest Giver 1", npc = { -16549, 56, -173 }, sp = { {-16122,12,-257},{-16163,12,-99},{-16290,23,-179},{-16434,57,-196},{-16352,24,-282} } },
        { lv = 2475, q = "TikiQuest1", i = 2, mob = "Island Boy", n = 8, npcn = "Tiki Quest Giver 1", npc = { -16549, 56, -173 }, sp = { {-16992,13,-186},{-16905,13,-74},{-16662,57,-253},{-16883,23,-251},{-16736,22,-132} } },
        { lv = 2500, q = "TikiQuest2", i = 1, mob = "Sun-kissed Warrior", n = 8, npcn = "Tiki Quest Giver 2", npc = { -16541, 55, 1052 }, sp = { {-16414,57,1054},{-16052,10,1062},{-16153,14,942},{-16186,25,1098},{-16357,21,1006} } },
        { lv = 2525, q = "TikiQuest2", i = 2, mob = "Isle Champion", n = 8, npcn = "Tiki Quest Giver 2", npc = { -16541, 55, 1052 }, sp = { {-16736,23,1111},{-16619,58,1100},{-16787,25,992},{-16941,14,1071},{-16901,12,970} } },
        { lv = 2550, q = "TikiQuest3", i = 1, mob = "Serpent Hunter", n = 8, npcn = "Tiki Quest Giver 3", npc = { -16665, 105, 1580 }, sp = { {-16521,106,1489},{-16621,122,1291},{-16536,107,1347},{-16600,71,1758},{-16443,72,1693} } },
        { lv = 2575, q = "TikiQuest3", i = 2, mob = "Skull Slayer", n = 8, npcn = "Tiki Quest Giver 3", npc = { -16665, 105, 1580 }, sp = { {-16949,193,1644},{-16829,193,1753},{-16855,122,1478},{-16813,72,1757},{-16986,59,1633},{-16812,86,1542} } },
        { lv = 2600, q = "SubmergedQuest1", i = 1, mob = "Reef Bandit", n = 8, npcn = "Submerged Quest Giver 1", npc = { 10781, -2088, 9260 }, sp = { {10884,-2160,9076},{10980,-2160,9052},{11040,-2156,9279},{11085,-2160,9130},{10900,-2145,9279} } },
        { lv = 2625, q = "SubmergedQuest1", i = 2, mob = "Coral Pirate", n = 8, npcn = "Submerged Quest Giver 1", npc = { 10781, -2088, 9260 }, sp = { {10824,-2087,9357},{10704,-2087,9255},{10840,-2087,9486},{10647,-2087,9304},{10733,-2087,9411} } },
        { lv = 2650, q = "SubmergedQuest2", i = 1, mob = "Sea Chanter", n = 8, npcn = "Submerged Quest Giver 2", npc = { 10884, -2087, 10034 }, sp = { {10466,-2087,10107},{10786,-2087,10105},{10680,-2057,9934},{10582,-2072,10021},{10626,-2087,10192} } },
        { lv = 2675, q = "SubmergedQuest2", i = 2, mob = "Ocean Prophet", n = 8, npcn = "Submerged Quest Giver 2", npc = { 10884, -2087, 10034 }, sp = { {11130,-2008,10052},{11112,-2007,10202},{10924,-1999,10121},{11003,-2007,10225},{10862,-2007,10245} } },
        { lv = 2700, q = "SubmergedQuest3", i = 1, mob = "High Disciple", n = 8, npcn = "Submerged Quest Giver 3", npc = { 9637, -1993, 9616 }, sp = { {9778,-1995,9721},{9886,-1995,9630},{9835,-1995,9534},{9854,-1995,9964},{9778,-1995,9877} } },
        { lv = 2725, q = "SubmergedQuest3", i = 2, mob = "Grand Devotee", n = 8, npcn = "Submerged Quest Giver 3", npc = { 9637, -1993, 9616 }, sp = { {9720,-1990,10134},{9609,-1994,9956},{9589,-1994,9705},{9559,-1994,9799},{9620,-1994,9872},{9561,-1990,10090} } },
      },
    }

-- ============================================================================
--  ENGINE  (movement, bring mob, attack, fruit click, double attack)
-- ============================================================================
local Engine = (function()
	local E = { Ready = false, OnStatus = function() end }
	local Flags = Lib.Flags
	local cloneref_ = cloneref or function(x) return x end
	local alive = true
	local PID = game.PlaceId
	local Sea1 = (PID == 2753915549 or PID == 85211729168715)
	local Sea2 = (PID == 4442272183 or PID == 79091703265657)
	local Sea3 = (PID == 7449423635 or PID == 100117331123089)
	E.Sea = Sea1 and 1 or (Sea2 and 2 or 3)
	function E.Stop() alive = false end

	local bringPos = nil      -- where the mobs are pulled to
	local lockedMob = nil
	genv.OnFarm = false
	-- farm registry: the first flag that is on (in this order) owns the character
	E.Prio = { "FruitCollect", "VulcFull", "VulcFind", "VulcMagnet", "VulcEvent", "VulcBone", "VulcEgg", "LevAttack", "LevHeart", "PirateRaid", "SeaOn", "MirageFind", "KitFind", "RaidMaster", "FactoryRaid", "RaceMaster", "FullDraco", "DracoTrial", "DracoFlowers", "DracoTalon", "SubMaster", "Tushita", "SwordMastery", "Elite", "BossFarm", "ChestFarm", "Tyrant", "DoughPrince", "Bones", "FishFarm", "FarmLevel", "Mastery", "NearMobs" }
	E.DefaultPrio = {}
	for i, f in ipairs(E.Prio) do E.DefaultPrio[i] = f end
	-- rebuilds the priority list from an ordered list of picks; everything not picked keeps its default order
	function E.SetPrio(picks)
		local used, out = {}, {}
		for _, f in ipairs(picks) do
			if f and f ~= "" and not used[f] then
				for _, d in ipairs(E.DefaultPrio) do
					if d == f then used[f] = true out[#out + 1] = f break end
				end
			end
		end
		for _, d in ipairs(E.DefaultPrio) do
			if not used[d] then out[#out + 1] = d end
		end
		E.Prio = out
	end
	E.Hold = {}               -- flag -> true while a boss routine has taken over from the normal mob farm of that flag
	E.HasWork = {}            -- flag -> function() true when that farm has something to do right now (flags without one always do)
	function E.Current()
		if Flags.PauseAll == true then return nil end
		for _, f in ipairs(E.Prio) do
			if Flags[f] == true then
				local w = E.HasWork[f]
				local ok, has = true, true
				if w then ok, has = pcall(w) end
				if ok and has then return f end
			end
		end
		return nil
	end
	local function farmOn() return alive and E.Ready and (E.Force == true or E.Current() ~= nil) end
	function E.Owns(flag) return alive and E.Ready and E.Current() == flag end
	E.WeaponOverride = nil    -- optional function() -> "Melee" | "Sword" | "Fruit" | "Gun" while a special farm runs
	function E.WeaponNow() local o = E.WeaponOverride and E.WeaponOverride() return o or Flags.Weapon end
	E.ExtraTargets = nil      -- optional function(root) -> { {model, part}, ... } for non-NPC targets (sea monsters, ships)

	-- ------------------------------------------------------------ helpers
	local function upright(cf, root)
		local pos, look = cf.Position, cf.LookVector
		local flat = Vector3.new(look.X, 0, look.Z)
		if flat.Magnitude < 0.05 then
			local l2 = root and root.CFrame.LookVector or Vector3.new(0, 0, -1)
			flat = Vector3.new(l2.X, 0, l2.Z)
			if flat.Magnitude < 0.05 then flat = Vector3.new(0, 0, -1) end
		end
		return CFrame.new(pos, pos + flat.Unit)
	end
	local function settle(root)
		if not root then return end
		root.CFrame = upright(root.CFrame, root)
		root.AssemblyAngularVelocity = Vector3.zero
		root.AssemblyLinearVelocity = Vector3.zero
	end
	local BODY = { Head = true, UpperTorso = true, LowerTorso = true, Torso = true }
	local function restoreBody(char)
		if not char then return end
		for _, p in ipairs(char:GetChildren()) do
			if p:IsA("BasePart") and BODY[p.Name] then p.CanCollide = true end
		end
	end

	-- ------------------------------------------------------------ tween manager
	local TM = { tween = nil, part = nil, goal = nil, running = false }
	function TM.cancelOnly()
		if TM.tween then pcall(function() TM.tween:Cancel() TM.tween:Destroy() end) end
		TM.tween, TM.part, TM.goal, TM.running = nil, nil, nil, false
	end
	function TM.play(part, info, props, eps)
		-- no tween at all while a Gravity TP is in progress (teleport + 1 s wait + remote)
		if E.GravBusy then return end
		if not part or not info or not props or not props.CFrame then return end
		eps = eps or 12
		if TM.tween and TM.part == part and TM.goal and eps >= (TM.goal.Position - props.CFrame.Position).Magnitude then return TM.tween end
		TM.cancelOnly()
		local tn = TweenService:Create(part, info, props)
		TM.tween, TM.part, TM.goal, TM.running = tn, part, props.CFrame, true
		tn.Completed:Connect(function()
			if TM.tween == tn then
				TM.tween, TM.part, TM.goal, TM.running = nil, nil, nil, false
				pcall(function() tn:Destroy() end)
			end
		end)
		tn:Play()
		return tn
	end
	function TM.cancel()
		local char = LP.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if TM.tween or (root and root:FindFirstChild("FloatForce")) then
			TM.cancelOnly()
			pcall(function()
				if not char then return end
				restoreBody(char)
				local hum = char:FindFirstChildOfClass("Humanoid")
				if hum then hum.PlatformStand = false end
				if root and root:FindFirstChild("FloatForce") then root.FloatForce:Destroy() end
				if root then settle(root) end
			end)
		end
	end

	local function stopFarmState()
		genv.OnFarm = false
		lockedMob = nil
		bringPos = nil
		TM.cancelOnly()
		local char = LP.Character
		if not char then return end
		local root = char:FindFirstChild("HumanoidRootPart")
		local hum = char:FindFirstChildOfClass("Humanoid")
		if root then
			for _, c in ipairs(root:GetChildren()) do if c.Name == "FloatForce" then c:Destroy() end end
			root.Anchored = false
			root.AssemblyLinearVelocity = Vector3.zero
			root.AssemblyAngularVelocity = Vector3.zero
			settle(root)
		end
		restoreBody(char)
		if hum then
			hum.AutoRotate = true
			hum.PlatformStand = false
			hum.Sit = false
			hum:ChangeState(Enum.HumanoidStateType.GettingUp)
		end
	end
	E.StopFarmState = stopFarmState

	-- Insta TP was removed: the Gravity TP is the only instant teleport
	function E.InstaGo() return false end

	-- ------------------------------------------------------------ islands: is the target on the island you are standing on?
	-- the real islands of the game (the spot of the main quest NPC of each island). Used by the Gravity TP: a trip inside the same island is the tween, a trip to another island is the teleport
	E.RealIslands = {
		[1] = {
			{ "Pirate Village (Starter)", Vector3.new(1052, 11, 1558) }, { "Jungle", Vector3.new(-1680, 49, 176) }, { "Middle Town", Vector3.new(-1152, 14, 3863) },
			{ "Desert", Vector3.new(922, 5, 4202) }, { "Frozen Village", Vector3.new(1401, 77, -1311) }, { "Marine Fortress", Vector3.new(-4699, 5, 4228) },
			{ "Skylands", Vector3.new(-5406, 410, -694) }, { "Prison", Vector3.new(5208, 16, 737) }, { "Colosseum", Vector3.new(-1342, 11, -2929) },
			{ "Magma Village", Vector3.new(-5309, 17, 8483) }, { "Underwater City", Vector3.new(61406, 24, 1627) }, { "Sky Island (Upper Yard)", Vector3.new(-5949, 5468, 2086) },
			{ "Sky Island (Royal)", Vector3.new(-7033, 5591, 1353) }, { "Fountain City", Vector3.new(5264, 75, 4088) },
		},
		[2] = {
			{ "Kingdom of Rose", Vector3.new(-430, 72, 1836) }, { "Factory / Swan Room", Vector3.new(638, 72, 918) }, { "Green Zone", Vector3.new(-2441, 72, -3216) },
			{ "Graveyard", Vector3.new(-5497, 48, -795) }, { "Snow Mountain", Vector3.new(610, 400, -5372) }, { "Hot And Cold (Ice)", Vector3.new(-6231, 81, -4851) },
			{ "Hot And Cold (Fire)", Vector3.new(-5403, 28, -5372) }, { "Cursed Ship", Vector3.new(1041, 121, 32909) }, { "Ice Castle", Vector3.new(5668, 27, -6486) },
			{ "Forgotten Island", Vector3.new(-3054, 238, -10143) }, { "Usoap's Island", Vector3.new(4747, 12, 2848) }, { "Dark Arena", Vector3.new(3779, 21, -3501) },
		},
		[3] = {
			{ "Port Town", Vector3.new(-450, 108, 5951) }, { "Hydra Island", Vector3.new(6735, 127, -711) }, { "Hydra Island (Top)", Vector3.new(5214, 1000, 760) },
			{ "Great Tree", Vector3.new(2486, 73, -6789) }, { "Floating Turtle", Vector3.new(-13234, 332, -7625) }, { "Floating Turtle (Mythological)", Vector3.new(-10582, 331, -8761) },
			{ "Floating Turtle (Jungle)", Vector3.new(-12680, 390, -9902) }, { "Haunted Castle", Vector3.new(-9479, 141, 5566) }, { "Peanut Island", Vector3.new(-2106, 37, -10196) },
			{ "Ice Cream Island", Vector3.new(-819, 65, -10967) }, { "Cake Land", Vector3.new(-2022, 37, -12031) }, { "Chocolate Island", Vector3.new(232, 24, -12200) },
			{ "Candy Island", Vector3.new(-1164, 59, -14493) }, { "Tiki Outpost", Vector3.new(-16549, 56, -173) }, { "Submerged Island", Vector3.new(10781, -2088, 9260) },
			{ "Castle on the Sea", Vector3.new(-5075, 316, -3153) }, { "Mansion (Floating Turtle)", Vector3.new(-12471, 375, -7552) }, { "Temple of Time", Vector3.new(28286, 14897, 103) },
		},
	}
	local ISLE_GROUP = { ["Factory / Swan Room"] = "Kingdom of Rose", ["Mansion (Floating Turtle)"] = "Floating Turtle" }
	-- extra reference points of islands that are longer than 1500 studs (the other quest givers of the Tiki Outpost)
	local ISLE_EXTRA = { [3] = { { "Tiki Outpost", Vector3.new(-16541, 55, 1052) }, { "Tiki Outpost", Vector3.new(-16665, 105, 1580) } } }
	local function isleKey(pos)
		local sea = E.Sea or 3
		local best, bd = nil, 1e9
		for _, list in ipairs({ E.RealIslands[sea] or E.RealIslands[3], ISLE_EXTRA[sea] or {} }) do
			for _, it in ipairs(list) do
				local d = (it[2] - pos).Magnitude
				if d < bd then bd, best = d, it[1] end
			end
		end
		if not best or bd > 1500 then return nil end
		best = ISLE_GROUP[best] or best
		return (string.gsub(best, "%s*%b()", ""))
	end
	E.IsleKey = isleKey
	function E.SameIsland(a, b)
		local d = (a - b).Magnitude
		if d < 400 then return true end
		local ka, kb = isleKey(a), isleKey(b)
		if ka == nil and kb == nil then return d < 1500 end   -- neither is near a known island (open sea, event islands): the plain distance
		return ka ~= nil and ka == kb
	end

	-- ------------------------------------------------------------ Gravity TP (needs the Gravity fruit in the backpack or in the hand)
	-- instant teleport to the target together with the Gravity F remote; 1 s after landing the second F remote; no tween meanwhile
	function E.HasGravity()
		local function has(c)
			if not c then return false end
			for _, t in ipairs(c:GetChildren()) do
				if t:IsA("Tool") and string.find(string.lower(t.Name), "gravity", 1, true) then return true end
			end
			return false
		end
		return has(LP:FindFirstChild("Backpack")) or has(LP.Character)
	end
	-- the Gravity TP is on when either of its toggles is on: "Gravity TP", or "Gravity TP: Remote At My Position" (that one works by itself)
	function E.GravOn() return Flags.GravityTP == true end
	-- Gravity fruit click: keeps firing the TAP remote (MoonSpy: "TAP", <NPC position>, <your position>), twice per click, at the enemies being farmed
	E.GT = { at = 0 }
	-- the Auto Electro is clicking a cloud with the Gravity fruit (it stamps E.GravCloudAt on every click): the click on the enemies waits meanwhile
	function E.GravCloudOn() return os.clock() - (E.GravCloudAt or 0) < 1.5 end
	function E.GravityTap(list, root, char)
		if Flags.GravityClick ~= true or os.clock() - E.GT.at < 0.15 then return end
		local tool = char and char:FindFirstChildOfClass("Tool")
		if not (tool and string.find(string.lower(tool.Name), "gravity", 1, true)) then return end
		local hum = char:FindFirstChildOfClass("Humanoid")
		local rf = hum and hum:FindFirstChild("")
		if not (rf and rf:IsA("RemoteFunction")) then return end
		E.GT.at = os.clock()
		local me = root.Position
		for i = 1, 2 do
			local e = list[i] or list[1]
			local part = e and e[2]
			if part and part.Parent then
				local pos = part.Position
				task.spawn(function() pcall(function() rf:InvokeServer("TAP", pos, me) end) end)
			end
		end
	end
	-- Gravity click: runs together with Double Attack (any weapon selected: fruit, melee, sword...) while a farm is working and the Gravity fruit is owned.
	-- Fires the TAP remote (twice per click) on the position of the nearest living enemy
	task.spawn(function()
		local WSv = game:GetService("Workspace")
		while Lib.Gui ~= nil and Lib.Gui.Parent ~= nil do
			task.wait(0.15)
			local heldG = false
			pcall(function()
				local t = LP.Character and LP.Character:FindFirstChildOfClass("Tool")
				heldG = t ~= nil and string.find(string.lower(t.Name), "gravity", 1, true) ~= nil
			end)
			-- Gravity in the hand: the click works on the nearby NPCs on its own; otherwise it rides on Double Attack while a farm is working
			if not E.GravBusy and not (E.InGravTrip and E.InGravTrip()) and not E.GravCloudOn() and Flags.PauseAll ~= true and E.Busy and E.Busy() and (heldG or Flags.DoubleAttack == true) then
				pcall(function()
					if not E.HasGravity() then return end
					local char = LP.Character
					local root = char and char:FindFirstChild("HumanoidRootPart")
					local hum = char and char:FindFirstChildOfClass("Humanoid")
					if not (root and hum) or hum.Health <= 0 then return end
					local rf = hum:FindFirstChild("")
					if not (rf and rf:IsA("RemoteFunction")) then return end
					local best, bd = nil, 600
					local folder = WSv:FindFirstChild("Enemies")
					if folder then
						for _, m in ipairs(folder:GetChildren()) do
							local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
							if h and r and h.Health > 0 then
								local d = (r.Position - root.Position).Magnitude
								if d < bd then best, bd = r, d end
							end
						end
					end
					-- other players count as targets too
					for _, pl in ipairs(Players:GetPlayers()) do
						if pl ~= LP and pl.Character then
							local h, r = pl.Character:FindFirstChildOfClass("Humanoid"), pl.Character:FindFirstChild("HumanoidRootPart")
							if h and r and h.Health > 0 then
								local d = (r.Position - root.Position).Magnitude
								if d < bd then best, bd = r, d end
							end
						end
					end
					if not best then return end
					local me, pos = root.Position, best.Position
					for _ = 1, 2 do
						task.spawn(function() pcall(function() rf:InvokeServer("TAP", pos, me) end) end)
					end
				end)
			end
		end
	end)
	-- the last Gravity TP in words: short = what fits in the status row, long = the line that goes to the Activity Log
	function E.GravLine(short)
		local g = E.GT
		local i = g and g.info
		if not i then return "No Gravity TP yet" end
		local rs = g.rs or {}
		local state = i.landed and "landed" or "NOT landed"
		if short then return string.format("%s | R1 %s | R2 %s", state, rs.r1 or "-", rs.r2 or "-") end
		local way = (i.mode == 3 and "remote first" or (i.mode == 4 and "teleport, then remote" or "remote with the teleport"))
		return string.format("Gravity TP %s | %s | %d studs | %s | R1 %s | R2 %s", i.time, way, i.trip, state, rs.r1 or "-", rs.r2 or "-")
	end
	-- tells why the Gravity TP was skipped (at most once every 10 s)
	function E.GravWarn(msg)
		if os.clock() - (E.GT.warnAt or 0) < 10 then return end
		E.GT.warnAt = os.clock()
		pcall(function() Lib.Notify("Moon Hub", msg .. " [" .. tostring(E.Current and E.Current() or "?") .. "]", 5) end)
	end
	function E.GravHolding() return E.GravHold ~= nil and os.clock() - E.GravHold < 45 end
	function E.InGravTrip() return E.GravTrip == true and os.clock() - (E.GravTripAt or 0) < 45 end
	do
		local function gravityTool()
			for _, c in ipairs({ LP:FindFirstChild("Backpack"), LP.Character }) do
				if c then
					for _, t in ipairs(c:GetChildren()) do
						if t:IsA("Tool") and string.find(string.lower(t.Name), "gravity", 1, true) then return t end
					end
				end
			end
		end
		-- the skill frame on the screen (used to read the F cooldown)
		local function skillFrame(tool, key)
			local pg = LP:FindFirstChild("PlayerGui")
			local main = pg and pg:FindFirstChild("Main")
			if not main then return nil end
			local skills = main:FindFirstChild("Skills")
			local gui = (skills and skills:FindFirstChild(tool.Name)) or main:FindFirstChild(tool.Name)
			return gui and gui:FindFirstChild(key)
		end
		-- true = ready, false = on cooldown, nil = could not read
		local function fReady(tool)
			local frame = skillFrame(tool, "F")
			if not frame then return nil end
			local title, bar = frame:FindFirstChild("Title"), frame:FindFirstChild("Cooldown")
			local titleOk = title and title.TextColor3 == Color3.fromRGB(255, 255, 255)
			local barOk = bar and bar.AbsoluteSize.X <= 0
			if title and bar then return titleOk and barOk end
			if title then return titleOk and true or false end
			if bar then return barOk and true or false end
			return nil
		end
		-- the Humanoid has several unnamed RemoteFunctions: all of them are returned (unnamed first) and F goes to each one
		local function getRemotes(hum)
			local list = {}
			for _, c in ipairs(hum:GetChildren()) do
				if c:IsA("RemoteFunction") and c.Name == "" then list[#list + 1] = c end
			end
			for _, c in ipairs(hum:GetChildren()) do
				if c:IsA("RemoteFunction") and c.Name ~= "" and c.Name ~= "CommF_" then list[#list + 1] = c end
			end
			if #list > 0 then return list end
		end
		-- keeps the other loops (weapon, attack, tween) waiting while a long wait goes on
		local function keepBusy()
			E.GravHold = os.clock()
			if E.GravTrip then E.GravTripAt = os.clock() end
		end
		-- every remote goes out in its own thread (InvokeServer waits for the server); the best answer is kept for the status row
		local function fire(list, tag, ...)
			local args = table.pack(...)
			local rs = E.GT.rs
			for _, rf in ipairs(list) do
				task.spawn(function()
					local ok, res = pcall(function() return rf:InvokeServer(table.unpack(args, 1, args.n)) end)
					if ok and res ~= nil then
						rs[tag] = "ok: " .. tostring(res)
					elseif ok then
						if not rs[tag] or string.sub(rs[tag], 1, 5) == "error" then rs[tag] = "ok" end
					elseif not rs[tag] then
						rs[tag] = "error: " .. tostring(res)
					end
				end)
			end
		end
		-- one way of using the remote together with the teleport
		local function attempt(rootp, rfs, cf, aim, mode)
			if mode == 3 then -- remote first, teleport 0.3 s later
				fire(rfs, "r1", "F", true, rootp.CFrame, cf.Position, false)
				task.wait(0.3)
				rootp.AssemblyLinearVelocity = Vector3.zero
				rootp.CFrame = cf
			elseif mode == 4 then -- teleport first, remote 0.1 s later
				rootp.AssemblyLinearVelocity = Vector3.zero
				rootp.CFrame = cf
				task.wait(0.1)
				fire(rfs, "r1", "F", true, rootp.CFrame, aim, true)
			else -- 1: last value false | 2: last value true
				fire(rfs, "r1", "F", true, cf, aim, mode == 2)
				rootp.AssemblyLinearVelocity = Vector3.zero
				rootp.CFrame = cf
			end
			task.wait(0.4)
			-- did it land? (the server moves you back when it refuses)
			return (rootp.Position - cf.Position).Magnitude <= 40
		end
		local MAX_FAILS = 3
		-- the reset is only for trips to another island, and at most once every 40 s
		local function canReset(rootp, cf)
			return os.clock() - (E.GT.resetAt or 0) > 40 and (rootp.Position - cf.Position).Magnitude >= 1500 and not E.SameIsland(rootp.Position, cf.Position)
		end
		-- missed teleports are counted per destination; the count starts over after 30 s without a new miss
		local function countFail(cf)
			local g = E.GT
			if not g.failPos or (g.failPos - cf.Position).Magnitude > 600 or os.clock() - g.failAt > 30 then g.fails = 0 end
			g.fails, g.failPos, g.failAt = g.fails + 1, cf.Position, os.clock()
			return g.fails
		end
		local function teleport(cf, owner)
			local char = LP.Character
			local rootp = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if not (rootp and hum) or hum.Health <= 0 then return false, "no character" end
			local tool = gravityTool()
			if not tool then return false, "no Gravity fruit in your backpack or hand" end
			-- the farm was switched, the toggle was turned off or the character died: the trip is dropped
			local function dropped()
				return LP.Character ~= char or hum.Health <= 0 or not E.GravOn() or (E.Current and E.Current() ~= owner)
			end
			local rfs = getRemotes(hum)
			if not rfs then
				-- the remote only shows up on the Humanoid after the tool is equipped: hold it and wait up to 3 s
				if tool.Parent ~= char then pcall(function() hum:EquipTool(tool) end) end
				local t0 = os.clock()
				while not rfs and os.clock() - t0 < 3 do
					task.wait(0.1)
					rfs = getRemotes(hum)
				end
				-- fallback: RemoteFunctions inside the tool / character
				if not rfs then
					local list = {}
					for _, scope in ipairs({ tool, char }) do
						for _, d in ipairs(scope:GetDescendants()) do
							if d:IsA("RemoteFunction") and d.Name ~= "CommF_" then list[#list + 1] = d end
						end
					end
					if #list > 0 then rfs = list end
				end
			end
			if not rfs then return false, "remote not found" end
			-- F cooldown: 5.5 s after the last teleport, then the screen reading (up to 40 s)
			while E.GT.lastUse and os.clock() - E.GT.lastUse < 5.5 do
				if dropped() then return false, "dropped" end
				keepBusy()
				task.wait(0.1)
			end
			local t1 = os.clock()
			while fReady(tool) == false and os.clock() - t1 < 40 do
				if dropped() then return false, "dropped" end
				keepBusy()
				task.wait(0.2)
			end
			if fReady(tool) == false then return false, "Gravity F on cooldown" end
			if dropped() then return false, "dropped" end
			keepBusy()
			pcall(function() LP:RequestStreamAroundAsync(cf.Position) end)
			-- aim point: 100 studs ahead of the destination, on the ground
			local look = Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z)
			look = look.Magnitude > 0.01 and look.Unit or Vector3.new(0, 0, -1)
			local ahead = cf.Position + look * 100
			local aim = ahead - Vector3.new(0, 100, 0)
			local rp = RaycastParams.new()
			rp.FilterDescendantsInstances = { char }
			rp.FilterType = Enum.RaycastFilterType.Exclude
			local hit = workspace:Raycast(ahead, Vector3.new(0, -2000, 0), rp)
			if hit then aim = hit.Position end
			-- the last way that worked goes first
			local first = E.GT.lastMode or 1
			local order = { first }
			for md = 1, 4 do if md ~= first then order[#order + 1] = md end end
			E.GT.rs = {}
			pcall(TM.cancelOnly)
			for i, md in ipairs(order) do
				if dropped() then return false, "dropped" end
				if i == 2 and tool.Parent ~= char then -- first miss: hold the Gravity
					pcall(function() hum:EquipTool(tool) end)
					task.wait(0.3)
				end
				rootp = char:FindFirstChild("HumanoidRootPart")
				if not rootp then return false, "no character" end
				keepBusy()
				E.GT.toAt = os.clock()
				local trip = math.floor((cf.Position - rootp.Position).Magnitude)
				local landed = attempt(rootp, rfs, cf, aim, md)
				E.GT.info = { time = os.date("%H:%M:%S"), mode = md, trip = trip, landed = landed }
				if landed then
					E.GT.lastMode = md
					E.GT.lastUse = os.clock()
					E.GT.fails = 0
					task.wait(1) -- second remote after the teleport
					fire(rfs, "r2", "F", cf)
					task.delay(0.5, function() pcall(E.OnStatus, E.GravLine(false)) end)
					return true
				end
				if countFail(cf) >= MAX_FAILS then
					local now = char:FindFirstChild("HumanoidRootPart")
					if now and not dropped() and canReset(now, cf) then return false, "reset" end
				end
			end
			return false, "no way landed"
		end
		-- teleport used right after the respawn: remote with a zero aim point together with the teleport, second remote with your position
		local function respawnGo(char, cf)
			local rootp = char:FindFirstChild("HumanoidRootPart")
			local hum = char:FindFirstChildOfClass("Humanoid")
			if not (rootp and hum) then return false end
			-- the new character starts with an empty hand: the fruit goes in before the teleport
			local tool = gravityTool()
			if not tool then return false end
			if tool.Parent ~= char then
				pcall(function() hum:EquipTool(tool) end)
				task.wait(0.25)
			end
			local rf
			local t0 = os.clock()
			while not rf and os.clock() - t0 < 3 do
				local list = getRemotes(hum)
				rf = list and list[1]
				if not rf then task.wait(0.1) end
			end
			if not rf then return false end
			keepBusy()
			E.GT.rs = {}
			E.GT.toAt = os.clock()
			task.spawn(function() pcall(function() LP:RequestStreamAroundAsync(cf.Position) end) end)
			local trip = math.floor((cf.Position - rootp.Position).Magnitude)
			fire({ rf }, "r1", "F", true, cf, Vector3.new(0, 0, 0), true)
			rootp.AssemblyLinearVelocity = Vector3.zero
			rootp.CFrame = cf
			task.wait(0.4)
			local landed = (rootp.Position - cf.Position).Magnitude <= 40
			task.wait(0.1)
			fire({ rf }, "r2", "F", rootp.CFrame)
			E.GT.info = { time = os.date("%H:%M:%S"), mode = 5, trip = trip, landed = landed }
			if landed then E.GT.lastUse = os.clock() end
			task.delay(0.5, function() pcall(E.OnStatus, E.GravLine(false)) end)
			return landed
		end
		-- resets the character, remembers the destination and teleports there after respawning
		local function resetAndGo(cf, owner)
			local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
			if not hum then return false, "no character" end
			E.GT.resetAt, E.GT.fails = os.clock(), 0
			E.GravWarn("Gravity TP failed " .. MAX_FAILS .. " times: resetting the character")
			local newChar = nil
			local con = LP.CharacterAdded:Connect(function(c) newChar = c end)
			pcall(function() hum.Health = 0 end)
			local t0 = os.clock()
			while not newChar and os.clock() - t0 < 12 do
				keepBusy()
				task.wait(0.2)
			end
			pcall(function() con:Disconnect() end)
			if not newChar then return false, "no respawn after the reset" end
			newChar:WaitForChild("HumanoidRootPart", 8)
			newChar:WaitForChild("Humanoid", 8)
			keepBusy()
			task.wait(1.5)
			-- farm switched or Gravity TP turned off while respawning: the trip is dropped
			if not E.GravOn() or (E.Current and E.Current() ~= owner) then return false, "dropped" end
			pcall(TM.cancelOnly)
			if respawnGo(newChar, cf) then return true end
			return false, "did not land after the reset"
		end
		function E.GravityTry(root, cf)
			if not root or not cf or E.GravBusy then return false end
			E.GravBusy = true
			E.GravHold = os.clock()
			local owner = E.Current and E.Current()
			local okT, res, why = pcall(teleport, cf, owner)
			if okT and not res and why == "reset" then
				okT, res, why = pcall(resetAndGo, cf, owner)
			end
			E.GravBusy = false
			E.GravHold = nil
			if not okT then
				E.GravWarn("Gravity TP error: " .. tostring(res))
				return false
			end
			if not res and why ~= "dropped" then E.GravWarn("Gravity TP: " .. tostring(why)) end
			return res
		end
	end
	-- direct teleport used by the fruit code: Gravity TP when it is on and the trip is long enough, otherwise a plain CFrame set
	function E.GravOrSet(root, cf)
		if root and cf and E.GravOn() and (cf.Position - root.Position).Magnitude >= (tonumber(Flags.GravityMin3) or 100) then
			if E.HasGravity() then
				if E.GravityTry(root, cf) then return true end
			else
				E.GravWarn("Gravity TP is on but there is no Gravity fruit in your backpack or hand")
			end
		end
		root.AssemblyLinearVelocity = Vector3.zero
		root.CFrame = cf
		return false
	end
	-- ------------------------------------------------------------ travel
	local function tp(target, force, hop)
		if E.GravBusy or E.InGravTrip() then
			-- a Gravity trip is going on (another thread): wait for it, then go on from where it ended
			local t0 = os.clock()
			while (E.GravBusy or E.InGravTrip()) and os.clock() - t0 < 60 do task.wait(0.05) end
		end
		if not farmOn() then return end
		local char = LP.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not root then return end
		local hum = char:FindFirstChild("Humanoid")
		local onBoat = hum and hum.SeatPart ~= nil and hum.SeatPart:IsA("VehicleSeat") and Flags.BoatTween == true and not (E.GravOn() and E.HasGravity())
		if hum and hum.Sit and not onBoat then
			hum.Jump = true
			hum.Sit = false
			task.wait(0.1)
		end
		if not farmOn() then return end
		genv.OnFarm = true
		local pos = typeof(target) == "CFrame" and target.Position or target
		local cf = upright(typeof(target) == "CFrame" and target or CFrame.new(pos), root)
		if Flags.BoatTween == true and not (E.GravOn() and E.HasGravity()) and E.BoatTween and E.BoatTween(root, hum, pos) then return end
		if not root:FindFirstChild("FloatForce") then
			local bv = Instance.new("BodyVelocity")
			bv.Name = "FloatForce"
			bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
			bv.Velocity = Vector3.zero
			bv.Parent = root
		end
		local sub = Vector3.new(11538.599609375, -2154.7021484375, 9827.3125)
		if Sea3 and (pos - sub).Magnitude <= 3000 and (sub - root.Position).Magnitude > 3000 then
			local gate = CFrame.new(-16269.4082, 23.9799957, 1371.66235, -0.999388933, 0, -0.0349550731, 0, 1, 0, 0.0349550731, 0, -0.999388933)
			local d = (gate.Position - root.Position).Magnitude
			if d < 8 then
				RS.Modules.Net:FindFirstChild("RF/SubmarineWorkerSpeak"):InvokeServer("TravelToSubmergedIsland")
				RS.Remotes.CommF_:InvokeServer("SetLastSpawnPoint", "SubmergedIsland")
				TM.cancel()
			else
				if E.InstaGo(root, gate) then TM.cancelOnly() else TM.play(root, TweenInfo.new(d / 170, Enum.EasingStyle.Linear), { CFrame = gate }) end
			end
			return
		end
		if Sea3 and (pos - sub).Magnitude > 3000 and (sub - root.Position).Magnitude <= 3000 then
			local gate = CFrame.new(11427.9189, -2156.36401, 9726.24023, -0.929097056, 0, 0.369835705, 0, 1, 0, -0.369835705, 0, -0.929097056)
			local d = (gate.Position - root.Position).Magnitude
			if d < 8 then
				RS.Modules.Net:FindFirstChild("RF/SubmarineTransportation"):InvokeServer("GetAvailableLocations")
				RS.Modules.Net:FindFirstChild("RF/SubmarineTransportation"):InvokeServer("InitiateTeleport", "Tiki Outpost")
				TM.cancel()
			else
				if E.InstaGo(root, gate) then TM.cancelOnly() else TM.play(root, TweenInfo.new(d / 170, Enum.EasingStyle.Linear), { CFrame = gate }) end
			end
			return
		end
		local dist = (pos - root.Position).Magnitude
		if dist <= 15 then
			TM.cancel()
			root.CFrame = cf
			return
		end
		-- quest trips (giver <-> enemies) inside the same island are jumps instead of a flight: nothing is lost on the way
		if hop == true and Flags.QuestInstant ~= false and dist <= 2500 and E.SameIsland(root.Position, pos) and not E.InGravTrip() and not E.GravBusy then
			TM.cancelOnly()
			root.CFrame = cf
			root.AssemblyLinearVelocity = Vector3.zero
			return
		end
		-- Gravity TP: a trip to ANOTHER island (by the island name, not by the distance) is a teleport instead of the tween, only while the Gravity fruit is owned.
		-- inside the island you already stand on it is the tween. A failed trip between islands is tried again (never the tween): the farm does not go on until it landed
		local cur = E.Current and E.Current()
		local forced = force == true or E.GravForce == true   -- a trip that surely goes to another island (Kitsune, Mirage, Prehistoric...)
		local onIsland = not forced and E.SameIsland(root.Position, pos)
		if E.GravOn() and not onIsland and dist >= (forced and 300 or (tonumber(Flags.GravityMin3) or 100)) then
			if E.HasGravity() then
				local staticDest = E.IsleKey(pos) ~= nil   -- a known island stays where it is: a failed trip is tried again until it lands
				E.GravTrip, E.GravTripAt = true, os.clock()
				E.GT.island = true   -- this trip goes to another island: the second remote comes 0.5 s after arriving, whatever the distance
				local done = false
				local t0 = os.clock()
				local okTrip = pcall(function()
					while true do
						E.GravTripAt = os.clock()
						if E.GravityTry(root, cf) then done = true return end
						-- farm stopped / switched, Gravity TP turned off, the fruit is gone or it took too long: the trip is dropped
						if not farmOn() or (E.Current and E.Current() ~= cur) or not E.GravOn() or not E.HasGravity() or os.clock() - t0 > 45 then return end
						E.GravWarn("Gravity TP did not land (refused, on cooldown or the game moved you back): trying again, no tween on trips between islands")
						pcall(E.OnStatus, "Gravity TP: trying again")
						if not staticDest then task.wait(0.5) return end   -- boat, sea event or event island: the target moves, so the caller asks again with the new position
						task.wait(0.75)
						local ch = LP.Character
						root = ch and ch:FindFirstChild("HumanoidRootPart")
						if not root then return end
						if (root.Position - pos).Magnitude <= 40 then done = true return end
					end
				end)
				E.GravTrip = false
				E.GT.island = nil
				if done and root then
					TM.cancelOnly()
					root.AssemblyLinearVelocity = Vector3.zero
				end
				return
			else
				E.GravWarn("Gravity TP is on but there is no Gravity fruit in your backpack or hand: using the tween")
			end
		end
		if E.InstaGo(root, cf) then
			TM.cancelOnly()
			root.AssemblyLinearVelocity = Vector3.zero
			return
		end
		local spd = math.clamp(tonumber(Flags.TravelSpeed) or 200, 120, 350)
		if dist <= 700 or hop == "fast" then spd = math.min(spd * 2, 600) elseif dist <= 1500 then spd = math.min(spd * 1.3, 450) end   -- short hops (quest giver to the mobs and back) are faster
		-- a long trip (for example from Port Town to Cake Land) takes a minute or more: say so, so it does not look like the farm is stuck
		if dist > 1200 then
			pcall(E.OnStatus, string.format("Traveling: %d studs left (about %ds)", math.floor(dist), math.ceil(dist / spd)))
		end
		TM.play(root, TweenInfo.new(dist / spd, Enum.EasingStyle.Linear), { CFrame = cf })
	end

	-- ------------------------------------------------------------ weapons
	local function equip(kind)
		if kind == nil or kind == "" then return end
		if E.GravBusy or E.InGravTrip() or E.GravHolding() then return end   -- Gravity TP going on: only the fruit stays in the hand
		local char = LP.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not hum then return end
		local byName = string.sub(kind, 1, 1) == "@" and string.sub(kind, 2) or nil
		local function match(t)
			if string.find(t.Name, "Rod", 1, true) then return false end
			if byName then return t.Name == byName end
			if kind == "Fruit" then return t.ToolTip == "Blox Fruit" end
			return t:GetAttribute("WeaponType") == kind
		end
		local cur = char:FindFirstChildOfClass("Tool")
		if cur and match(cur) then return end
		for _, t in ipairs(LP.Backpack:GetChildren()) do
			if t:IsA("Tool") and match(t) then hum:EquipTool(t) break end
		end
	end

	-- while a farm works the hand holds only the selected weapon: when the hand is empty or has the Gravity (left there by a Gravity TP), the selected weapon goes back
	task.spawn(function()
		while Lib.Gui ~= nil and Lib.Gui.Parent ~= nil do
			task.wait(0.5)
			pcall(function()
				if E.GravBusy or E.InGravTrip() or E.GravHolding() or Flags.PauseAll == true or not (E.Busy and E.Busy()) then return end
				if os.clock() - (E.GT and E.GT.toAt or 0) < 1 then return end
				local char = LP.Character
				local hum = char and char:FindFirstChildOfClass("Humanoid")
				if not hum or hum.Health <= 0 then return end
				local held = char:FindFirstChildOfClass("Tool")
				if held and not string.find(string.lower(held.Name), "gravity", 1, true) then return end
				equip(E.WeaponNow())
			end)
		end
	end)

	-- how many enemies one click can hit (Farm Settings > Click Targets)
	function E.ClickMax() return math.clamp(math.floor(tonumber(Flags.ClickTargets) or 8), 1, 30) end
	-- ------------------------------------------------------------ attack: melee / sword (RegisterAttack + RegisterHit)
	local HitRem, HitId
	local function scanRemote(o)
		if o:IsA("RemoteEvent") and o:GetAttribute("Id") then
			HitId = o:GetAttribute("Id")
			HitRem = o
		end
	end
	-- fast attack modes: how long to wait between attack cycles and how many hits per cycle
	local MODES = { ["Fast Attack"] = 1, ["Super Fast 5x"] = 5, ["Hyper Fast 8x"] = 8, ["Ultra 12x"] = 12, ["Max 20x"] = 20 }
	E.BestFast = "The Best Fast Attack (Risk Ban)"
	E.FastModes = { "Fast Attack", "Super Fast 5x", "Hyper Fast 8x", "Ultra 12x", "Max 20x", E.BestFast }
	function E.AtkTiming(base)
		local m = MODES[Flags.FastMode] or 1
		if m >= 8 and not (Lib.IsPremium and Lib.IsPremium()) then m = 5 end
		m = m * (Flags.ClickBoost or 2)
		local w = math.max(1 / 60, base / m)
		local n = math.max(1, math.floor(m * w / base + 0.5))
		return w, n
	end
	function E.DS() return Flags.Dragonstorm == true or (E.SeaDS ~= nil and E.SeaDS() == true) end
	local function gatherTargets(rangeMax)
		local out = {}
		local char = LP.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not root then return out, char, root end
		for _, folder in ipairs({ WS:FindFirstChild("Enemies"), WS:FindFirstChild("Characters") }) do
			if folder then
				for _, m in ipairs(folder:GetChildren()) do
					if m ~= char then
						local hrp = m:FindFirstChild("HumanoidRootPart")
						local hum = m:FindFirstChild("Humanoid")
						if hrp and hum and hum.Health > 0 and (hrp.Position - root.Position).Magnitude <= rangeMax then
							for _, part in ipairs(m:GetChildren()) do
								if part:IsA("BasePart") then out[#out + 1] = { m, part } end
							end
						end
					end
				end
			end
		end
		if E.ExtraTargets then
			local ok, extra = pcall(E.ExtraTargets, root)
			if ok and type(extra) == "table" then
				for _, pr in ipairs(extra) do out[#out + 1] = pr end
			end
		end
		return out, char, root
	end

	-- the game's own swing: real punch / slash animation and hit timing, plus no wait between swings
	local CFW = { ctrl = nil, retryAt = 0, cfAt = 0 }
	local function cfFind()
		if CFW.ctrl or os.clock() - CFW.retryAt < 3 then return end
		CFW.retryAt = os.clock()
		pcall(function()
			local ps = LP:FindFirstChild("PlayerScripts")
			local m = ps and ps:FindFirstChild("CombatFramework")
			local gu = getupvalues or (debug and debug.getupvalues)
			if m and gu then CFW.ctrl = gu(require(m))[2] end
		end)
	end
	function E.GameSwing()
		if Flags.GameSwing == false then return end
		local now = os.clock()
		if now - CFW.cfAt < 0.005 then return end
		CFW.cfAt = now
		pcall(function()
			local ch = LP.Character
			local tl = ch and ch:FindFirstChildOfClass("Tool")
			local wt = tl and tl:GetAttribute("WeaponType")
			if wt ~= "Melee" and wt ~= "Sword" then return end
			cfFind()
			local ctrl = CFW.ctrl and CFW.ctrl.activeController
			if not ctrl then
				tl:Activate()
				return
			end
			ctrl.hitboxMagnitude = math.clamp(tonumber(Flags.HitRange) or 60, 60, 200)
			ctrl.timeToNextAttack = 0
			ctrl.attacking = false
			if Flags.NoCooldown ~= false then
				-- take every cooldown / wait value of the controller and of the tool down to zero, and keep the combo from resetting
				if now - (CFW.sweepAt or 0) > 0.25 then
					CFW.sweepAt = now
					CFW.keys = {}
					for k, v in pairs(ctrl) do
						if type(k) == "string" and type(v) == "number" then
							local lk = string.lower(k)
							if string.find(lk, "cool", 1, true) or string.find(lk, "timeto", 1, true) or string.find(lk, "delay", 1, true) or string.find(lk, "nextattack", 1, true) then
								CFW.keys[#CFW.keys + 1] = k
							end
						end
					end
					CFW.attrs = {}
					for k, v in pairs(tl:GetAttributes()) do
						local lk = string.lower(tostring(k))
						if type(v) == "number" and (string.find(lk, "cool", 1, true) or string.find(lk, "delay", 1, true)) then CFW.attrs[#CFW.attrs + 1] = k end
					end
				end
				for _, k in ipairs(CFW.keys or {}) do ctrl[k] = 0 end
				for _, k in ipairs(CFW.attrs or {}) do pcall(function() tl:SetAttribute(k, 0) end) end
				ctrl.blocking = false
				ctrl.increment = 3
			end
			ctrl:attack()
		end)
	end
	function E.StartCombat()
		task.spawn(function()
			for _, n in ipairs({ "Util", "Common", "Remotes", "Assets", "FX" }) do
				local f = RS:WaitForChild(n, 10)
				if f then
					for _, c in ipairs(f:GetChildren()) do scanRemote(c) end
					f.ChildAdded:Connect(scanRemote)
				end
			end
		end)

		task.spawn(function()
			local NetMod = RS:WaitForChild("Modules"):WaitForChild("Net")
			local Net = require(NetMod)
			local seed = NetMod:WaitForChild("seed")
			local regAtk = NetMod:WaitForChild("RE/RegisterAttack")
			local regHit = NetMod:WaitForChild("RE/RegisterHit")
			local lastSeed, lastSeedAt = nil, 0
			local inflight, lastDone = 0, os.clock()
			local idleUntil = 0
			local listCache, listAt, listPos, equipAt = nil, 0, Vector3.zero, 0
			-- current game format for melee and sword: RegisterAttack(animation length) + RegisterHit(part, targets) with the real combo animation
			local CU, hitW
			pcall(function() CU = require(RS.Modules.CombatUtil) end)
			pcall(function() hitW = Net:RemoteEvent("RegisterHit", true) end)
			local BODY = {
				RightUpperArm = true, RightLowerArm = true, RightHand = true, RightUpperLeg = true, RightLowerLeg = true, RightFoot = true,
				LeftUpperArm = true, LeftLowerArm = true, LeftHand = true, LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true,
				UpperTorso = true, LowerTorso = true, Head = true,
			}
			local sw = { combo = 0, comboAt = 0, anim = nil, at = 0, bad = 0, badAt = 0 }
			local function swingTargets(char, root, range)
				local targets, seen = {}, {}
				local rp = root.Position
				local en = WS:FindFirstChild("Enemies")
				for _, mob in ipairs(en and en:GetChildren() or {}) do
					local hrp = mob ~= char and mob:FindFirstChild("HumanoidRootPart")
					if hrp then
						local checks = { hrp.Position }
						if hrp.Size.Y > 5 then checks[2] = (hrp.CFrame * CFrame.new(0, -hrp.Size.Y * 1.5 + 3, 0)).Position end
						for _, pos in ipairs(checks) do
							if (pos - rp).Magnitude < 10 + range + hrp.Size.X / 2 then
								for _, part in ipairs(mob:GetChildren()) do
									if part:IsA("BasePart") and BODY[part.Name] and (part.Position - rp).Magnitude <= range + hrp.Size.X / 2 then
										local rig = CU:GetRigOfHitPart(part)
										if rig then
											-- every part of an enemy belongs to the same rig: it is checked once and the other parts are skipped
											if not seen[rig] and CU:IsVulnerable(rig) then
												seen[rig] = true
												targets[#targets + 1] = { rig, part }
											end
											break
										end
									end
								end
								break
							end
						end
					end
				end
				if E.ExtraTargets then
					local okX, extra = pcall(E.ExtraTargets, root)
					if okX and type(extra) == "table" then
						for _, pr in ipairs(extra) do
							if pr[1] and not seen[pr[1]] then seen[pr[1]] = true targets[#targets + 1] = pr end
						end
					end
				end
				local maxT = E.ClickMax()
				if #targets > 1 then
					table.sort(targets, function(a, b) return (a[2].Position - rp).Magnitude < (b[2].Position - rp).Magnitude end)
					while #targets > maxT do table.remove(targets) end
				end
				return targets
			end
			-- returns true when this call was handled (swung or waiting for the next swing), false to let the older method run
			local function newSwing(char, root)
				if not CU or not hitW then return false end
				local now = os.clock()
				if sw.bad >= 15 then
					if now - sw.badAt > 2 then sw.bad = 0 else return false end
				end
				local tool = char:FindFirstChildOfClass("Tool")
				local wtp = tool and (tool:GetAttribute("WeaponType") or tool.ToolTip)
				if wtp ~= "Melee" and wtp ~= "Sword" then return false end
				local mode = MODES[Flags.FastMode] or 1
				if mode >= 8 and not (Lib.IsPremium and Lib.IsPremium()) then mode = 5 end
				local f = mode * (Flags.ClickBoost or 4) / 4
				local interval = math.clamp(0.05 / math.max(f, 0.01), 0.025, 0.1)
				if now - sw.at < interval then return true end
				sw.at = now
				local stun = char:FindFirstChild("Stun")
				if stun and stun.Value ~= 0 then return true end
				local okC, res = pcall(function()
					local hum = char:FindFirstChildOfClass("Humanoid")
					if not hum then return nil end
					local targets = swingTargets(char, root, math.clamp(tonumber(Flags.HitRange) or 60, 40, 90))
					if #targets == 0 then return "wait" end
					local wn = CU:GetWeaponName(tool)
					local wd = wn and CU:GetWeaponData(wn)
					if not wd or not wd.Moveset or not wd.Moveset.Basic then return nil end
					local rig = hum.RootPart and hum.RootPart.Parent
					if not CU:CanAttack(rig, wd.WeaponType) then return "wait" end
					local cache = CU:GetMovesetAnimCache(hum)
					local t = tick()
					if t - sw.comboAt > 0.8 then sw.combo = 0 end
					sw.combo = sw.combo % #wd.Moveset.Basic + 1
					sw.comboAt = t
					local anim = cache and cache[CU:GetPureWeaponName(wn) .. "-basic" .. sw.combo]
					if not anim then return nil end
					local mult = anim:GetAttribute("SpeedMult") or 1
					regAtk:FireServer(anim.Length / mult)
					local first = table.remove(targets, 1)
					hitW:FireServer(first[2], targets)
					pcall(function()
						if Flags.NoClickAnim ~= false then return end
						if sw.anim and sw.anim ~= anim then sw.anim:Stop() end
						anim:Play(0.1, 1, mult)
						sw.anim = anim
					end)
					return "fired"
				end)
				if okC and (res == "fired" or res == "wait") then
					sw.bad = 0
				else
					sw.bad = sw.bad + 1
					sw.badAt = now
				end
				return true
			end
			local function step()
				if E.GravBusy or E.InGravTrip() or E.GravHolding() then return end   -- teleporting: no attack and no weapon swap
				local char = LP.Character
				local root = char and char:FindFirstChild("HumanoidRootPart")
				if not root then return end
				local range = Flags.HitRange or 90
				local list
				local nowc = os.clock()
				if listCache and nowc - listAt < 0.05 and (listPos - root.Position).Magnitude < 8 then
					list = listCache
				else
					list = {}
					local en = WS:FindFirstChild("Enemies")
					if en then
						for _, m in ipairs(en:GetChildren()) do
							local hrp, hum = m:FindFirstChild("HumanoidRootPart"), m:FindFirstChild("Humanoid")
							if hrp and hum and hum.Health > 0 and (hrp.Position - root.Position).Magnitude <= range and not (E.AtkFilter and E.AtkFilter(m, hum)) then
								list[#list + 1] = { m, hrp }
							end
						end
					end
					if E.ExtraTargets then
						local ok, extra = pcall(E.ExtraTargets, root)
						if ok and type(extra) == "table" then
							for _, pr in ipairs(extra) do list[#list + 1] = pr end
						end
					end
					if #list > 1 then
						local rp = root.Position
						table.sort(list, function(a, b) return (a[2].Position - rp).Magnitude < (b[2].Position - rp).Magnitude end)
						local maxT = E.ClickMax()
						while #list > maxT do table.remove(list) end
					end
					listCache, listAt, listPos = list, nowc, root.Position
				end
				if #list == 0 then idleUntil = os.clock() + 0.04 return end
				if E.AtkBlock and E.AtkBlock() then return end
				if E.DS() and Flags.M1Farm ~= true then return end
				local tool = char:FindFirstChildOfClass("Tool")
				if tool and tool.Name ~= "Dragonstorm" and tool:GetAttribute("ServerState") ~= nil then return end
				if farmOn() and os.clock() - equipAt > 0.4 then equipAt = os.clock() equip(E.WeaponNow()) end
				if not Flags.DoubleAttack then
					local t2 = char:FindFirstChildOfClass("Tool")
					if not t2 then return end
					if E.WeaponNow() == "Fruit" then return end
					local wt = t2:GetAttribute("WeaponType")
					if wt ~= "Melee" and wt ~= "Sword" then return end
				end
				if Flags.FastMode == E.BestFast then
					-- the fastest one of the reference source: RegisterAttack(-math.huge) + RegisterHit(first part, every target) on each call, no waiting
					local fh = hitW or regHit
					pcall(function() regAtk:FireServer(-math.huge) end)
					pcall(function() fh:FireServer(list[1][2], list) end)
					return
				end
				if newSwing(char, root) then return end
				E.GameSwing()
				local rounds = math.clamp(tonumber(Flags.HitsPerSwing) or 2, 1, 6)
				for _ = 2, rounds do
					regAtk:FireServer()
					local h0 = list[1][1]:FindFirstChild("Head") or list[1][2]
					if h0 then regHit:FireServer(h0, list, {}, tostring(LP.UserId):sub(2, 4) .. tostring(coroutine.running()):sub(11, 15)) end
				end
				regAtk:FireServer()
				local head = list[1][1]:FindFirstChild("Head") or list[1][2]
				if head and HitRem and HitId then
					local a = tostring(LP.UserId):sub(2, 4)
					local b = tostring(coroutine.running()):sub(11, 15)
					regHit:FireServer(head, list, {}, a .. b)
					local ck = math.floor((WS:GetServerTimeNow() / 10) % 10) + 1
					if E.hitNameKey ~= ck then
						E.hitNameKey = ck
						E.hitName = string.gsub("RE/RegisterHit", ".", function(c) return string.char(bit32.bxor(string.byte(c), ck)) end)
					end
					local nm = E.hitName
					-- the seed is reused and refreshed in the background, so a hit never waits for the server
					local raw = lastSeed
					if type(raw) ~= "number" then
						local ok, v = pcall(function() return seed:InvokeServer() end)
						if not ok or type(v) ~= "number" then return end
						raw, lastSeed, lastSeedAt = v, v, os.clock()
					elseif os.clock() - lastSeedAt > 0.04 then
						lastSeedAt = os.clock()
						task.spawn(function()
							local ok, v = pcall(function() return seed:InvokeServer() end)
							if ok and type(v) == "number" then lastSeed = v end
						end)
					end
					local key = bit32.bxor(HitId + 909090, raw * 2)
					cloneref_(HitRem):FireServer(nm, key, head, list)
				end
			end
			local function drive()
				if not alive or not Flags.AutoAttack or genv.MoonMenuOpen then return end
				if os.clock() < idleUntil then return end
				local _, n = E.AtkTiming(0.1)
				local mult = (MODES[Flags.FastMode] or 1) * (Flags.ClickBoost or 2)
				if (MODES[Flags.FastMode] or 1) >= 8 and not (Lib.IsPremium and Lib.IsPremium()) then mult = 5 * (Flags.ClickBoost or 2) end
				local lim = math.clamp(math.ceil(mult / 2) + 3, 4, 28)
				if inflight > 0 and os.clock() - lastDone > 1.5 then inflight = 0 end
				local spawned = 0
				while inflight < lim and spawned < lim do
					spawned = spawned + 1
					inflight = inflight + 1
					task.spawn(function()
						pcall(step)
						inflight = math.max(0, inflight - 1)
						lastDone = os.clock()
					end)
				end
			end
			-- get the first seed ready before the first swing so it never waits on the server
			task.spawn(function()
				local ok, v = pcall(function() return seed:InvokeServer() end)
				if ok and type(v) == "number" and type(lastSeed) ~= "number" then lastSeed, lastSeedAt = v, os.clock() end
			end)
			RunService.Heartbeat:Connect(function() if alive then drive() end end)
			RunService.Stepped:Connect(function() if alive then drive() end end)
			RunService.RenderStepped:Connect(function() if alive then drive() end end)
		end)

		-- fruit click (LeftClickRemote) + double attack
		task.spawn(function()
			local char = LP.Character or LP.CharacterAdded:Wait()
			local root = char:WaitForChild("HumanoidRootPart", 10)
			LP.CharacterAdded:Connect(function(c)
				char = c
				root = c:WaitForChild("HumanoidRootPart", 10)
			end)
			local cfg = genv.AttackConfig or { Range = 60, DoubleAttack = false }
			genv.AttackConfig = cfg
			local enemies = WS:WaitForChild("Enemies")
			local combo = { ["Gas-Gas"] = true }
			local lastTick, step = 0, 0
			local function valid(m)
				if not m or not m.Parent then return false end
				if m.Parent ~= enemies then return false end
				if m:GetAttribute("IsBoat") then return false end
				local hum = m:FindFirstChildOfClass("Humanoid")
				if not hum or hum.Health <= 0 then return false end
				local hrp = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
				if not hrp then return false end
				return true, hum, hrp
			end
			local function clickDown(tool)
				local r = tool:FindFirstChild("LeftClickRemote")
				if not r then return end
				pcall(function() r:FireServer(Vector3.new(0.01, -500, 0.01), 1, true) end)
			end
			local gates = setmetatable({}, { __mode = "k" })
			local function gapFor(tool)
				local l = string.lower(tool.Name)
				if string.find(l, "t-rex", 1, true) or string.find(l, "trex", 1, true) or string.find(l, "blade", 1, true) then return 0.058 end
				if string.find(l, "kitsune", 1, true) then return 0.03 end
				if string.find(l, "gas", 1, true) or string.find(l, "hellfire", 1, true) then return 0.03 end
				return 0.02
			end
			-- Control: one click aimed flat at the nearest enemy in range ("direction", 1, true)
			local function controlClick(r)
				local range = Flags.HitRange or cfg.Range
				local best, bd = nil, nil
				local function consider(part)
					if not part or not part.Parent then return end
					local d = (part.Position - root.Position).Magnitude
					if d <= range and (not bd or d < bd) then best, bd = part, d end
				end
				for _, m in ipairs(enemies:GetChildren()) do
					local ok, _, hrp = valid(m)
					if ok then consider(hrp) end
				end
				if E.ExtraTargets then
					local okx, ex = pcall(E.ExtraTargets, root)
					if okx and type(ex) == "table" then
						for _, pr in ipairs(ex) do consider(pr[2]) end
					end
				end
				if not best then return end
				local off = best.Position - root.Position
				local flat = Vector3.new(off.X, 0, off.Z)
				if flat.Magnitude < 0.5 then
					-- straight above the enemy: use the way the character is facing
					local look = root.CFrame.LookVector
					flat = Vector3.new(look.X, 0, look.Z)
					if flat.Magnitude < 0.01 then flat = Vector3.new(0, 0, -1) end
				end
				local dir = flat.Unit
				pcall(function() r:FireServer(dir, 1, true) end)
			end
			local function clickAim(tool)
				local r = tool:FindFirstChild("LeftClickRemote")
				if not r or not root then return end
				local now = os.clock()
				-- Control in the hand: about the same pace as holding the button by hand
				local aimed = tool.Parent == char and string.find(string.lower(tool.Name), "control", 1, true) ~= nil
				if now - (gates[tool] or 0) < (aimed and 0.18 or gapFor(tool)) then return end
				gates[tool] = now
				if aimed then
					controlClick(r)
					return
				end
				local isCombo = combo[tool.Name] or string.find(string.lower(tool.Name), "hellfire", 1, true) ~= nil
				if isCombo then
					if tick() - lastTick > 0.45 then step = 0 end
					step = (step >= 5) and 1 or (step + 1)
					lastTick = tick()
				end
				local sent = 0
				for _, m in ipairs(enemies:GetChildren()) do
					local ok, _, hrp = valid(m)
					if ok and (hrp.Position - root.Position).Magnitude <= (Flags.HitRange or cfg.Range) then
						local dir = (hrp.Position - root.Position).Unit
						pcall(function() r:FireServer(dir, isCombo and step or 1) end)
						sent = sent + 1
						if sent >= E.ClickMax() then break end
					end
				end
				if E.ExtraTargets and sent < E.ClickMax() then
					local okx, ex = pcall(E.ExtraTargets, root)
					if okx and type(ex) == "table" then
						for _, pr in ipairs(ex) do
							local pp = pr[2]
							if pp and pp.Parent and (pp.Position - root.Position).Magnitude <= (Flags.HitRange or cfg.Range) then
								local d2 = (pp.Position - root.Position)
								if d2.Magnitude > 0.01 then pcall(function() r:FireServer(d2.Unit, isCombo and step or 1) end) end
								sent = sent + 1
							end
						end
					end
				end
			end
			local function fruitStep()
				local tool = char and char:FindFirstChildOfClass("Tool")
				local lname = tool and string.lower(tool.Name) or ""
				local comboTool = string.find(lname, "gas", 1, true) ~= nil or string.find(lname, "hellfire", 1, true) ~= nil or string.find(lname, "control", 1, true) ~= nil
				-- Gas and Control keep clicking even while the tool reports a ServerState (that state is what made the clicks stop)
				if tool and tool.Name ~= "Dragonstorm" and not comboTool and tool:GetAttribute("ServerState") ~= nil then return end
				if not tool or tool.ToolTip ~= "Blox Fruit" then
					tool = nil
					if Flags.DoubleAttack or Flags.FruitClickOnly then
						for _, t in ipairs(LP.Backpack:GetChildren()) do
							if t:IsA("Tool") and t.ToolTip == "Blox Fruit" and t:FindFirstChild("LeftClickRemote") then tool = t break end
						end
					end
				end
				if not tool or not tool:FindFirstChild("LeftClickRemote") or not root then return end
				cfg.DoubleAttack = Flags.DoubleAttack and true or false
				if cfg.DoubleAttack then
					for _, t in ipairs(LP.Backpack:GetChildren()) do
						if t:IsA("Tool") and t.ToolTip == "Blox Fruit" and t ~= tool and t:FindFirstChild("LeftClickRemote") then
							clickAim(t)
							break
						end
					end
				end
				clickAim(tool)
			end
			genv.FruitAttack = fruitStep
			while alive do
				if Flags.AutoAttack then
					pcall(fruitStep)
					task.wait(math.min((E.AtkTiming(0.05)), 0.02))
				else
					task.wait(1)
				end
			end
		end)

		-- guns + CanAttack hook
		task.spawn(function()
			local char = LP.Character or LP.CharacterAdded:Wait()
			LP.CharacterAdded:Connect(function(c) char = c end)
			local enemies = WS:WaitForChild("Enemies")
			local remotes = RS:WaitForChild("Remotes")
			local modules = RS:WaitForChild("Modules")
			local netF = modules:WaitForChild("Net")
			pcall(function()
				local CU = require(modules:WaitForChild("CombatUtil"))
				if CU and CU.CanAttack and hookfunction then
					local rods = { ["Fishing Rod"] = true, ["Gold Rod"] = true, ["Shark Rod"] = true, ["Shell Rod"] = true, ["Treasure Rod"] = true, ["Shell (Celestial)"] = true, ["Shark (Corrupted)"] = true }
					local orig
					orig = hookfunction(CU.CanAttack, function(...)
						local c = LP.Character
						local t = c and c:FindFirstChildOfClass("Tool")
						if t and (rods[t.Name] or t:GetAttribute("ServerState") ~= nil) then
						local ln = string.lower(t.Name)
						if string.find(ln, "gas", 1, true) or string.find(ln, "hellfire", 1, true) or string.find(ln, "control", 1, true) then return true end
						return orig(...)
					end
						return true
					end)
				end
			end)
			local CC = require(RS.Controllers.CombatController)
			local validator = remotes:WaitForChild("Validator2")
			local shoot = netF:FindFirstChild("RE/ShootGunEvent")
			local shots = { ["Dual Flintlock"] = 2 }
			local kinds = { ["Skull Guitar"] = "TAP", Bazooka = "Position", Cannon = "Position", Dragonstorm = "Overheat" }
			local special = { ["Skull Guitar"] = function(t, p) t.RemoteEvent:FireServer("TAP", p) end }
			local okU, up = pcall(function() return getupvalue(CC.Attack, 9) end)
			local function nextSeed()
				if not up then pcall(function() up = getupvalue(CC.Attack, 9) end) end
				if not up then return 0, 0 end
				local a, b, c2, d, e, f, g = getupvalue(up, 15), getupvalue(up, 13), getupvalue(up, 16), getupvalue(up, 17), getupvalue(up, 14), getupvalue(up, 18), getupvalue(up, 19)
				if not a or not b or not c2 or not d or not e or not f or not g then return 0, 0 end
				local x = ((a * e + b * c2) % d * d + b * e) % f
				local hi = math.floor(x / d)
				local lo = x - hi * d
				local n = g + 1
				pcall(function()
					setupvalue(up, 15, hi)
					setupvalue(up, 13, lo)
					setupvalue(up, 19, n)
				end)
				return math.floor(x / f * 16777215), n
			end
			local function nearest(maxD)
				local out = {}
				local root = char and (char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart)
				if not root then return out end
				for _, m in ipairs(enemies:GetChildren()) do
					if m:IsDescendantOf(enemies) and not m:GetAttribute("IsBoat") then
						local hum = m:FindFirstChildOfClass("Humanoid")
						local hrp = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
						if hum and hum.Health > 0 and hrp then
							local d = (hrp.Position - root.Position).Magnitude
							if d <= maxD then out[#out + 1] = { m, hrp, d } end
						end
					end
				end
				if E.ExtraTargets then
					local okx, ex = pcall(E.ExtraTargets, root)
					if okx and type(ex) == "table" then
						for _, t in ipairs(ex) do
							local part = t[2]
							if part and part.Parent then
								local d = (part.Position - root.Position).Magnitude
								if d <= maxD then out[#out + 1] = { t[1], part, d } end
							end
						end
					end
				end
				table.sort(out, function(a, b) return a[3] < b[3] end)
				return out
			end
			local function fire(tool, hrp, burst)
				local pos = hrp.Position
				if special[tool.Name] then special[tool.Name](tool, pos) return end
				local kind = kinds[tool.Name]
				if not kind then kind = tool:FindFirstChild("RemoteEvent") and "TAP" or "Normal" end
				local n = (shots[tool.Name] or 1) * (burst or 1)
				pcall(function()
					local s1, s2 = nextSeed()
					validator:FireServer(s1, s2)
					if tool:FindFirstChild("RemoteEvent") and kind == "TAP" then
						tool.RemoteEvent:FireServer("TAP", pos)
					elseif shoot then
						for _ = 1, n do shoot:FireServer(pos, { hrp }) end
					end
				end)
			end
			genv.MoonGunShoot = function(tool, hrp)
				if not tool or not hrp then return end
				tool:SetAttribute("IsReloading_Client", false)
				tool:SetAttribute("LocalShotsLeft", 100)
				tool:SetAttribute("LocalTotalShots", (tool:GetAttribute("LocalTotalShots") or 0) + 1)
				fire(tool, hrp)
			end
			while alive do
				if Flags.AutoAttack then
					pcall(function()
						local tool = char and char:FindFirstChildOfClass("Tool")
						if not tool or tool.ToolTip ~= "Gun" then return end
						if tool.Name == "Dragonstorm" then
							-- no cooldown: keep the tool enabled and clear any heat / cooldown counters every shot
							pcall(function() tool.Enabled = true end)
							for an, av in pairs(tool:GetAttributes()) do
								local l = string.lower(an)
								if string.find(l, "heat", 1, true) or string.find(l, "cooldown", 1, true) or string.find(l, "reload", 1, true) then
									if type(av) == "boolean" then tool:SetAttribute(an, false) elseif type(av) == "number" then tool:SetAttribute(an, 0) end
								end
							end
						elseif not tool.Enabled then
							return
						end
						tool:SetAttribute("IsReloading_Client", false)
						tool:SetAttribute("LocalShotsLeft", 100)
						tool:SetAttribute("LocalTotalShots", (tool:GetAttribute("LocalTotalShots") or 0) + 1)
						local list = nearest(500)
						if #list == 0 then return end
						local _, bn = E.AtkTiming(0.05)
						fire(tool, list[1][2], tool.Name == "Dragonstorm" and math.clamp(bn, 2, 4) or 1)
					end)
					if char and char:FindFirstChild("Dragonstorm") then
						RunService.Heartbeat:Wait()
					else
						task.wait((E.AtkTiming(0.05)))
					end
				else
					task.wait(1)
				end
			end
		end)

		-- Dragonstorm
		task.spawn(function()
			while alive do
				task.wait(0.3)
				pcall(function()
					if not E.DS() then return end
					local char = LP.Character
					local bp = LP:FindFirstChild("Backpack")
					if not char or not bp then return end
					local ds = bp:FindFirstChild("Dragonstorm") or char:FindFirstChild("Dragonstorm")
					if not ds then
						pcall(function() RS.Remotes.CommF_:InvokeServer("LoadItem", "Dragonstorm") end)
						task.wait(1)
						ds = bp:FindFirstChild("Dragonstorm") or (LP.Character and LP.Character:FindFirstChild("Dragonstorm"))
						if not ds then
							Lib.Notify("Moon Hub", "You don't have Dragonstorm", 5)
							Flags.Dragonstorm = false
							Flags.SeaUseDS = false
							Lib.Save()
							if E.OnFlagChanged then E.OnFlagChanged("Dragonstorm", false) end
							if Lib.Controls.SeaUseDS then Lib.Controls.SeaUseDS.set(false) end
							return
						end
					end
					if (farmOn() or E.DS()) and not char:FindFirstChild("Dragonstorm") then
						local hum = char:FindFirstChildOfClass("Humanoid")
						local t = bp:FindFirstChild("Dragonstorm")
						if t and hum then hum:EquipTool(t) end
					end
				end)
			end
		end)
		-- Dragonstorm never stops: the heat / cooldown counters are wiped every frame and the tool is kept enabled and held
		task.spawn(function()
			local RunS = game:GetService("RunService")
			while alive do
				RunS.Heartbeat:Wait()
				pcall(function()
					if not (Flags.AutoAttack and E.DS()) then return end
					local char = LP.Character
					local ds = char and char:FindFirstChild("Dragonstorm")
					if not ds then
						local bp = LP:FindFirstChild("Backpack")
						local t = bp and bp:FindFirstChild("Dragonstorm")
						local hum = char and char:FindFirstChildOfClass("Humanoid")
						if t and hum then hum:EquipTool(t) end
						return
					end
					ds.Enabled = true
					for an, av in pairs(ds:GetAttributes()) do
						local l = string.lower(an)
						if string.find(l, "heat", 1, true) or string.find(l, "cooldown", 1, true) or string.find(l, "reload", 1, true) or string.find(l, "overheat", 1, true) or string.find(l, "cool", 1, true) then
							if type(av) == "boolean" then if av then ds:SetAttribute(an, false) end elseif type(av) == "number" and av ~= 0 then ds:SetAttribute(an, 0) end
						end
					end
				end)
			end
		end)

		-- Haki (armament, observation) and race abilities (V3, V4)
		task.spawn(function()
			local VIM = game:GetService("VirtualInputManager")
			local CS = game:GetService("CollectionService")
			local last = { ken = 0, v3 = 0, v4 = 0 }
			local function press(k)
				pcall(function() VIM:SendKeyEvent(true, k, false, game) end)
				task.wait(0.08)
				pcall(function() VIM:SendKeyEvent(false, k, false, game) end)
			end
			while alive do
				task.wait(0.5)
				pcall(function()
					local char = LP.Character
					if not char then return end
					if Flags.Buso and not char:FindFirstChild("HasBuso") then
						RS.Remotes.CommF_:InvokeServer("Buso")
					end
					if Flags.Ken and os.clock() - last.ken > 3 and not CS:HasTag(char, "Ken") then
						last.ken = os.clock()
						local ce = RS.Remotes:FindFirstChild("CommE")
						if ce then ce:FireServer("Ken", true) end
					end
					if Flags.RaceV3 and os.clock() - last.v3 > 3 then
						last.v3 = os.clock()
						local ce = RS.Remotes:FindFirstChild("CommE")
						if ce then ce:FireServer("ActivateAbility") end
					end
					if Flags.RaceV4 and os.clock() - last.v4 > 2 then
						last.v4 = os.clock()
						local re, rt = char:FindFirstChild("RaceEnergy"), char:FindFirstChild("RaceTransformed")
						if re and re.Value >= 1 and not (rt and rt.Value) then press(Enum.KeyCode.Y) end
					end
				end)
			end
		end)
	end

	-- ------------------------------------------------------------ bring mob
	local SKIP = {}
	for _, n in ipairs({ "Gorilla King", "Bobby", "Yeti", "Mob Leader", "Vice Admiral", "Warden", "Chief Warden", "Swan", "Magma Admiral", "Fishman Lord", "Wysper", "Thunder God", "Cyborg", "Saber Expert", "Greybeard", "Diamond", "Jeremy", "Fajita", "Don Swan", "Smoke Admiral", "Cursed Captain", "Darkbeard", "Order", "Awakened Ice Admiral", "Tide Keeper", "Stone", "Island Empress", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate", "Longma", "Cake Queen", "Soul Reaper", "rip_indra", "Cake Prince", "Dough King", "Tyrant Of The Skies", "Tyrant of the Skies" }) do
		SKIP[n] = true
	end
	local BRING_RANGE = 300
	local bringLast = 0
	local prep = setmetatable({}, { __mode = "k" })
	local function bring()
		if not Flags.BringMobs then return end
		if not bringPos then return end
		local now = tick()
		if now - bringLast < 0.05 then return end
		bringLast = now
		local char = LP.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not root then return end
		if E.InGravTrip() or E.GravBusy or not E.SameIsland(root.Position, bringPos) then return end   -- still traveling to this island: nothing is pulled yet
		pcall(function() sethiddenproperty(LP, "SimulationRadius", 500) end)
		for _, m in ipairs(WS.Enemies:GetChildren()) do
			if not SKIP[m.Name] then
				local hrp = m:FindFirstChild("HumanoidRootPart")
				local hum = m:FindFirstChild("Humanoid")
				if hrp and hum and hum.Health > 0 then
					local d = (hrp.Position - bringPos).Magnitude
					local br = Flags.BringRange or BRING_RANGE
					if d <= br then
						if not hrp:FindFirstChild("LockMob") then
							local bv = Instance.new("BodyVelocity")
							bv.Parent = hrp
							bv.Name = "LockMob"
							bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
							bv.Velocity = Vector3.zero
						end
						if now - (prep[m] or 0) >= 0.5 then
							prep[m] = now
							local parts = m:GetDescendants()
							for i, p in ipairs(parts) do
								if p:IsA("BasePart") then p.CanCollide = false end
								if i % 80 == 0 then task.wait() end
							end
							local an = hum:FindFirstChild("Animator")
							if an then an:Destroy() end
							hum:ChangeState(Enum.HumanoidStateType.Physics)
							hum.WalkSpeed = 0
							hum.JumpPower = 0
						end
						if (hrp.Position - bringPos).Magnitude > 5 then
							if type(isnetworkowner) == "function" then
								if isnetworkowner(hrp) then hrp.CFrame = CFrame.new(bringPos) end
							else
								hrp.CFrame = CFrame.new(bringPos)
							end
						end
					end
				end
			end
		end
	end
	task.spawn(function()
		while alive do
			if Flags.BringMobs and bringPos then
				pcall(bring)
				task.wait(0.08)
			else
				task.wait(1)
			end
		end
	end)

	-- Control knockback: on every frame the target (and the pulled enemies) lose the push (velocity and mover) and go back to the farm spot
	do
		local KNOCK_MOVERS = { BodyVelocity = true, BodyForce = true, BodyThrust = true, BodyPosition = true, LinearVelocity = true, VectorForce = true }
		local using, checkedAt = false, 0
		local function usingControl()
			local function has(c)
				if not c then return false end
				for _, t in ipairs(c:GetChildren()) do
					if t:IsA("Tool") and t.ToolTip == "Blox Fruit" and string.find(string.lower(t.Name), "control", 1, true) then return true end
				end
				return false
			end
			return has(LP.Character) or (Flags.DoubleAttack == true and has(LP:FindFirstChild("Backpack")))
		end
		local conn
		conn = RunService.Heartbeat:Connect(function()
			if not alive then conn:Disconnect() return end
			if not (bringPos and farmOn()) then return end
			if E.GravBusy or E.InGravTrip() then return end
			if os.clock() - checkedAt > 0.25 then using, checkedAt = usingControl(), os.clock() end
			if not using then return end
			local folder = WS:FindFirstChild("Enemies")
			if not folder then return end
			for _, m in ipairs(folder:GetChildren()) do
				local hrp = m:FindFirstChild("HumanoidRootPart")
				local hum = m:FindFirstChild("Humanoid")
				if hrp and hum and hum.Health > 0 and not SKIP[m.Name] and (m == lockedMob or (Flags.BringMobs and hrp:FindFirstChild("LockMob"))) then
					for _, d in ipairs(hrp:GetChildren()) do
						if KNOCK_MOVERS[d.ClassName] and d.Name ~= "LockMob" then d:Destroy() end
					end
					hrp.AssemblyLinearVelocity = Vector3.zero
					hrp.AssemblyAngularVelocity = Vector3.zero
					local dist = (hrp.Position - bringPos).Magnitude
					if dist > 3 and dist <= 1500 and (type(isnetworkowner) ~= "function" or isnetworkowner(hrp)) then
						hrp.CFrame = CFrame.new(bringPos)
					end
				end
			end
		end)
	end

	-- ------------------------------------------------------------ keep the character steady while farming
	local cache, cacheChar, cacheT = {}, nil, 0
	local steppedConn = RunService.Stepped:Connect(function()
		local char = LP.Character
		if not char then return end
		local root = char:FindFirstChild("HumanoidRootPart")
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum and hum.Sit then
			hum.AutoRotate = true
			return
		end
		if farmOn() then
			if hum then hum.AutoRotate = false end
			if root then
				root.AssemblyLinearVelocity = Vector3.zero
				root.AssemblyAngularVelocity = Vector3.zero
				if root.CFrame.UpVector.Y < 0.98 then root.CFrame = upright(root.CFrame, root) end
			end
			if char ~= cacheChar or tick() - cacheT > 2 then
				cacheChar, cacheT, cache = char, tick(), {}
				for _, p in ipairs(char:GetDescendants()) do
					if p:IsA("BasePart") then cache[#cache + 1] = p end
				end
			end
			for _, p in ipairs(cache) do
				if p.Parent then p.CanCollide = false end
			end
		else
			if hum then hum.AutoRotate = true end
		end
	end)

	LP.CharacterAdded:Connect(function(c)
		c:WaitForChild("HumanoidRootPart", 5)
		TM.cancel()
		lockedMob = nil
		bringPos = nil
	end)

	-- when the farm is off, drop any leftover float / tween
	task.spawn(function()
		while alive do
			task.wait(0.3)
			pcall(function()
				if farmOn() then return end
				local char = LP.Character
				local root = char and char:FindFirstChild("HumanoidRootPart")
				if genv.OnFarm or TM.running or (root and root:FindFirstChild("FloatForce")) then stopFarmState() end
			end)
		end
	end)

	-- ------------------------------------------------------------ kill a mob (stands above it, bring target = where it stood)
	local function zeroVel()
		local char = LP.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if root then
			root.AssemblyLinearVelocity = Vector3.zero
			root.AssemblyAngularVelocity = Vector3.zero
		end
	end
	local function look(from, to)
		local t = Vector3.new(to.X, from.Y, to.Z)
		if (t - from).Magnitude < 0.1 then t = from + Vector3.new(0, 0, 1) end
		return CFrame.new(from, t)
	end
	function E.Kill(mob, standCF)
		if not mob then return end
		if lockedMob ~= mob then
			lockedMob = mob
			if mob:GetAttribute("Locked") then mob:SetAttribute("Locked", nil) end
		end
		local hum = mob:FindFirstChild("Humanoid")
		if not hum or hum.Health <= 0 then
			lockedMob = nil
			return
		end
		if not mob:GetAttribute("Locked") then mob:SetAttribute("Locked", mob.HumanoidRootPart.CFrame) end
		bringPos = mob:GetAttribute("Locked").Position
		local cf = standCF
		-- Control in the hand: stays on the ground level next to the enemy (from above its click throws the enemy away)
		local ch = LP.Character
		local held = ch and ch:FindFirstChildOfClass("Tool")
		local myRootPart = ch and ch:FindFirstChild("HumanoidRootPart")
		if held and myRootPart and held.ToolTip == "Blox Fruit" and string.find(string.lower(held.Name), "control", 1, true)
			and (not SKIP[mob.Name] or (mob.Name == "Cursed Captain" and E.Owns("SwordMastery"))) and mob.Name ~= "Tyrant of the Skies" then
			-- a boss is never pulled to one spot, so for it the position follows where it is now
			local center = SKIP[mob.Name] and mob.HumanoidRootPart.Position or bringPos
			local side = Vector3.new(myRootPart.Position.X - center.X, 0, myRootPart.Position.Z - center.Z)
			side = side.Magnitude > 0.5 and side.Unit or Vector3.new(0, 0, 1)
			local stand = center + side * 7
			cf = CFrame.lookAt(stand, center)
		end
		if not cf then
			local p = mob.HumanoidRootPart.Position
			cf = look(p + Vector3.new(0, Flags.Height or 15, 0), p)
		end
		zeroVel()
		tp(cf)
	end
	E.Tp = tp
	E.TpFast = function(cf) return tp(cf, nil, "fast") end   -- long trips of the raid farm: twice the travel speed (up to 600)
	E.TpFar = function(cf) return tp(cf, true) end   -- travel to another island for sure (event islands): the Gravity TP is used even when it is under 1500 studs away
	E.TweenCancel = TM.cancelOnly

	-- ------------------------------------------------------------ level farm
	E.Data = QDATA
	local function pickFrom(filter)
		local lv = 1
		pcall(function() lv = LP.Data.Level.Value end)
		local list = E.Data[E.Sea] or {}
		local best, first
		for _, e in ipairs(list) do
			if not filter or filter(e) then
				first = first or e
				if lv >= e.lv then best = e end
			end
		end
		return best or first, lv
	end
	local function pickEntry() return pickFrom(nil) end
	E.PickEntry = pickEntry
	E.PickFrom = pickFrom
	E.Equip = equip
	function E.BringAt(pos) bringPos = pos end
	function E.Float() zeroVel() end

	local qCache = { t = 0, s = "" }
	local function questText()
		local now0 = os.clock()
		if now0 - qCache.t < 0.2 then return qCache.s end
		local txt
		pcall(function() txt = LP.PlayerGui.TrackedQuestFrame.Frame.header.textLabel.textLabel.Text end)
		if type(txt) ~= "string" or txt == "" then
			pcall(function()
				local q = LP.PlayerGui.Main.Quest
				if q.Visible then txt = q.Container.QuestTitle.Title.Text end
			end)
		end
		if type(txt) ~= "string" or txt == "" then
			-- the quest window moved or was renamed in an update: read every visible label of the quest windows instead
			local parts = {}
			pcall(function()
				local pg = LP.PlayerGui
				local main = pg:FindFirstChild("Main")
				for _, r in ipairs({ pg:FindFirstChild("TrackedQuestFrame"), main and main:FindFirstChild("Quest") }) do
					if r and (r:IsA("LayerCollector") or (r:IsA("GuiObject") and r.Visible)) then
						for _, d in ipairs(r:GetDescendants()) do
							if d:IsA("TextLabel") and d.Text ~= "" and d.Visible then parts[#parts + 1] = d.Text end
						end
					end
				end
			end)
			txt = table.concat(parts, " ")
		end
		qCache.t, qCache.s = now0, type(txt) == "string" and string.lower(txt) or ""
		return qCache.s
	end
	local function onQuest(mobName)
		local t = questText()
		-- the game spells some names in the quest text differently from the enemy name ("Possessed Mummys" vs "Posessed Mummy"): compare without doubled letters
		local function norm(x) return (string.gsub(string.gsub(string.lower(x), "[^%a ]", ""), "(%a)%1", "%1")) end
		if string.find(t, string.lower(mobName), 1, true) == nil and string.find(norm(t), norm(mobName), 1, true) == nil then return false end
		-- the quest window stays on screen for a few seconds after "QUEST COMPLETED" with the count full (8/8): that is not a quest in progress
		local a, b = string.match(t, "(%d+)%s*/%s*(%d+)")
		if a and b and tonumber(b) > 0 and tonumber(a) >= tonumber(b) then return false end
		return true
	end

	local skip = {}
	local function nearestMob(name, root)
		local best, bd = nil, math.huge
		for _, m in ipairs(WS.Enemies:GetChildren()) do
			if m.Name == name and not (skip[m] and skip[m] > os.clock()) then
				local hum = m:FindFirstChild("Humanoid")
				local hrp = m:FindFirstChild("HumanoidRootPart")
				if hum and hum.Health > 0 and hrp then
					local d = (hrp.Position - root.Position).Magnitude
					if d < bd then best, bd = m, d end
				end
			end
		end
		return best
	end

	local function status(t) pcall(E.OnStatus, t) end

	-- Dough Prince (Cake Land) and Tyrant (Tiki Outpost): every NPC of the island counts toward the boss, so these farms hit the nearest one of ALL the mobs
	-- of that island (the names come from the quest data), not only the mob of your level
	local islandSets = {}
	local function islandMobs(flag, filter)
		local key = flag .. "|" .. tostring(E.Sea)
		local set = islandSets[key]
		if not set then
			set = { names = {}, list = {} }
			for _, en in ipairs(E.Data[E.Sea] or {}) do
				if not filter or filter(en) then
					set.names[en.mob] = true
					set.list[#set.list + 1] = en
				end
			end
			islandSets[key] = set
		end
		return set
	end
	local function nearestOf(names, root)
		local best, bd = nil, math.huge
		for _, m in ipairs(WS.Enemies:GetChildren()) do
			if names[m.Name] and not (skip[m] and skip[m] > os.clock()) then
				local hum = m:FindFirstChild("Humanoid")
				local hrp = m:FindFirstChild("HumanoidRootPart")
				if hum and hum.Health > 0 and hrp then
					local d = (hrp.Position - root.Position).Magnitude
					if d < bd then best, bd = m, d end
				end
			end
		end
		return best
	end

	-- where the game itself spawns these enemies (always current, unlike the saved spawn list): the nearest spawn point to root
	local function spawnPoint(names, root)
		local f = RS:FindFirstChild("FortBuilderReplicatedSpawnPositionsFolder")
		if not f then return nil end
		local best, bd = nil, math.huge
		for _, part in ipairs(f:GetChildren()) do
			if part:IsA("BasePart") and names[part.Name] then
				local d = (part.Position - root.Position).Magnitude
				if d < bd then best, bd = part.Position, d end
			end
		end
		return best
	end

	local function isHaunt(e) return string.sub(e.q, 1, 6) == "Haunte" end
	local function isCake(e) return string.sub(e.q, 1, 4) == "Cake" end
	local function isTiki(e) return string.sub(e.q, 1, 4) == "Tiki" end

	local badText = {}
	local function questLoop(flag, filter, onlySea)
		task.spawn(function()
			local qs = { key = nil, kills = 0, tries = 0, at = 0 }
			LP.CharacterAdded:Connect(function() qs.at = 0 qs.tries = 0 end)
			-- quest state does not depend only on the quest text: when the text never matches (different display name),
			-- the farm trusts its own count instead of re-taking the quest forever
			local function questActive(e)
				local qkey = e.q .. "|" .. tostring(e.i)
				if qs.key ~= qkey then qs.key, qs.kills, qs.tries, qs.at = qkey, 0, 0, 0 end
				if qs.kills >= (e.n or 8) then return false end
				if onQuest(e.mob) then return true end
				if badText[qkey] == true and qs.at > 0 then
					-- the farm trusts its own count for a while, then asks for the quest again
					if os.clock() - qs.at > 45 then
						badText[qkey] = nil
						qs.tries = 2
						return false
					end
					return true
				end
				return false
			end
			while alive do
				task.wait()
				if not E.Owns(flag) then
					if not E.Current() then status("Idle") end
					task.wait(0.2)
				elseif onlySea and E.Sea ~= onlySea then
					status("Only works in Sea " .. onlySea)
					task.wait(1)
				elseif E.Hold[flag] then
					task.wait(0.2)
				else
				pcall(function()
					local char = LP.Character
					local root = char and char:FindFirstChild("HumanoidRootPart")
					if not root then return end
					local e, lv = pickFrom(filter)
					if not e then status("No farm data for this sea") task.wait(1) return end
					-- Farm Level always takes its quest by itself (the Auto Quest toggle only matters for the other farms)
					local useQuest = flag == "FarmLevel" or Flags.AutoQuest ~= false
					if useQuest and not questActive(e) then
						-- first ask for the quest from here: when the game accepts it, the whole trip to the giver is saved. After 2 refusals this is switched off
						if qs.remote == false and os.clock() - (qs.remoteAt or 0) > 300 then qs.remote, qs.fails = nil, 0 end
						if Flags.QuestAfar == true and qs.remote ~= false and not qs.asked then
							qs.asked = true
							status("Taking the next quest from here")
							qCache.t = 0
							if not onQuest(e.mob) then
								pcall(function() RS.Remotes.CommF_:InvokeServer("AbandonQuest") end)
								task.wait(0.05)
							end
							pcall(function() RS.Remotes.CommF_:InvokeServer("StartQuest", e.q, e.i) end)
							local tq = os.clock()
							repeat
								task.wait(0.04)
								qCache.t = 0
							until onQuest(e.mob) or os.clock() - tq > 0.4
							if onQuest(e.mob) then
								qs.remote, qs.asked = true, nil
								qs.kills, qs.at, qs.tries = 0, os.clock(), 0
								return
							end
							qs.fails = (qs.fails or 0) + 1
							status("The game did not accept the quest from far away: going to the giver")
							-- a refusal is not forever: it is tried again after a minute
							if qs.remote ~= true and qs.fails >= 1 then qs.remote, qs.remoteAt = false, os.clock() end
						end
						status("Going to quest: " .. e.q)
						local npc = CFrame.new(e.npc[1], e.npc[2] + 1, e.npc[3])
						qs.goSince = qs.goSince or os.clock()
						local farNpc = (Vector3.new(e.npc[1], e.npc[2], e.npc[3]) - root.Position).Magnitude > 3000
						if qs.wasFar and not farNpc then qs.goSince = os.clock() end
						qs.wasFar = farNpc
						if os.clock() - qs.goSince > (farNpc and 180 or 25) then
							badText[e.q .. "|" .. tostring(e.i)] = true
							qs.at, qs.goSince = os.clock(), nil
							return
						end
						tp(npc, nil, true)
						if (root.Position - npc.Position).Magnitude <= 30 then
							qs.goSince = nil
							local fast = Flags.QuestFast ~= false
							-- the server only accepts the quest after it has seen the character at the giver: stand still, then ask again a few times
							task.wait(fast and 0.04 or 0.3)
							qCache.t = 0
							-- a quest the game still keeps (even when its text has not shown yet) makes it refuse the new one: always clear it first
							if questText() ~= "" and not onQuest(e.mob) then
								pcall(function() RS.Remotes.CommF_:InvokeServer("AbandonQuest") end)
								task.wait(fast and 0.05 or 0.25)
							end
							qCache.t = 0
							local got = onQuest(e.mob)
							local follow = false
							-- the quest window can take a moment to show the new quest: asking again right away (after clearing it) would take the quest several times, so the answer is waited for
							for attempt = 1, 3 do
								if got or not alive or not E.Owns(flag) then break end
								status("Taking the quest: " .. e.q .. " (" .. attempt .. "/3)")
								pcall(function() RS.Remotes.CommF_:InvokeServer("StartQuest", e.q, e.i) end)
								local tw0 = os.clock()
								local shown = false
								repeat
									task.wait(0.05)
									qCache.t = 0
									got = onQuest(e.mob)
									if not got and os.clock() - tw0 > 0.45 then
										local qa0, qb0 = string.match(questText(), "(%d+)%s*/%s*(%d+)")
										if qa0 and qb0 and tonumber(qa0) < tonumber(qb0) then shown = true end
									end
								until got or os.clock() - tw0 > (attempt == 1 and 1.2 or 1.5)
								if not got and shown then
									-- the game answered with a quest whose name is written differently: the farm follows its own count
									got, follow = true, true
									badText[e.q .. "|" .. tostring(e.i)] = true
									break
								end
								local r2 = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
								if not got and (not r2 or (r2.Position - npc.Position).Magnitude > 30) then break end
							end
							qs.kills, qs.at = 0, os.clock()
							if got then
								qs.tries, qs.asked = 0, nil
								if not follow then badText[e.q .. "|" .. tostring(e.i)] = nil end
							else
								qs.tries = qs.tries + 1
								if qs.tries >= 3 then badText[e.q .. "|" .. tostring(e.i)] = true end
							end
						end
						return
					end
					local mob = nil
					if (flag == "Bones" or flag == "DoughPrince" or flag == "Tyrant") and Flags.FarmAnyMobV2 == true then
						local bd0 = 650
						for _, m in ipairs(WS.Enemies:GetChildren()) do
							if not SKIP[m.Name] and not (skip[m] and skip[m] > os.clock()) then
								local h2, r2 = m:FindFirstChild("Humanoid"), m:FindFirstChild("HumanoidRootPart")
								if h2 and r2 and h2.Health > 0 then
									local d2 = (r2.Position - root.Position).Magnitude
									if d2 < bd0 then mob, bd0 = m, d2 end
								end
							end
						end
					end
					local isle = (flag == "DoughPrince" or flag == "Tyrant" or flag == "Bones") and islandMobs(flag, filter) or nil
					if not mob and isle then
						-- every NPC of the island, the nearest one first (the mob of the quest wins when it is about as close, so the quest count keeps moving)
						local bm, bs = nil, math.huge
						for _, m in ipairs(WS.Enemies:GetChildren()) do
							if isle.names[m.Name] and not (skip[m] and skip[m] > os.clock()) then
								local h2, r2 = m:FindFirstChild("Humanoid"), m:FindFirstChild("HumanoidRootPart")
								if h2 and r2 and h2.Health > 0 then
									local sc = (r2.Position - root.Position).Magnitude
									if m.Name == e.mob then sc = sc - 45 end
									if sc < bs then bm, bs = m, sc end
								end
							end
						end
						mob = bm
					end
					mob = mob or nearestMob(e.mob, root)
					if not mob then
						local sp1 = e.sp[1]
						local farArea = sp1 and (Vector3.new(sp1[1], sp1[2], sp1[3]) - root.Position).Magnitude > 900
						if Flags.KillOthers ~= false and not farArea then
							local other, od = nil, 450
							for _, m in ipairs(WS.Enemies:GetChildren()) do
								if not SKIP[m.Name] and not (skip[m] and skip[m] > os.clock()) then
									local h2, r2 = m:FindFirstChild("Humanoid"), m:FindFirstChild("HumanoidRootPart")
									if h2 and r2 and h2.Health > 0 then
										local d2 = (r2.Position - root.Position).Magnitude
										if d2 < od then other, od = m, d2 end
									end
								end
							end
							if other then
								status("Killing " .. other.Name .. " while " .. e.mob .. " respawns")
								local p2 = other.HumanoidRootPart.Position
								E.Kill(other, CFrame.new(p2.X, p2.Y + (Flags.Height or 15), p2.Z))
								return
							end
						end
						status("Waiting for " .. (isle and "the mobs of the island" or e.mob))
						local live = spawnPoint(isle and isle.names or { [e.mob] = true }, root)
						if live then
							if (live - root.Position).Magnitude > 60 then tp(CFrame.new(live.X, live.Y + (Flags.Height or 15) + 5, live.Z)) end
							return
						end
						local best, bd = nil, math.huge
						for _, en in ipairs(isle and isle.list or { e }) do
							for _, s in ipairs(en.sp) do
								local d = (Vector3.new(s[1], s[2], s[3]) - root.Position).Magnitude
								if d < bd then best, bd = s, d end
							end
						end
						if best then tp(CFrame.new(best[1], best[2] + (Flags.Height or 15), best[3]), nil, true) end
						return
					end
					local qa, qb = string.match(questText(), "(%d+)%s*/%s*(%d+)")
					status("Farming " .. ((isle or flag == "Bones") and mob.Name or e.mob) .. "  (Lv " .. tostring(lv) .. ")" .. (qa and ("  quest " .. qa .. "/" .. qb) or ""))
					do
						local mh = mob:FindFirstChild("HumanoidRootPart")
						if mh and (mh.Position - root.Position).Magnitude > 60 then
							tp(CFrame.new(mh.Position.X, mh.Position.Y + (Flags.Height or 15), mh.Position.Z), nil, true)
						end
					end
					local lastHp, lastChange = nil, os.clock()
					repeat
						task.wait()
						if mob.Parent and mob:FindFirstChild("HumanoidRootPart") then
							local p = mob.HumanoidRootPart.Position
							E.Kill(mob, CFrame.new(p.X, p.Y + (Flags.Height or 15), p.Z))
						end
						local h = mob:FindFirstChild("Humanoid")
						if h then
							if lastHp ~= h.Health then lastHp, lastChange = h.Health, os.clock() end
						end
						if os.clock() - lastChange > 4 then
							skip[mob] = os.clock() + 15
							break
						end
					until not E.Owns(flag) or E.Hold[flag] or (useQuest and not questActive(e)) or not mob.Parent or not mob:FindFirstChild("Humanoid") or mob.Humanoid.Health <= 0
					-- the quest count only moves with the mob of the quest (the other mobs of the island do not count for it)
					if (not mob.Parent or not mob:FindFirstChild("Humanoid") or mob.Humanoid.Health <= 0) and (not isle or mob.Name == e.mob) then qs.kills = qs.kills + 1 end
				end)
				end
			end
		end)
	end

	-- kills whatever is nearest, no quest
	local function nearLoop()
		task.spawn(function()
			while alive do
				task.wait()
				if not E.Owns("NearMobs") then
					task.wait(0.25)
				else
				pcall(function()
					local char = LP.Character
					local root = char and char:FindFirstChild("HumanoidRootPart")
					if not root then return end
					local best, bd = nil, math.huge
					for _, m in ipairs(WS.Enemies:GetChildren()) do
						if not SKIP[m.Name] and not (skip[m] and skip[m] > os.clock()) then
							local hum = m:FindFirstChild("Humanoid")
							local hrp = m:FindFirstChild("HumanoidRootPart")
							if hum and hum.Health > 0 and hrp then
								local d = (hrp.Position - root.Position).Magnitude
								if d < bd and d <= 2500 then best, bd = m, d end
							end
						end
					end
					if not best then status("No enemies near you") task.wait(0.5) return end
					status("Farming nearest: " .. best.Name)
					local lastHp, lastChange = nil, os.clock()
					repeat
						task.wait()
						if best.Parent and best:FindFirstChild("HumanoidRootPart") then
							local p = best.HumanoidRootPart.Position
							E.Kill(best, CFrame.new(p.X, p.Y + (Flags.Height or 15), p.Z))
						end
						local h = best:FindFirstChild("Humanoid")
						if h and lastHp ~= h.Health then lastHp, lastChange = h.Health, os.clock() end
						if os.clock() - lastChange > 6 then skip[best] = os.clock() + 15 break end
					until not E.Owns("NearMobs") or not best.Parent or not best:FindFirstChild("Humanoid") or best.Humanoid.Health <= 0
				end)
				end
			end
		end)
	end

	function E.StartFarm()
		questLoop("FarmLevel", nil, nil)
		questLoop("Bones", isHaunt, 3)
		questLoop("DoughPrince", isCake, 3)
		questLoop("Tyrant", isTiki, 3)
		nearLoop()
	end

	return E
end)()

-- ============================================================================
--  START
-- ============================================================================
Lib.Load()

genv.MoonHubV2Stop = function()
	pcall(Engine.Stop)
	pcall(Engine.StopFarmState)
	pcall(function() if Lib.FlDestroy then Lib.FlDestroy() end end)   -- the Fluent (Old UI) window is its own gui and stayed behind when the script ran again
	pcall(function() Lib.BlurOn = false Lib.RefreshBlur() end)
	pcall(function() if Lib.Blur then Lib.Blur:Destroy() end end)
	pcall(function() Lib.Gui:Destroy() end)
end
Lib.OnClose = function()
	Engine.Stop()
	Engine.StopFarmState()
end

local C = Lib.C
local Flags = Lib.Flags
local IC = Lib.Icons
-- ============================================================================================
--  MENU LAYOUT (sidebar order)
--   MAIN             Credits, Status, Server
--   FARM             Normal Farm, Mastery Farm, Bosses, Farm Settings, Stack Farm, Sub Farm (quests of one sea only are in the Sea 1 / 2 / 3 tabs)
--   WORLD            Sea 1, Sea 2, Sea 3, Dungeons, Races, Teleports
--   SEA              Sea Events, Leviathan, Kitsune, Prehistoric, Mirage, Fishing
--   FRUIT            Fruit, Raid, Find Fruit Hop (Premium)
--   VISUAL & TOOLS   Visual (ESP, lighting, graphics, black screen), Shop, Account (team, codes)
--   MOON HUB         Discord, Activity Log, Config Files, Script Settings
-- ============================================================================================
-- tab order: farming first, then fruit and raids, events, race, shop and tools, and the Moon Hub pages (chat, discord, settings) last
local NT = {}
NT.Credits = Lib.AddTab("Credits", IC.heart, "Main")
NT.Status = Lib.AddTab("Status", IC.gauge, "Main")
-- Favoritos: right under Status. Rows whose star is yellow live here (see row() in the library)
NT.Fav = Lib.AddTab("Favoritos", IC.star, "Main")
NT.Active = Lib.AddTab("Active Functions", IC.check, "Main")
if NT.Fav and NT.Fav.scroll and NT.Fav.Section then
	Lib.FavTab = NT.Fav
	NT.Fav:Section("Favoritos  (press the star of any option to put it here)")
end
NT.Server = Lib.AddTab("Server", IC.wifi, "Main")
local tNormal = Lib.AddTab("Normal Farm", IC.tfarm, "Farm")
local tFarm = Lib.AddTab("Farm Settings", IC.tgauge, "Farm")
local tStack = Lib.AddTab("Stack Farm", IC.tlayers, "Farm")
local tMast = Lib.AddTab("Mastery Farm", IC.star, "Farm")
NT.Sub = Lib.AddTab("Sub Farm", IC.trepeat, "Farm")
local tBoss = Lib.AddTab("Bosses", IC.crown or IC.swords, "Farm")
NT.Sea1 = Lib.AddTab("Sea 1", IC.wave1, "World")
NT.Sea2 = Lib.AddTab("Sea 2", IC.wave2, "World")
NT.Sea3 = Lib.AddTab("Sea 3", IC.wave3, "World")
NT.Dungeons = Lib.AddTab("Dungeons", IC.dungeonLogo, "World")
NT.Race = Lib.AddTab("Races", IC.raceLogo, "World")
NT.Raid = Lib.AddTab("Raid", IC.flask, "World")
NT.Tele = Lib.AddTab("Teleports", IC.teleLogo, "World")
NT.Servers = Lib.AddTab("Server List", IC.wifi, "World")
local tSea = Lib.AddTab("Sea Events", IC.csea, "Sea")
NT.Leviathan = Lib.AddTab("Leviathan", IC.leviathan, "Sea")
local tKit = Lib.AddTab("Kitsune Island", IC.kitsuneLogo, "Sea")
local tVulc = Lib.AddTab("Prehistoric Island", IC.volcanoLogo, "Sea")
local tMirage = Lib.AddTab("Mirage Island", IC.mirageLogo, "Sea")
NT.Fish = Lib.AddTab("Fishing", IC.fishLogo, "Sea")
local tFruit = Lib.AddTab("Fruit", IC.fruitLogo, "Fruit")
local tHop = Lib.AddTab("Find Fruit Hop (Premium)", IC.fruit or IC.heart, "Fruit")
local tShop = Lib.AddTab("Shop", IC.shopLogo, "Visual & Tools")
NT.Visual = Lib.AddTab("Visual", IC.eye, "Visual & Tools")
local tMisc = Lib.AddTab("Account", IC.user, "Visual & Tools")
NT.Tools = tMisc
NT.Local = tMisc   -- the Local Player options live inside the Account tab
NT.Discord = Lib.AddTab("Discord", IC.bell, "Moon Hub")
NT.Log = Lib.AddTab("Activity Log", IC.layers, "Moon Hub")
NT.Config = Lib.AddTab("Config Files", IC.save, "Moon Hub")
local tSettings = Lib.AddTab("Script Settings", IC.gear, "Moon Hub")
Lib.First = NT.Credits

-- ---- Active Functions: every toggle that is on right now (click one to turn it off) ----------
do
	local page = NT.Active and NT.Active.Raw and NT.Active:Raw()
	if page then
		local CA = Lib.C
		local head = Lib.Text(page, "Active functions", 4, 2, 300, 20, 15, CA.text, Enum.Font.GothamBold)
		local count = Lib.Text(page, "", 0, 4, 200, 16, 12, CA.dim, Enum.Font.GothamMedium, Enum.TextXAlignment.Right)
		count.Position = UDim2.new(1, -212, 0, 4)
		local list = Lib.New("ScrollingFrame", { Position = UDim2.fromOffset(0, 30), Size = UDim2.new(1, 0, 1, -30), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
			CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarImageColor3 = CA.off }, page)
		Lib.New("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, list)
		Lib.New("UIPadding", { PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8) }, list)
		local lastKey = nil
		local function active()
			local out = {}
			for id, c in pairs(Lib.Controls) do
				if c.kind == "toggle" and Lib.Flags[id] == true and string.sub(id, 1, 1) ~= "_" and c.title then
					local nm = string.gsub(tostring(c.title), "%s+%[Premium%]", "")
					out[#out + 1] = { id = id, name = nm, tab = tostring(c.tabName or "") }
				end
			end
			table.sort(out, function(a, b) if a.tab ~= b.tab then return a.tab < b.tab end return a.name < b.name end)
			return out
		end
		local function build(items)
			for _, ch in ipairs(list:GetChildren()) do if ch:IsA("GuiObject") then ch:Destroy() end end
			count.Text = #items .. (#items == 1 and " on" or " on")
			if #items == 0 then
				local e = Lib.New("Frame", { Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = CA.white, BackgroundTransparency = 0.94, BorderSizePixel = 0 }, list)
				Lib.Corner(e, 10)
				Lib.Text(e, "No function is on right now", 14, 0, 400, 40, 12, CA.dim, Enum.Font.GothamMedium)
				return
			end
			local n, lastTab = 0, nil
			for _, it in ipairs(items) do
				if it.tab ~= lastTab then
					lastTab = it.tab
					n = n + 1
					local hd = Lib.Text(list, string.upper(it.tab ~= "" and it.tab or "Other"), 0, 0, 300, 20, 11, CA.accent, Enum.Font.GothamBold)
					hd.Size = UDim2.new(1, 0, 0, 20)
					hd.LayoutOrder = n
				end
				n = n + 1
				local r = Lib.New("Frame", { Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = CA.white, BackgroundTransparency = 0.94, BorderSizePixel = 0, LayoutOrder = n }, list)
				Lib.Corner(r, 10)
				local nm = Lib.Text(r, it.name, 14, 0, 300, 38, 12, CA.text, Enum.Font.GothamMedium)
				nm.Size = UDim2.new(1, -78, 0, 38)
				-- the switch: on = the function is running, press it to turn the function off
				local sw = Lib.New("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(42, 22), BackgroundColor3 = CA.white, Text = "", AutoButtonColor = false, BorderSizePixel = 0 }, r)
				Lib.Corner(sw, 11)
				Lib.Grad(sw, CA.accent, CA.accent2, 0)
				local knob = Lib.New("Frame", { Position = UDim2.fromOffset(23, 3), Size = UDim2.fromOffset(16, 16), BackgroundColor3 = CA.white, BorderSizePixel = 0 }, sw)
				Lib.Corner(knob, 8)
				sw.MouseButton1Click:Connect(function()
					knob.Position = UDim2.fromOffset(3, 3)
					sw.BackgroundColor3 = CA.off
					local c = Lib.Controls[it.id]
					if c and c.set then pcall(c.set, false) end
				end)
			end
		end
		task.spawn(function()
			while Lib.Gui ~= nil and Lib.Gui.Parent ~= nil do
				if NT.Active.page.Visible then
					local items = active()
					local ids = {}
					for _, it in ipairs(items) do ids[#ids + 1] = it.id end
					local key = table.concat(ids, "|")
					if key ~= lastKey then lastKey = key pcall(build, items) end
				end
				task.wait(0.5)
			end
		end)
	end
end

-- ---- plan + Discord profile handed over by the loader ----------------------------------------
local MH = type(genv.MoonHub) == "table" and genv.MoonHub or nil
local function hexColor(h)
	local r, g, b = tostring(h or ""):match("^#?(%x%x)(%x%x)(%x%x)$")
	if r then return Color3.fromRGB(tonumber(r, 16), tonumber(g, 16), tonumber(b, 16)) end
end
local function planName()
	if not MH or not MH.Plan then return nil end
	return tostring(MH.PlanLabel or (string.upper(string.sub(tostring(MH.Plan), 1, 1)) .. string.sub(tostring(MH.Plan), 2)))
end
Lib.IsPremium = function()
	if not MH or not MH.Plan then return false end
	local pl = string.lower(tostring(MH.Plan))
	return pl ~= "freemium" and pl ~= "free"
end
Lib.IsTester = function()
	if not MH then return false end
	local pl = string.lower(tostring(MH.Plan or "") .. " " .. tostring(MH.PlanLabel or ""))
	return (pl:find("tester", 1, true) or pl:find("owner", 1, true) or pl:find("dev", 1, true) or pl:find("admin", 1, true)) ~= nil
end
-- covers a tab with a dark veil and a message (a frame cannot be blurred in Roblox, so the veil is almost opaque)
Lib.LockTab = function(tab, title, sub)
	local page = tab and tab.page
	if not page or page:FindFirstChild("MoonLock") then return end
	local veil = Lib.New("Frame", { Name = "MoonLock", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(12, 10, 22), BackgroundTransparency = 0.12, BorderSizePixel = 0, Active = true, ZIndex = 50 }, page)
	local sheen = Lib.New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.9, BorderSizePixel = 0, ZIndex = 51 }, veil)
	pcall(Lib.Grad, sheen, Color3.fromRGB(140, 110, 255), Color3.fromRGB(20, 16, 40), 90)
	Lib.New("TextLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.46), Size = UDim2.new(1, -40, 0, 36), BackgroundTransparency = 1, Text = title, Font = Enum.Font.GothamBold, TextSize = 24, TextColor3 = Color3.new(1, 1, 1), TextWrapped = true, ZIndex = 52 }, veil)
	if sub then
		Lib.New("TextLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.46, 32), Size = UDim2.new(1, -40, 0, 20), BackgroundTransparency = 1, Text = sub, Font = Enum.Font.Gotham, TextSize = 13, TextColor3 = Color3.fromRGB(190, 180, 225), TextWrapped = true, ZIndex = 52 }, veil)
	end
end
local t0plan = os.time()
local function planTime()
	if not MH or MH.Permanent or not MH.TimeLeft then return "Perm" end
	local sec = math.max(0, MH.TimeLeft - (os.time() - t0plan))
	local d, h, m = math.floor(sec / 86400), math.floor((sec % 86400) / 3600), math.floor((sec % 3600) / 60)
	return (d > 0) and (d .. "d " .. h .. "h") or (h .. "h " .. m .. "m")
end
local function httpBody(url)
	local reqf = (syn and syn.request) or (http and http.request) or http_request or request or (fluxus and fluxus.request)
	if reqf then
		local ok, res = pcall(reqf, { Url = url, Method = "GET" })
		if ok and type(res) == "table" and res.StatusCode == 200 then return res.Body end
	end
	local ok, body = pcall(function() return game:HttpGet(url) end)
	return ok and body or nil
end
local function assetFromUrl(url, name)
	local maker = getcustomasset or getsynasset
	if not (maker and writefile and isfile and url) then return nil end
	pcall(function()
		if makefolder and isfolder then
			if not isfolder("MoonHub") then makefolder("MoonHub") end
			if not isfolder("MoonHub/cache") then makefolder("MoonHub/cache") end
		end
	end)
	local path = "MoonHub/cache/" .. name .. ".png"
	local okHave, have = pcall(isfile, path)
	if not (okHave and have) then
		local body = httpBody(url)
		if type(body) ~= "string" or #body < 100 then return nil end
		if not pcall(writefile, path, body) then return nil end
	end
	local ok, asset = pcall(maker, path)
	if ok and asset and asset ~= "" then return asset end
end
local function applyProfile()
	local label = planName()
	if not label then return end
	local rainbow = MH.PlanColor == "rgb"
	local col = hexColor(MH.PlanColor) or C.accent
	local discord = (MH.DiscordId and tostring(MH.DiscordId) ~= "") or MH.Avatar or MH.AvatarUrl
	local info = { planLabel = label, planColor = rainbow and C.text or col, rainbow = rainbow, subColor = col }
	if discord and type(MH.Name) == "string" and MH.Name ~= "" then info.name = MH.Name end
	info.sub = label .. " - " .. planTime()
	Lib.SetProfile(info)
	-- ---- Discord profile: popup (click the card in the sidebar) + live refresh from the server ----------------------
	local Pop = { open = false, frame = nil }
	local DFN, DFM, DFX = Enum.Font.BuilderSansBold, Enum.Font.BuilderSansMedium, Enum.Font.BuilderSansExtraBold   -- closest Roblox fonts to Discord's gg sans
	local did = tostring(MH.DiscordId or "")
	local pdata = { name = (info.name or LP.DisplayName), user = tostring(MH.Username or LP.Name), id = did, label = label, col = col, rainbow = rainbow }
	local PW, PH = 316, 404
	-- everything the popup and the sidebar card show; filled from the loader first and refreshed from /api/profile
	local PF = { av = MH.Avatar, banner = MH.Banner, bmeta = type(MH.BannerMeta) == "table" and MH.BannerMeta or nil, deco = MH.Deco, plate = MH.Plate, tag = MH.Tag, tagIcon = MH.TagIcon, sig = "", syncAt = os.clock(), reqAt = 0 }
	local function setBanner(refs)
		local bn, m = PF.banner, PF.bmeta
		if not (refs and bn) then return end
		refs.banner.Image = bn
		if m and tonumber(m.fw) and tonumber(m.fh) then
			-- the server sends the animated banner as a sheet of frames: show one frame at a time (it is played by the loop below)
			refs.banner.ScaleType = Enum.ScaleType.Stretch
			refs.banner.ImageRectSize = Vector2.new(m.fw, m.fh)
			refs.banner.ImageRectOffset = Vector2.new(0, 0)
			refs.banner.Size = UDim2.fromScale(1, 1)
			refs.banner.Position = UDim2.fromScale(0.5, 0.5)
			refs.anim = (tonumber(m.frames) or 1) > 1
		else
			refs.banner.ScaleType = Enum.ScaleType.Crop
			refs.banner.ImageRectSize = Vector2.new(0, 0)
			refs.anim = false
		end
		refs.hasBanner = true
		refs.grad.Enabled = false
	end
	local function paintPop()
		local r = Pop.refs
		if not r then return end
		if PF.av then r.av.Image = PF.av end
		if PF.banner then setBanner(r) end
		local hasP = type(PF.plate) == "string" and PF.plate ~= ""
		r.plate.Image, r.plate.Visible, r.plateShade.Visible = hasP and PF.plate or "", hasP, hasP
		local hasD = type(PF.deco) == "string" and PF.deco ~= ""
		r.deco.Image, r.deco.Visible = hasD and PF.deco or "", hasD
		r.name.Text = pdata.name
		r.layoutTag()
	end
	local function paintCard()
		Lib.SetProfile({ avatar = PF.av, name = pdata.name, plate = PF.plate or "", deco = PF.deco or "", tag = PF.tag or "", tagIcon = PF.tagIcon or "" })
	end
	local function buildPop()
		local New, Corner, Stroke, Text, C = Lib.New, Lib.Corner, Lib.Stroke, Lib.Text, Lib.C
		local tw = Lib.tw
		local f = New("CanvasGroup", { Name = "ProfileCard", Size = UDim2.fromOffset(PW, PH), BackgroundColor3 = C.bg, BackgroundTransparency = 0, GroupTransparency = 1, BorderSizePixel = 0, ZIndex = 50, Visible = false }, Lib.Gui)
		Corner(f, 18)
		local fScale = New("UIScale", { Scale = 0.88 }, f)
		local stroke = Stroke(f, pdata.col, 1.5, 0.25)
		-- banner (animated sheet) + fallback gradient that keeps moving when there is no banner
		local clip = New("Frame", { Position = UDim2.fromOffset(0, 0), Size = UDim2.fromOffset(PW, 112), BackgroundColor3 = pdata.col, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 51 }, f)
		local g = New("UIGradient", { Color = ColorSequence.new(pdata.col, C.accent2), Rotation = 25 }, clip)
		local banner = New("ImageLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.12, 1.12), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Crop, BorderSizePixel = 0, ZIndex = 52 }, clip)
		local shade = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.8, BorderSizePixel = 0, ZIndex = 53 }, clip)
		New("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }) }, shade)
		-- shine that sweeps across the banner when the card opens
		local sweep = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(-0.3, 0.5), Size = UDim2.fromScale(0.25, 1.6), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.82, BorderSizePixel = 0, Rotation = 18, ZIndex = 54 }, clip)
		New("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) }) }, sweep)
		-- nameplate strip behind the name
		local plate = New("ImageLabel", { Position = UDim2.fromOffset(10, 164), Size = UDim2.fromOffset(PW - 20, 54), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Crop, ImageTransparency = 0.05, Visible = false, ZIndex = 51 }, f)
		Corner(plate, 12)
		local plateShade = New("Frame", { Position = UDim2.fromOffset(10, 164), Size = UDim2.fromOffset(PW - 20, 54), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.5, BorderSizePixel = 0, Visible = false, ZIndex = 52 }, f)
		Corner(plateShade, 12)
		New("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.75, 0.6), NumberSequenceKeypoint.new(1, 0.9) }) }, plateShade)
		-- avatar + decoration + status
		local ring = New("Frame", { Position = UDim2.fromOffset(18, 62), Size = UDim2.fromOffset(96, 96), BackgroundColor3 = C.bg, BorderSizePixel = 0, ZIndex = 54 }, f)
		Corner(ring, 48)
		local ringScale = New("UIScale", { Scale = 1 }, ring)
		local av = New("ImageLabel", { Position = UDim2.fromOffset(6, 6), Size = UDim2.fromOffset(84, 84), BackgroundColor3 = C.off, Image = Lib.Card.avatar.Image, ScaleType = Enum.ScaleType.Crop, BorderSizePixel = 0, ZIndex = 55 }, ring)
		Corner(av, 42)
		local avRing = Stroke(av, pdata.col, 2.5, 0)
		local deco = New("ImageLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(48, 48), Size = UDim2.fromOffset(106, 106), BackgroundTransparency = 1, Image = "", Visible = false, ZIndex = 57 }, ring)
		local dot = New("Frame", { Position = UDim2.fromOffset(68, 68), Size = UDim2.fromOffset(22, 22), BackgroundColor3 = Color3.fromRGB(67, 200, 110), BorderSizePixel = 0, ZIndex = 58 }, ring)
		Corner(dot, 11)
		Stroke(dot, C.bg, 3.5, 0)
		local dotRing = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(79, 79), Size = UDim2.fromOffset(22, 22), BackgroundColor3 = Color3.fromRGB(67, 200, 110), BackgroundTransparency = 0.6, BorderSizePixel = 0, ZIndex = 57 }, ring)
		Corner(dotRing, 14)
		-- plan pill (top right, under the banner)
		local pill = New("Frame", { Position = UDim2.fromOffset(PW - 148, 120), Size = UDim2.fromOffset(134, 26), BackgroundColor3 = C.bg2 or C.bg, BackgroundTransparency = 0.2, BorderSizePixel = 0, ZIndex = 54 }, f)
		Corner(pill, 13)
		local pillStroke = Stroke(pill, pdata.col, 1, 0.1)
		local pillT = Text(pill, label, 0, 0, 134, 26, 12, pdata.col, DFN)
		pillT.TextXAlignment = Enum.TextXAlignment.Center
		pillT.ZIndex = 55
		-- identity: display name (Discord font), server tag chip, username
		local nameL = Text(f, pdata.name, 20, 168, PW - 130, 26, 21, C.text, DFX)
		nameL.ZIndex = 56
		local userL = Text(f, "@" .. pdata.user, 20, 195, PW - 130, 16, 13, C.dim, DFM)
		userL.ZIndex = 56
		local tgF = New("Frame", { Position = UDim2.fromOffset(0, 172), Size = UDim2.fromOffset(44, 20), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.4, BorderSizePixel = 0, Visible = false, ZIndex = 56 }, f)
		Corner(tgF, 6)
		local tgStroke = Stroke(tgF, pdata.col, 1, 0.45)
		local tgIcon = New("ImageLabel", { Position = UDim2.fromOffset(5, 4), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, Image = "", Visible = false, ZIndex = 57 }, tgF)
		local tgText = Text(tgF, "", 5, 0, 34, 20, 12, pdata.col, DFN, Enum.TextXAlignment.Center)
		tgText.ZIndex = 57
		local function layoutTag()
			local has = type(PF.tag) == "string" and PF.tag ~= ""
			tgF.Visible = has
			if not has then return end
			local TS = game:GetService("TextService")
			local nw, tw2 = 0, 0
			pcall(function() nw = TS:GetTextSize(nameL.Text, 21, DFX, Vector2.new(PW, 26)).X end)
			pcall(function() tw2 = TS:GetTextSize(PF.tag, 12, DFN, Vector2.new(200, 20)).X end)
			local hasI = type(PF.tagIcon) == "string" and PF.tagIcon ~= ""
			tgIcon.Image, tgIcon.Visible = hasI and PF.tagIcon or "", hasI
			tgText.Text = PF.tag
			local iw = hasI and 15 or 0
			local w = math.clamp(tw2 + iw + 12, 24, 80)
			nameL.Size = UDim2.fromOffset(math.clamp(nw + 4, 20, PW - 40 - w - 10), 26)
			tgF.Size = UDim2.fromOffset(w, 20)
			tgF.Position = UDim2.fromOffset(20 + nameL.Size.X.Offset + 6, 171)
			tgText.Position = UDim2.fromOffset(5 + iw, 0)
			tgText.Size = UDim2.fromOffset(w - 10 - iw, 20)
		end
		-- badges row
		local badges = {}
		do
			local TS = game:GetService("TextService")
			local x = 18
			local list = { { label, pdata.col }, { (MH and MH.Permanent) and "Permanent" or "Timed", C.accent }, { did ~= "" and "Discord linked" or "Not linked", did ~= "" and Color3.fromRGB(88, 101, 242) or C.dim } }
			for _, b in ipairs(list) do
				local w = 0
				pcall(function() w = TS:GetTextSize(b[1], 11, DFN, Vector2.new(200, 18)).X end)
				local chip = New("Frame", { Position = UDim2.fromOffset(x, 224), Size = UDim2.fromOffset(w + 18, 20), BackgroundColor3 = b[2], BackgroundTransparency = 0.82, BorderSizePixel = 0, ZIndex = 54 }, f)
				Corner(chip, 10)
				Stroke(chip, b[2], 1, 0.55)
				local d = New("Frame", { Position = UDim2.fromOffset(6, 7), Size = UDim2.fromOffset(6, 6), BackgroundColor3 = b[2], BorderSizePixel = 0, ZIndex = 55 }, chip)
				Corner(d, 3)
				local tl = Text(chip, b[1], 15, 0, w + 6, 20, 11, b[2], DFN)
				tl.ZIndex = 55
				badges[#badges + 1] = { chip = chip, text = tl }
				x = x + w + 18 + 6
			end
		end
		-- info box
		local box = New("Frame", { Position = UDim2.fromOffset(12, 254), Size = UDim2.fromOffset(PW - 24, PH - 266), BackgroundColor3 = C.white, BackgroundTransparency = 0.95, BorderSizePixel = 0, ZIndex = 51 }, f)
		Corner(box, 12)
		Stroke(box, C.white, 1, 0.92)
		local rowTexts = {}
		local function row(i, k, v)
			local y = 9 + (i - 1) * 25
			local kl = Text(box, k, 12, y, 90, 18, 12, C.dim, DFM)
			kl.ZIndex = 52
			local t = Text(box, v, 104, y, PW - 24 - 116, 18, 12, C.text, DFN)
			t.ZIndex = 52
			t.TextTruncate = Enum.TextTruncate.AtEnd
			rowTexts[#rowTexts + 1] = kl
			rowTexts[#rowTexts + 1] = t
			return t
		end
		row(1, "Discord ID", pdata.id ~= "" and pdata.id or "not linked")
		row(2, "Roblox", LP.Name)
		local timeL = row(3, "Time left", planTime())
		row(4, "Key plan", label)
		local syncL = row(5, "Synced", "just now")
		Pop.refs = { banner = banner, grad = g, av = av, deco = deco, ring = avRing, stroke = stroke, pillStroke = pillStroke, planL = pillT, timeL = timeL, name = nameL, plate = plate, plateShade = plateShade, layoutTag = layoutTag, syncL = syncL, anim = false, hasBanner = false }
		Pop.frame = f
		Pop.scale, Pop.ringScale, Pop.sweep, Pop.dotRing = fScale, ringScale, sweep, dotRing
		Pop.stag = { nameL, userL, pillT, table.unpack((function() local t = {} for _, b in ipairs(badges) do t[#t + 1] = b.text end return t end)()) }
		for _, t in ipairs(rowTexts) do Pop.stag[#Pop.stag + 1] = t end
		paintPop()
		-- animation loop: banner frames, status pulse, rainbow plans, clocks
		task.spawn(function()
			local lastIdx, t = -1, 0
			while f.Parent do
				t = t + 0.033
				if pdata.rainbow then
					local c = Color3.fromHSV((os.clock() * 0.3) % 1, 0.72, 1)
					stroke.Color, avRing.Color, pillStroke.Color, pillT.TextColor3, tgStroke.Color = c, c, c, c, c
					g.Color = ColorSequence.new(c, C.accent2)
				end
				if f.Visible then
					local r = Pop.refs
					if r.anim and PF.bmeta then
						local fr, cols = math.max(1, tonumber(PF.bmeta.frames) or 1), math.max(1, tonumber(PF.bmeta.cols) or 1)
						local idx = math.floor(os.clock() * (tonumber(PF.bmeta.fps) or 10)) % fr
						if idx ~= lastIdx then
							lastIdx = idx
							banner.ImageRectOffset = Vector2.new((idx % cols) * PF.bmeta.fw, math.floor(idx / cols) * PF.bmeta.fh)
						end
					elseif not r.hasBanner then
						g.Rotation = (g.Rotation + 0.6) % 360
					elseif not r.anim then
						banner.Position = UDim2.new(0.5 + math.sin(t * 0.35) * 0.03, 0, 0.5 + math.cos(t * 0.27) * 0.03, 0)
					end
					local pulse = (math.sin(os.clock() * 2.4) + 1) / 2
					dotRing.Size = UDim2.fromOffset(22 + pulse * 9, 22 + pulse * 9)
					dotRing.BackgroundTransparency = 0.45 + pulse * 0.55
					local ago = math.floor(os.clock() - PF.syncAt)
					syncL.Text = ago < 5 and "just now" or (ago < 90 and (ago .. "s ago") or (math.floor(ago / 60) .. " min ago"))
					timeL.Text = planTime()
				end
				task.wait(0.033)
			end
		end)
	end
	local function placePop()
		local f, w = Pop.frame, Lib.Win
		if not (f and w) then return end
		local ap, as = w.AbsolutePosition, w.AbsoluteSize
		local x = ap.X - PW - 10
		if x < 4 then x = ap.X + as.X + 10 end
		f.Position = UDim2.fromOffset(x, ap.Y + 40)
	end
	-- opening / closing animation: pop with a bounce, fade, avatar bounce, banner shine, texts fading in one after another
	local function popShow()
		local f = Pop.frame
		placePop()
		f.Visible = true
		Pop.fadeId = (Pop.fadeId or 0) + 1
		Lib.tw(Pop.scale, 0.1, { Scale = 0.86 })
		f.GroupTransparency = 1
		Pop.scale.Scale = 0.86
		Pop.ringScale.Scale = 0.4
		Lib.tw(Pop.scale, 0.42, { Scale = 1 }, Enum.EasingStyle.Back)
		Lib.tw(f, 0.28, { GroupTransparency = 0 }, Enum.EasingStyle.Sine)
		task.delay(0.1, function() Lib.tw(Pop.ringScale, 0.55, { Scale = 1 }, Enum.EasingStyle.Back) end)
		Pop.sweep.Position = UDim2.fromScale(-0.3, 0.5)
		task.delay(0.2, function() Lib.tw(Pop.sweep, 0.9, { Position = UDim2.fromScale(1.3, 0.5) }, Enum.EasingStyle.Sine) end)
		for i, t in ipairs(Pop.stag) do
			t.TextTransparency = 1
			task.delay(0.12 + 0.03 * i, function() if Pop.open then Lib.tw(t, 0.3, { TextTransparency = 0 }, Enum.EasingStyle.Sine) end end)
		end
	end
	local function popHide()
		local f = Pop.frame
		if not f then return end
		local id = Pop.fadeId
		Lib.tw(Pop.scale, 0.2, { Scale = 0.92 }, Enum.EasingStyle.Sine)
		Lib.tw(f, 0.18, { GroupTransparency = 1 }, Enum.EasingStyle.Sine)
		task.delay(0.2, function() if not Pop.open and Pop.fadeId == id then f.Visible = false end end)
	end
	local function liveProfile(force)
		local key = MH.Key
		local base = MH.Base
		if type(key) ~= "string" or key == "" or type(base) ~= "string" or base == "" then return end
		if os.clock() - PF.reqAt < 12 then return end
		PF.reqAt = os.clock()
		local url = base .. "/api/profile?key=" .. HttpService:UrlEncode(key) .. "&hwid=" .. HttpService:UrlEncode(tostring(MH.HWID or "")) .. "&cat=" .. HttpService:UrlEncode(tostring(MH.Category or "")) .. (force and "&force=1" or "")
		local body = httpBody(url)
		if type(body) ~= "string" then return end
		local okj, data = pcall(function() return HttpService:JSONDecode(body) end)
		if not (okj and type(data) == "table" and data.ok and type(data.profile) == "table") then return end
		PF.syncAt = os.clock()
		if data.time_left then MH.TimeLeft = data.time_left t0plan = os.time() end
		if data.permanent ~= nil then MH.Permanent = data.permanent and true or false end
		local p = data.profile
		-- display name style of the Discord profile (font and colors), when the server sends it
		if type(p.name_style) == "table" then
			local ns = p.name_style
			local cs = type(ns.colors) == "table" and ns.colors or {}
			Lib.NameStyle = { font = type(ns.font) == "string" and ns.font or nil, c1 = hexColor(cs[1]), c2 = hexColor(cs[2]) }
		end
		local function assetFor(u)
			if type(u) ~= "string" or u == "" then return nil end
			local k, h = u:match("/api/img/%d+/(%a+)/([%w_%-]+)%.png")
			return assetFromUrl(u, "v3_" .. (k or "x") .. "_" .. did .. "_" .. (h or "x"))
		end
		local sig = table.concat({ tostring(p.avatar), tostring(type(p.banner) == "table" and p.banner.url), tostring(p.deco), tostring(type(p.plate) == "table" and p.plate.url),
			tostring(type(p.tag) == "table" and p.tag.text), tostring(type(p.tag) == "table" and p.tag.icon), tostring(p.name) }, "|")
		if sig == PF.sig then return end
		PF.sig = sig
		if type(p.name) == "string" and p.name ~= "" then pdata.name = p.name end
		PF.av = assetFor(p.avatar) or PF.av
		PF.deco = assetFor(p.deco)
		PF.plate = type(p.plate) == "table" and assetFor(p.plate.url) or nil
		if type(p.tag) == "table" and p.tag.text then
			PF.tag = tostring(p.tag.text)
			PF.tagIcon = assetFor(p.tag.icon)
		else
			PF.tag, PF.tagIcon = nil, nil
		end
		if type(p.banner) == "table" and p.banner.url then
			local sheet = assetFor(p.banner.url)
			if sheet then PF.banner, PF.bmeta = sheet, p.banner end
		else
			PF.banner, PF.bmeta = nil, nil
			if Pop.refs then
				Pop.refs.banner.Image, Pop.refs.hasBanner, Pop.refs.anim = "", false, false
				Pop.refs.grad.Enabled = true
			end
		end
		paintPop()
		paintCard()
	end
	Lib.Card.btn.MouseButton1Click:Connect(function()
		if not Pop.frame then buildPop() end
		Pop.open = not Pop.open
		if Pop.open then
			popShow()
			task.spawn(liveProfile, true)
		else
			popHide()
		end
	end)
	task.spawn(function()
		local wasShown = false
		while Lib.Gui and Lib.Gui.Parent do
			if Pop.open and Pop.frame then
				if not Lib.Win.Visible then
					Pop.frame.Visible, wasShown = false, false
				else
					if not wasShown then wasShown = true if not Pop.frame.Visible then popShow() end end
					placePop()
				end
			else
				wasShown = false
			end
			task.wait(0.03)
		end
	end)
	-- first paint from what the loader handed over, then everything that is missing is downloaded in the background
	paintCard()
	task.spawn(function()
		local bn = MH.Banner
		local bh = MH.BannerHash or (type(MH.BannerMeta) == "table" and MH.BannerMeta.url and tostring(MH.BannerMeta.url):match("/banner/([%w_]+)")) or nil
		if not bn and type(MH.BannerMeta) == "table" and MH.BannerMeta.url then bn = assetFromUrl(MH.BannerMeta.url, "v3_banner_" .. did .. "_" .. tostring(bh or "x")) end
		local dc = MH.Deco
		if not dc and MH.DecoUrl then dc = assetFromUrl(MH.DecoUrl, "v3_deco_" .. did .. "_" .. (tostring(MH.DecoUrl):match("/deco/([%w_]+)%.png") or "x")) end
		local pl = MH.Plate
		if not pl and MH.PlateUrl then pl = assetFromUrl(MH.PlateUrl, "v3_plate_" .. did .. "_" .. (tostring(MH.PlateUrl):match("/plate/([%w_]+)%.png") or "x")) end
		local tgi = MH.TagIcon
		if not tgi and MH.TagIconUrl then tgi = assetFromUrl(MH.TagIconUrl, "v3_tag_" .. did .. "_" .. (tostring(MH.TagIconUrl):match("/tag/([%w_]+)%.png") or "x")) end
		PF.banner, PF.deco, PF.plate, PF.tagIcon = bn or PF.banner, dc or PF.deco, pl or PF.plate, tgi or PF.tagIcon
		paintPop()
		paintCard()
	end)
	task.spawn(function()
		task.wait(3)
		while Lib.Gui and Lib.Gui.Parent do
			pcall(liveProfile, true)
			Lib.SetProfile({ sub = label .. " - " .. planTime() })
			task.wait(60)
		end
	end)
	if discord then
		task.spawn(function()
			local av = MH.Avatar
			local hash = MH.AvatarHash or tostring(MH.AvatarUrl or ""):match("/avatar/([%w_]+)%.png")
			if not av and hash and did ~= "" then
				av = assetFromUrl("https://cdn.discordapp.com/avatars/" .. did .. "/" .. hash .. ".png?size=128", "v2av_" .. did .. "_" .. hash)
			end
			if not av and MH.AvatarUrl then av = assetFromUrl(MH.AvatarUrl, "v2avs_" .. did .. "_" .. tostring(hash or "x")) end
			if av then PF.av = av paintPop() Lib.SetProfile({ avatar = av }) end
		end)
	end
end

local toggles = {}

-- ---- Farm Settings ----------------------------------------------------------
tFarm:Section("Weapon")
tFarm:Dropdown("Weapon", "Select Your Weapon", "Weapon type used while farming", { "Melee", "Sword", "Fruit" }, "Melee")

tFarm:Section("Attack Speed")
tFarm:Toggle("AutoAttack", "Auto Attack", "Automatically attack enemies", true)
tFarm:Dropdown("FastMode", "Fast Attack Mode", "Fast Attack is normal speed, Super is 5x faster, Hyper 8x, Ultra 12x and Max 20x (Hyper and above are Premium only). The Best Fast Attack fires on every frame with no waiting: the fastest one, but it can get you banned", Engine.FastModes, "Fast Attack", function(v)
	if (string.find(v, "Hyper", 1, true) or string.find(v, "Ultra", 1, true) or string.find(v, "Max", 1, true)) and not Lib.IsPremium() then
		Lib.Notify("Moon Hub", "Hyper, Ultra and Max Fast Attack are only for Premium keys", 5)
		Lib.Controls.FastMode.set("Super Fast 5x")
	end
end)
tFarm:Toggle("GameSwing", "Game Punch / Slash", "Also triggers the real swing of your melee or sword (animation and timing of the game) on every attack, for a faster and smoother click", true)
tFarm:Toggle("NoClickAnim", "Hide Click Animation", "Your character no longer plays the punch / slash animation while attacking (the hits still land)", true)
do
	local RSv = game:GetService("RunService")
	local acc = 0
	RSv.Heartbeat:Connect(function(dt)
		if Flags.NoClickAnim == false then return end
		acc = acc + dt
		if acc < 0.05 then return end
		acc = 0
		pcall(function()
			local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
			local an = hum and hum:FindFirstChildOfClass("Animator")
			if not an then return end
			for _, tr in ipairs(an:GetPlayingAnimationTracks()) do
				local nm = string.lower(tr.Name)
				if string.find(nm, "basic", 1, true) or string.find(nm, "combo", 1, true) or string.find(nm, "slash", 1, true) or string.find(nm, "punch", 1, true) then
					tr:Stop(0)
				end
			end
		end)
	end)
end
tFarm:Toggle("DoubleAttack", "Double Attack", "Attacks with Fruit and Melee at the same time (not supported for Tiger). With the Gravity fruit in your backpack it also fires the Gravity click on the nearest enemy", false)
toggles.Dragonstorm = tFarm:Toggle("Dragonstorm", "Use Dragonstorm (Risk)", "Uses only Dragonstorm during farm instead of the selected weapon", false)
tFarm:Slider("ClickBoost", "Click Speed Boost", "Multiplies the speed of punches, sword swings and fruit hits (3 is fast, 6 is very fast, 10 is the limit)", 1, 10, 4, 1, nil, IC.finger)
tFarm:Toggle("NoCooldown", "Break Attack Cooldown", "Sets every cooldown and wait value of your melee and sword to zero on every swing", true, nil, IC.hourglass)
tFarm:Slider("HitsPerSwing", "Hits Per Swing", "How many attack and hit signals go out in every swing (higher is faster, lower is safer)", 1, 6, 2, 1, nil, IC.rocket)
tFarm:Slider("HitRange", "Hit Range", "How far from you an enemy can be and still be hit", 40, 200, 90, 5)
tFarm:Slider("ClickTargets", "Click Targets", "How many enemies every click can hit at the same time (1 = only the closest one, higher = the whole group). Works with melee, sword and fruit clicks", 1, 30, 8, 1, nil, IC.swords)
tFarm:Section("Mobs and Quest")
tFarm:Toggle("FarmAnyMobV2", "Farm Any Nearby Mob", "Off (normal): Bones goes through every NPC of the Haunted Castle, the Cake Prince farm hits every NPC of Cake Land and the Tyrant farm every NPC of the Tiki Outpost. On: they hit the nearest enemy of any kind instead", false, nil, IC.swords)
tFarm:Toggle("KillOthers", "Kill Other Mobs", "While the quest mob is missing, kills any other enemy close to you instead of waiting", true, nil, IC.swords)
tFarm:Toggle("QuestAfar", "Take Quest From Afar", "Asks for the next quest from where you stand, without flying to the quest giver. If the game refuses it, the farm goes to the giver as before", false, nil, IC.rocket)
tFarm:Toggle("QuestFast", "Fast Quest", "Takes the quest almost instantly (no long waits at the quest NPC)", true, nil, IC.rocket)
tFarm:Slider("BringRange", "Bring Range", "Every enemy of any kind inside this range is pulled to you and hit, not only the quest ones", 100, 900, 400, 10)
toggles.BringMobs = tFarm:Toggle("BringMobs", "Bring Mobs", "Bring enemies to the farming position", true)

tFarm:Section("Haki and Race")
tFarm:Toggle("Buso", "Auto Armament Haki", "Keeps Armament (Buso) Haki turned on", true)
tFarm:Toggle("Ken", "Auto Observation Haki", "Keeps Observation Haki turned on", false)
tFarm:Toggle("RaceV3", "Auto Race V3", "Uses your race ability (V3) over and over", false)
tFarm:Toggle("RaceV4", "Auto Race V4", "Transforms (Y) as soon as the race bar is full", false)

tFarm:Section("Stats")
tFarm:Toggle("AutoStats", "Auto Stats", "Spends your stat points on the selected stat", false)
tFarm:Dropdown("StatKind", "Stat To Raise", "Where the points go", { "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }, "Melee")
tFarm:Section("Safety and Position")
tFarm:Toggle("AntiAFK", "Anti AFK", "Stops the game from kicking you for being idle", true)
tFarm:Toggle("BoatTween", "Boat Tween", "Long trips (1500+ studs) go by boat: buys a boat at the dealer, sails to the target and jumps off near it. With the Gravity TP on it is not used; with it off the normal tween is used", false, nil, IC.wifi)
tFarm:Slider("BoatMin", "Boat Tween Min Distance", "Trips shorter than this many studs never use the boat", 800, 4000, 1500, 100, nil, IC.wifi)
tFarm:Slider("BoatSpeed", "Boat Tween Speed", "How fast the boat sails during a Boat Tween trip", 200, 400, 300, 10, nil, IC.gauge)
tFarm:Toggle("GravityTP", "Gravity TP", "Needs the Gravity fruit in your backpack. Every trip (any place: islands, Mirage, Kitsune, Tyrant, bosses...) teleports straight to the target together with the Gravity F remote, then the second remote and the farm goes on as normal. Trips inside the island you already stand on use the tween. It waits for the F cooldown before teleporting. After 3 failed tries on a trip to another island it resets your character and teleports after respawning. Without the fruit it does nothing and the normal travel is used", false, nil, IC.gauge)
tFarm:Slider("GravityMin3", "Gravity TP Min Distance", "With Gravity TP on, every trip to ANOTHER island that is at least this many studs long uses it (islands, Mirage, Kitsune, Tyrant, bosses). Trips inside the island you already stand on use the tween", 50, 6000, 100, 50, nil, IC.gauge)
local gtRow = tFarm:Info("Gravity TP status", "Last Gravity TP: if it landed and what the server answered to the two remotes (R1 goes with the teleport, R2 1 s after landing). The full line is in the Activity Log")
task.spawn(function()
	while Lib.Gui and Lib.Gui.Parent do
		pcall(function()
			local i = Engine.GT and Engine.GT.info
			gtRow.Set(Engine.GravLine(true), (i and not i.landed) and C.warn or (i and C.good or C.dim))
		end)
		task.wait(1)
	end
end)
tFarm:Slider("TravelSpeed", "Travel Speed", "How fast you fly to islands, enemies and quest givers (higher is faster, lower is safer)", 120, 350, 200, 10, nil, IC.gauge)
tFarm:Slider("Height", "Farm Height", "How high above the enemy you stay", 5, 30, 15, 1)

local PRIO = {
	{ "Collect Fruit", "FruitCollect" }, { "Mirage Island", "MirageFind" }, { "Kitsune Island", "KitFind" }, { "Chest Farm", "ChestFarm" }, { "Boss Farm", "BossFarm" }, { "Auto Raid", "RaidMaster" }, { "Factory Raid", "FactoryRaid" }, { "Races", "RaceMaster" }, { "Sub Farm", "SubMaster" }, { "Auto Fishing", "FishFarm" }, { "Mastery Farm", "Mastery" }, { "Fully Vulcan", "VulcFull" }, { "Find Island", "VulcFind" }, { "Craft Magnet", "VulcMagnet" }, { "Prehistoric Event", "VulcEvent" },
	{ "Collect Bone", "VulcBone" }, { "Collect Egg", "VulcEgg" }, { "Sea Events", "SeaOn" }, { "Elite Hunter", "Elite" }, { "Pirate Raid", "PirateRaid" },
	{ "Tyrant", "Tyrant" }, { "Dough Prince", "DoughPrince" }, { "Farm Bones", "Bones" }, { "Farm Level", "FarmLevel" }, { "Nearest Mobs", "NearMobs" },
}
local PRIO_NAMES, PRIO_FLAG = { "(none)" }, {}
for _, x in ipairs(PRIO) do PRIO_NAMES[#PRIO_NAMES + 1] = x[1] PRIO_FLAG[x[1]] = x[2] end
local function rebuildPrio()
	local picks = {}
	for i = 1, 8 do
		local f = PRIO_FLAG[Flags["PrioSlot" .. i] or "(none)"]
		if f then picks[#picks + 1] = f end
	end
	Engine.SetPrio(picks)
end
local PRIO_DESC = { "When more than one farm is on, slot 1 runs first. Farms you leave out keep the default order", "Runs after the slots above it" }
local function prioReset()
	for i = 1, 8 do Lib.Controls["PrioSlot" .. i].set("(none)") end
	pcall(function() Lib.Controls.PrioPreset.set("Default", true) end)
	rebuildPrio()
	Lib.Notify("Moon Hub", "Priority reset", 3)
end
tFarm:Section("Stack Order")
do
local prioInit = false
local PRIO_PRESETS = {
	["Default"] = {},
	["Fruit First"] = { "Collect Fruit", "Mirage Island", "Kitsune Island", "Sea Events", "Elite Hunter", "Boss Farm", "Auto Raid" },
	["Events First"] = { "Mirage Island", "Kitsune Island", "Sea Events", "Collect Fruit", "Pirate Raid", "Auto Raid", "Boss Farm", "Elite Hunter" },
	["Bosses First"] = { "Boss Farm", "Elite Hunter", "Tyrant", "Dough Prince", "Auto Raid", "Collect Fruit" },
	["Raid First"] = { "Auto Raid", "Collect Fruit", "Boss Farm", "Sea Events", "Elite Hunter" },
	["Level First"] = { "Farm Level", "Collect Fruit", "Auto Raid", "Boss Farm" },
}
tFarm:Dropdown("PrioPreset", "Priority Preset", "One click order for the farms: Fruit First, Events First, Bosses First, Raid First or Level First. Editing a slot below switches it to Custom", { "Default", "Fruit First", "Events First", "Bosses First", "Raid First", "Level First", "Custom" }, "Default", function(v)
	if not prioInit or v == "Custom" then return end
	local list = PRIO_PRESETS[v] or {}
	local n = 0
	for i = 1, 8 do
		local nm = list[i]
		local c = Lib.Controls["PrioSlot" .. i]
		if c then c.set((nm and PRIO_FLAG[nm]) and nm or "(none)", true) end
	end
	rebuildPrio()
	Lib.Notify("Moon Hub", "Priority: " .. tostring(v), 3)
end, IC.layers)
for i = 1, 8 do
	tFarm:Dropdown("PrioSlot" .. i, "Priority " .. i, PRIO_DESC[i == 1 and 1 or 2], PRIO_NAMES, "(none)", function(v)
		rebuildPrio()
		if prioInit then pcall(function() Lib.Controls.PrioPreset.set("Custom", true) end) end
	end, IC.layers)
end
tFarm:Button("Reset Priority", "Puts every slot back to (none) and the default order", prioReset)
-- live view: who owns the character right now and the order of the farms that are on
local PRIO_NAME = {}
for _, x in ipairs(PRIO) do PRIO_NAME[x[2]] = x[1] end
local prioNow = tFarm:Info("Running now", "The farm that owns the character at this moment")
local prioQueue = tFarm:Info("Stack order", "Farms that are on, first to run on top")
task.spawn(function()
	while Lib.Gui and Lib.Gui.Parent do
		pcall(function()
			local cur = Engine.Current and Engine.Current()
			prioNow.Set(cur and (PRIO_NAME[cur] or cur) or "Nothing running")
			local list = {}
			for _, f in ipairs(Engine.Prio or {}) do
				if Flags[f] == true then list[#list + 1] = (#list + 1) .. ". " .. (PRIO_NAME[f] or f) end
			end
			prioQueue.Set(#list > 0 and table.concat(list, "   ") or "No farm is on")
		end)
		task.wait(1)
	end
end)
prioInit = true
end
tStack:Section("Stack Farms")
tStack:Toggle("Elite", "Auto Elite Hunter", "Hunts the Elite bosses (Sea 3)", false, nil, IC.crown)
tStack:Toggle("ChestFarm", "Auto Farm Chest", "Flies to the map chests and collects them one by one", false, nil, IC.star)
rebuildPrio()

Engine.OnFlagChanged = function(id, v)
	if toggles[id] then toggles[id].Set(v, true) end
end

-- ---- Normal Farm ------------------------------------------------------------
tNormal:Section("Farm")
if Flags.FarmMode == "Cake Land Mobs" then Flags.FarmMode = "Dough Prince" end   -- the Cake Land Mobs mode was removed: the Dough Prince farm kills the same mobs
Flags.CakeMobs = false
local MODES = {
	{ "Level Farm", "FarmLevel" }, { "Farm Bones", "Bones" }, { "Dough Prince", "DoughPrince" },
	{ "Tyrant of the Skies", "Tyrant" }, { "Nearest Mobs", "NearMobs" },
}
local MODE_NAMES, MODE_FLAG = {}, {}
for _, m in ipairs(MODES) do MODE_NAMES[#MODE_NAMES + 1] = m[1] MODE_FLAG[m[1]] = m[2] end
local SEA3 = { Bones = true, DoughPrince = true, Tyrant = true }
local function applyMode()
	local sel = MODE_FLAG[Flags.FarmMode or "Level Farm"] or "FarmLevel"
	for _, m in ipairs(MODES) do Flags[m[2]] = false end
	if Flags.FarmGo == true then
		if SEA3[sel] and Engine.Sea ~= 3 then
			Lib.Notify("Moon Hub", "This farm mode only works in the Third Sea", 4)
			if Lib.Controls.FarmGo then Lib.Controls.FarmGo.set(false) end
			return
		end
		Flags[sel] = true
	end
	Lib.Save()
end
tNormal:Dropdown("FarmMode", "Select Farm Mode", "Choose what to hit: level quests, bones, the Dough Prince (kills every NPC of Cake Land until it spawns), the Tyrant of the Skies (kills every NPC of the Tiki Outpost until it spawns) or the nearest mob", MODE_NAMES, "Level Farm", function() applyMode() end, IC.layers)
tNormal:Toggle("FarmGo", "Start Farm", "Runs the mode selected above", false, function(on)
	applyMode()
	Lib.Notify("Moon Hub", on and "Farm started" or "Farm stopped", 3)
end, IC.power)
applyMode()
tNormal:Toggle("AutoQuest", "Auto Quest", "Accepts the quest of the other farms (Bones, Dough Prince, Tyrant...) automatically. Farm Level always takes its quest by itself", true)

tFarm:Section("Tyrant Settings")
tFarm:Toggle("TyrantKill", "Kill The Tyrant", "Attacks the Tyrant of the Skies as soon as it spawns", true)
tFarm:Toggle("TyrantPots", "Break The Pots", "Breaks the 4 pots when all eyes are lit so the Tyrant spawns", true)
tFarm:Dropdown("PotWeapon", "Pot Weapon", "Weapon used on the pots. Skull Guitar is the best one", { "Skull Guitar", "Fruit", "Melee", "Sword", "Gun" }, "Skull Guitar")
tFarm:Toggle("PotKeyZ", "Pot Skill Z", "Uses Z on the pots", false, nil, IC.keyboard)
tFarm:Toggle("PotKeyX", "Pot Skill X", "Uses X on the pots", true, nil, IC.keyboard)
tFarm:Toggle("PotKeyC", "Pot Skill C", "Uses C on the pots", false, nil, IC.keyboard)

tNormal:Section("Status")
local stRow = tNormal:Info("Farm status", "What the farm is doing right now")
local lvRow = tNormal:Info("Your level", "Current level and sea")
local qRow = tNormal:Info("Current quest", "Quest and enemy for your level")
local lastStatus = "Idle"

Engine.OnStatus = function(t)
	lastStatus = t
	local col = C.dim
	if string.find(t, "Farming", 1, true) then col = C.good elseif t ~= "Idle" then col = C.warn end
	stRow.Set(t, col)
end

task.spawn(function()
	local seaName = { "First Sea", "Second Sea", "Third Sea" }
	while Lib.Gui and Lib.Gui.Parent do
		pcall(function()
			local e, lv = Engine.PickEntry()
			lvRow.Set("Lv " .. tostring(lv) .. "  -  " .. seaName[Engine.Sea])
			qRow.Set(e.mob .. "  (" .. e.q .. ")")
		end)
		task.wait(1)
	end
end)

-- ---- Settings (theme, glass, interface) -------------------------------------------
local function applyInterface()
	local st = Lib.Style
	st.winT = math.clamp((Flags.WinTransp or 6) / 100, 0, 0.9)
	st.rowT = 1 - math.clamp((Flags.RowOpacity or 5) / 100, 0, 0.6)
	st.rowHoverT = math.max(0, st.rowT - 0.03)
	st.radius = Flags.Radius or 12
	st.anim = Flags.Anim ~= false
	Lib.MenuKey = Flags.MenuKey or "LeftControl"
	Lib.BlurOn = Flags.UIBlur == true
	Lib.BlurAmt = Flags.BlurAmount or 14
	Lib.ApplyStyle()
	Lib.RefreshBlur()
end

local ctl = {}
local uiReady = false
local applyLayout
local UI_PRESETS = {
	["New UI"] = { theme = "Moon", bg = "Default", r = 150, g = 104, b = 255, radius = 10, wt = 6, ro = 5, icons = false, descs = false, sheen = true, outline = true, font = "Gotham" },
	["Old UI"] = { theme = "Custom", bg = "Graphite", r = 96, g = 205, b = 255, radius = 6, wt = 14, ro = 7, icons = false, descs = true, sheen = false, outline = true, font = "Source Sans" },
	["Pro Dark"] = { theme = "Full Black", bg = "Black", r = 129, g = 140, b = 248, radius = 10, wt = 3, ro = 4, icons = true, descs = true, sheen = true, outline = true, font = "Gotham" },
	["Glass Pro"] = { theme = "Ocean", bg = "Navy", r = 125, g = 211, b = 252, radius = 16, wt = 34, ro = 10, icons = true, descs = true, sheen = true, outline = true, font = "Gotham" },
	["Minimal"] = { theme = "Full White", bg = "Graphite", r = 226, g = 232, b = 240, radius = 6, wt = 8, ro = 3, icons = false, descs = false, sheen = false, outline = false, font = "Gotham" },
	["Neon Night"] = { theme = "Emerald", bg = "Black", r = 0, g = 255, b = 170, radius = 14, wt = 6, ro = 6, icons = true, descs = true, sheen = true, outline = true, font = "Gotham" },
	["Sakura Soft"] = { theme = "Rose", bg = "Plum", r = 251, g = 207, b = 232, radius = 18, wt = 10, ro = 7, icons = true, descs = true, sheen = true, outline = false, font = "Nunito" },
	["Blood Moon"] = { theme = "Crimson", bg = "Wine", r = 239, g = 68, b = 68, radius = 12, wt = 5, ro = 5, icons = true, descs = true, sheen = true, outline = true, font = "Gotham" },
}
tSettings:Section("UI Style")
ctl.UIStyle = tSettings:Dropdown("UIStyle", "Interface Style", "New UI is the current Moon look and the default. Old UI is the classic Fluent window (same icons as the New UI). Pick one and press Reload Script", { "New UI", "Old UI", "Pro Dark", "Glass Pro", "Minimal", "Neon Night", "Sakura Soft", "Blood Moon" }, "New UI", function(v)
	if not uiReady then return end
	if v == "New UI" or v == "Old UI" then Lib.Notify("Moon Hub", "Press Reload Script (right below) to load the interface you picked", 6) end
	-- Old UI (Fluent) is the real Fluent library, not a skin: it only needs the reload, nothing here is restyled
	if v == "Old UI" then return end
	local p = UI_PRESETS[v]
	if not p then return end
	ctl.CustomR.Set(p.r, true)
	ctl.CustomG.Set(p.g, true)
	ctl.CustomB.Set(p.b, true)
	ctl.Theme.Set(p.theme)
	ctl.Background.Set(p.bg)
	ctl.Glass.Set(false, true)
	ctl.Radius.Set(p.radius, true)
	ctl.WinTransp.Set(p.wt, true)
	ctl.RowOpacity.Set(p.ro, true)
	ctl.UIBlur.Set(false, true)
	ctl.RowIcons.Set(p.icons, true)
	ctl.RowDescs.Set(p.descs, true)
	ctl.Sheen.Set(p.sheen, true)
	ctl.RowOutline.Set(p.outline, true)
	ctl.Font.Set(p.font)
	applyLayout()
	applyInterface()
	Lib.Notify("Moon Hub", v .. " applied", 3)
end, IC.palette)
tSettings:Button("Reload Script", "Loads the script again so the Interface Style you picked opens now (if it cannot, run the script yourself)", function()
	local okH, src = pcall(function() return game:HttpGet("https://moonhubkey.squareweb.app/loader/MoonHub.v2") end)
	local fn = okH and type(src) == "string" and #src > 100 and loadstring(src) or nil
	if not fn then
		Lib.Notify("Moon Hub", "Could not reload by itself. Run the script again to load the new interface", 6)
		return
	end
	Lib.Notify("Moon Hub", "Reloading...", 2)
	pcall(function() if Lib.FlDestroy then Lib.FlDestroy() end end)
	pcall(function() if genv.MoonHubV2Stop then genv.MoonHubV2Stop() end end)
	pcall(function() if Lib.Gui then Lib.Gui:Destroy() end end)
	task.delay(0.4, function() fn() end)
end, IC.refresh)
tSettings:Section("Open Button")
tSettings:Dropdown("PillNameFont", "Name Font", "Font of your name on the small bar you get when the menu is minimized", Lib.PillFonts, "Default", nil, IC.palette)
tSettings:Dropdown("PillNameEffect", "Name Effect", "Solid, Gradient (two colors), Neon glow or Prism (rainbow)", Lib.PillEffects, "Solid", nil, IC.palette)
tSettings:Dropdown("PillNameColor", "Name Color", "Main color of your name (Auto uses the Discord style when the server sends it, white otherwise)", Lib.PillColors, "Auto", nil, IC.palette)
tSettings:Dropdown("PillNameColor2", "Name Color 2", "Second color, used by the Gradient effect", Lib.PillColors, "Auto", nil, IC.palette)
tSettings:Toggle("PillRoblox", "Show Roblox Name On Pill", "Shows your Roblox username on the small bar you get when the menu is minimized (hidden by default)", false, nil, IC.user)
tSettings:Section("Theme")
ctl.Theme = tSettings:Dropdown("Theme", "Theme", "Accent color of the whole menu", Lib.ThemeNames, "Moon", function(v) Lib.SetTheme(v) end)

ctl.Background = tSettings:Dropdown("Background", "Window Color", "Base color of the window and the side bar", Lib.BgNames, "Default", function(v) Lib.SetBackground(v) end)
local rainbowOn = false
ctl.Rainbow = tSettings:Toggle("Rainbow", "Rainbow Accent", "The accent color slowly cycles through every color", false, function(on)
	rainbowOn = on
	if not on then Lib.SetTheme(Flags.Theme or "Moon") return end
	task.spawn(function()
		local h = 0
		while rainbowOn do
			h = (h + 0.008 * (Flags.RainbowSpeed or 5) / 5) % 1
			Lib.SetAccent(Color3.fromHSV(h, 0.62, 1), Color3.fromHSV((h + 0.1) % 1, 0.75, 0.82))
			task.wait(0.2)
		end
	end)
end)
ctl.RainbowSpeed = tSettings:Slider("RainbowSpeed", "Rainbow Speed", "How fast the colors change", 1, 20, 5, 1)

tSettings:Section("Glass")
ctl.Glass = tSettings:Toggle("Glass", "Glass Mode", "See-through window with a blurred game behind it", false, function(on)
	if ctl.WinTransp then ctl.WinTransp.Set(on and 32 or 6) end
	if ctl.RowOpacity then ctl.RowOpacity.Set(on and 10 or 5) end
	if ctl.UIBlur then ctl.UIBlur.Set(on) end
end)
ctl.WinTransp = tSettings:Slider("WinTransp", "Window Transparency", "How see-through the window is", 0, 80, 6, 1, applyInterface)
ctl.RowOpacity = tSettings:Slider("RowOpacity", "Element Opacity", "How visible the option boxes are", 0, 40, 5, 1, applyInterface)
ctl.UIBlur = tSettings:Toggle("UIBlur", "Background Blur", "Blurs the game behind the menu while it is open", false, applyInterface)
ctl.BlurAmount = tSettings:Slider("BlurAmount", "Blur Amount", "Strength of the background blur", 4, 40, 14, 1, applyInterface)

tSettings:Section("Interface")
ctl.Radius = tSettings:Slider("Radius", "Corner Roundness", "How round the boxes and the window are", 4, 24, 12, 1, applyInterface)
ctl.UIScale = tSettings:Slider("UIScale", "Menu Size", "Size of the whole menu in percent", 60, 140, 100, 5, function(v)
	ctl._uiTok = (ctl._uiTok or 0) + 1
	local tok = ctl._uiTok
	task.spawn(function()
		task.wait(0.45)
		local n = 0
		while tok == ctl._uiTok and n < 200 and game:GetService("UserInputService"):IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
			n = n + 1
			task.wait(0.1)
		end
		if tok == ctl._uiTok then Lib.SetUIScale(v) end
	end)
end)
ctl.Font = tSettings:Dropdown("Font", "Font", "Letter style used in the menu", Lib.FamilyNames, "Gotham", function(v) Lib.SetFont(v) end)
ctl.TextSize = tSettings:Slider("TextSize", "Text Size", "Makes every letter bigger or smaller", -2, 4, 0, 1, function(v) Lib.SetTextAdd(v) end)
ctl.Anim = tSettings:Toggle("Anim", "Animations", "Turn off for a lighter menu without movement", true, applyInterface)
ctl.Notify = tSettings:Toggle("Notify", "Notifications", "Small pop-ups in the corner of the screen", true)
ctl.MenuKey = tSettings:Dropdown("MenuKey", "Menu Key", "Key that hides and shows the menu", { "LeftControl", "RightControl", "RightShift", "Insert", "K", "M", "P" }, "LeftControl", applyInterface)

tSettings:Section("Custom Colors")
local function customAccent() Lib.SetTheme("Custom") ctl.Theme.Set("Custom", true) end
ctl.CustomR = tSettings:Slider("CustomR", "Accent Red", "Red part of your own accent color", 0, 255, 150, 5, customAccent, IC.palette)
ctl.CustomG = tSettings:Slider("CustomG", "Accent Green", "Green part of your own accent color", 0, 255, 104, 5, customAccent, IC.palette)
ctl.GradOn = tSettings:Toggle("GradOn", "Gradient Colors", "Turn on to pick a second color yourself, so the menu becomes a gradient from color 1 to color 2", false, function() customAccent() end, IC.palette)
ctl.CustomB = tSettings:Slider("CustomB", "Accent Blue", "Blue part of your own accent color", 0, 255, 255, 5, customAccent, IC.palette)
ctl.CustomR2 = tSettings:Slider("CustomR2", "Color 2 Red", "Red part of the second gradient color (needs Gradient Colors on)", 0, 255, 96, 5, customAccent, IC.palette)
ctl.CustomG2 = tSettings:Slider("CustomG2", "Color 2 Green", "Green part of the second gradient color", 0, 255, 92, 5, customAccent, IC.palette)
ctl.CustomB2 = tSettings:Slider("CustomB2", "Color 2 Blue", "Blue part of the second gradient color", 0, 255, 240, 5, customAccent, IC.palette)

tSettings:Section("Layout")
applyLayout = function()
	local st = Lib.Style
	st.rowIcons = Flags.RowIcons2 == true
	st.descs = Flags.RowDescs2 == true
	st.sheen = Flags.Sheen ~= false
	st.lockDrag = Flags.LockDrag == true
	st.outline = Flags.RowOutline ~= false
	Lib.ApplyRows()
end
ctl.RowIcons = tSettings:Toggle("RowIcons2", "Option Icons", "Shows the small icon at the start of every option", false, applyLayout, IC.eye)
ctl.RowDescs = tSettings:Toggle("RowDescs2", "Descriptions", "Shows the small text under each option name. When off, use the ? next to the name", false, applyLayout, IC.code)
ctl.Sheen = tSettings:Toggle("Sheen", "Top Glow", "Soft colored glow at the top of the window", true, applyLayout, IC.sun)
ctl.RowOutline = tSettings:Toggle("RowOutline", "Option Outline", "Thin border around every option box", true, applyLayout, IC.layers)
ctl.LockDrag = tSettings:Toggle("LockDrag", "Lock Window", "Stops the window from being moved by accident", false, applyLayout, IC.shield)
tSettings:Button("Reset Window Position", "Puts the window back in the middle of the screen", function() Lib.ResetPosition() end, IC.refresh)

-- ---------------------------------------------------------------- animations
do
tSettings:Section("Animations")
local EASE = { Smooth = Enum.EasingStyle.Quint, Snappy = Enum.EasingStyle.Quad, Bouncy = Enum.EasingStyle.Back, Soft = Enum.EasingStyle.Sine }
ctl.AnimSpeed = tSettings:Slider("AnimSpeed", "Animation Speed", "How fast the menu animations play (100 = normal, higher = faster)", 50, 250, 100, 10, function(v) Lib.Style.animSpeed = (tonumber(v) or 100) / 100 end, IC.gauge)
ctl.AnimStyle = tSettings:Dropdown("AnimStyle", "Animation Style", "How the movement feels: Smooth, Snappy, Bouncy or Soft", { "Smooth", "Snappy", "Bouncy", "Soft" }, "Smooth", function(v) Lib.Style.ease = EASE[v] or Enum.EasingStyle.Quint end, IC.palette)
Lib.Style.animSpeed = (tonumber(Flags.AnimSpeed) or 100) / 100
Lib.Style.ease = EASE[Flags.AnimStyle or "Smooth"]

-- ---------------------------------------------------------------- profiles
tSettings:Section("Profiles")
local PROF_SKIP = { ProfileSlot = true, DcUrl = true, DcPing = true, AccountPick = true, _AccName = true }
ctl.ProfileSlot = tSettings:Dropdown("ProfileSlot", "Profile Slot", "Five slots to keep different setups (farm options, interface, everything). Webhook and Discord ID are never saved in a profile", { "Profile 1", "Profile 2", "Profile 3", "Profile 4", "Profile 5" }, "Profile 1", nil, IC.layers)
local HttpS = game:GetService("HttpService")
local function profPath() return "MoonHub/profile_" .. (tostring(Flags.ProfileSlot or "Profile 1"):match("%d+") or "1") .. ".json" end
local function profSnapshot()
	local t = {}
	for k, v in pairs(Flags) do
		local ty = type(v)
		if not PROF_SKIP[k] and (ty == "boolean" or ty == "number" or ty == "string" or ty == "table") then t[k] = v end
	end
	return t
end
local function profApply(t)
	local n = 0
	for id, v in pairs(t) do
		local c = Lib.Controls[id]
		if c and c.set and not PROF_SKIP[id] then
			if pcall(c.set, v) then n = n + 1 end
		end
	end
	return n
end
tSettings:Button("Save Profile", "Saves every option of the menu in the selected slot", function()
	if not (writefile and makefolder) then Lib.Notify("Profiles", "Your executor cannot write files", 4) return end
	local ok, js = pcall(function() return HttpS:JSONEncode(profSnapshot()) end)
	if not ok then Lib.Notify("Profiles", "Could not save this profile", 4) return end
	pcall(function() if isfolder and not isfolder("MoonHub") then makefolder("MoonHub") end end)
	local okW = pcall(writefile, profPath(), js)
	Lib.Notify("Profiles", okW and (tostring(Flags.ProfileSlot) .. " saved") or "Could not write the file", 3)
end, IC.check)
tSettings:Button("Load Profile", "Applies the selected slot (farms that were on in that profile turn on)", function()
	if not (readfile and isfile) then Lib.Notify("Profiles", "Your executor cannot read files", 4) return end
	local p = profPath()
	if not isfile(p) then Lib.Notify("Profiles", tostring(Flags.ProfileSlot) .. " is empty", 3) return end
	local ok, t = pcall(function() return HttpS:JSONDecode(readfile(p)) end)
	if not ok or type(t) ~= "table" then Lib.Notify("Profiles", "That profile file is damaged", 4) return end
	Lib.Notify("Profiles", tostring(Flags.ProfileSlot) .. " loaded (" .. profApply(t) .. " options)", 4)
end, IC.refresh)
tSettings:Button("Copy Profile To Clipboard", "Copies the whole setup as text so you can send it to a friend", function()
	local ok, js = pcall(function() return HttpS:JSONEncode(profSnapshot()) end)
	local cp = setclipboard or toclipboard
	if ok and cp then pcall(cp, js) Lib.Notify("Profiles", "Profile copied", 3) else Lib.Notify("Profiles", "Could not copy", 3) end
end, IC.copy)
tSettings:Button("Import Profile From Clipboard", "Applies a profile text that you copied", function()
	local txt = getclipboard and select(2, pcall(getclipboard))
	local ok, t = pcall(function() return HttpS:JSONDecode(tostring(txt)) end)
	if not ok or type(t) ~= "table" then Lib.Notify("Profiles", "The clipboard has no profile", 4) return end
	Lib.Notify("Profiles", "Imported (" .. profApply(t) .. " options)", 4)
end, IC.refresh)

-- ---------------------------------------------------------------- HUD overlay
tSettings:Section("HUD Overlay")
local PRIO_NAME = {}
for _, x in ipairs(PRIO) do PRIO_NAME[x[2]] = x[1] end
local HUD_FIELDS = { "Mode", "Status", "Level", "Beli", "Beli Per Hour", "Fragments", "Bounty", "Uptime", "FPS", "Ping", "Players", "Sea" }
local hud = { gui = nil, frame = nil, rows = {}, alive = true, startAt = os.clock(), beli0 = nil, status = "Idle" }
do
	local prevS = Engine.OnStatus
	Engine.OnStatus = function(t) hud.status = tostring(t) if prevS then return prevS(t) end end
end
local function hudBuild()
	if hud.gui then return end
	local g = Instance.new("ScreenGui")
	g.Name = "MoonHubHUD"
	g.ResetOnSpawn = false
	g.DisplayOrder = 50
	pcall(function() if syn and syn.protect_gui then syn.protect_gui(g) end end)
	local okP = pcall(function() g.Parent = (gethui and gethui()) or game:GetService("CoreGui") end)
	if not okP or not g.Parent then g.Parent = LP:WaitForChild("PlayerGui") end
	local f = Instance.new("Frame")
	f.Name = "Panel"
	f.Size = UDim2.fromOffset(210, 30)
	f.AutomaticSize = Enum.AutomaticSize.Y
	f.Position = genv.MoonHubHudPos or UDim2.new(0, 14, 0.35, 0)
	f.BackgroundColor3 = Color3.fromRGB(12, 12, 20)
	f.BackgroundTransparency = 0.12
	f.BorderSizePixel = 0
	f.Parent = g
	Instance.new("UICorner", f).CornerRadius = UDim.new(0, 12)
	local st = Instance.new("UIStroke", f)
	st.Color = Lib.C.accent
	st.Thickness = 1.2
	st.Transparency = 0.45
	Lib.bind(function() st.Color = Lib.C.accent end)
	local sc = Instance.new("UIScale", f)
	hud.scale = sc
	local pad = Instance.new("UIPadding", f)
	pad.PaddingTop, pad.PaddingBottom, pad.PaddingLeft, pad.PaddingRight = UDim.new(0, 8), UDim.new(0, 8), UDim.new(0, 10), UDim.new(0, 10)
	local lay = Instance.new("UIListLayout", f)
	lay.Padding = UDim.new(0, 3)
	lay.SortOrder = Enum.SortOrder.LayoutOrder
	local head = Instance.new("TextLabel")
	head.Name = "Head"
	head.LayoutOrder = 0
	head.BackgroundTransparency = 1
	head.Size = UDim2.new(1, 0, 0, 18)
	head.Font = Enum.Font.GothamBold
	head.TextSize = 13
	head.TextXAlignment = Enum.TextXAlignment.Left
	head.TextColor3 = Lib.C.accent
	head.Text = "Moon Hub"
	head.Parent = f
	Lib.bind(function() head.TextColor3 = Lib.C.accent end)
	-- drag by the title
	local UIS = game:GetService("UserInputService")
	local drag, dStart, dPos
	head.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			drag, dStart, dPos = true, i.Position, f.Position
			i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then drag = false end end)
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - dStart
			f.Position = UDim2.new(dPos.X.Scale, dPos.X.Offset + d.X, dPos.Y.Scale, dPos.Y.Offset + d.Y)
			genv.MoonHubHudPos = f.Position
		end
	end)
	hud.gui, hud.frame = g, f
end
local function hudRow(name, order)
	local r = hud.rows[name]
	if r and r.k.Parent then return r end
	local row = Instance.new("Frame")
	row.BackgroundTransparency = 1
	row.Size = UDim2.new(1, 0, 0, 15)
	row.LayoutOrder = order
	row.Parent = hud.frame
	local k = Instance.new("TextLabel", row)
	k.BackgroundTransparency = 1
	k.Size = UDim2.new(0.42, 0, 1, 0)
	k.Font = Enum.Font.GothamMedium
	k.TextSize = 11
	k.TextColor3 = Color3.fromRGB(150, 154, 175)
	k.TextXAlignment = Enum.TextXAlignment.Left
	k.Text = name
	local v = Instance.new("TextLabel", row)
	v.BackgroundTransparency = 1
	v.Position = UDim2.fromScale(0.42, 0)
	v.Size = UDim2.new(0.58, 0, 1, 0)
	v.Font = Enum.Font.GothamBold
	v.TextSize = 11
	v.TextColor3 = Color3.fromRGB(240, 240, 250)
	v.TextXAlignment = Enum.TextXAlignment.Right
	v.TextTruncate = Enum.TextTruncate.AtEnd
	hud.rows[name] = { row = row, k = k, v = v }
	return hud.rows[name]
end
local function hudFmt(n)
	n = tonumber(n)
	if not n then return "-" end
	local x = tostring(math.floor(n))
	return (x:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
end
local function hudVal(name)
	local function dv(path)
		local o = LP
		for _, p in ipairs(path) do o = o and o:FindFirstChild(p) end
		return o and o.Value
	end
	if name == "Mode" then
		local cur = Engine.Current and Engine.Current()
		return cur and (PRIO_NAME[cur] or cur) or "Idle"
	elseif name == "Status" then return hud.status
	elseif name == "Level" then return hudFmt(dv({ "Data", "Level" }))
	elseif name == "Beli" then return hudFmt(dv({ "Data", "Beli" }))
	elseif name == "Beli Per Hour" then
		local b = tonumber(dv({ "Data", "Beli" }))
		hud.beli0 = hud.beli0 or b
		local h = math.max((os.clock() - hud.startAt) / 3600, 1 / 3600)
		return b and hud.beli0 and hudFmt((b - hud.beli0) / h) or "-"
	elseif name == "Fragments" then return hudFmt(dv({ "Data", "Fragments" }))
	elseif name == "Bounty" then
		local o = LP:FindFirstChild("leaderstats")
		o = o and o:FindFirstChild("Bounty/Honor")
		return hudFmt(o and o.Value)
	elseif name == "Uptime" then
		local sec = math.floor(os.clock() - hud.startAt)
		return string.format("%dh %02dm %02ds", sec // 3600, (sec % 3600) // 60, sec % 60)
	elseif name == "FPS" then return tostring(math.floor(workspace:GetRealPhysicsFPS() + 0.5))
	elseif name == "Ping" then
		local ok, v = pcall(function() return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue() end)
		return ok and (math.floor(v + 0.5) .. " ms") or "-"
	elseif name == "Players" then return #game:GetService("Players"):GetPlayers() .. "/" .. game:GetService("Players").MaxPlayers
	elseif name == "Sea" then return Engine.Sea and ("Sea " .. Engine.Sea) or "-" end
	return "-"
end
local function hudRefresh()
	local want = type(Flags.HudFields) == "table" and Flags.HudFields or {}
	if Flags.HudOn ~= true then
		if hud.gui then hud.gui.Enabled = false end
		return
	end
	hudBuild()
	hud.gui.Enabled = true
	hud.scale.Scale = (tonumber(Flags.HudScale) or 100) / 100
	hud.frame.BackgroundTransparency = (tonumber(Flags.HudOpacity) or 12) / 100
	for i, name in ipairs(HUD_FIELDS) do
		if want[name] then
			local r = hudRow(name, i)
			r.row.Visible = true
			r.v.Text = tostring(hudVal(name))
		elseif hud.rows[name] then
			hud.rows[name].row.Visible = false
		end
	end
end
ctl.HudOn = tSettings:Toggle("HudOn", "HUD Overlay", "A small panel on the screen with what the farm is doing. Drag it by the title", false, function() pcall(hudRefresh) end, IC.eye)
ctl.HudFields = tSettings:Multi("HudFields", "HUD Fields", "What the HUD shows", HUD_FIELDS, { Mode = true, Status = true, Level = true, Beli = true, ["Beli Per Hour"] = true, Uptime = true, FPS = true })
ctl.HudScale = tSettings:Slider("HudScale", "HUD Size", "Size of the HUD in percent", 70, 150, 100, 5, function() pcall(hudRefresh) end)
ctl.HudOpacity = tSettings:Slider("HudOpacity", "HUD Transparency", "How see-through the HUD background is", 0, 80, 12, 2, function() pcall(hudRefresh) end)
tSettings:Button("Reset HUD Position", "Puts the HUD back at the left of the screen", function()
	genv.MoonHubHudPos = nil
	if hud.frame then hud.frame.Position = UDim2.new(0, 14, 0.35, 0) end
end, IC.refresh)
task.spawn(function()
	while hud.alive and Lib.Gui and Lib.Gui.Parent do
		pcall(hudRefresh)
		task.wait(0.5)
	end
	pcall(function() if hud.gui then hud.gui:Destroy() end end)
end)
end

do
-- ---------------------------------------------------------------- controls: pause + hotkeys
tSettings:Section("Controls")
ctl.PauseAll = tSettings:Toggle("PauseAll", "Pause All Farms", "Stops every farm at once without turning them off. Turn it off to continue exactly where you were", false, function(on)
	Lib.Notify("Moon Hub", on and "Farms paused" or "Farms running again", 2)
end, IC.power)
ctl.PauseKey = tSettings:Dropdown("PauseKey", "Pause Hotkey", "Key that pauses and resumes the farms", { "None", "P", "O", "L", "F6", "F7", "F8", "Pause" }, "None", nil, IC.finger)
game:GetService("UserInputService").InputBegan:Connect(function(i, gp)
	if gp or i.UserInputType ~= Enum.UserInputType.Keyboard then return end
	local k = Flags.PauseKey
	if k and k ~= "None" and i.KeyCode.Name == k then pcall(function() ctl.PauseAll.Set(not (Flags.PauseAll == true)) end) end
end)
ctl.PanicKey = tSettings:Dropdown("PanicKey", "Panic Key", "Hides the menu and the HUD at once (the farm keeps running)", { "None", "End", "Delete", "Home", "F9", "F10" }, "None", nil, IC.shield)
game:GetService("UserInputService").InputBegan:Connect(function(i, gp)
	if gp or i.UserInputType ~= Enum.UserInputType.Keyboard then return end
	local k = Flags.PanicKey
	if k and k ~= "None" and i.KeyCode.Name == k then
		pcall(function()
			local hide = Lib.Window and Lib.Window.Visible
			if Lib.Window then Lib.Window.Visible = not hide end
			local hg = (gethui and gethui() or game:GetService("CoreGui")):FindFirstChild("MoonHubHUD")
			if hg then hg.Enabled = not hide and Flags.HudOn == true end
		end)
	end
end)

-- ---------------------------------------------------------------- anti-stuck watchdog
tSettings:Section("Anti Stuck")
ctl.Watchdog = tSettings:Toggle("Watchdog", "Stuck Watchdog", "Notices when a farm is on but you did not move and gained nothing for a while, and reacts", false, nil, IC.shield)
ctl.WatchdogSec = tSettings:Slider("WatchdogSec", "Stuck After (seconds)", "How long without moving or gaining anything counts as stuck", 60, 600, 180, 10, nil, IC.clock)
ctl.WatchdogAct = tSettings:Dropdown("WatchdogAct", "When Stuck", "Notify Only just warns. Reset Character respawns you. Rejoin Server joins again", { "Notify Only", "Reset Character", "Rejoin Server" }, "Notify Only", nil, IC.refresh)
do
	local W = { pos = nil, since = os.clock(), lv = nil, beli = nil, count = 0 }
	local WAIT_OK = { SeaOn = true, FishFarm = true, RaidMaster = true, VulcFull = true, VulcEvent = true, MirageFind = true, KitFind = true, Leviathan = true }
	task.spawn(function()
		while Lib.Gui and Lib.Gui.Parent do
			task.wait(2)
			pcall(function()
				local cur = Engine.Current and Engine.Current()
				local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
				if Flags.Watchdog ~= true or not cur or not root or WAIT_OK[cur] then W.since = os.clock() W.pos = nil return end
				local d = LP:FindFirstChild("Data")
				local lv = d and d:FindFirstChild("Level") and d.Level.Value
				local beli = d and d:FindFirstChild("Beli") and d.Beli.Value
				if not W.pos or (root.Position - W.pos).Magnitude > 8 or lv ~= W.lv or beli ~= W.beli then
					W.pos, W.lv, W.beli, W.since = root.Position, lv, beli, os.clock()
					return
				end
				if os.clock() - W.since < (tonumber(Flags.WatchdogSec) or 180) then return end
				W.since = os.clock()
				W.count = W.count + 1
				local act = Flags.WatchdogAct or "Notify Only"
				Lib.Notify("Watchdog", "Stuck for a while: " .. act, 5)
				local ev = Flags.DcEvents
				if E.DcSend and type(ev) == "table" and ev["Stuck Alert"] == true then
					E.DcSend("Stuck Alert", "The farm looks stuck (no movement and no gain).", {
						E.DcField("Farm", tostring(cur)), E.DcField("Action", act), E.DcField("Times", tostring(W.count)),
					}, true, { kind = "Watchdog", color = 0xF0B232 })
				end
				if act == "Reset Character" then
					local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
					if h then h.Health = 0 end
				elseif act == "Rejoin Server" then
					local okR = pcall(function() game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, LP) end)
					if not okR then game:GetService("TeleportService"):Teleport(game.PlaceId, LP) end
				end
			end)
		end
	end)
end

-- ---------------------------------------------------------------- what is new
tSettings:Section("What's New")
tSettings:Info("Boat Tween", "Farm Settings: long trips by boat, with minimum distance and speed sliders")
tSettings:Info("Interface", "6 new styles, animation speed and feel, toasts with a time bar, HUD overlay, 5 profiles")
tSettings:Info("Priority", "8 slots, 5 presets and a live view of the farm that is running")
tSettings:Info("Status", "Session gains, ETA to max level, fruits and deaths now live in the Status tab")
tSettings:Info("Safety", "Pause All Farms with a hotkey, Panic Key, and a Stuck Watchdog with Discord alert")
end

uiReady = true
tSettings:Section("Reset")
tSettings:Button("Reset Farm Settings", "Puts every option of the Farm Settings tab back to its default", function()
	local n = 0
	for id, c in pairs(Lib.Controls) do
		if c.tabName == "Farm Settings" and c.def ~= nil and c.set then
			pcall(c.set, c.def)
			n = n + 1
		end
	end
	Lib.Notify("Moon Hub", "Farm settings reset (" .. n .. " options)", 3)
end)
tSettings:Button("Reset Interface", "Puts theme, glass, font and sizes back to default", function()
	ctl.UIStyle.Set("New UI", true)
	ctl.Theme.Set("Moon")
	ctl.Background.Set("Default")
	ctl.Rainbow.Set(false, true)
	ctl.Glass.Set(false, true)
	ctl.WinTransp.Set(6, true)
	ctl.RowOpacity.Set(5, true)
	ctl.UIBlur.Set(false, true)
	ctl.BlurAmount.Set(14, true)
	ctl.Radius.Set(12, true)
	ctl.UIScale.Set(100)
	ctl.Font.Set("Gotham")
	ctl.TextSize.Set(0)
	ctl.Anim.Set(true, true)
	ctl.AnimSpeed.Set(100, true)
	ctl.AnimStyle.Set("Smooth", true)
	Lib.Style.animSpeed, Lib.Style.ease = 1, Enum.EasingStyle.Quint
	ctl.Notify.Set(true, true)
	ctl.MenuKey.Set("LeftControl", true)
	ctl.RowIcons.Set(false, true)
	ctl.RowDescs.Set(false, true)
	ctl.Sheen.Set(true, true)
	ctl.RowOutline.Set(true, true)
	ctl.LockDrag.Set(false, true)
	applyLayout()
	applyInterface()
	Lib.Notify("Moon Hub", "Interface reset", 3)
end)

-- ============================================================================
--  EXTRA TABS: Fruits, Sea Events, Vulcan  +  extra farm modes
-- ============================================================================
local E = Engine
local VIM = game:GetService("VirtualInputManager")
local VUser = game:GetService("VirtualUser")

local function running() return Lib.Gui ~= nil and Lib.Gui.Parent ~= nil end
local function say(t) pcall(E.OnStatus, t) end
local function myRoot()
	local c = LP.Character
	return c and c:FindFirstChild("HumanoidRootPart"), c and c:FindFirstChildOfClass("Humanoid"), c
end
local function invoke(...)
	local rem = RS:FindFirstChild("Remotes")
	local cf = rem and rem:FindFirstChild("CommF_")
	if not cf then return false, "no remote" end
	local a = table.pack(...)
	return pcall(function() return cf:InvokeServer(table.unpack(a, 1, a.n)) end)
end
local function netRemote(name)
	local m = RS:FindFirstChild("Modules")
	local n = m and m:FindFirstChild("Net")
	return n and n:FindFirstChild(name)
end
local function beli()
	local v = 0
	pcall(function() v = LP.Data.Beli.Value end)
	return v
end
local function loop(flag, fn, gap)
	task.spawn(function()
		while running() do
			if genv.MoonMenuOpen then
				task.wait(0.3)
			elseif E.Owns(flag) then
				local ok, err = pcall(fn)
				if not ok then say("Error: " .. tostring(err)) task.wait(1) end
				task.wait(gap or 0.15)
			else
				task.wait(0.5)
			end
		end
	end)
end
local function bg(flag, every, fn)
	task.spawn(function()
		while running() do
			if Flags[flag] == true then pcall(fn) end
			task.wait(every)
		end
	end)
end
local function cached(fn, ttl)
	local at, val = 0, nil
	return function()
		if os.clock() - at > ttl then
			at = os.clock()
			local ok, v = pcall(fn)
			val = ok and v or nil
		end
		return val
	end
end
local function sea3Only(id)
	return function(on)
		if on and E.Sea ~= 3 then
			Lib.Notify("Moon Hub", "This option only works in the Third Sea", 4)
			if Lib.Controls[id] then Lib.Controls[id].set(false) end
		end
	end
end

-- ---- inventory count (items such as Scrap Metal / Blaze Ember) --------------------------
local invAt, invRaw = 0, nil
local function inventory()
	if os.clock() - invAt > 4 then
		invAt = os.clock()
		local ok, inv = invoke("getInventory")
		if ok and type(inv) == "table" then invRaw = inv end
	end
	return invRaw
end
local function norm(s) return string.lower((string.gsub(tostring(s), "[^%w]", ""))) end
local function itemCount(name)
	local inv = inventory()
	if not inv then return 0 end
	local want, total = norm(name), 0
	local function num(it)
		for _, k in ipairs({ "Count", "Amount", "Quantity", "count", "amount", "quantity" }) do
			if tonumber(it[k]) then return tonumber(it[k]) end
		end
		return 1
	end
	local function walk(t, depth)
		if depth > 3 then return end
		for k, it in pairs(t) do
			if type(it) == "table" then
				local nm = it.Name or it.name or it.Item
				if nm and norm(nm) == want then total = total + num(it) else walk(it, depth + 1) end
			elseif type(k) == "string" and norm(k) == want and tonumber(it) then
				total = total + it
			end
		end
	end
	walk(inv, 0)
	return total
end

local KEYS = { Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V }
local keyI = 0
local function pressSkill(keys)
	keys = keys or KEYS
	E.Equip(E.WeaponNow())
	keyI = keyI % #keys + 1
	local k = keys[keyI]
	pcall(function() VIM:SendKeyEvent(true, k, false, game) end)
	task.wait(0.12)
	pcall(function() VIM:SendKeyEvent(false, k, false, game) end)
end

-- ============================================================================
--  FRUITS
-- ============================================================================

local FruitList = { "Rocket", "Spin", "Blade", "Spring", "Bomb", "Smoke", "Spike", "Flame", "Ice", "Sand", "Dark", "Eagle", "Diamond", "Light", "Rubber", "Ghost", "Magma", "Quake", "Buddha", "Love", "Creation", "Spider", "Sound", "Phoenix", "Portal", "Lightning", "Pain", "Blizzard", "Gravity", "Mammoth", "T-Rex", "Dough", "Shadow", "Venom", "Gas", "Spirit", "Tiger", "Yeti", "Kitsune", "Control", "Dragon" }

tFruit:Section("Gacha")
tFruit:Toggle("FruitGacha", "Auto Random Fruit", "Spins the fruit gacha from anywhere whenever the 2 hour cooldown is over", false)
do
local gachaRow = tFruit:Info("Next spin", "Time until the next Random Fruit")
local gachaNext, gachaPause, gachaTries = 0, 0, 0
-- a server call that never answers used to freeze the loop for good (it showed Ready and never spun): every call now has a time limit
local function timed(fn, secs)
	local finished, res = false, nil
	local th = task.spawn(function() res = table.pack(pcall(fn)) finished = true end)
	local t0 = os.clock()
	while not finished and os.clock() - t0 < secs do task.wait(0.1) end
	if not finished then pcall(task.cancel, th) return false, "timeout" end
	return res[1], res[2]
end
pcall(function()
	if isfile and isfile("MoonHub/Main_V2_gacha.txt") then gachaNext = tonumber(readfile("MoonHub/Main_V2_gacha.txt")) or 0 end
end)
local function saveGacha()
	pcall(function()
		if writefile then
			if makefolder and isfolder and not isfolder("MoonHub") then makefolder("MoonHub") end
			writefile("MoonHub/Main_V2_gacha.txt", tostring(gachaNext))
		end
	end)
end
local function bagFruits()
	local n = 0
	for _, c in ipairs({ LP.Backpack, LP.Character }) do
		if c then
			for _, t in ipairs(c:GetChildren()) do
				if t:IsA("Tool") and t.ToolTip == "Blox Fruit" then n = n + 1 end
			end
		end
	end
	return n
end
local function storedFruits()
	local ok, inv = timed(function() return select(2, invoke("getInventoryFruits")) end, 6)
	if ok and type(inv) == "table" then
		local n = 0
		for _ in pairs(inv) do n = n + 1 end
		return n
	end
end
local function gotFruit(bagBefore, storeBefore)
	if bagFruits() > bagBefore then return true end
	local now = storedFruits()
	return storeBefore ~= nil and now ~= nil and now > storeBefore
end
-- one spin: true + reason when it worked or the game says it is on cooldown; false when nothing came back
local function tryRoll()
	local bag, store = bagFruits(), storedFruits()
	local rf = netRemote("RF/GachaNetworkRF")
	local ok, r
	if rf then
		ok, r = timed(function() return rf:InvokeServer({ Context = "Purchase", BoxName = "ZiolesGacha" }) end, 10)
	else
		ok, r = timed(function() return select(2, invoke("Cousin", "Buy")) end, 10)
	end
	gachaTries = gachaTries + 1
	task.wait(1.5)
	if gotFruit(bag, store) then return true, "fruit" end
	if ok and type(r) == "string" then
		local l = string.lower(r)
		if string.find(l, "cooldown", 1, true) or string.find(l, "wait", 1, true) or string.find(l, "hour", 1, true) or string.find(l, "minute", 1, true) then
			return true, "cooldown", 1800
		end
	end
	if ok and type(r) == "number" and r >= 30 and r <= 7200 then return true, "cooldown", math.floor(r) end
	if ok and type(r) == "table" then
		if r.Success == true or r.success == true then return true, "accepted" end
		for k, v in pairs(r) do
			local key = string.lower(tostring(k))
			if type(v) == "number" and v >= 30 and v <= 7200 and (string.find(key, "cool", 1, true) or string.find(key, "remain", 1, true) or string.find(key, "time", 1, true)) then
				return true, "cooldown", math.floor(v)
			end
		end
	end
	return false
end
-- backup: press the prompt / spin button of the Zioles NPC when it is loaded close to you
local function pressNpc()
	local npc = WS:FindFirstChild("NPCs") and WS.NPCs:FindFirstChild("Zioles")
	local part = npc and (npc:FindFirstChild("HumanoidRootPart") or npc.PrimaryPart)
	local root = myRoot()
	if not (part and root and (part.Position - root.Position).Magnitude <= 60) then return end
	pcall(function()
		for _, d in ipairs(npc:GetDescendants()) do
			if d:IsA("ProximityPrompt") then fireproximityprompt(d) break end
		end
	end)
	task.wait(1.2)
	pcall(function()
		local pg = LP:FindFirstChild("PlayerGui")
		if not pg or not firesignal then return end
		for _, b in ipairs(pg:GetDescendants()) do
			if (b:IsA("TextButton") or b:IsA("ImageButton")) and b.Visible then
				local inG, a = false, b.Parent
				while a and a ~= pg do
					local n = string.lower(a.Name)
					if string.find(n, "gacha", 1, true) or string.find(n, "cousin", 1, true) or string.find(n, "ziole", 1, true) then inG = true break end
					a = a.Parent
				end
				if inG then
					local lb = string.lower(b.Name .. " " .. (b:IsA("TextButton") and b.Text or ""))
					if string.find(lb, "roll", 1, true) or string.find(lb, "spin", 1, true) or string.find(lb, "buy", 1, true) or string.find(lb, "open", 1, true) then
						firesignal(b.MouseButton1Click)
						return
					end
				end
			end
		end
	end)
end
local gachaBusy = false
bg("FruitGacha", 5, function()
	if gachaBusy or os.time() < gachaNext or os.time() < gachaPause then return end
	local lv = 1
	pcall(function() lv = LP.Data.Level.Value end)
	if lv < 50 then return end
	gachaBusy = true
	local done, why, secs
	local okAll, errAll = pcall(function()
	for _ = 1, 3 do
		done, why, secs = tryRoll()
		if done then break end
		task.wait(1)
	end
	if not done then
		local bag, store = bagFruits(), storedFruits()
		pressNpc()
		task.wait(2)
		if gotFruit(bag, store) then done, why = true, "fruit" end
	end
	end)
	gachaBusy = false
	if done then
		gachaNext = os.time() + (secs or 7200)
		gachaTries = 0
		saveGacha()
		if why == "fruit" or why == "accepted" then Lib.Notify("Fruits", "Random Fruit spun", 4) end
	else
		gachaPause = os.time() + ((gachaTries < 6) and 120 or 900)
	end
end)
task.spawn(function()
	while running() do
		local left = gachaNext - os.time()
		local wait2 = gachaPause - os.time()
		gachaRow.Set(left > 0 and string.format("%dh %02dm", math.floor(left / 3600), math.floor(left % 3600 / 60)) or (wait2 > 0 and ("Ready (retry in " .. wait2 .. "s)") or "Ready"))
		task.wait(5)
	end
end)

end
tFruit:Section("Collect")
tFruit:Toggle("FruitCollect", "Auto Collect Fruit", "Goes to any fruit on the ground, from any island, with no distance limit. Comes before every farm", false)
tFruit:Toggle("FruitSearch", "Search Islands For Fruit", "With no fruit nearby, visits every island of the map looking for one", true)
tFruit:Toggle("FruitCollectTP", "Collect Fruit TP (Ban Risk)", "Teleports straight to the fruit just to pick it up, then goes back to farming. Faster, but teleporting can get you banned", false)
local fruitBlack = setmetatable({}, { __mode = "k" })
local SKIPF = { Map = true, Enemies = true, NPCs = true, _WorldOrigin = true, Characters = true, Boats = true, SeaBeasts = true, Camera = true }
local function groundFruit()
	local root = myRoot()
	if not root then return end
	local best, bd = nil, math.huge
	local function consider(v)
		if v:IsA("Tool") and string.find(v.Name, "Fruit", 1, true) and (fruitBlack[v] or 0) < os.clock() then
			local h = v:FindFirstChild("Handle")
			if h then
				local d = (root.Position - h.Position).Magnitude
				if d < bd then best, bd = v, d end
			end
		end
	end
	for _, v in ipairs(WS:GetChildren()) do
		consider(v)
		if (v:IsA("Folder") or v:IsA("Model")) and not SKIPF[v.Name] and not game.Players:GetPlayerFromCharacter(v) then
			for _, w in ipairs(v:GetChildren()) do consider(w) end
		end
	end
	return best
end
-- no fruit loaded near you: visit every island of the map (a fruit only exists on your screen when you are close to it)
local Tour = { list = nil, i = 1, at = 0, dwell = nil, restUntil = 0, streamed = 0 }
local function tourBuild(from)
	local list = {}
	local map = WS:FindFirstChild("Map")
	if map then
		for _, m in ipairs(map:GetChildren()) do
			if m:IsA("Model") then
				local ok, sz = pcall(function() return m:GetExtentsSize() end)
				if ok and sz.Magnitude > 150 then
					local ok2, cf = pcall(function() return m:GetPivot() end)
					local nm = string.lower(m.Name)
					local bad = string.find(nm, "water", 1, true) or string.find(nm, "ocean", 1, true) or string.find(nm, "sea", 1, true) or string.find(nm, "fog", 1, true)
						or string.find(nm, "border", 1, true) or string.find(nm, "barrier", 1, true) or string.find(nm, "boundary", 1, true) or string.find(nm, "skybox", 1, true)
					if ok2 and not bad and cf.Position.Y > 3 then list[#list + 1] = cf.Position end
				end
			end
		end
	end
	local out, cur = {}, from
	while #list > 0 do
		local bi, bd = 1, math.huge
		for i, q in ipairs(list) do
			local d = (q - cur).Magnitude
			if d < bd then bi, bd = i, d end
		end
		cur = table.remove(list, bi)
		out[#out + 1] = cur
	end
	return out
end
local function tourActive() return Flags.FruitSearch ~= false and os.clock() >= Tour.restUntil end
-- true while it moved the character to the next island
do
local function tourStep()
	local root = myRoot()
	if not root then return false end
	if os.clock() < Tour.restUntil then return false end
	if not Tour.list then Tour.list, Tour.i, Tour.at, Tour.dwell = tourBuild(root.Position), 1, os.clock(), nil Tour.streamed = 0 end
	local tgt = Tour.list[Tour.i]
	if not tgt then
		Tour.list, Tour.restUntil = nil, os.clock() + 20
		return false
	end
	say(string.format("Searching the map for fruits (island %d/%d)", Tour.i, #Tour.list))
	-- ask the game to load that island so its fruits show up without flying all the way there
	if Tour.streamed ~= Tour.i then
		Tour.streamed = Tour.i
		task.spawn(function() pcall(function() LP:RequestStreamAroundAsync(tgt) end) end)
	end
	-- fly low over the island: never up in the sky, whatever height the island model reports
	local goal = Vector3.new(tgt.X, math.clamp(tgt.Y + 60, 60, 220), tgt.Z)
	if (root.Position - goal).Magnitude > 60 and os.clock() - Tour.at < 35 then
		if Flags.FruitCollectTP then
			E.GravOrSet(root, CFrame.new(goal))
		else
			E.Tp(CFrame.new(goal))
		end
		return true
	end
	Tour.dwell = Tour.dwell or (os.clock() + 1)
	if os.clock() < Tour.dwell then return true end
	Tour.i, Tour.at, Tour.dwell = Tour.i + 1, os.clock(), nil
	return true
end
local hasFruit = cached(function() return groundFruit() ~= nil end, 0.5)
E.HasWork.FruitCollect = function() return hasFruit() == true or tourActive() end
local fruitTarget, fruitSince, fruitBest, tpFails = nil, 0, math.huge, 0
local fruitFails = 0
local function fruitGone(f) return (not f.Parent) or f.Parent == LP.Backpack or f.Parent == LP.Character or not f:IsDescendantOf(WS) end
loop("FruitCollect", function()
	local f = groundFruit()
	if not f then
		fruitTarget = nil
		tourStep()
		return
	end
	local h = f:FindFirstChild("Handle")
	if not h then return end
	local r0 = myRoot()
	if not r0 then return end
	-- no distance limit: it only counts as stuck when it gets no closer for 45 s
	local d0 = (r0.Position - h.Position).Magnitude
	if fruitTarget ~= f then fruitTarget, fruitSince, fruitBest = f, os.clock(), math.huge end
	if d0 < fruitBest - 5 then fruitBest, fruitSince = d0, os.clock() end
	if os.clock() - fruitSince > 45 then fruitBlack[f] = os.clock() + 60 fruitTarget = nil return end
	Tour.list = nil
	say("Collecting " .. f.Name .. (Flags.FruitCollectTP and " (TP)" or ""))
	if Flags.FruitCollectTP then
		local origin = r0.CFrame
		local target = CFrame.new(h.Position + Vector3.new(0, 2, 0))
		-- far fruit: Gravity TP first (when it is on), then the touches below
		E.GravOrSet(r0, target)
		for _ = 1, 4 do
			local r1 = myRoot()
			if not r1 then return end
			r1.AssemblyLinearVelocity = Vector3.zero
			r1.AssemblyAngularVelocity = Vector3.zero
			r1.CFrame = target
			pcall(function() firetouchinterest(r1, h, 0) firetouchinterest(r1, h, 1) end)
			task.wait(0.07)
			if fruitGone(f) then break end
		end
		if fruitGone(f) then
			tpFails = 0
		else
			tpFails = tpFails + 1
			local r3 = myRoot()
			if r3 then r3.CFrame = origin r3.AssemblyLinearVelocity = Vector3.zero end
			if tpFails >= 2 then fruitBlack[f] = os.clock() + 90 fruitTarget, tpFails = nil, 0 end
		end
		return
	end
	-- go to the fruit: far away fly above it, close by descend onto it
	local pos0 = h.Position
	local flat = Vector3.new(pos0.X - r0.Position.X, 0, pos0.Z - r0.Position.Z).Magnitude
	if flat > 60 then
		E.Tp(CFrame.new(pos0.X, pos0.Y + 25, pos0.Z))
		return
	end
	E.Tp(CFrame.new(pos0 + Vector3.new(0, 2, 0)))
	-- stand ON the fruit and keep touching it (one touch is not enough): up to 2.5 s, until it is in the backpack
	local t0 = os.clock()
	local k = 0
	local offs = { Vector3.new(0, 1, 0), Vector3.new(0, 0, 0), Vector3.new(0, 2.5, 0), Vector3.new(1.5, 1, 0), Vector3.new(-1.5, 1, 0), Vector3.new(0, 1, 1.5), Vector3.new(0, 1, -1.5) }
	while os.clock() - t0 < 2.5 and not fruitGone(f) and f.Parent and h.Parent do
		local root = myRoot()
		if not root then return end
		k = k + 1
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
		root.CFrame = CFrame.new(h.Position + offs[(k - 1) % #offs + 1])
		if firetouchinterest then
			pcall(function()
				firetouchinterest(root, h, 0) firetouchinterest(root, h, 1)
				local ch = root.Parent
				if ch then
					for _, nm in ipairs({ "LeftFoot", "RightFoot", "LowerTorso", "Left Leg", "Right Leg", "Torso" }) do
						local p = ch:FindFirstChild(nm)
						if p and p:IsA("BasePart") then firetouchinterest(p, h, 0) firetouchinterest(p, h, 1) end
					end
				end
			end)
		end
		if k % 5 == 0 then
			pcall(function()
				for _, d in ipairs(f:GetDescendants()) do
					if d:IsA("ProximityPrompt") and fireproximityprompt then fireproximityprompt(d) end
				end
			end)
		end
		task.wait(0.06)
	end
	if fruitGone(f) then
		-- picked up: stay put a moment so the search tour does not fly away at once
		Tour.list = nil
		Tour.restUntil = math.max(Tour.restUntil, os.clock() + 4)
		fruitTarget = nil
	else
		fruitFails = (fruitFails or 0) + 1
		if fruitFails >= 3 then fruitBlack[f] = os.clock() + 90 fruitTarget, fruitFails = nil, 0 end
	end
end, 0.1)

end
do
	local AL = { rumble = "lightning", leopard = "tiger", falcon = "eagle", barrier = "creation", door = "portal", string = "spider", paw = "pain", soul = "spirit", kilo = "rocket", chop = "blade", dino = "trex", tyrannosaurus = "trex", revive = "ghost", werewolf = "tiger" }
	local function canon(x)
		local n = string.lower((string.gsub(tostring(x), "[^%w]", "")))
		local L = #n
		if L > 0 and L % 2 == 0 and string.sub(n, 1, L / 2) == string.sub(n, L / 2 + 1) then n = string.sub(n, 1, L / 2) end
		return AL[n] or n
	end
	E.FruitCanon = canon
	local function find(stock, want)
		local c = canon(want)
		if c == "" or c == "none" then return nil end
		local loose
		for _, v in pairs(stock) do
			if type(v) == "table" and v.Name then
				local k = canon(v.Name)
				if k == c then return v end
				if not loose and k ~= "" and (string.find(k, c, 1, true) or string.find(c, k, 1, true)) then loose = v end
			end
		end
		return loose
	end
	local function dealerPos(mirage)
		local folder = WS:FindFirstChild("NPCs")
		if not folder then return end
		for _, m in ipairs(folder:GetChildren()) do
			local nm = string.lower(m.Name)
			if string.find(nm, "fruit dealer", 1, true) and ((string.find(nm, "advanced", 1, true) ~= nil) == (mirage == true)) then
				local ok, pp = pcall(function() return m:GetPivot().Position end)
				if ok then return pp end
			end
		end
	end
	local function attempt(name, mirage)
		local before = beli()
		local ok, r
		if mirage then ok, r = invoke("PurchaseRawFruit", name, true) else ok, r = invoke("PurchaseRawFruit", name) end
		if not ok or r == false then return false end
		task.wait(0.25)
		if beli() < before or r == true then return true end
		if type(r) == "string" then
			local l = string.lower(r)
			if string.find(l, "not", 1, true) or string.find(l, "enough", 1, true) or string.find(l, "fail", 1, true) or string.find(l, "need", 1, true) or string.find(l, "already", 1, true) or string.find(l, "cannot", 1, true) then return false end
		end
		return r ~= nil
	end
	local far = { n = 0, m = 0 }
	function E.BuyFruit(want, mirage, silent)
		local ok, stock
		if mirage then ok, stock = invoke("GetFruits", true) else ok, stock = invoke("GetFruits") end
		if not ok or type(stock) ~= "table" then return false, "Could not read the fruit stock" end
		local v = find(stock, want)
		if not v then return false, "That fruit is not in the dealer list" end
		local nm = tostring(v.Name)
		if v.OnSale ~= true then return false, nm .. " is not in stock right now" end
		if beli() < (tonumber(v.Price) or 0) then return false, "Not enough Beli for " .. nm end
		if attempt(nm, mirage) then return true, "Bought " .. nm end
		local c = canon(nm)
		local alt = string.upper(string.sub(c, 1, 1)) .. string.sub(c, 2)
		local tries = { alt .. "-" .. alt, alt }
		if c == "trex" then tries = { "T-Rex-T-Rex", "T-Rex" } end
		for _, t in ipairs(tries) do
			if t ~= nm and attempt(t, mirage) then return true, "Bought " .. nm end
		end
		-- the server only accepts the purchase near the dealer: fly there and retry
		local key = mirage and "m" or "n"
		local pos = dealerPos(mirage)
		if pos and os.clock() - far[key] > 25 and (not silent or mirage) then
			far[key] = os.clock()
			local was = E.Force
			E.Force = true
			local t0 = os.clock()
			while running() and os.clock() - t0 < 20 do
				local root = myRoot()
				if not root or (root.Position - pos).Magnitude < 18 then break end
				pcall(E.Tp, CFrame.new(pos + Vector3.new(0, 3, 0)))
				task.wait(0.25)
			end
			local done = attempt(nm, mirage)
			E.Force = was
			if done then return true, "Bought " .. nm .. " (went to the dealer)" end
		end
		return false, nm .. ": the server refused the purchase"
	end
end

tFruit:Section("Fruit Dealer")
tFruit:Dropdown("SnipeFruit", "Select Fruit", "Fruit used by Buy Selected Fruit and Fruit Sniper", FruitList, "Dragon")
local function buyFruit(want, mirage, silent)
	local ok, msg = E.BuyFruit(want, mirage, silent)
	if msg and (not silent or ok) then Lib.Notify("Fruits", msg, ok and 5 or 4) end
	return ok
end
tFruit:Button("Buy Selected Fruit", "Buys the selected fruit from the normal dealer if it is in stock", function()
	task.spawn(buyFruit, Flags.SnipeFruit or "Dragon", false, false)
end)
tFruit:Toggle("SniperNormal", "Fruit Sniper (Normal Dealer)", "Buys the selected fruit as soon as it shows up in the normal stock", false)
tFruit:Toggle("SniperMirage", "Fruit Sniper (Advanced Dealer)", "Same thing for the Advanced Fruit Dealer stock of Mirage Island", false)
bg("SniperNormal", 10, function() buyFruit(Flags.SnipeFruit or "Dragon", false, true) end)
bg("SniperMirage", 10, function() buyFruit(Flags.SnipeFruit or "Dragon", true, true) end)

-- ============================================================================
--  SEA EVENTS
-- ============================================================================

local ZONES = {
	Vector3.new(-21998, 30, -682), Vector3.new(-26779, 30, -822), Vector3.new(-31171, 30, -2256),
	Vector3.new(-34054, 30, -2560), Vector3.new(-38887, 30, -2162), Vector3.new(-44541, 30, -1244),
	Vector3.new(-10000000, 31, 37016),
}
local BOATS = { ["Beast Hunter"] = "BeastHunter", Guardian = "Guardian", Lantern = "Lantern", Sleigh = "Sleigh", Brigade = "PirateBrigade", ["Grand Brigade"] = "PirateGrandBrigade" }
local BoatNames = { "Beast Hunter", "Guardian", "Lantern", "Sleigh", "Brigade", "Grand Brigade" }

tSea:Section("Farm")
tSea:Toggle("SeaOn", "Auto Sea Events", "Buys a boat, sails to the chosen zone, leaves the boat to kill the events and goes back", false, function(on)
	if on and E.Sea < 2 then
		Lib.Notify("Moon Hub", "Sea Events need the Second or Third Sea", 4)
		Lib.Controls.SeaOn.set(false)
	end
end)

tSea:Section("Boat")
tSea:Dropdown("SeaBoat", "Select Boat", "Boat bought when you do not have one. Third Sea buys at Tiki Outpost, Second Sea always buys a Brigade or Grand Brigade", BoatNames, "Beast Hunter")
tSea:Slider("SeaSpeed", "Boat Speed", "How fast the boat sails", 50, 400, 250, 10)
tSea:Toggle("SeaNoCollide", "Boat No Collision", "The boat and you pass through walls, islands, rocks and other boats while sailing", true)
tSea:Toggle("SeaBack10k", "Go Back After 10km", "Sails back to the dealer when the boat is more than 10,000 studs away", false)

tSea:Section("Zones and Events")
tSea:Dropdown("SeaZone", "Select Zone", "Zone where the boat waits for events. None (or 0) keeps sailing forever", { "None", "1", "2", "3", "4", "5", "6" }, "None", function(v) Flags.SeaZone = tonumber(v) or 0 end)
tSea:Slider("SeaDetect", "Detect Range", "How far away an event can be before you leave the boat to fight it. The boat also steers toward events up to 2500 studs away", 450, 3000, 450, 50)
tSea:Toggle("SeaBeast", "Attack Sea Beasts", "Fights Sea Beasts", true)
tSea:Toggle("SeaTerror", "Attack Terrorshark", "Fights the Terrorshark", true)
tSea:Toggle("SeaShip", "Attack Ships", "Fights the pirate ships and fish boats that sail around", false)
tSea:Toggle("SeaSharks", "Attack Sharks and Piranhas", "Fights small sea enemies near the boat", true)
local SEA_PRIO = { "None", "Terrorshark", "Sea Beast", "Ship", "Shark" }
for i = 1, 3 do
	tSea:Dropdown("SeaPrio" .. i, "Event Priority " .. i, i == 1 and "With more than one event at once, this one is killed first" or "Killed after the ones above", SEA_PRIO, i == 1 and "Terrorshark" or "None", nil, Lib.Icons.layers)
end

tSea:Section("Weapons and Skills")
tSea:Multi("SeaModes", "Attack Mode", "Pick one or more. With more than one, the weapon in hand swaps between the selected ones", { "Melee", "Fruit", "Sword", "Gun" }, { Fruit = true })
tSea:Slider("SeaSwitch", "Swap Time", "Seconds each selected weapon stays in hand before swapping to the next", 0.5, 6, 1.5, 0.1)
tSea:Toggle("SeaM1Fruit", "Click M1 Fruit", "Holds the fruit by itself and uses only its click against events: no punch, no other weapon, no skills", false)
tSea:Toggle("SeaSkills", "Use Skills", "Presses the skill keys below while an event is being fought", true)
tSea:Toggle("SeaKeyZ", "Skill Z", "Uses the Z skill", true, nil, Lib.Icons.keyboard)
tSea:Toggle("SeaKeyX", "Skill X", "Uses the X skill", true, nil, Lib.Icons.keyboard)
tSea:Toggle("SeaKeyC", "Skill C", "Uses the C skill", true, nil, Lib.Icons.keyboard)
tSea:Toggle("SeaKeyV", "Skill V", "Uses the V skill", false, nil, Lib.Icons.keyboard)
tSea:Toggle("SeaUseDS", "Use Dragonstorm For Events", "Holds the Dragonstorm and uses only it against events: no other weapon, no skills", false)
tSea:Toggle("SeaUseSG", "Use Skull Guitar On Sea Beast", "Holds the Skull Guitar against Sea Beasts. With Dragonstorm on too, it swaps by itself", false)

tSea:Section("Options")
tSea:Slider("SeaHover", "Fight Height", "How high above the event you hover (Sea Beast adds 40 more)", 4, 120, 20, 2)
tSea:Toggle("SeaDodge", "Dodge Sea Beast And Terrorshark", "Flies high when the Sea Beast or the Terrorshark charges an attack so it misses you", true)
tSea:Toggle("SeaRough", "Skip Rough Sea", "When a Rough Sea starts, the boat jumps ahead 1500 studs", false)
tSea:Toggle("SeaReset", "Reset If Boat Fails", "Resets your character when buying the boat fails several times in a row", false)

tSea:Section("Status")
local seaStatus = tSea:Info("Sea status", "What the boat is doing")

local boughtAt = 0
local function isMine(b)
	local o = b:FindFirstChild("Owner")
	if o and (o.Value == LP or tostring(o.Value) == LP.Name or tostring(o.Value) == tostring(LP.UserId)) then return true end
	local a = b:GetAttribute("Owner") or b:GetAttribute("OwnerId") or b:GetAttribute("OwnerName")
	if a ~= nil and (tostring(a) == LP.Name or tostring(a) == tostring(LP.UserId) or tostring(a) == LP.DisplayName) then return true end
	return false
end
-- a boat is only ever used once: only a boat that appeared after a purchase of this script counts (BS.ok), and it stops counting the moment you leave it
local BS = { ok = setmetatable({}, { __mode = "k" }), pre = nil, seat = nil }
local function myBoat()
	local root, hum = myRoot()
	if hum and hum.SeatPart and hum.SeatPart:IsA("VehicleSeat") then
		local b = hum.SeatPart:FindFirstAncestorOfClass("Model")
		if b then BS.seat = b return b, hum.SeatPart end
	elseif BS.seat then
		BS.ok[BS.seat] = nil
		BS.seat = nil
	end
	local f = WS:FindFirstChild("Boats")
	if f then
		local near, nd
		for _, b in ipairs(f:GetChildren()) do
			if b:IsA("Model") then
				local s = b:FindFirstChild("VehicleSeat") or b:FindFirstChildWhichIsA("VehicleSeat", true)
				if s then
					if BS.ok[b] then return b, s end
					if BS.pre and not BS.pre[b] and isMine(b) then BS.ok[b] = true return b, s end
					-- boat that just appeared after buying: closest one without an owner tag
					if BS.pre and not BS.pre[b] and root and os.clock() - boughtAt < 120 and not b:FindFirstChild("Owner") and b:GetAttribute("Owner") == nil then
						local d = (s.Position - root.Position).Magnitude
						if d < 600 and (not nd or d < nd) then near, nd = { b, s }, d end
					end
				end
			end
		end
		if near then BS.ok[near[1]] = true return near[1], near[2] end
	end
end
local function seaRef()
	return E.Sea == 3 and Vector3.new(-16224, 9, 439) or Vector3.new(-5330, 5, -714)
end

-- boat driving: while seated, push the seat towards the current waypoint
local Sail = { wp = nil }
local sailConn
do
	local RS_ = game:GetService("RunService")
	local ncParts, ncAt, cc = {}, 0, 0
	-- no collision: boat and character, every physics step, parts cached for one second
	local stepConn = RS_.Stepped:Connect(function()
		if Flags.SeaNoCollide == false or not E.Owns("SeaOn") then return end
		local b = myBoat()
		if b and not b.Parent then b = nil end
		local fighting = os.clock() < (Sail.ncUntil or 0)
		if not b and not fighting then return end
		local ch = LP.Character
		if os.clock() - ncAt > 1 or ncParts.boat ~= b or ncParts.char ~= ch then
			ncAt = os.clock()
			ncParts = { boat = b, char = ch }
			if b then
				for _, d in ipairs(b:GetDescendants()) do
					if d:IsA("BasePart") then ncParts[#ncParts + 1] = d end
				end
			end
			if ch then
				for _, d in ipairs(ch:GetDescendants()) do
					if d:IsA("BasePart") then ncParts[#ncParts + 1] = d end
				end
			end
		end
		for i = 1, #ncParts do
			local d = ncParts[i]
			if d.Parent then d.CanCollide = false end
		end
	end)
	local prevStop0 = genv.MoonHubV2Stop
	genv.MoonHubV2Stop = function()
		pcall(function() stepConn:Disconnect() end)
		if prevStop0 then prevStop0() end
	end
	-- boat driving: the whole boat is moved toward the waypoint every frame while you are seated
	sailConn = RS_.Heartbeat:Connect(function(dt)
		local wp = Sail.wp
		if not wp then return end
		local b, seat = myBoat()
		local _, hum = myRoot()
		if not b or not seat or not hum or hum.SeatPart ~= seat then return end
		pcall(function()
			local pos = b:GetPivot().Position
			local dir = Vector3.new(wp.X - pos.X, 0, wp.Z - pos.Z)
			if Flags.SeaNoCollide ~= false and os.clock() - cc > 0.5 then
				cc = os.clock()
				for _, d in ipairs(b:GetDescendants()) do
					if d:IsA("BasePart") then d.CanCollide = false end
				end
			end
			if dir.Magnitude < 20 then return end
			dir = dir.Unit
			local speed = Sail.speed or (E.Owns("KitFind") and Flags.KitSpeed) or (E.Owns("MirageFind") and Flags.MirageSpeed) or Flags.SeaSpeed or 250
			local np = Vector3.new(pos.X + dir.X * speed * dt, pos.Y, pos.Z + dir.Z * speed * dt)
			b:PivotTo(CFrame.lookAt(np, np + dir))
			seat.AssemblyLinearVelocity = Vector3.new(dir.X * speed, 0, dir.Z * speed)
		end)
	end)
end
local oldStop = genv.MoonHubV2Stop
genv.MoonHubV2Stop = function()
	pcall(function() sailConn:Disconnect() end)
	Sail.wp = nil
	if oldStop then oldStop() end
end

local sitTry = 0
local function boardBoat()
	local b, seat = myBoat()
	if not b then return false end
	local root, hum = myRoot()
	if not root or not hum then return false end
	if hum.SeatPart == seat then sitTry = 0 return true end
	if (root.Position - seat.Position).Magnitude > 12 then
		E.Tp(seat.CFrame * CFrame.new(0, 3, 0))
		return false
	end
	sitTry = sitTry + 1
	pcall(function() hum.Sit = false end)
	pcall(function() root.CFrame = seat.CFrame * CFrame.new(0, 2, 0) end)
	if sitTry >= 2 then
		pcall(function() seat:Sit(hum) end)
		pcall(function() hum.Sit = true end)
	end
	return false
end
local buyAt, buyOk, dealer = 0, false, nil
local nearMode = false   -- Boat Tween: use the boat dealer closest to the player (any kind) instead of the one closest to the sea reference point
genv.MoonLastBuy = "no try yet"
local BOAT_ARGS = {
	["Beast Hunter"] = { "Beast Hunter", "BeastHunter" }, Guardian = { "Guardian" }, Lantern = { "Lantern" }, Sleigh = { "Sleigh" },
	Brigade = { "PirateBrigade", "Brigade" }, ["Grand Brigade"] = { "PirateGrandBrigade", "GrandBrigade" },
}
local function findDealer()
	local npcs = WS:FindFirstChild("NPCs")
	if not npcs then return end
	local pick = Flags.SeaBoat or "Beast Hunter"
	local lux = E.Sea ~= 2 and (pick ~= "Brigade" and pick ~= "Grand Brigade")
	local ref = seaRef()
	if nearMode then
		local r0 = myRoot()
		if r0 then ref = r0.Position end
	end
	local best, bd, any, ad
	for _, n in ipairs(npcs:GetChildren()) do
		local nm = string.lower(n.Name)
		if string.find(nm, "boat dealer", 1, true) then
			local d = (n:GetPivot().Position - ref).Magnitude
			if (string.find(nm, "luxury", 1, true) ~= nil) == lux then
				if not bd or d < bd then best, bd = n, d end
			end
			if not ad or d < ad then any, ad = n, d end
		end
	end
	if nearMode then return any or best end
	return best or any
end
-- goes to the real boat dealer (from anywhere on the map), buys the boat and returns true once you own one
local function ensureBoat()
	local b = myBoat()
	if b then return true end
	local root = myRoot()
	if not root then return false end
	local ref = seaRef()
	-- already next to the dealer: do not fly back to the reference point
	local close = findDealer()
	local atDealer = close ~= nil and (root.Position - close:GetPivot().Position).Magnitude < 300
	if not nearMode and not atDealer and (root.Position - ref).Magnitude > 220 then
		say("Going to the boat dealer")
		dealer = nil
		E.Tp(CFrame.new(ref + Vector3.new(0, 40, 0)))
		return false
	end
	if nearMode or not (dealer and dealer.Parent) then dealer = findDealer() end
	if dealer then
		local pos = dealer:GetPivot().Position
		if (root.Position - pos).Magnitude > 25 then
			say("Walking up to the boat dealer")
			E.Tp(CFrame.new(pos + Vector3.new(0, 4, 0)))
			return false
		end
	elseif (root.Position - ref).Magnitude > 150 then
		E.Tp(CFrame.new(ref + Vector3.new(0, 40, 0)))
		return false
	end
	if os.clock() - buyAt > (buyOk and 3 or 0.8) then
		buyAt = os.clock()
		local ok, r
		-- remember every boat that exists right now: none of them is ever used, only the one this purchase creates
		BS.pre = {}
		pcall(function()
			local bf0 = WS:FindFirstChild("Boats")
			for _, bb in ipairs(bf0 and bf0:GetChildren() or {}) do BS.pre[bb] = true end
		end)
		local want = Flags.SeaBoat or "Beast Hunter"
		-- the Second Sea dealer only sells the common boats
		if E.Sea == 2 and want ~= "Grand Brigade" then want = "Brigade" end
		if nearMode and dealer then
			-- the nearest dealer may be the other kind: buy a boat that dealer sells (any boat works for the trip)
			local lux = string.find(string.lower(dealer.Name), "luxury", 1, true) ~= nil
			local wantLux = (want ~= "Brigade" and want ~= "Grand Brigade")
			if lux ~= wantLux then want = lux and "Beast Hunter" or "Brigade" end
		end
		local names = BOAT_ARGS[want] or BOAT_ARGS["Beast Hunter"]
		if LP.Team and LP.Team.Name == "Marines" and (want == "Brigade" or want == "Grand Brigade") then
			names = want == "Brigade" and { "MarineBrigade", "Brigade" } or { "MarineGrandBrigade", "GrandBrigade" }
		end
		for _, nm in ipairs(names) do
			ok, r = invoke("BuyBoat", nm)
			if ok and r and r ~= 0 and r ~= "0" then break end
			local t0 = os.clock()
			while os.clock() - t0 < 1.2 and not myBoat() do task.wait(0.05) end
			if myBoat() then ok, r = true, true break end
		end
		buyOk = (ok and r and r ~= 0) and true or false
		if buyOk then boughtAt = os.clock() end
		say("Buying " .. tostring(want) .. ": " .. tostring(r))
		local beli
		pcall(function() beli = LP.Data.Beli.Value end)
		local near = {}
		pcall(function()
			local bf = WS:FindFirstChild("Boats")
			for _, bb in ipairs(bf and bf:GetChildren() or {}) do
				local o = bb:FindFirstChild("Owner")
				near[#near + 1] = bb.Name .. "(" .. tostring(o and o.Value or bb:GetAttribute("Owner")) .. ")"
			end
		end)
		genv.MoonLastBuy = tostring(want) .. " -> " .. tostring(ok) .. " / " .. tostring(r) .. " | Beli " .. tostring(beli) .. " | boats: " .. (#near > 0 and table.concat(near, ",") or "none")
		if not buyOk and dealer and dealer.Parent then
			for _, d in ipairs(dealer:GetDescendants()) do
				if d:IsA("ProximityPrompt") and fireproximityprompt then pcall(fireproximityprompt, d)
				elseif d:IsA("ClickDetector") and fireclickdetector then pcall(fireclickdetector, d) end
			end
		end
	end
	return false
end
-- Boat Tween (Farm Settings): far trips are sailed. Returns true while the boat is handling the trip, false = use the normal tween
do
	local BT = { since = nil, leftAt = 0, failUntil = 0, seatedAt = nil, bestFlat = nil, progressAt = nil, seaY = nil, busy = false, lost = 0 }
	local SUB = Vector3.new(11538.6, -2154.7, 9827.3)
	function E.BoatTween(root, hum, pos)
		if BT.busy or E.Owns("SeaOn") or not root or not hum then return false end
		if not (E.Sea == 2 or E.Sea == 3) then return false end
		if os.clock() < BT.failUntil or os.clock() - BT.leftAt < 25 then return false end
		if E.Sea == 3 and ((pos - SUB).Magnitude <= 3000 or (root.Position - SUB).Magnitude <= 3000) then return false end
		local b, seat = myBoat()
		local seated = b ~= nil and hum.SeatPart == seat
		local flat = Vector3.new(root.Position.X - pos.X, 0, root.Position.Z - pos.Z).Magnitude
		if not seated and flat < (tonumber(Flags.BoatMin) or 1500) then BT.since = nil return false end
		BT.since = BT.since or os.clock()
		if os.clock() - BT.since > 150 then
			BT.failUntil, BT.since, Sail.wp = os.clock() + 300, nil, nil
			say("Boat trip failed, using the tween")
			return false
		end
		if E.TweenCancel then E.TweenCancel() end
		for _, c in ipairs(root:GetChildren()) do if c.Name == "FloatForce" then c:Destroy() end end
		if seated then
			BT.seatedAt = os.clock()
			BT.seaY = BT.seaY or b:GetPivot().Position.Y
			Sail.wp = Vector3.new(pos.X, BT.seaY, pos.Z)
			Sail.speed = math.clamp(tonumber(Flags.BoatSpeed) or tonumber(Flags.SeaSpeed) or 300, 200, 400)
			say(("Sailing to the target (%d studs)"):format(math.floor(flat)))
			pcall(function() root.AssemblyLinearVelocity = Vector3.zero end)
			if not BT.bestFlat or flat < BT.bestFlat - 15 then BT.bestFlat, BT.progressAt = flat, os.clock() end
			local stalled = os.clock() - (BT.progressAt or os.clock()) > 4
			if flat <= 120 or stalled or (pos.Y - root.Position.Y) > 60 and flat <= 300 then
				Sail.wp, Sail.speed, BT.bestFlat, BT.progressAt, BT.seaY = nil, nil, nil, nil, nil
				BT.leftAt, BT.since = os.clock(), nil
				pcall(function() hum.Sit = false end)
				pcall(function()
					for _, d in ipairs(seat:GetDescendants()) do
						if (d:IsA("Weld") or d:IsA("WeldConstraint")) and (d.Name == "SeatWeld" or d.Part1 == root or d.Part0 == root) then d:Destroy() end
					end
				end)
				pcall(function() seat.AssemblyLinearVelocity = Vector3.zero end)
				pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end)
			end
			return true
		end
		-- not on a boat yet: get on the one we have, or buy one (the dealer walk uses the normal tween, never the boat)
		BT.busy = true
		nearMode = true
		local okB = pcall(function()
			if b then boardBoat() else ensureBoat() end
		end)
		nearMode = false
		BT.busy = false
		if not okB then BT.failUntil = os.clock() + 120 end
		return true
	end
end
do
	local RunSvc = game:GetService("RunService")
	local SeaFight = { kind = nil }
	local st = {
		bad = setmetatable({}, { __mode = "k" }), hooked = setmetatable({}, { __mode = "k" }),
		track = nil, kills = { total = 0 }, skipped = 0, tgt = nil, tgtAt = 0, tgtPart = nil, tgtM = nil,
		dodgeUntil = 0, beastHiUntil = 0, dodgeSince = nil, origin = nil, originSea = nil, wp = nil, returning = false,
		patrol = nil, idleAt = nil, waterY = nil, roughAt = 0, heading = math.random() * math.pi * 2, died = false,
	}
	LP.CharacterAdded:Connect(function() st.died = true end)
	local function flat(a, b) return Vector3.new(a.X - b.X, 0, a.Z - b.Z).Magnitude end

	local function classify(m)
		local n = string.lower(m.Name)
		if string.find(n, "terror", 1, true) then return "Terrorshark" end
		if string.find(n, "seabeast", 1, true) or string.find(n, "sea beast", 1, true) then return "Sea Beast" end
		if string.find(n, "piranha", 1, true) then return "Piranha" end
		if string.find(n, "fish crew", 1, true) then return "Piranha" end
		if string.find(n, "shark", 1, true) then return "Shark" end
		if string.find(n, "brigade", 1, true) or string.find(n, "fishboat", 1, true) or string.find(n, "ship", 1, true) then return "Ship" end
	end
	local function partOf(m)
		return m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
	end
	-- big ships: aim at the hull (the biggest part)
	local hullCache = setmetatable({}, { __mode = "k" })
	local function hullPart(m)
		local c = hullCache[m]
		if c and c.Parent then return c end
		local best, bv
		for _, d in ipairs(m:GetDescendants()) do
			if d:IsA("BasePart") then
				local v = d.Size.X * d.Size.Y * d.Size.Z
				if not bv or v > bv then best, bv = d, v end
			end
		end
		if best then hullCache[m] = best end
		return best
	end
	local function aliveM(m)
		local h = m:FindFirstChildOfClass("Humanoid")
		if h then return h.Health > 0 end
		local hv = m:FindFirstChild("Health")
		if hv and hv:IsA("ValueBase") then return hv.Value > 0 end
		return m.Parent ~= nil
	end
	local function hpOf(m)
		local h = m:FindFirstChildOfClass("Humanoid")
		if h then return h.Health end
		local hv = m:FindFirstChild("Health")
		if hv and hv:IsA("ValueBase") then return tonumber(hv.Value) end
	end
	local function selected(ty)
		if ty == "Terrorshark" then return Flags.SeaTerror ~= false end
		if ty == "Sea Beast" then return Flags.SeaBeast ~= false end
		if ty == "Ship" then return Flags.SeaShip == true end
		return Flags.SeaSharks ~= false
	end

	-- dodge: Sea Beast animations and Terrorshark charge-ups
	function st.dodge(sec) st.dodgeUntil = math.max(st.dodgeUntil or 0, os.clock() + sec) end
	st.attacking = setmetatable({}, { __mode = "k" })
	st.beastGo = 0
	-- a Sea Beast attack: react after a short delay, stay up for the length of the attack
	function st.beastDodge(sec)
		local now = os.clock()
		if not (st.beastHiUntil and now < st.beastHiUntil) then st.beastGo = now + 0.9 end
		st.beastHiUntil = math.max(st.beastHiUntil or 0, now + 0.9 + sec)
	end
	-- the body of the beast is huge: the distance counts to its nearest part, not to its center
	local function beastNear(m)
		local c = LP.Character
		local hrp = c and c:FindFirstChild("HumanoidRootPart")
		if not hrp then return false end
		for _, bp in ipairs(m:GetDescendants()) do
			if bp:IsA("BasePart") and (bp.Position - hrp.Position).Magnitude <= 500 then return true end
		end
		return false
	end
	function st.hookBeast(part)
		local m = part and part:FindFirstAncestorOfClass("Model")
		if not m or st.hooked[m] then return end
		st.hooked[m] = true
		-- the "Escape" attribute turns true while the beast attacks (about 3.5 s)
		pcall(function()
			m:GetAttributeChangedSignal("Escape"):Connect(function()
				if Flags.SeaDodge == false then return end
				if m:GetAttribute("Escape") == true then
					if st.tgtM == m or beastNear(m) then
						st.attacking[m] = true
						st.beastDodge(3)
					end
				else
					st.attacking[m] = nil
					if next(st.attacking) == nil and st.beastHiUntil then st.beastHiUntil = math.min(st.beastHiUntil, os.clock() + 0.3) end
				end
			end)
		end)
		pcall(function()
			local an = m:FindFirstChildWhichIsA("Animator", true)
			if not an then return end
			an.AnimationPlayed:Connect(function(track)
				if Flags.SeaDodge == false then return end
				local id = ""
				pcall(function() id = tostring(track.Animation.AnimationId) end)
				local lag = (id == "rbxassetid://8708222556" and 0.7) or (id == "rbxassetid://8708221792" and 1.9) or nil
				if lag then
					task.spawn(function()
						task.wait(lag)
						local t0 = os.clock()
						st.beastGo = t0
						st.beastHiUntil = t0 + 10
						while os.clock() - t0 < 10 do
							local playing = true
							pcall(function() playing = track.IsPlaying end)
							if not playing then break end
							task.wait()
						end
						st.beastHiUntil = os.clock() + 0.3
					end)
					return
				end
				local len = 2
				pcall(function() if track.Length and track.Length > 0 then len = track.Length end end)
				if track.Looped or len < 0.9 then return end
				st.dodge(math.min(len, 6) + 0.7)
			end)
		end)
	end
	task.spawn(function()
		local wo = WS:WaitForChild("_WorldOrigin", 60)
		if not wo then return end
		local function onPart(p)
			if (p.Name ~= "ChargeUp" and p.Name ~= "SharkSplash") or Flags.SeaDodge == false then return end
			local c = LP.Character
			local hrp = c and c:FindFirstChild("HumanoidRootPart")
			if not (hrp and p:IsA("BasePart")) then return end
			local shark
			for _, fld in ipairs({ WS:FindFirstChild("Enemies"), WS:FindFirstChild("SeaBeasts") }) do
				local sm = fld and fld:FindFirstChild("Terrorshark")
				local sr = sm and sm:FindFirstChild("HumanoidRootPart")
				if sr then shark = sr break end
			end
			if shark then
				if (shark.Position - p.Position).Magnitude > 25 then return end
			elseif (p.Position - hrp.Position).Magnitude > 250 then return end
			local born = os.clock()
			st.dodgeUntil = os.clock() + 14
			local conn
			conn = p.AncestryChanged:Connect(function()
				if p.Parent then return end
				conn:Disconnect()
				st.dodgeUntil = (os.clock() - born < 1) and (os.clock() + 2.5) or os.clock()
			end)
		end
		wo.ChildAdded:Connect(function(p) pcall(onPart, p) end)
	end)

	-- watch every Sea Beast of the map, not only the target: the thunder of a neighbour hits too
	task.spawn(function()
		while running() do
			task.wait(1)
			if Flags.SeaDodge ~= false then
				local f = WS:FindFirstChild("SeaBeasts")
				for _, m in ipairs(f and f:GetChildren() or {}) do
					if m:IsA("Model") and not st.hooked[m] then
						local r = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
						if r then pcall(st.hookBeast, r) end
					end
				end
			end
		end
	end)
	-- Terrorshark: the "Escape" attribute and its jump animation start the dodge, the end of the attack brings you down at once
	function st.hookShark(m)
		if not m or st.hooked[m] then return end
		st.hooked[m] = true
		pcall(function()
			m:GetAttributeChangedSignal("Escape"):Connect(function()
				if Flags.SeaDodge == false then return end
				if m:GetAttribute("Escape") == true then
					st.dodgeUntil = math.max(st.dodgeUntil or 0, os.clock() + 4)
				else
					st.dodgeUntil = os.clock() + 0.1
				end
			end)
		end)
		pcall(function()
			local an = m:FindFirstChildWhichIsA("Animator", true)
			if an then
				an.AnimationPlayed:Connect(function(track)
					if Flags.SeaDodge == false then return end
					local id = ""
					pcall(function() id = tostring(track.Animation.AnimationId) end)
					if string.find(id, "14977820392", 1, true) then st.dodge(3.5) end
				end)
			end
		end)
	end

	local function scan(root, range)
		local out = {}
		local folders = { WS:FindFirstChild("SeaBeasts"), WS:FindFirstChild("Enemies"), WS:FindFirstChild("Boats") }
		for fi, folder in ipairs(folders) do
			if folder then
				for _, m in ipairs(folder:GetChildren()) do
					if m:IsA("Model") and not (fi == 3 and (m:FindFirstChild("Owner") or m:GetAttribute("Owner") ~= nil)) then
						local ty = classify(m)
						if ty and (fi ~= 3 or ty == "Ship") and aliveM(m) and not ((st.bad[m] or 0) > os.clock()) then
							local p = (ty == "Ship" and hullPart(m)) or partOf(m)
							if p then
								local d = (p.Position - root.Position).Magnitude
								if ty == "Sea Beast" then st.hookBeast(p) end
								if d <= range and selected(ty) then out[#out + 1] = { m = m, type = ty, part = p, dist = d } end
							end
						end
					end
				end
			end
		end
		return out
	end
	local function pickTarget(list)
		local order, used = {}, {}
		for i = 1, 3 do
			local n = Flags["SeaPrio" .. i]
			if n and n ~= "None" and not used[n] then order[#order + 1] = n used[n] = true end
		end
		for _, n in ipairs({ "Terrorshark", "Sea Beast", "Ship", "Shark", "Piranha" }) do
			if not used[n] then
				order[#order + 1] = n
				used[n] = true
			end
		end
		-- "Shark" priority also covers Piranha
		local tr = st.track
		if tr and tr.m then
			local curRank
			for i, n in ipairs(order) do if n == tr.ty then curRank = i break end end
			if curRank then
				for i = 1, curRank - 1 do
					for _, t2 in ipairs(list) do if t2.type == order[i] then return t2 end end
				end
				for _, t in ipairs(list) do if t.m == tr.m then return t end end
			end
		end
		for _, want in ipairs(order) do
			local best
			for _, t in ipairs(list) do
				if t.type == want and (not best or t.dist < best.dist) then best = t end
			end
			if best then return best end
		end
	end

	local function settleTrack()
		local tr = st.track
		if tr and tr.m and (not tr.m.Parent or not aliveM(tr.m)) and not ((st.bad[tr.m] or 0) > os.clock()) then
			st.kills.total = st.kills.total + 1
			st.kills[tr.ty] = (st.kills[tr.ty] or 0) + 1
			st.track = nil
		end
	end
	-- anti-stuck: close to the target for 25s with no health loss -> skip it for 90s
	local function stallCheck(t)
		local now = os.clock()
		local hp = hpOf(t.m)
		local tr = st.track
		if not tr or tr.m ~= t.m then settleTrack() tr = { m = t.m, ty = t.type, hp = hp, since = now } st.track = tr end
		if hp and tr.hp and hp < tr.hp - 0.01 then tr.hp, tr.since = hp, now
		elseif hp and (not tr.hp or hp > tr.hp) then tr.hp = hp end
		if t.dist >= 150 then tr.since = now end
		if now - tr.since > 25 then
			st.bad[t.m] = now + 90
			st.skipped = st.skipped + 1
			st.track = nil
			seaStatus.Set("Skipping " .. t.type .. " (no health loss for 25s)", Lib.C.warn)
			return true
		end
		return false
	end

	local function seaToolName()
		local k = SeaFight.kind
		if not k then return nil end
		local want
		if k == "Sea Beast" and Flags.SeaUseSG then want = "Skull Guitar"
		elseif Flags.SeaUseDS then want = "Dragonstorm" end
		if k ~= "Sea Beast" and Flags.SeaUseSG and not Flags.SeaUseDS then want = nil end
		if want and want ~= "Dragonstorm" then
			local has = (LP.Backpack and LP.Backpack:FindFirstChild(want)) or (LP.Character and LP.Character:FindFirstChild(want))
			if not has then want = Flags.SeaUseDS and "Dragonstorm" or nil end
		end
		return want
	end
	E.SeaDS = function() return E.Owns("SeaOn") and seaToolName() == "Dragonstorm" end
	E.WeaponOverride = function()
		if not E.Owns("SeaOn") or not SeaFight.kind then return nil end
		local n = seaToolName()
		if n then return "@" .. n end
		if Flags.SeaUseDS == true then return "@__none__" end
		if Flags.SeaM1Fruit == true then return "Fruit" end
		local sel, order = Flags.SeaModes, { "Melee", "Fruit", "Sword", "Gun" }
		local list = {}
		if type(sel) == "table" then
			for _, k in ipairs(order) do if sel[k] then list[#list + 1] = k end end
		end
		if #list == 0 then return "Fruit" end
		if #list == 1 then return list[1] end
		local iv = tonumber(Flags.SeaSwitch) or 1.5
		return list[math.floor(os.clock() / iv) % #list + 1]
	end
	-- the engine always attacks the event that is being fought (highest priority)
	E.ExtraTargets = function(root)
		if not E.Owns("SeaOn") then return nil end
		if st.tgtM and st.tgtPart and st.tgtPart.Parent and os.clock() - st.tgtAt < 1.5 then
			return { { st.tgtM, st.tgtPart } }
		end
		return nil
	end

	local function seaKeys()
		local ks = {}
		if Flags.SeaKeyZ then ks[#ks + 1] = Enum.KeyCode.Z end
		if Flags.SeaKeyX then ks[#ks + 1] = Enum.KeyCode.X end
		if Flags.SeaKeyC then ks[#ks + 1] = Enum.KeyCode.C end
		if Flags.SeaKeyV then ks[#ks + 1] = Enum.KeyCode.V end
		return ks
	end

	local function combat(t, root, hum)
		if stallCheck(t) then return end
		if Flags.SeaM1Fruit == true then
			Flags.FruitClickOnly = true
		end
		st.tgt, st.tgtAt, st.tgtM, st.tgtPart = t.type, os.clock(), t.m, t.part
		Sail.ncUntil = os.clock() + 2
		st.patrol, st.idleAt = nil, nil
		SeaFight.kind = t.type
		Sail.wp = nil
		if t.type == "Sea Beast" then st.hookBeast(t.part) end
		if t.type == "Terrorshark" then st.hookShark(t.m) end
		if hum.Sit then hum.Sit = false end
		local h = Flags.SeaHover or 20
		if t.type == "Ship" then h = math.clamp((t.part.Size.Y / 2) + 4, 4, 40) end
		if t.type == "Sea Beast" then h = h + 40 end
		local dodging = Flags.SeaDodge ~= false and os.clock() < st.dodgeUntil and (t.type == "Terrorshark" or t.type == "Sea Beast")
		if dodging then
			st.dodgeSince = st.dodgeSince or os.clock()
			if os.clock() - st.dodgeSince > 6 then
				dodging, st.dodgeUntil, st.dodgeSince = false, os.clock(), nil
			end
		else
			st.dodgeSince = nil
		end
		if dodging then h = (t.type == "Terrorshark") and 270 or 200 end
		-- any target: a Sea Beast of the area that is attacking (the target itself or a neighbour) makes you go up too
		local beastM = (t.type == "Sea Beast") and t.m or next(st.attacking)
		local nowB = os.clock()
		local beastHi = beastM ~= nil and Flags.SeaDodge ~= false and nowB < st.beastHiUntil and nowB >= (st.beastGo or 0)
		if t.type == "Sea Beast" then st.tgtM = t.m end
		local stand = t.part.Position + Vector3.new(0, h, 0)
		if beastHi then
			-- 150 above the attack height AND 150 above the highest part of the beast (its body is huge)
			local top
			pcall(function()
				for _, bp in ipairs(beastM:GetDescendants()) do
					if bp:IsA("BasePart") then top = math.max(top or -1e9, bp.Position.Y + bp.Size.Y / 2) end
				end
			end)
			local upY = stand.Y + 150
			if top then upY = math.max(upY, top + 150) end
			stand = Vector3.new(stand.X, upY, stand.Z)
		end
		local wy = st.waterY
		pcall(function()
			local pl = WS:FindFirstChild("Map") and WS.Map:FindFirstChild("WaterBase-Plane")
			if pl and pl:IsA("BasePart") then wy = pl.Position.Y + pl.Size.Y / 2 end
		end)
		wy = wy or (t.part.Position.Y - 5)
		if t.type ~= "Ship" and stand.Y < wy + 20 then stand = Vector3.new(stand.X, wy + 20, stand.Z) end
		if (dodging or beastHi) and (root.Position - stand).Magnitude > 10 then
			root.CFrame = CFrame.lookAt(stand, t.part.Position)
			root.AssemblyLinearVelocity = Vector3.zero
		elseif (root.Position - stand).Magnitude > 10 then
			E.Tp(CFrame.new(stand))
		else
			root.CFrame = CFrame.lookAt(stand, t.part.Position)
			root.AssemblyLinearVelocity = Vector3.zero
		end
		local onlyMode = Flags.SeaUseDS == true or Flags.SeaM1Fruit == true
		if Flags.SeaSkills and not onlyMode then
			local ks = seaKeys()
			if #ks > 0 and (root.Position - t.part.Position).Magnitude < 160 + h then pressSkill(ks) end
		end
		say("Sea Events: fighting " .. t.type)
		seaStatus.Set(string.format("Killing %s (%d studs)", t.type, math.floor(t.dist)), Lib.C.warn)
	end

	-- inside the chosen zone the boat waits 20s and then patrols around it (up to 900 studs)
	local function zoneWp(pos, zc)
		local nowZ = os.clock()
		local inZone = flat(pos, zc) < 150 or (st.patrol ~= nil and flat(pos, zc) < 1500)
		if not inZone then st.patrol, st.idleAt = nil, nil return zc end
		st.idleAt = st.idleAt or nowZ
		if not st.patrol and nowZ - st.idleAt < 20 then return nil end
		local pt = st.patrol
		if not pt or nowZ > pt.untilT or flat(pos, pt.pt) < 80 then
			local ang = math.random() * math.pi * 2
			pt = { pt = Vector3.new(zc.X + math.cos(ang) * 900, zc.Y, zc.Z + math.sin(ang) * 900), untilT = nowZ + 40 }
			st.patrol = pt
		end
		return pt.pt
	end

	local lastEvent, buyFails = os.clock(), 0
	local killsRow = tSea:Info("Sea kills", "Events killed this session")
	local function pilot(root, hum, force)
		st.died = false
		local b, seat = myBoat()
		if not b then return end
		local pos = seat.Position
		st.waterY = st.waterY or pos.Y
		if not st.origin or st.originSea ~= E.Sea then
			local dl = findDealer()
			st.origin = dl and dl:GetPivot().Position or pos
			st.originSea, st.wp, st.returning = E.Sea, nil, false
		end
		local zone = tonumber(Flags.SeaZone) or 0
		local lim = 10000
		if zone > 0 then lim = lim + (E.Sea == 3 and flat(ZONES[math.min(zone, 6)], st.origin) or zone * 2000) end
		if Flags.SeaBack10k and flat(pos, st.origin) > lim then st.returning = true end
		local wp
		if st.returning then
			wp = st.origin
			if flat(pos, st.origin) < 300 then st.returning = false wp = nil end
		else
			local out = Vector3.new(st.origin.X, 0, st.origin.Z)
			out = (out.Magnitude > 1) and out.Unit or Vector3.new(-1, 0, 0)
			if E.Sea == 3 then
				wp = zone > 0 and ZONES[math.min(zone, 6)] or ZONES[7]
				if zone > 0 then
					local zw = zoneWp(pos, wp)
					if not zw then
						Sail.wp = nil
						seaStatus.Set("Stopped in zone " .. zone .. ", waiting for events", Lib.C.good)
						say("Sea Events: waiting for events")
						return
					end
					wp = zw
				end
			elseif zone > 0 then
				wp = st.origin + out * (zone * 2000)
				local zw = zoneWp(pos, wp)
				if not zw then
					Sail.wp = nil
					seaStatus.Set("Stopped in zone " .. zone .. ", waiting for events", Lib.C.good)
					say("Sea Events: waiting for events")
					return
				end
				wp = zw
			else
				wp = pos + out * 3000
			end
		end
		if Flags.SeaRough and os.clock() - st.roughAt > 20 and (WS:FindFirstChild("RoughSea") or game:GetService("Lighting"):FindFirstChild("RoughSea")) then
			st.roughAt = os.clock()
			pcall(function() b:PivotTo(b:GetPivot() + Vector3.new(math.cos(st.heading) * 1500, 0, math.sin(st.heading) * 1500)) end)
		end
		-- while sailing, look farther and steer the boat toward an event that is already visible
		local seen = pickTarget(scan(root, 2500))
		if seen then wp = Vector3.new(seen.part.Position.X, wp.Y, seen.part.Position.Z) end
		Sail.wp = wp
		-- stuck boat: no movement for 8s while it should be sailing -> pushes it forward
		if not st.mvPos or flat(pos, st.mvPos) > 30 then
			st.mvPos, st.mvAt = pos, os.clock()
		elseif os.clock() - st.mvAt > 8 and flat(pos, wp) > 60 then
			st.mvAt = os.clock()
			local dirv = Vector3.new(wp.X - pos.X, 0, wp.Z - pos.Z).Unit
			pcall(function() b:PivotTo(b:GetPivot() + dirv * 300 + Vector3.new(0, 4, 0)) end)
		end
		if seen then
			seaStatus.Set(string.format("Sailing towards %s (%d studs)", seen.type, math.floor(seen.dist)), Lib.C.good)
		elseif zone > 0 then
			seaStatus.Set("Sailing to zone " .. zone, Lib.C.good)
		else
			seaStatus.Set("Sailing forever (no zone)", Lib.C.good)
		end
		say("Sea Events: sailing")
	end

	loop("SeaOn", function()
		local root, hum = myRoot()
		if not root or not hum then return end
		if E.Sea < 2 then seaStatus.Set("Needs Second or Third Sea") return end
		killsRow.Set(string.format("%d (Sea Beast %d, Terrorshark %d, Ship %d, Shark %d)", st.kills.total, st.kills["Sea Beast"] or 0, st.kills.Terrorshark or 0, st.kills.Ship or 0, (st.kills.Shark or 0) + (st.kills.Piranha or 0)))
		local t = pickTarget(scan(root, Flags.SeaDetect or 450))
		if t then
			lastEvent = os.clock()
			combat(t, root, hum)
			return
		end
		-- the target sometimes disappears for a tick or two: hold before going back to the boat
		if st.tgtAt > 0 and os.clock() - st.tgtAt < 2.5 and not hum.SeatPart then
			seaStatus.Set("Target lost, waiting before going back to the boat")
			return
		end
		settleTrack()
		SeaFight.kind = nil
		st.tgtM, st.tgtPart = nil, nil
		Flags.FruitClickOnly = nil
		if not ensureBoat() then
			seaStatus.Set("Getting a boat")
			buyFails = buyFails + 1
			if Flags.SeaReset and buyFails > 40 then
				buyFails = 0
				pcall(function() hum.Health = 0 end)
			end
			return
		end
		buyFails = 0
		if not boardBoat() then seaStatus.Set("Boarding the boat") return end
		pilot(root, hum)
	end, 0.2)
end

-- ============================================================================
--  VULCAN (Prehistoric Island)
-- ============================================================================

tVulc:Section("Full Auto")
tVulc:Toggle("VulcFull", "Fully Vulcan", "Does everything: crafts the magnet, finds the island, runs the event, collects bones and eggs", false, sea3Only("VulcFull"))

tVulc:Section("Find")
tVulc:Toggle("VulcFind", "Auto Find Prehistoric Island", "Sails the Third Sea until the Prehistoric Island spawns", false, sea3Only("VulcFind"))
tVulc:Toggle("VulcMagnet", "Auto Craft Volcanic Magnet", "Crafts the magnet (10 Scrap Metal + 15 Blaze Ember) and collects the pieces it can", false, sea3Only("VulcMagnet"))

tVulc:Section("Event")
tVulc:Toggle("VulcEvent", "Auto Prehistoric Event", "Starts the event, kills the Lava Golem and repairs the volcano rocks", false, sea3Only("VulcEvent"))
tVulc:Toggle("VulcBone", "Auto Collect Bone", "Picks up the dinosaur bones that fall on the island", false, sea3Only("VulcBone"))
tVulc:Toggle("VulcEgg", "Auto Collect Dragon Egg", "Collects the molten dragon eggs", false, sea3Only("VulcEgg"))
tVulc:Toggle("VulcLava", "Remove Lava Damage", "Removes the lava touch on the island so it cannot hurt you", true)

tVulc:Toggle("VulcReset", "Auto Reset After Event", "Resets your character 10 seconds after the event ends so you leave the island", false)
tVulc:Section("Lava Golems")
tVulc:Toggle("VulcPull", "Pull All Golems", "With 2 or more Lava Golems alive, pulls them together and hits them all at once", true)
tVulc:Section("Volcano Pressure")
tVulc:Slider("VulcRockPri", "Rocks Before Golems At Pressure", "Above this volcano pressure percent, the rocks are broken first instead of fighting golems (101 = never)", 0, 101, 40, 1)
tVulc:Multi("VulcRockW", "Items For The Rocks", "Items used to break the glowing rocks. With more than one, they are used one after the other", { "Melee", "Blox Fruit", "Sword", "Gun" }, { ["Blox Fruit"] = true })
tVulc:Multi("VulcRockK", "Attacks On The Rocks", "M1 is the basic click. The letters are the skills", { "M1", "Z", "X", "C", "V", "F" }, { Z = true, X = true, C = true, V = true })
tVulc:Toggle("VulcFruitRot", "Rotate Fruits On Rocks", "Swaps to the next fruit in your backpack on every round of rock attacks", true)
local islandCore, npcPos
local VX = {}
function VX.goTo(cf)
	local root = myRoot()
	if not root then return end
	local d = (root.Position - cf.Position).Magnitude
	E.Force = true
	if d > 700 then E.TpFar(cf) else E.Tp(cf) end   -- the way to the island is a Gravity TP, the way around it is the normal travel
	task.delay(d / 170 + 2, function() E.Force = false end)
end
tVulc:Section("Shortcuts")
tVulc:Button("Fly To The Island", "Flies above the Prehistoric Island if it exists in this server", function()
	local c = islandCore()
	if c then VX.goTo(CFrame.new(c:GetPivot().Position + Vector3.new(0, 90, 0))) end
end)
tVulc:Button("Go To Fossil Expert", "The NPC at the entrance of the island", function()
	local cf = npcPos("Fossil Expert")
	if cf then VX.goTo(cf * CFrame.new(0, 4, 0)) end
end)
tVulc:Button("Go To Dragon Hunter", "The Dojo NPC that gives the Blaze Ember tasks", function()
	local cf = npcPos("Dragon Hunter")
	if cf then VX.goTo(cf * CFrame.new(0, 4, 0)) end
end)
tVulc:Section("Status")
local vulcStatus = tVulc:Info("Island", "Whether the Prehistoric Island is up")
local vulcAct = tVulc:Info("Doing", "What Vulcan is doing right now")
local boatDbg = tVulc:Info("Boat", "Last answer from the boat dealer")
tVulc:Button("Buy Boat Now (Test)", "Goes to the dealer and buys the boat chosen in Sea Events. The answer shows in the Boat row above", function()
	task.spawn(function()
		local t0 = os.clock()
		E.Force = true
		while os.clock() - t0 < 120 and not myBoat() do
			ensureBoat()
			task.wait(0.4)
		end
		E.Force = false
	end)
end)
task.spawn(function()
	while running() do
		pcall(function()
			local b = myBoat()
			boatDbg.Set((b and "Own boat found" or "No boat") .. " | " .. tostring(genv.MoonLastBuy))
		end)
		task.wait(1)
	end
end)
local magRow = tVulc:Info("Magnet items", "Scrap Metal / Blaze Ember")
VX.vulcStats = tVulc:Info("Session", "Golems, rocks, eggs and bones handled this session")
VX.VS = { golems = 0, rocks = 0, eggs = 0, bones = 0, resets = 0 }
function VX.vsShow() VX.vulcStats.Set(string.format("Golems %d | Rocks %d | Eggs %d | Bones %d | Resets %d", VX.VS.golems, VX.VS.rocks, VX.VS.eggs, VX.VS.bones, VX.VS.resets)) end

local function island()
	local m = WS:FindFirstChild("Map")
	return m and m:FindFirstChild("PrehistoricIsland")
end
function islandCore()
	local i = island()
	return i and i:FindFirstChild("Core")
end
function npcPos(name)
	local n = WS:FindFirstChild("NPCs")
	local m = n and n:FindFirstChild(name)
	local h = m and (m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart)
	return h and h.CFrame
end
local function eventTimerOn()
	local on = false
	pcall(function()
		local l = LP.PlayerGui.Main.TopHUDList
		on = l.PrehistoricRaidTimer.Visible or l.RaidTimer.Visible
	end)
	return on
end
local function golem()
	local en = WS:FindFirstChild("Enemies")
	local root = myRoot()
	if not en or not root then return end
	local first, n = nil, 0
	for _, m in ipairs(en:GetChildren()) do
		if m.Name == "Lava Golem" then
			local h, hrp = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
			if h and h.Health > 0 and hrp and (hrp.Position - root.Position).Magnitude <= 1500 then
				first = first or m
				n = n + 1
			end
		end
	end
	return first, n
end
local function lavaRock()
	local c = islandCore()
	local rocks = c and c:FindFirstChild("VolcanoRocks")
	local root = myRoot()
	if not rocks or not root then return end
	local best, bd = nil, math.huge
	for _, r in ipairs(rocks:GetChildren()) do
		if r.Name == "Rock" then
			local v = r:FindFirstChild("VFXLayer")
			local s = v and v:FindFirstChild("Specs")
			if s and s.Enabled then
				local d = (r:GetPivot().Position - root.Position).Magnitude
				if d < bd then best, bd = r, d end
			end
		end
	end
	return best
end
local function dinoBone()
	for _, v in ipairs(WS:GetChildren()) do
		if v.Name == "DinoBone" and v:IsA("BasePart") then return v end
	end
end
local function dragonEgg()
	local c = islandCore()
	local f = c and c:FindFirstChild("SpawnedDragonEggs")
	if not f then return end
	for _, e in ipairs(f:GetChildren()) do
		local m = e.Name == "DragonEgg" and e:FindFirstChild("Molten")
		if m and m:FindFirstChild("ProximityPrompt") then return e end
	end
end
local function emberDrop()
	for _, v in ipairs(WS:GetChildren()) do
		if v.Name == "EmberTemplate" and not v:FindFirstChild("Ignored") then
			local p = v:FindFirstChild("Part")
			if p and p.Position.Y > -100 then return p end
		end
	end
end

do
local hasIsland = cached(function() return island() ~= nil end, 1)
local hasBone = cached(function() return dinoBone() ~= nil end, 1)
local hasEgg = cached(function() return dragonEgg() ~= nil end, 1)
local hasMagnet = cached(function() return itemCount("Volcanic Magnet") > 0 end, 5)
E.HasWork.VulcFind = function() return not hasIsland() end
E.HasWork.VulcEvent = function() return hasIsland() == true end
E.HasWork.VulcBone = function() return hasBone() == true end
E.HasWork.VulcEgg = function() return hasEgg() == true end
E.HasWork.VulcMagnet = function() return not hasMagnet() end

local TILT = {
	[273] = CFrame.new(40, 0, 0), [286] = CFrame.new(40, 0, 0), [246] = CFrame.new(0, -40, 0), [486] = CFrame.new(40, 0, 0),
	[364] = CFrame.new(40, 0, 0), [682] = CFrame.new(0, 0, -40), [490] = CFrame.new(0, 40, 0), [691] = CFrame.new(40, 0, 0),
	[502] = CFrame.new(-40, 0, 0), [256] = CFrame.new(-40, 0, 0), [290] = CFrame.new(0, 40, 0), [427] = CFrame.new(0, 40, 0),
	[692] = CFrame.new(0, 0, 40), [316] = CFrame.new(0, 40, 0), [481] = CFrame.new(0, 40, 0), [594] = CFrame.new(0, 40, 0),
	[649] = CFrame.new(40, 0, 0), [285] = CFrame.new(0, -40, 0), [250] = CFrame.new(0, 40, 0), [454] = CFrame.new(-40, 0, 0),
}
local relicDone = false
VX.evtWasOn, VX.evtEndAt = false, nil
VX.vulcWeapon, VX.vulcWeaponUntil, VX.rockPartNow, VX.rockM1Until, VX.fruitI = nil, 0, nil, 0, 0
do
	local prevWO, prevET = E.WeaponOverride, E.ExtraTargets
	E.WeaponOverride = function()
		if os.clock() < VX.vulcWeaponUntil and VX.vulcWeapon then return VX.vulcWeapon end
		return prevWO and prevWO() or nil
	end
	E.ExtraTargets = function(root)
		if os.clock() < VX.rockM1Until and VX.rockPartNow and VX.rockPartNow.Parent then return { { VX.rockPartNow, VX.rockPartNow } } end
		return prevET and prevET(root) or nil
	end
end
VX.prLabel, VX.prScanAt = nil, 0
function VX.volcPressure()
	if not (VX.prLabel and VX.prLabel.Parent) then
		VX.prLabel = nil
		if os.clock() - VX.prScanAt > 3 then
			VX.prScanAt = os.clock()
			for _, d in ipairs(LP.PlayerGui:GetDescendants()) do
				if d:IsA("TextLabel") and string.find(d.Text, "Volcano Pressure", 1, true) then VX.prLabel = d break end
			end
		end
	end
	if not VX.prLabel then return nil end
	return tonumber(string.match(VX.prLabel.Text, "(%d+)%s*%%"))
end
VX.ROCK_ORDER = { "Melee", "Blox Fruit", "Sword", "Gun" }
VX.ROCK_LETTERS = { "Z", "X", "C", "V", "F" }
function VX.rockAttack(rock, part)
	local items = type(Flags.VulcRockW) == "table" and Flags.VulcRockW or { ["Blox Fruit"] = true }
	local keys = type(Flags.VulcRockK) == "table" and Flags.VulcRockK or { Z = true, X = true, C = true, V = true }
	local used = false
	for _, item in ipairs(VX.ROCK_ORDER) do
		if items[item] and rock.Parent then
			local kind = item == "Blox Fruit" and "Fruit" or item
			if item == "Blox Fruit" and Flags.VulcFruitRot ~= false then
				local fl = {}
				for _, cont in ipairs({ LP.Character, LP.Backpack }) do
					if cont then
						for _, t in ipairs(cont:GetChildren()) do
							if t:IsA("Tool") and t.ToolTip == "Blox Fruit" then fl[#fl + 1] = t.Name end
						end
					end
				end
				if #fl > 1 then
					table.sort(fl)
					VX.fruitI = VX.fruitI % #fl + 1
					kind = "@" .. fl[VX.fruitI]
				end
			end
			VX.vulcWeapon, VX.vulcWeaponUntil = kind, os.clock() + 1.6
			E.Equip(kind)
			task.wait(0.2)
			used = true
			if part and E.AimAt then E.AimAt(part, 0.8) end
			if keys.M1 and part then
				VX.rockPartNow, VX.rockM1Until = part, os.clock() + 0.9
				task.wait(0.9)
			end
			for _, k in ipairs(VX.ROCK_LETTERS) do
				if keys[k] and rock.Parent then
					local kc = Enum.KeyCode[k]
					if part and E.AimAt then E.AimAt(part, 0.4) end
					pcall(function() VIM:SendKeyEvent(true, kc, false, game) end)
					task.wait(0.15)
					pcall(function() VIM:SendKeyEvent(false, kc, false, game) end)
					task.wait(0.06)
				end
			end
		end
	end
	if not used then pressSkill() end
end
local function stepEvent()
	local c = islandCore()
	if not c then return false end
	vulcStatus.Set("Up", Lib.C.good)
	-- get to the island first
	if LP:GetAttribute("CurrentLocation") ~= "Prehistoric Island" then
		local cf = npcPos("Fossil Expert")
		if cf then
			vulcAct.Set("Going to the island")
			E.Tp(cf * CFrame.new(0, 4, 0))
			return true
		end
	end
	-- lava golem first (unless the volcano pressure says the rocks are urgent)
	local g, gn = golem()
	local rock = lavaRock()
	local rockFirst = false
	if g and rock then
		local pr = VX.volcPressure()
		local thr = tonumber(Flags.VulcRockPri) or 40
		if pr and thr <= 100 and pr >= thr then rockFirst = true end
	end
	if g and not rockFirst then
		vulcAct.Set(gn > 1 and ("Killing " .. gn .. " Lava Golems") or "Killing the Lava Golem")
		local deadline = os.clock() + 90
		local pull = Flags.VulcPull ~= false and gn > 1
		local oldBM, oldBR = Flags.BringMobs, Flags.BringRange
		if pull then Flags.BringMobs, Flags.BringRange = true, 1100 end
		local ok = pcall(function()
			local pressAt = 0
			while g.Parent and g:FindFirstChild("Humanoid") and g.Humanoid.Health > 0 and os.clock() < deadline and running() and E.Current() ~= nil do
				local p = g.HumanoidRootPart.Position
				E.Kill(g, CFrame.lookAt(p + Vector3.new(0, 22, 7), p))
				if os.clock() - pressAt > 2 then
					pressAt = os.clock()
					local pr = VX.volcPressure()
					if pr and pr >= (tonumber(Flags.VulcRockPri) or 40) and (tonumber(Flags.VulcRockPri) or 40) <= 100 and lavaRock() then break end
				end
				task.wait()
			end
		end)
		if pull then Flags.BringMobs, Flags.BringRange = oldBM, oldBR end
		if g.Parent == nil or not g:FindFirstChild("Humanoid") or g.Humanoid.Health <= 0 then VX.VS.golems = VX.VS.golems + 1 VX.vsShow() end
		relicDone = false
		return true
	end
	-- break the rocks with the chosen items and attacks
	if rock then
		vulcAct.Set("Breaking a volcano rock")
		local deadline = os.clock() + 60
		local piv = rock:GetPivot()
		local off = TILT[math.floor(piv.Position.Y)] or CFrame.new(40, 0, 0)
		local part
		do
			local bv = -1
			for _, d in ipairs(rock:GetDescendants()) do
				if d:IsA("BasePart") then
					local vv = d.Size.X * d.Size.Y * d.Size.Z
					if vv > bv then part, bv = d, vv end
				end
			end
		end
		while rock.Parent and running() and E.Current() ~= nil and os.clock() < deadline do
			local v = rock:FindFirstChild("VFXLayer")
			local s = v and v:FindFirstChild("Specs")
			if not s or not s.Enabled then VX.VS.rocks = VX.VS.rocks + 1 VX.vsShow() break end
			if golem() and not (VX.volcPressure() and VX.volcPressure() >= (tonumber(Flags.VulcRockPri) or 40)) then break end
			E.Tp(piv * off)
			local root = myRoot()
			if root and (root.Position - piv.Position).Magnitude < 100 then VX.rockAttack(rock, part) else task.wait(0.1) end
			task.wait(0.05)
		end
		VX.vulcWeaponUntil = 0
		return true
	end
	-- start the event
	if not eventTimerOn() then
		local ap = c:FindFirstChild("ActivationPrompt")
		local pr = ap and ap:FindFirstChild("ProximityPrompt")
		if ap and pr then
			vulcAct.Set("Starting the event")
			E.Tp(ap.CFrame)
			local root = myRoot()
			if root and (root.Position - ap.Position).Magnitude < 10 and fireproximityprompt then
				fireproximityprompt(pr, 1)
				task.wait(3)
			end
			return true
		end
	end
	if eventTimerOn() then
		VX.evtWasOn, VX.evtEndAt = true, nil
	elseif VX.evtWasOn then
		VX.evtEndAt = VX.evtEndAt or (os.clock() + 10)
		if Flags.VulcReset == true and os.clock() >= VX.evtEndAt then
			VX.evtWasOn, VX.evtEndAt = false, nil
			VX.VS.resets = VX.VS.resets + 1
			VX.vsShow()
			vulcAct.Set("Resetting after the event")
			pcall(function() LP.Character:FindFirstChildOfClass("Humanoid").Health = 0 end)
			return true
		end
	end
	vulcAct.Set("Waiting for the event")
	return false
end
VX.boneSeen, VX.eggSeen = setmetatable({}, { __mode = "k" }), setmetatable({}, { __mode = "k" })
local function stepBone()
	local b = dinoBone()
	if not b then return false end
	vulcAct.Set("Collecting a bone")
	E.Tp(b.CFrame)
	local rb = myRoot()
	if rb and (rb.Position - b.Position).Magnitude < 10 and not VX.boneSeen[b] then VX.boneSeen[b] = true VX.VS.bones = VX.VS.bones + 1 VX.vsShow() end
	return true
end
local function stepEgg()
	local e = dragonEgg()
	if not e then return false end
	vulcAct.Set("Collecting a dragon egg")
	local m = e.Molten
	E.Tp(m.CFrame)
	local root = myRoot()
	if root and (root.Position - m.Position).Magnitude < 8 and not VX.eggSeen[e] then VX.eggSeen[e] = true VX.VS.eggs = VX.VS.eggs + 1 VX.vsShow() end
	if root and (root.Position - m.Position).Magnitude < 8 and fireproximityprompt then
		fireproximityprompt(m.ProximityPrompt)
		task.wait(0.5)
	end
	return true
end
local function stepFind()
	if island() then return false end
	local root = myRoot()
	if not root then return true end
	vulcStatus.Set("Not spawned", Lib.C.warn)
	if not ensureBoat() then vulcAct.Set("Getting a boat") return true end
	if not boardBoat() then vulcAct.Set("Boarding the boat") return true end
	local tgt = ZONES[7]
	for i = 1, 6 do
		if root.Position.X > ZONES[i].X + 400 then tgt = ZONES[i] break end
	end
	Sail.wp = tgt
	pcall(function()
		local ch = LP.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local mag = LP.Backpack:FindFirstChild("Volcanic Magnet")
		if hum and mag and not ch:FindFirstChild("Volcanic Magnet") and hum.SeatPart then hum:EquipTool(mag) end
	end)
	vulcAct.Set("Sailing to find the island")
	say("Vulcan: searching for the island")
	return true
end
local function stepMagnet()
	if hasMagnet() then return false end
	local scrap, ember = itemCount("Scrap Metal"), itemCount("Blaze Ember")
	magRow.Set(string.format("Scrap %d/10  Ember %d/15", scrap, ember))
	if scrap >= 10 and ember >= 15 then
		vulcAct.Set("Crafting the Volcanic Magnet")
		local rf = netRemote("RF/Craft")
		if rf then pcall(function() rf:InvokeServer("Craft", "Volcanic Magnet", 1, {}) end) end
		invAt = 0
		task.wait(2)
		return true
	end
	local drop = emberDrop()
	if drop then
		vulcAct.Set("Collecting a Blaze Ember")
		E.Tp(CFrame.new(drop.Position + Vector3.new(0, 0.5, 0)))
		local root = myRoot()
		if root and (root.Position - drop.Position).Magnitude < 12 and firetouchinterest then
			pcall(function() firetouchinterest(root, drop, 0) task.wait() firetouchinterest(root, drop, 1) end)
		end
		return true
	end
	if scrap < 10 then
		local en = WS:FindFirstChild("Enemies")
		local root = myRoot()
		local best, bd = nil, math.huge
		if en and root then
			for _, m in ipairs(en:GetChildren()) do
				if m.Name == "Jungle Pirate" then
					local h, hrp = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
					if h and h.Health > 0 and hrp then
						local d = (hrp.Position - root.Position).Magnitude
						if d < bd then best, bd = m, d end
					end
				end
			end
		end
		if best then
			vulcAct.Set("Farming Scrap Metal")
			local p = best.HumanoidRootPart.Position
			E.BringAt(p)
			E.Kill(best, CFrame.lookAt(p + Vector3.new(0, Flags.Height or 15, 0), p))
			return true
		end
		vulcAct.Set("Need Scrap Metal: kill Jungle Pirates")
		return false
	end
	vulcAct.Set("Need Blaze Ember (Dragon Hunter tasks)")
	return false
end

loop("VulcEvent", function() stepEvent() end)
loop("VulcBone", function() stepBone() end)
loop("VulcEgg", function() stepEgg() end)
loop("VulcFind", function() stepFind() end)
loop("VulcMagnet", function() stepMagnet() end)
loop("VulcFull", function()
	if island() then
		Sail.wp = nil
		if stepEvent() then return end
		if stepBone() then return end
		if stepEgg() then return end
		vulcAct.Set("Island up: waiting")
		return
	end
	vulcStatus.Set("Not spawned", Lib.C.warn)
	if not hasMagnet() and stepMagnet() then return end
	stepFind()
end)
bg("VulcLava", 2, function()
	local i = island()
	if not i then return end
	for _, d in ipairs(i:GetDescendants()) do
		if d.Name == "TouchInterest" and d.Parent and d.Parent.Name ~= "TrialTeleport" then d:Destroy() end
	end
	local c = i:FindFirstChild("Core")
	local lava = c and c:FindFirstChild("InteriorLava")
	if lava then
		for _, p in ipairs(lava:GetChildren()) do p:Destroy() end
	end
end)
task.spawn(function()
	while running() do
		if not E.Owns("VulcFull") and not E.Owns("VulcEvent") and not E.Owns("VulcFind") then
			vulcStatus.Set(hasIsland() and "Up" or "Not spawned", hasIsland() and Lib.C.good or Lib.C.dim)
		end
		task.wait(2)
	end
end)

end
-- ============================================================================
--  EXTRA FARM MODES
-- ============================================================================
-- Elite Hunter (Third Sea)
local ELITES = { Diablo = true, Urban = true, Deandre = true }
do
local function eliteBoss()
	local en = WS:FindFirstChild("Enemies")
	if not en then return end
	for _, m in ipairs(en:GetChildren()) do
		if ELITES[m.Name] then
			local h, hrp = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
			if h and h.Health > 0 and hrp then return m end
		end
	end
end
do
local eliteAsk = 0
-- the boss is only in Enemies once it is streamed in; before that its model sits in ReplicatedStorage (or far away), so fly to its spawn
local function elitePlace()
	for name in pairs(ELITES) do
		local m = RS:FindFirstChild(name)
		if m then
			local ok, cf = pcall(function() return m:GetPivot() end)
			if ok and cf and cf.Position.Magnitude > 10 then return cf.Position, name end
		end
	end
	local en = WS:FindFirstChild("Enemies")
	if en then
		for _, m in ipairs(en:GetChildren()) do
			local hm = m:FindFirstChildOfClass("Humanoid")
			if ELITES[m.Name] and hm and hm.Health > 0 then   -- a dead one that is still lying there is not a place to fly to
				local ok, cf = pcall(function() return m:GetPivot() end)
				if ok and cf then return cf.Position, m.Name end
			end
		end
	end
	for name in pairs(ELITES) do
		for _, root in ipairs({ WS:FindFirstChild("_WorldOrigin"), WS }) do
			local sp = root and root:FindFirstChild("EnemySpawns")
			local part = sp and (sp:FindFirstChild(name) or sp:FindFirstChild(name .. " [Lv. 1500]"))
			if part and part:IsA("BasePart") then return part.Position, name end
		end
	end
end
local eliteTry = 0
-- after a kill the script asks the game for the next Elite first and only flies to the spawn once that was done in the last 90 s
-- (the boss model keeps sitting at its spawn after it dies, so flying there before asking sent the farm back to a dead boss)
local eliteKilled, eliteAskedAt = false, 0
loop("Elite", function()
	local boss = eliteBoss()
	if not boss then
		local fresh = os.clock() - eliteAskedAt < 90
		local pos, nm
		if not eliteKilled or fresh then pos, nm = elitePlace() end
		if pos then
			local root = myRoot()
			if root then
				say("Elite Hunter: flying to " .. tostring(nm))
				pcall(function() LP:RequestStreamAroundAsync(pos) end)
				if (root.Position - pos).Magnitude > 40 then
					E.Tp(CFrame.new(pos + Vector3.new(0, 30, 0)))
					return
				end
				-- close enough and still not spawned in: give the server a moment, then ask again
				eliteTry = eliteTry + 1
				if eliteTry < 40 then task.wait(0.2) return end
				eliteTry = 0
			end
		end
		task.wait(0.5)   -- the asking itself is done by the background check below
		return
	end
	eliteTry = 0
	eliteKilled = false
	say("Elite Hunter: " .. boss.Name)
	local deadline = os.clock() + 120
	while boss.Parent and boss:FindFirstChild("Humanoid") and boss.Humanoid.Health > 0 and os.clock() < deadline and running() and E.Owns("Elite") do
		local p = boss.HumanoidRootPart.Position
		E.BringAt(nil)
		E.Kill(boss, CFrame.lookAt(p + Vector3.new(0, Flags.Height or 15, 0), p))
		task.wait()
	end
	local hb = boss:FindFirstChild("Humanoid")
	if not boss.Parent or not hb or hb.Health <= 0 then
		eliteKilled, eliteAskedAt, eliteAsk = true, 0, 0   -- it died: the next move is to ask for the next Elite, not to fly back to this one
	end
end)
-- the Elite farm only takes the character while there is an Elite to fight (or one was just requested): with none spawned the other farms keep working,
-- and every few seconds in the background the game is asked for the next Elite
E.HasWork.Elite = function()
	return eliteBoss() ~= nil or os.clock() - eliteAskedAt < 90
end
bg("Elite", 8, function()
	if E.Sea ~= 3 or eliteBoss() or os.clock() - eliteAskedAt < 90 or os.clock() - eliteAsk < 30 then return end
	eliteAsk = os.clock()
	local ok, r = invoke("EliteHunter")
	local txt = string.lower(tostring(r))
	-- an answer that says there is nothing for you yet keeps the farm away; anything else means an Elite was requested
	if ok and not (string.find(txt, "come back", 1, true) or string.find(txt, "nothing", 1, true) or string.find(txt, "don't have", 1, true)) then
		eliteAskedAt = os.clock()
		say("Elite Hunter: an Elite was requested")
	end
end)
end

end
-- Auto Stats
bg("AutoStats", 3, function()
	local pts = 0
	pcall(function() pts = LP.Data.Points.Value end)
	if pts > 0 then invoke("AddPoint", Flags.StatKind or "Melee", pts) end
end)

-- Anti AFK
LP.Idled:Connect(function()
	if Flags.AntiAFK ~= false then
		pcall(function()
			VUser:CaptureController()
			VUser:ClickButton2(Vector2.new())
		end)
	end
end)
do

-- ============================================================================
--  BOSS FARMS: Dough Prince (Cake Land) and Tyrant of the Skies (Tiki Outpost)
-- ============================================================================
local CS = game:GetService("CollectionService")

local function bossIn(name)
	local f = WS:FindFirstChild("Enemies")
	local b = f and f:FindFirstChild(name)
	local h = b and b:FindFirstChildOfClass("Humanoid")
	local r = b and b:FindFirstChild("HumanoidRootPart")
	if h and r and h.Health > 0 then return b, r end
end
-- a boss that spawned far away is kept as a model in ReplicatedStorage until you get close
local function bossFar(name)
	local m = RS:FindFirstChild(name)
	local h = m and m:FindFirstChildOfClass("Humanoid")
	local p = m and (m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true))
	if p and (not h or h.Health > 0) then return p end
end
local function hold(flag, on) E.Hold[flag] = on and true or false end

-- ---- Dough Prince -------------------------------------------------------------
do
local PORTAL = Vector3.new(-2168, 84, -12397)
local DP = { sumAt = 0, nudge = 0, farSince = nil, farBlock = 0, dimSince = nil, nudgeAt = 0 }
local function inDimension() return LP:GetAttribute("CurrentLocation") == "Dimensional Shift" end
local function hasChalice()
	for _, c in ipairs({ LP.Character, LP:FindFirstChild("Backpack") }) do
		if c and c:FindFirstChild("Sweet Chalice") then return true end
	end
	return false
end
local function nudgePortal(root, n)
	local offs = { Vector3.new(0, 0, 0), Vector3.new(0, 2, 0), Vector3.new(3, 0, 0), Vector3.new(-3, 0, 0), Vector3.new(0, 0, 3), Vector3.new(0, 0, -3) }
	pcall(function()
		root.CFrame = CFrame.new(PORTAL + offs[(n - 1) % #offs + 1])
		root.AssemblyLinearVelocity = Vector3.zero
		if firetouchinterest then
			for _, part in ipairs(WS:GetPartBoundsInRadius(PORTAL, 30)) do
				if not part:IsDescendantOf(LP.Character) and not part:FindFirstAncestor("Enemies") then
					local nm = string.lower(part.Name .. " " .. (part.Parent and part.Parent.Name or ""))
					if part:FindFirstChildOfClass("TouchTransmitter") or string.find(nm, "portal", 1, true) or string.find(nm, "dimension", 1, true)
						or string.find(nm, "shift", 1, true) or string.find(nm, "teleport", 1, true) then
						firetouchinterest(root, part, 0)
						firetouchinterest(root, part, 1)
					end
				end
			end
		end
	end)
end
loop("DoughPrince", function()
	if E.Sea ~= 3 then return end
	local root = myRoot()
	if not root then return end
	local now = os.clock()
	local boss, br = bossIn("Cake Prince")
	local far = (not boss) and now >= DP.farBlock and bossFar("Cake Prince") or nil
	local inDim = inDimension()
	if far and not inDim then
		DP.farSince = DP.farSince or now
		if now - DP.farSince > 45 then DP.farBlock, DP.farSince, far = now + 600, nil, nil end
	else
		DP.farSince = nil
	end
	-- nothing to fight yet: keep killing Cake Land mobs and ask the game for the boss
	if not boss and not far and not inDim then
		hold("DoughPrince", false)
		DP.nudge, DP.dimSince = 0, nil
		if now - DP.sumAt > 5 and not hasChalice() then
			DP.sumAt = now
			task.spawn(function()
				local ok, res = invoke("CakePrinceSpawner")
				if ok and type(res) == "string" and string.find(res, "open the portal now", 1, true) then
					task.wait(0.3)
					invoke("CakePrinceSpawner")
				end
			end)
		end
		return
	end
	hold("DoughPrince", true)
	local H = Flags.Height or 15
	if not inDim then
		E.BringAt(nil)
		if (root.Position - PORTAL).Magnitude > 12 then
			say("Dough Prince appeared: flying to the portal")
			E.Tp(CFrame.new(PORTAL))
		else
			say("Dough Prince appeared: stepping into the portal")
			if now - DP.nudgeAt > 1.2 then
				DP.nudgeAt = now
				DP.nudge = DP.nudge + 1
				nudgePortal(root, DP.nudge)
			end
		end
		return
	end
	DP.nudge = 0
	if not boss then
		DP.dimSince = DP.dimSince or now
		if far then
			say("Dimensional Shift: flying to the Dough Prince")
			E.Tp(CFrame.new(far.Position + Vector3.new(0, H, 0)))
			return
		end
		if now - DP.dimSince < 30 then
			say("Dimensional Shift: waiting for the Dough Prince")
			return
		end
		hold("DoughPrince", false)
		return
	end
	DP.dimSince = nil
	say("Killing the Dough Prince")
	E.Kill(boss, CFrame.new(br.Position + Vector3.new(0, H, 0)) * CFrame.Angles(-math.pi / 2, 0, 0))
end, 0.1)

end
-- ---- Tyrant of the Skies ---------------------------------------------------------
local TY = { kills = 0, running = false, round = 0, idx = 0, goneAt = -1e9, bossSeen = false, darkSeen = true, needReset = false }
local VASES = {
	Vector3.new(-16212.9, 155.2, 1467.9), Vector3.new(-16252.6, 155.2, 1466.4), Vector3.new(-16288.2, 155.2, 1472.7),
	Vector3.new(-16336.6, 155.2, 1467.0), Vector3.new(-16334.1, 155.2, 1442.3), Vector3.new(-16335.3, 155.2, 1323.6),
	Vector3.new(-16289.4, 155.2, 1321.8), Vector3.new(-16255.4, 155.2, 1318.9), Vector3.new(-16214.4, 155.2, 1321.6),
}
local TIKI_MOBS = { ["Isle Outlaw"] = true, ["Island Boy"] = true, ["Sun-kissed Warrior"] = true, ["Isle Champion"] = true, ["Serpent Hunter"] = true, ["Skull Slayer"] = true }
local function eyes()
	local map = WS:FindFirstChild("Map")
	local tiki = map and map:FindFirstChild("TikiOutpost")
	local island = tiki and tiki:FindFirstChild("IslandModel")
	if not island then return 0, false end
	local c = 0
	for i = 1, 4 do
		local eye = island:FindFirstChild("Eye" .. i, true)
		if eye and eye:IsA("BasePart") and eye.Transparency == 0 then c = c + 1 end
	end
	return c, true
end
-- backup counter when the eyes model is not on the map: every Tiki mob that disappears counts as a kill
task.spawn(function()
	local f
	while running() do
		local cur = WS:FindFirstChild("Enemies")
		if cur and cur ~= f then
			f = cur
			cur.ChildRemoved:Connect(function(m)
				if TIKI_MOBS[m.Name] then TY.kills = TY.kills + 1 end
			end)
		end
		task.wait(2)
	end
end)
local guitarLoadAt = 0
local function skullGuitar()
	local function find()
		for _, c in ipairs({ LP.Character, LP:FindFirstChild("Backpack") }) do
			if c then
				for _, t in ipairs(c:GetChildren()) do
					if t:IsA("Tool") and string.find(string.lower(t.Name), "skull guitar", 1, true) then return t end
				end
			end
		end
	end
	local t = find()
	if t then return t end
	-- not in the hotbar: take it out of the inventory by itself
	if os.clock() - guitarLoadAt > 3 then
		guitarLoadAt = os.clock()
		invoke("LoadItem", "Skull Guitar")
		local t0 = os.clock()
		while os.clock() - t0 < 1.5 do
			t = find()
			if t then return t end
			task.wait(0.1)
		end
	end
	return find()
end
local function holdTool(tool)
	local _, hum = myRoot()
	if not (tool and hum) then return end
	if tool.Parent ~= LP.Character then pcall(function() hum:EquipTool(tool) end) task.wait(0.25) end
end
local function guitarClick(tool, tpos, tpart)
	local tre = tool:FindFirstChild("RemoteEvent")
	if tre then
		pcall(function() tre:FireServer("TAP", tpos) end)
		pcall(function() tre:FireServer("TAP", tpos, tpart) end)
	end
	local sf = tool:FindFirstChild("RemoteFunctionShoot")
	if sf then
		task.spawn(pcall, sf.InvokeServer, sf, tpos, tpart)
		task.spawn(pcall, sf.InvokeServer, sf, tpos)
	end
	local ev = RS:FindFirstChild("World")
	local bf = ev and ev:FindFirstChild("ShootSoulGuitar")
	if bf and bf:IsA("BindableFunction") then task.spawn(pcall, bf.Invoke, bf, tpos) end
	pcall(function() tool:Activate() end)
	pcall(function()
		VUser:CaptureController()
		local cam0 = WS.CurrentCamera
		local vp = cam0 and cam0.ViewportSize or Vector2.new(1280, 672)
		VUser:Button1Down(Vector2.new(vp.X / 2, vp.Y / 2))
		VUser:Button1Up(Vector2.new(vp.X / 2, vp.Y / 2))
	end)
	local ne = netRemote("RE/ShootGunEvent")
	if ne then pcall(ne.FireServer, ne, tpos, { tpart }) end
end
local function pressKey(name)
	local kc = Enum.KeyCode[name]
	if not kc then return end
	pcall(function() VIM:SendKeyEvent(true, kc, false, game) end)
	task.wait(0.1)
	pcall(function() VIM:SendKeyEvent(false, kc, false, game) end)
end
local function potKeys()
	local ks = {}
	for _, k in ipairs({ "Z", "X", "C" }) do
		if Flags["PotKey" .. k] then ks[#ks + 1] = k end
	end
	return ks
end
local function tyrantUp()
	return bossIn("Tyrant of the Skies") ~= nil or bossFar("Tyrant of the Skies") ~= nil
end
-- aim the camera straight down while shooting the pot, then release it
local function aimDown(fn)
	local cam = WS.CurrentCamera
	local RunS = game:GetService("RunService")
	pcall(function() RunS:UnbindFromRenderStep("MoonHubV2AimDown") end)
	pcall(function()
		RunS:BindToRenderStep("MoonHubV2AimDown", Enum.RenderPriority.Camera.Value + 2, function()
			local _, yaw = cam.CFrame:ToOrientation()
			cam.CFrame = CFrame.new(cam.CFrame.Position) * CFrame.fromOrientation(-math.rad(89), yaw, 0)
		end)
	end)
	task.wait(0.2)
	pcall(fn)
	pcall(function() RunS:UnbindFromRenderStep("MoonHubV2AimDown") end)
end
local function breakPot(pos)
	local root = myRoot()
	if not root then return end
	root.CFrame = CFrame.new(pos)
	root.AssemblyLinearVelocity = Vector3.zero
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { LP.Character, WS:FindFirstChild("Enemies") or LP.Character }
	local hit = WS:Raycast(pos, Vector3.new(0, -300, 0), params)
	local tpos, tpart = hit and hit.Position or (pos - Vector3.new(0, 20, 0)), hit and hit.Instance
	local weapon = Flags.PotWeapon or "Skull Guitar"
	local keys = potKeys()
	aimDown(function()
		if weapon == "Skull Guitar" and skullGuitar() then
			for _ = 1, 10 do
				if tyrantUp() or not E.Owns("Tyrant") then return end
				holdTool(skullGuitar())
				local t = skullGuitar()
				if t then guitarClick(t, tpos, tpart) end
				task.wait(0.2)
			end
			for _, k in ipairs(keys) do
				if tyrantUp() or not E.Owns("Tyrant") then return end
				holdTool(skullGuitar())
				pressKey(k)
				task.wait(0.4)
			end
		else
			local kind = weapon == "Skull Guitar" and "Fruit" or weapon
			local t0 = os.clock()
			E.Equip(kind)
			while os.clock() - t0 < 1.5 and not tyrantUp() and E.Owns("Tyrant") do
				local tool = LP.Character and LP.Character:FindFirstChildOfClass("Tool")
				if tool then pcall(function() tool:Activate() end) end
				task.wait(0.1)
			end
			for _, k in ipairs(keys) do
				if tyrantUp() or not E.Owns("Tyrant") then return end
				pressKey(k)
				task.wait(0.4)
			end
		end
	end)
end
local function potRound()
	if TY.running then return end
	TY.running = true
	task.spawn(function()
		pcall(function()
			for i, pos in ipairs(VASES) do
				if tyrantUp() or not E.Owns("Tyrant") or Flags.TyrantPots == false then break end
				TY.idx = i
				say(string.format("Tyrant: breaking pot %d/%d", i, #VASES))
				E.Tp(CFrame.new(pos))
				task.wait(0.4)
				breakPot(pos)
				task.wait(0.6)
			end
			TY.round = TY.round + 1
		end)
		pcall(function() game:GetService("RunService"):UnbindFromRenderStep("MoonHubV2AimDown") end)
		TY.running = false
	end)
end
loop("Tyrant", function()
	if E.Sea ~= 3 then return end
	local root = myRoot()
	if not root then return end
	local boss, br = bossIn("Tyrant of the Skies")
	if boss or bossFar("Tyrant of the Skies") then
		TY.bossSeen, TY.kills, TY.darkSeen, TY.needReset = true, 0, false, true
		if Flags.TyrantKill ~= false then
			hold("Tyrant", true)
			if boss then
				say("Killing the Tyrant of the Skies")
				E.Kill(boss, CFrame.new(br.Position + Vector3.new(0, (Flags.Height or 15) + 10, 0)) * CFrame.Angles(-math.pi / 2, 0, 0))
			else
				say("Tyrant spawned: flying to it")
				E.Tp(CFrame.new(bossFar("Tyrant of the Skies").Position + Vector3.new(0, 40, 0)))
			end
			return
		end
		hold("Tyrant", false)
		return
	end
	if TY.bossSeen then TY.bossSeen, TY.goneAt = false, os.clock() end
	local n, known = eyes()
	if known and n < 4 then TY.darkSeen = true end
	local lit = known and n >= 4 or ((not known) and TY.kills >= 300)
	-- right after a boss dies the eyes can stay lit for a while: only trust them again once they went dark, or after 3 minutes
	if lit and known and not TY.darkSeen and TY.kills < 300 and os.clock() - TY.goneAt < 180 then lit = false end
	if not lit then TY.needReset = false end
	if lit and not TY.needReset and Flags.TyrantPots ~= false then
		hold("Tyrant", true)
		say(string.format("Tyrant: breaking pots (%d/%d, rounds: %d)", math.max(TY.idx, 1), #VASES, TY.round))
		potRound()
		return
	end
	if lit and TY.round >= 3 then TY.needReset, TY.round = true, 0 end
	hold("Tyrant", false)
	if known then
		say(string.format("Tiki Outpost: eyes %d/4", n))
	else
		say(string.format("Tiki Outpost: %d/300 kills", TY.kills))
	end
end, 0.2)
end

-- ============================================================================
--  UTILITIES TAB
-- ============================================================================
do
	local Lighting = game:GetService("Lighting")
	local TeleportService = game:GetService("TeleportService")
	local HttpService = game:GetService("HttpService")
	local UIS = game:GetService("UserInputService")
	local RunSvc = game:GetService("RunService")
	local function alive() return Lib.Gui ~= nil and Lib.Gui.Parent ~= nil end
	local function note(m, t) pcall(Lib.Notify, "Moon Hub", m, t or 4) end
	local function bgl(flag, every, fn)
		task.spawn(function()
			while alive() do
				if Flags[flag] == true then pcall(fn) end
				task.wait(every)
			end
		end)
	end
	local function charParts()
		local c = LP.Character
		return c and c:FindFirstChild("HumanoidRootPart"), c and c:FindFirstChildOfClass("Humanoid"), c
	end

	-- ---- Player ---------------------------------------------------------------
	tMisc = NT.Local
	tMisc:Section("Walk And Jump")
	tMisc:Toggle("SpeedOn", "Walk Speed", "Changes how fast your character walks", false, nil, IC.gauge)
	tMisc:Slider("SpeedVal", "Speed Value", "Walk speed used when the option above is on", 16, 200, 50, 2)
	tMisc:Toggle("JumpOn", "Jump Power", "Changes how high your character jumps", false, nil, IC.rocket)
	tMisc:Slider("JumpVal", "Jump Value", "Jump power used when the option above is on", 50, 250, 100, 5)
	tMisc:Toggle("InfJump", "Infinite Jump", "Lets you jump again in the air", false, nil, IC.rocket)
	UIS.JumpRequest:Connect(function()
		if Flags.InfJump == true then
			local _, hum = charParts()
			if hum then pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end) end
		end
	end)
	-- applied on every step (the game rewrites WalkSpeed itself, so one signal is not enough) and no longer skipped while a farm is on
	local origSpeed, origJump, wasSpeed, wasJump
	local function applySpeed()
		local speedOn, jumpOn = Flags.SpeedOn == true, Flags.JumpOn == true
		if not speedOn and not jumpOn and not wasSpeed and not wasJump then return end
		if not alive() then return end
		local _, hum = charParts()
		if not hum then return end
		-- turning an option off puts the value the game had back
		if wasSpeed and not speedOn then
			hum.WalkSpeed = origSpeed or 16
			wasSpeed = false
		end
		if wasJump and not jumpOn then
			hum.UseJumpPower = true
			hum.JumpPower = origJump or 50
			wasJump = false
		end
		if speedOn then
			if not wasSpeed then origSpeed = hum.WalkSpeed wasSpeed = true end
			local v = tonumber(Flags.SpeedVal) or 50
			if hum.WalkSpeed ~= v then hum.WalkSpeed = v end
		end
		if jumpOn then
			if not wasJump then origJump = hum.JumpPower wasJump = true end
			hum.UseJumpPower = true
			hum.JumpPower = Flags.JumpVal or 100
		end
	end
	LP.CharacterAdded:Connect(function() wasSpeed, wasJump = false, false end)
	RunSvc.Stepped:Connect(applySpeed)
	RunSvc.Heartbeat:Connect(applySpeed)
	RunSvc.RenderStepped:Connect(applySpeed)

	-- ---- Farm extras ------------------------------------------------------------
	tMisc = tFarm
	tMisc:Section("Farm Extras")
	tMisc:Toggle("FarmSkills", "Use Skills While Farming", "Presses the skill keys below while enemies are close", false, nil, IC.keyboard)
	tMisc:Toggle("FKeyZ", "Skill Z", "Uses the Z skill", true, nil, IC.keyboard)
	tMisc:Toggle("FKeyX", "Skill X", "Uses the X skill", true, nil, IC.keyboard)
	tMisc:Toggle("FKeyC", "Skill C", "Uses the C skill", false, nil, IC.keyboard)
	tMisc:Toggle("FKeyV", "Skill V", "Uses the V skill", false, nil, IC.keyboard)
	tMisc:Slider("FSkillGap", "Skill Delay", "Seconds between each round of skills", 1, 10, 2, 1)
	task.spawn(function()
		while alive() do
			task.wait(Flags.FSkillGap or 2)
			if Flags.FarmSkills == true and Engine.Current() and not Engine.Owns("SeaOn") and not Engine.Owns("Tyrant") then
				pcall(function()
					local root = charParts()
					local en = WS:FindFirstChild("Enemies")
					if not root or not en then return end
					local near = false
					for _, m in ipairs(en:GetChildren()) do
						local h, r = m:FindFirstChild("Humanoid"), m:FindFirstChild("HumanoidRootPart")
						if h and r and h.Health > 0 and (r.Position - root.Position).Magnitude < 45 then near = true break end
					end
					if not near then return end
					for _, k in ipairs({ "Z", "X", "C", "V" }) do
						if Flags["FKey" .. k] == true then
							VIM:SendKeyEvent(true, Enum.KeyCode[k], false, game)
							task.wait(0.06)
							VIM:SendKeyEvent(false, Enum.KeyCode[k], false, game)
							task.wait(0.25)
						end
					end
				end)
			end
		end
	end)

	-- ---- Fruits -------------------------------------------------------------------
	tMisc = tFruit
	tMisc:Section("Fruit Storage")
	local storeTries = setmetatable({}, { __mode = "k" })
	tMisc:Toggle("AutoStore", "Auto Store Fruit", "Sends every fruit you pick up straight to your inventory", false, nil, IC.save)
	bgl("AutoStore", 2.5, function()
		for _, c in ipairs({ LP.Backpack, LP.Character }) do
			if c then
				for _, t in ipairs(c:GetChildren()) do
					if t:IsA("Tool") and string.find(t.Name, "Fruit") and (storeTries[t] or 0) < 2 then
						storeTries[t] = (storeTries[t] or 0) + 1
						invoke("StoreFruit", t:GetAttribute("OriginalName") or t.Name, t)
						task.wait(0.3)
					end
				end
			end
		end
	end)

	-- ---- World ----------------------------------------------------------------------
	tMisc = NT.Local
	tMisc:Section("Water")
	tMisc:Toggle("WaterWalk", "Walk On Water", "Makes the sea solid so you can walk on it", false, function(on)
		pcall(function()
			local pl = WS.Map:FindFirstChild("WaterBase-Plane")
			if pl then pl.Size = on and Vector3.new(1000, 112, 1000) or Vector3.new(1000, 80, 1000) end
		end)
	end, IC.wifi)
	bgl("WaterWalk", 3, function()
		local pl = WS.Map:FindFirstChild("WaterBase-Plane")
		if pl and pl.Size.Y ~= 112 then pl.Size = Vector3.new(1000, 112, 1000) end
	end)
	local fog = nil
	local RS = game:GetService("RunService")
	local function fbApply()
		Lighting.Brightness = 2
		Lighting.ClockTime = 14
		Lighting.GlobalShadows = false
		Lighting.Ambient = Color3.fromRGB(178, 178, 178)
		Lighting.OutdoorAmbient = Color3.fromRGB(178, 178, 178)
	end
	local function fbSet(on)
		pcall(function() RS:UnbindFromRenderStep("MoonFullBright") end)
		if on then
			fog = fog or { Lighting.Brightness, Lighting.ClockTime, Lighting.GlobalShadows, Lighting.Ambient, Lighting.OutdoorAmbient }
			RS:BindToRenderStep("MoonFullBright", Enum.RenderPriority.Last.Value, fbApply)
		elseif fog then
			Lighting.Brightness, Lighting.ClockTime, Lighting.GlobalShadows, Lighting.Ambient, Lighting.OutdoorAmbient = fog[1], fog[2], fog[3], fog[4], fog[5]
			fog = nil
		end
	end
	tMisc = NT.Visual
	tMisc:Section("Lighting And Graphics")
	tMisc:Toggle("FullBright", "Full Bright", "Removes the darkness at night and in caves", false, fbSet, IC.sun)
	if Flags.FullBright then fbSet(true) end
	tMisc:Toggle("NoFog", "Remove Fog", "Removes the fog so you can see far", false, nil, IC.eye)
	bgl("NoFog", 1, function()
		Lighting.FogEnd = 1e6
		Lighting.FogStart = 1e6
		for _, a in ipairs(Lighting:GetChildren()) do
			if a:IsA("Atmosphere") then a.Density = 0 end
		end
	end)
	tMisc:Button("FPS Boost", "Lowers graphics and removes effects to give more frames", function()
		pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
		for _, d in ipairs(WS:GetDescendants()) do
			if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Smoke") or d:IsA("Fire") or d:IsA("Sparkles") then
				pcall(function() d.Enabled = false end)
			elseif d:IsA("BasePart") then
				pcall(function() d.Material = Enum.Material.SmoothPlastic d.CastShadow = false end)
			end
		end
		for _, e in ipairs(Lighting:GetChildren()) do
			if e:IsA("PostEffect") or e:IsA("BlurEffect") or e:IsA("SunRaysEffect") then pcall(function() e.Enabled = false end) end
		end
		Lighting.GlobalShadows = false
		note("FPS Boost applied", 4)
	end, IC.cpu)

	-- ---- Ultra Fast FPS: hides everything of the game from the screen (only the view: every object stays where it is and works as always); turning it off shows it again ----
	do
		local UF = { orig = setmetatable({}, { __mode = "k" }), conn = nil, run = 0 }
		local NS1 = NumberSequence.new(1)
		-- every effect has its own "off" properties; the old values are kept so turning the toggle off puts them back
		local function hide(d, props)
			local old = {}
			for k, v in pairs(props) do
				local ok, cur = pcall(function() return d[k] end)
				if ok then old[k] = cur pcall(function() d[k] = v end) end
			end
			UF.orig[d] = old
		end
		local function strip(d)
			if UF.orig[d] then return end
			if d:IsA("BasePart") then
				-- LocalTransparencyModifier only changes what this player sees: Transparency, collisions and every script that reads the parts stay untouched
				hide(d, { LocalTransparencyModifier = 1, CastShadow = false })
			elseif d:IsA("ParticleEmitter") then
				-- :Emit() ignores Enabled, so the particles are made fully transparent as well
				hide(d, { Enabled = false, Transparency = NS1 })
			elseif d:IsA("Trail") or d:IsA("Beam") then
				hide(d, { Enabled = false, Transparency = NS1 })
			elseif d:IsA("Smoke") or d:IsA("Fire") or d:IsA("Sparkles") or d:IsA("Light") or d:IsA("Highlight") or d:IsA("PostEffect") or d:IsA("BillboardGui") or d:IsA("SurfaceGui") then
				hide(d, { Enabled = false })
			elseif d:IsA("Explosion") then
				hide(d, { Visible = false })
			elseif d:IsA("ForceField") then
				hide(d, { Visible = false })
			elseif d:IsA("Atmosphere") then
				hide(d, { Density = 0, Haze = 0, Glare = 0 })
			elseif d:IsA("Decal") or d:IsA("Texture") then
				hide(d, { Transparency = 1 })
			end
		end
		local function restore()
			for d, old in pairs(UF.orig) do
				for k, v in pairs(old) do pcall(function() d[k] = v end) end
				UF.orig[d] = nil
			end
		end
		tMisc:Toggle("UltraFps", "Ultra Fast FPS", "Hides everything of the game from your screen (map, mobs, skills, particles, lights and names). It is only the view: everything is still there and the farms work as always. Turn it off to see it again", false, function(on)
			UF.run = UF.run + 1
			local tok = UF.run
			if UF.conn then UF.conn:Disconnect() UF.conn = nil end
			if UF.conn2 then UF.conn2:Disconnect() UF.conn2 = nil end
			if not on then
				restore()
				pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic end)
				pcall(function() Lighting.GlobalShadows = true end)
				return
			end
			pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
			pcall(function() Lighting.GlobalShadows = false end)
			pcall(function() WS.Terrain.Decoration = false end)
			local function onAdd(d) if Flags.UltraFps == true then pcall(strip, d) end end
			UF.conn = WS.DescendantAdded:Connect(onAdd)
			UF.conn2 = Lighting.DescendantAdded:Connect(onAdd)
			task.spawn(function()
				local n = 0
				local all = WS:GetDescendants()
				for _, d in ipairs(Lighting:GetDescendants()) do all[#all + 1] = d end
				for _, d in ipairs(all) do
					if tok ~= UF.run then return end
					pcall(strip, d)
					n = n + 1
					if n % 400 == 0 then task.wait() end
				end
				note("Ultra Fast FPS applied", 3)
			end)
		end, IC.cpu)
	end

	-- ---- Teleport ---------------------------------------------------------------------
	tMisc = NT.Tele
	tMisc:Section("Sea Travel")
	tMisc:Button("Go To First Sea", "Travels to the First Sea", function() invoke("TravelMain") end, IC.link)
	tMisc:Button("Go To Second Sea", "Travels to the Second Sea", function() invoke("TravelDressrosa") end, IC.link)
	tMisc:Button("Go To Third Sea", "Travels to the Third Sea", function() invoke("TravelZou") end, IC.link)
	tMisc:Button("Go To Dungeons", "Goes straight to the dungeon hub from any sea", function()
		local rf = netRemote("RF/DungeonNPCNetworkFunction")
		if not rf then note("Dungeon remote not found", 4) return end
		local ok = pcall(function() rf:InvokeServer("TeleportToDungeonHub", false) end)
		if not ok then note("The game refused the trip to the dungeons", 4) end
	end, IC.link)

	-- ---- Team and codes -----------------------------------------------------------------
	tMisc = NT.Tools
	tMisc:Section("Account")
	tMisc:Dropdown("TeamPick", "Team", "Team used by the button below", { "Pirates", "Marines" }, "Pirates")
	tMisc:Button("Join Team", "Joins the team selected above", function()
		local ok, r = invoke("SetTeam", Flags.TeamPick or "Pirates")
		note("Team: " .. tostring(r), 4)
	end, IC.users)
	local CODES = {
		"KITT_RESET", "Sub2UncleKizaru", "SUB2GAMERROBOT_RESET1", "Sub2Fer999", "Enyu_is_Pro", "JCWK", "StarcodeHEO", "MagicBus", "KittGaming",
		"Sub2CaptainMaui", "Sub2OfficalNoobie", "TheGreatAce", "Sub2NoobMaster123", "Sub2Daigrock", "Axiore", "StrawHatMaine", "TantaiGaming",
		"Bluxxy", "SUB2GAMERROBOT_EXP1", "Chandler", "NOMOREHACK", "BANEXPLOIT", "WildDares", "BossBuild", "GetPranked", "EARN_FRUITS",
		"FIGHT4FRUIT", "NOEXPLOITER", "NOOB2ADMIN", "CODESLIDE", "ADMINHACKED", "ADMINDARES", "fruitconcepts", "krazydares", "TRIPLEABUSE",
		"SEATROLLING", "24NOADMIN", "REWARDFUN", "NEWTROLL", "fudd10_v2", "Fudd10", "Bignews", "SECRET_ADMIN", "SEA_DESTROYERS", "NOOB_BOAT",
		"ADMIN_CAVES", "FIGHTING_4_FRUITS", "BLUDFRUIT", "TANTAITV", "EASTEREXP", "SEATROLL", "ADMIN_TROLL", "EXP_5B", "XMASEXP", "UPD16",
		"UPD15", "3BVISITS", "2BILLION", "1MLIKES_RESET", "15B_LIKES", "CONTROL", "COLOSSEUM", "GAMERROBOT_RESET",
	}
	local codesBusy = false
	tMisc:Button("Redeem All Codes", "Tries every known code once (expired ones are skipped)", function()
		if codesBusy then note("Already redeeming", 3) return end
		codesBusy = true
		task.spawn(function()
			local ok, bad = 0, 0
			local rf = RS:FindFirstChild("Remotes") and RS.Remotes:FindFirstChild("Redeem")
			if not rf then note("Redeem remote not found", 4) codesBusy = false return end
			for _, code in ipairs(CODES) do
				local done, res = false, nil
				task.spawn(function()
					local s, r = pcall(function() return rf:InvokeServer(code) end)
					res = s and r or nil
					done = true
				end)
				local t0 = os.clock()
				while not done and os.clock() - t0 < 5 do task.wait(0.05) end
				local l = type(res) == "string" and string.lower(res) or ""
				if res == nil or res == false or string.find(l, "invalid", 1, true) or string.find(l, "expired", 1, true)
					or string.find(l, "already", 1, true) or string.find(l, "used", 1, true) then bad = bad + 1 else ok = ok + 1 end
				task.wait(0.4)
			end
			note(string.format("Codes done: %d redeemed, %d skipped", ok, bad), 7)
			codesBusy = false
		end)
	end, IC.star)

	-- ---- Server ---------------------------------------------------------------------------
	tMisc = NT.Server
	tMisc:Section("Hop And Rejoin")
	tMisc:Button("Server Hop", "Joins a server of the Moon Hub API (same place), or another public server when the API has none", function()
		note("Looking for a server...", 4)
		task.spawn(function()
			local okA, joined = pcall(function() return genv.MoonApiHop and genv.MoonApiHop() end)
			if okA and joined then note("Joining a server from the API...", 4) return end
			local ok, body = pcall(function()
				return game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")
			end)
			if not ok then note("Could not read the server list", 5) return end
			local okj, data = pcall(function() return HttpService:JSONDecode(body) end)
			if not okj or type(data) ~= "table" or type(data.data) ~= "table" then note("Server list is empty", 5) return end
			local pool = {}
			for _, s in ipairs(data.data) do
				if s.id ~= game.JobId and s.playing and s.maxPlayers and s.playing < s.maxPlayers - 1 then pool[#pool + 1] = s.id end
			end
			if #pool == 0 then note("No free server found", 5) return end
			pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, pool[math.random(1, #pool)], LP) end)
		end)
	end, IC.wifi)
	tMisc:Button("Rejoin Server", "Joins the same server you are in right now (same job id)", function()
		note("Rejoining this server...", 4)
		local okR = pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP) end)
		if not okR then pcall(function() TeleportService:Teleport(game.PlaceId, LP) end) end
	end, IC.power)
	tMisc:Toggle("AutoRejoin", "Auto Rejoin", "When the Disconnected window appears (error 256, kick, lost connection) it joins a server again by itself and keeps trying", true, nil, IC.power)
	do
		local gs = game:GetService("GuiService")
		local busy = false
		local function pressReconnect()
			local ok, gui = pcall(function() return game:GetService("CoreGui").RobloxPromptGui.promptOverlay end)
			if not ok or not gui then return end
			for _, d in ipairs(gui:GetDescendants()) do
				if d:IsA("TextButton") or d:IsA("ImageButton") then
					local txt = ""
					pcall(function() txt = string.lower(d.Text or "") end)
					local nm = string.lower(d.Name)
					if string.find(txt, "reconect", 1, true) or string.find(txt, "reconnect", 1, true) or string.find(txt, "rejoin", 1, true) or string.find(nm, "reconnect", 1, true) then
						pcall(function()
							if getconnections then
								for _, c in ipairs(getconnections(d.Activated)) do pcall(function() c:Fire() end) end
								for _, c in ipairs(getconnections(d.MouseButton1Click)) do pcall(function() c:Fire() end) end
							end
							if firesignal then
								pcall(firesignal, d.Activated)
								pcall(firesignal, d.MouseButton1Click)
							end
						end)
						pcall(function()
							local vim = game:GetService("VirtualInputManager")
							local p, sz = d.AbsolutePosition, d.AbsoluteSize
							local x, y = p.X + sz.X / 2, p.Y + sz.Y / 2
							vim:SendMouseButtonEvent(x, y, 0, true, game, 1)
							task.wait(0.05)
							vim:SendMouseButtonEvent(x, y, 0, false, game, 1)
						end)
					end
				end
			end
		end
		local function rejoinNow()
			if busy or Flags.AutoRejoin == false then return end
			busy = true
			task.spawn(function()
				task.wait(2)
				for tryN = 1, 60 do
					if Lib.Gui == nil or Lib.Gui.Parent == nil then break end
					-- the first tries go back to the same server (same job id); when it is gone, any server
					if tryN <= 2 then
						pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP) end)
					else
						pcall(function() TeleportService:Teleport(game.PlaceId, LP) end)
					end
					pcall(pressReconnect)
					task.wait(10)
				end
				busy = false
			end)
		end
		pcall(function()
			gs.ErrorMessageChanged:Connect(function()
				if gs:GetErrorMessage() ~= "" then rejoinNow() end
			end)
		end)
		pcall(function()
			local po = game:GetService("CoreGui").RobloxPromptGui.promptOverlay
			po.ChildAdded:Connect(function(c)
				if c.Name == "ErrorPrompt" then rejoinNow() end
			end)
		end)
		task.spawn(function()
			while not (Lib.Gui == nil or Lib.Gui.Parent == nil) do
				task.wait(2)
				local shown = false
				pcall(function()
					if gs:GetErrorMessage() ~= "" then shown = true end
					local po = game:GetService("CoreGui").RobloxPromptGui.promptOverlay
					if po:FindFirstChild("ErrorPrompt") then shown = true end
				end)
				if shown then rejoinNow() end
			end
		end)
	end

	-- ---- Camera and movement ---------------------------------------------------------
	tMisc = NT.Local
	tMisc:Section("Camera And Noclip")
	tMisc:Toggle("NoclipOn", "Noclip", "Walk through walls and objects", false, nil, IC.layers)
	do
		-- the list of body parts is rebuilt twice a second, not scanned every physics step
		local ncParts, ncAt, ncChar = {}, 0, nil
		RunSvc.Stepped:Connect(function()
			if Flags.NoclipOn ~= true then return end
			local c = LP.Character
			if not c then return end
			local now = os.clock()
			if c ~= ncChar or now - ncAt > 0.5 then
				ncChar, ncAt, ncParts = c, now, {}
				for _, d in ipairs(c:GetDescendants()) do
					if d:IsA("BasePart") then ncParts[#ncParts + 1] = d end
				end
			end
			for i = 1, #ncParts do
				local p = ncParts[i]
				if p.CanCollide then p.CanCollide = false end
			end
		end)
	end
	tMisc:Toggle("FovOn", "Custom Field Of View", "Changes how wide the camera sees", false, nil, IC.eye)
	tMisc:Slider("FovVal", "Field Of View", "Camera field of view in degrees", 40, 120, 70, 1)
	RunSvc.RenderStepped:Connect(function()
		if Flags.FovOn == true and WS.CurrentCamera then WS.CurrentCamera.FieldOfView = Flags.FovVal or 70 end
	end)

	-- ---- ESP ---------------------------------------------------------------------------
	tMisc = NT.Visual
	tMisc:Section("ESP")
	tMisc:Toggle("EspPlayers", "Player ESP", "Shows the name and distance of other players through walls", false, nil, IC.users)
	tMisc:Toggle("EspFruits", "Fruit ESP", "Shows fruits lying on the ground through walls", false, nil, IC.heart)
	tMisc:Toggle("EspChests", "Chest ESP", "Shows chests through walls", false, nil, IC.star)
	local function tagFor(part, key, text, color, model)
		local g = part:FindFirstChild(key)
		if not g then
			g = Instance.new("BillboardGui")
			g.Name = key
			g.AlwaysOnTop = true
			g.LightInfluence = 0
			g.MaxDistance = math.huge
			g.Size = UDim2.fromOffset(150, 38)
			g.StudsOffset = Vector3.new(0, 3.2, 0)
			local f = Instance.new("Frame")
			f.Name = "F"
			f.Size = UDim2.fromScale(1, 1)
			f.BackgroundColor3 = Color3.fromRGB(12, 12, 18)
			f.BackgroundTransparency = 0.25
			f.BorderSizePixel = 0
			f.Parent = g
			local uc = Instance.new("UICorner")
			uc.CornerRadius = UDim.new(0, 8)
			uc.Parent = f
			local us = Instance.new("UIStroke")
			us.Name = "S"
			us.Thickness = 1.6
			us.Parent = f
			local t = Instance.new("TextLabel")
			t.Name = "T"
			t.Size = UDim2.fromScale(1, 1)
			t.BackgroundTransparency = 1
			t.Font = Enum.Font.GothamBold
			t.TextSize = 13
			t.TextWrapped = true
			t.TextStrokeTransparency = 0.5
			t.Parent = f
			g.Parent = part
		end
		g.F.T.Text = text
		g.F.T.TextColor3 = color
		g.F.S.Color = color
		local hl = model and model:FindFirstChild(key .. "H")
		if model and not hl then
			hl = Instance.new("Highlight")
			hl.Name = key .. "H"
			hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			hl.FillTransparency = 0.78
			hl.OutlineTransparency = 0
			hl.Adornee = model
			hl.Parent = model
		end
		if hl then
			hl.FillColor = color
			hl.OutlineColor = color
		end
	end
	local function clearTags(key)
		for _, d in ipairs(WS:GetDescendants()) do
			if (d.Name == key and d:IsA("BillboardGui")) or (d.Name == key .. "H" and d:IsA("Highlight")) then d:Destroy() end
		end
	end
	local espWas = {}
	task.spawn(function()
		while alive() do
			pcall(function()
				local root = charParts()
				local function dist(p) return root and math.floor((p.Position - root.Position).Magnitude) or 0 end
				if Flags.EspPlayers == true then
					espWas.p = true
					for _, pl in ipairs(game:GetService("Players"):GetPlayers()) do
						local c = pl ~= LP and pl.Character
						local hrp = c and c:FindFirstChild("HumanoidRootPart")
						if hrp then
							local hm = c:FindFirstChildOfClass("Humanoid")
							local hp = hm and hm.MaxHealth > 0 and math.floor(hm.Health / hm.MaxHealth * 100) or 0
							tagFor(hrp, "MoonEspP", pl.DisplayName .. "\n" .. dist(hrp) .. " studs  |  " .. hp .. "%", Color3.fromRGB(255, 96, 96), c)
						end
					end
				elseif espWas.p then espWas.p = false clearTags("MoonEspP") end
				if Flags.EspFruits == true then
					espWas.f = true
					for _, t in ipairs(WS:GetChildren()) do
						if t:IsA("Tool") and string.find(t.Name, "Fruit") then
							local h = t:FindFirstChild("Handle")
							if h then tagFor(h, "MoonEspF", t.Name .. "\n" .. dist(h) .. " studs", Color3.fromRGB(110, 255, 150), t) end
						end
					end
				elseif espWas.f then espWas.f = false clearTags("MoonEspF") end
				if Flags.EspChests == true then
					espWas.c = true
					local CS2 = game:GetService("CollectionService")
					for _, c in ipairs(CS2:GetTagged("_ChestTagged")) do
						local pp = c:IsA("BasePart") and c or c:FindFirstChildWhichIsA("BasePart", true)
						if pp then tagFor(pp, "MoonEspC", "Chest\n" .. dist(pp) .. " studs", Color3.fromRGB(255, 214, 80), c) end
					end
				elseif espWas.c then espWas.c = false clearTags("MoonEspC") end
			end)
			task.wait(0.25)
		end
	end)

	-- ---- Island teleport ---------------------------------------------------------------
	tMisc = NT.Tele
	tMisc:Section("Island Teleport")
	-- the real islands of the game (fixed list: the spot of the main quest NPC of each island, so it works even when the island is not loaded)
	local REAL = E.RealIslands
	local seaIs = REAL[E.Sea] or REAL[3]
	local islandNames, islandPos = {}, {}
	for _, it in ipairs(seaIs) do
		islandNames[#islandNames + 1] = it[1]
		islandPos[it[1]] = it[2]
	end
	tMisc:Dropdown("IslandPick", "Island", "Real islands of this sea", islandNames, islandNames[1])
	local islandRun = 0
	tMisc:Toggle("IslandGo", "Go To Island", "Travels to the selected island (tween, or the Gravity TP when it is on) and turns itself off when you arrive. Turn it off to cancel", false, function(on)
		islandRun = islandRun + 1
		local tok = islandRun
		if not on then
			if E.Force and E.Current and E.Current() == nil then E.Force = false end
			pcall(E.TweenCancel)
			return
		end
		local pos = islandPos[Flags.IslandPick or ""]
		if not pos then
			note("Pick an island first", 3)
			pcall(function() Lib.Controls.IslandGo.set(false) end)
			return
		end
		task.spawn(function()
			local was = E.Force
			E.Force = true
			local t0 = os.clock()
			while alive() and tok == islandRun and Flags.IslandGo == true and os.clock() - t0 < 600 do
				local root = charParts()
				if root and (root.Position - pos).Magnitude < 60 then break end
				pcall(E.Tp, CFrame.new(pos + Vector3.new(0, 4, 0)), true)   -- true: a trip that surely goes to another place, so the Gravity TP is used like in the farms
				task.wait(0.25)
			end
			if tok == islandRun then
				E.Force = was
				Flags.IslandGo = false
				pcall(function() Lib.Controls.IslandGo.set(false) end)
				note("Island trip finished", 3)
			end
		end)
	end, IC.link)

	-- ---- Sea 1 / Sea 2 / Sea 3 tabs: travel to the sea + go to any island of it ---------------
	for n = 1, 3 do
		local t = NT["Sea" .. n]
		local names, poss = {}, {}
		for _, it in ipairs(E.RealIslands[n] or {}) do
			names[#names + 1] = it[1]
			poss[it[1]] = it[2]
		end
		local label = n == 1 and "First" or (n == 2 and "Second" or "Third")
		t:Section("Sea " .. n)
		local here = t:Info("You are in", "Current sea")
		task.spawn(function()
			while alive() do
				pcall(function() here.Set(E.Sea == n and ("Sea " .. n .. " (this sea)") or ("Sea " .. tostring(E.Sea) .. " - not this sea")) end)
				task.wait(2)
			end
		end)
		t:Button("Go To " .. label .. " Sea", "Travels to the " .. label .. " Sea", function() invoke(n == 2 and "TravelDressrosa" or (n == 3 and "TravelZou" or "TravelMain")) end, IC.link)
		if n == 3 then
			t:Section("Bones")
			t:Toggle("BonesBuy", "Auto Buy Bones", "Keeps sending the Bones buy remote (Bones, Buy, 1, 1) over and over while it is on", false, nil, IC.layers)
		end
	end

	-- Auto Buy Bones: the buy remote goes out again and again while the toggle is on
	bg("BonesBuy", 1, function() invoke("Bones", "Buy", 1, 1) end)

	-- ---- Screen and performance ---------------------------------------------------------
	tMisc = NT.Visual
	tMisc:Section("Screen and Performance")
	tMisc:Toggle("WhiteScreen", "White Screen", "Turns off 3D rendering to save CPU and GPU while farming", false, function(on)
		pcall(function() RunSvc:Set3dRenderingEnabled(not on) end)
	end, IC.monitor)
	tMisc:Toggle("LockFps", "Lock FPS", "Limits the frame rate to save resources", false, function(on)
		pcall(function() if setfpscap then setfpscap(on and (Flags.FpsCap or 30) or 999) end end)
	end, IC.gauge)
	tMisc:Slider("FpsCap", "FPS Limit", "Frame rate used by Lock FPS", 10, 120, 30, 5, function(v)
		if Flags.LockFps == true then pcall(function() if setfpscap then setfpscap(v) end end) end
	end)
	tMisc:Toggle("HideDamage", "Hide Notifications", "Hides the earned-money and exp pop ups on the left of the screen", false, nil, IC.eye)
	task.spawn(function()
		while alive() do
			if Flags.HideDamage == true then
				pcall(function()
					for _, g in ipairs(LP.PlayerGui:GetChildren()) do
						if g.Name == "Notifications" and g:IsA("ScreenGui") then g.Enabled = false end
					end
				end)
			end
			task.wait(1)
		end
	end)
end

-- ============================================================================
--  STACK FARM, MASTERY FARM, KITSUNE ISLAND, MIRAGE ISLAND
-- ============================================================================
do
	local CS = game:GetService("CollectionService")
	local function sea3() return E.Sea == 3 end
	local function myHum() local c = LP.Character return c and c:FindFirstChildOfClass("Humanoid") end
	local function pressKey(k)
		pcall(function()
			VIM:SendKeyEvent(true, Enum.KeyCode[k], false, game)
			task.wait(0.06)
			VIM:SendKeyEvent(false, Enum.KeyCode[k], false, game)
		end)
	end
	local function touch(part)
		local root = myRoot()
		if root and part and firetouchinterest then
			pcall(function() firetouchinterest(root, part, 0) task.wait() firetouchinterest(root, part, 1) end)
		end
	end
	local function trigger(o)
		if not o then return end
		if o:IsA("ProximityPrompt") and fireproximityprompt then pcall(fireproximityprompt, o)
		elseif o:IsA("ClickDetector") and fireclickdetector then pcall(fireclickdetector, o) end
	end

	-- ------------------------------------------------------------ chest farm
	local function chests()
		local out, seen = {}, {}
		local function add(c)
			if seen[c] then return end
			seen[c] = true
			local pp = c:IsA("BasePart") and c or (c:IsA("Model") and (c.PrimaryPart or c:FindFirstChildWhichIsA("BasePart", true)))
			if pp and pp.Parent then out[#out + 1] = pp end
		end
		pcall(function() for _, c in ipairs(CS:GetTagged("_ChestTagged")) do add(c) end end)
		local folder = WS:FindFirstChild("ChestModels")
		if folder then for _, c in ipairs(folder:GetChildren()) do add(c) end end
		for _, c in ipairs(WS:GetChildren()) do
			if string.match(c.Name, "^Chest%d") then add(c) end
		end
		return out
	end
	local CH = { n = 0, bl = setmetatable({}, { __mode = "k" }), cur = nil, since = 0, touchAt = nil, tour = nil, tourI = 1, tourAt = 0, dwell = nil, restUntil = 0 }
	local function chestsFree()
		local out = {}
		for _, p in ipairs(chests()) do
			if (CH.bl[p] or 0) <= os.clock() then out[#out + 1] = p end
		end
		return out
	end
	local function tourBuild(from)
		local list = {}
		local map = WS:FindFirstChild("Map")
		if map then
			for _, m in ipairs(map:GetChildren()) do
				if m:IsA("Model") then
					local ok, sz = pcall(function() return m:GetExtentsSize() end)
					local ok2, cf = pcall(function() return m:GetPivot() end)
					local nm = string.lower(m.Name)
					local bad = string.find(nm, "water", 1, true) or string.find(nm, "ocean", 1, true) or string.find(nm, "sea", 1, true) or string.find(nm, "fog", 1, true)
						or string.find(nm, "border", 1, true) or string.find(nm, "barrier", 1, true) or string.find(nm, "boundary", 1, true) or string.find(nm, "skybox", 1, true)
					if ok and ok2 and sz.Magnitude > 150 and not bad and cf.Position.Y > 3 then list[#list + 1] = cf.Position end
				end
			end
		end
		local out, cur = {}, from
		while #list > 0 do
			local bi, bd = 1, math.huge
			for i, pt in ipairs(list) do
				local d = (pt - cur).Magnitude
				if d < bd then bi, bd = i, d end
			end
			cur = table.remove(list, bi)
			out[#out + 1] = cur
		end
		return out
	end
	E.HasWork.ChestFarm = function() return true end
	local function chestStep()
		local root = myRoot()
		if not root then return false end
		if CH.cur then
			local gone = not CH.cur.Parent or not CH.cur:IsDescendantOf(WS)
			if gone then
				CH.n = CH.n + 1
				CH.cur, CH.touchAt = nil, nil
			elseif CH.touchAt and os.clock() - CH.touchAt > 1.2 then
				CH.n = CH.n + 1
				CH.bl[CH.cur] = os.clock() + 600
				CH.cur, CH.touchAt = nil, nil
			elseif os.clock() - CH.since > 25 then
				CH.bl[CH.cur] = os.clock() + 120
				CH.cur, CH.touchAt = nil, nil
			end
		end
		if not CH.cur then
			local best, bd
			for _, p in ipairs(chestsFree()) do
				local d = (p.Position - root.Position).Magnitude
				if not bd or d < bd then best, bd = p, d end
			end
			if best then
				CH.cur, CH.since, CH.dwell = best, os.clock(), nil
			else
				if os.clock() >= CH.restUntil then
					if not CH.tour then CH.tour, CH.tourI, CH.tourAt, CH.dwell = tourBuild(root.Position), 1, os.clock(), nil end
					local tgt = CH.tour[CH.tourI]
					if tgt then
						say(string.format("Searching chests: island %d/%d (%d collected)", CH.tourI, #CH.tour, CH.n))
						local goal = tgt + Vector3.new(0, 90, 0)
						if (root.Position - goal).Magnitude > 60 and os.clock() - CH.tourAt < 40 then
							E.Tp(CFrame.new(goal))
							return true
						end
						CH.dwell = CH.dwell or (os.clock() + 1.5)
						if os.clock() < CH.dwell then return true end
						CH.tourI, CH.tourAt, CH.dwell = CH.tourI + 1, os.clock(), nil
						return true
					end
					CH.tour, CH.restUntil = nil, os.clock() + 20
				end
				say("No chests left (" .. CH.n .. " collected)")
				return false
			end
		end
		say("Collecting chest (" .. CH.n .. " collected)")
		local part = CH.cur
		if (root.Position - part.Position).Magnitude > 12 then
			CH.touchAt = nil
			E.Tp(CFrame.new(part.Position + Vector3.new(0, 3, 0)))
		else
			pcall(function()
				root.CFrame = part.CFrame
				root.AssemblyLinearVelocity = Vector3.zero
			end)
			touch(part)
			for _, d in ipairs(part.Parent and part.Parent:GetDescendants() or {}) do
				if d:IsA("ProximityPrompt") or d:IsA("ClickDetector") then trigger(d) end
			end
			CH.touchAt = CH.touchAt or os.clock()
			task.wait(0.15)
		end
		return true
	end
	genv.MoonChestStep = chestStep
	loop("ChestFarm", chestStep, 0.1)

	-- ------------------------------------------------------------ mastery farm
	local masteryFinish = false
	local aimTarget, aimUntil = nil, 0
	pcall(function()
		RunService:UnbindFromRenderStep("MoonMasteryAim")
	end)
	pcall(function()
		RunService:BindToRenderStep("MoonMasteryAim", Enum.RenderPriority.Camera.Value + 1, function()
			if not aimTarget or os.clock() > aimUntil then return end
			local hrp = aimTarget:IsA("BasePart") and aimTarget or aimTarget:FindFirstChild("HumanoidRootPart")
			local cam = WS.CurrentCamera
			if not hrp or not cam then return end
			cam.CFrame = CFrame.lookAt(cam.CFrame.Position, hrp.Position)
			local vp = cam.ViewportSize
			pcall(function() VIM:SendMouseMoveEvent(vp.X / 2, vp.Y / 2, game) end)
		end)
	end)
	local function aimAt(mob, secs)
		aimTarget, aimUntil = mob, os.clock() + (secs or 0.4)
	end
	E.AimAt = aimAt
	-- skills of the fruit send the point they aim at to the server: while the mastery farm aims, that point is the enemy (with a small lead for a moving one)
	pcall(function()
		local mt = getrawmetatable(game)
		setreadonly(mt, false)
		local old = mt.__namecall
		mt.__namecall = newcclosure(function(self, ...)
			local m = getnamecallmethod()
			if (m == "FireServer" or m == "InvokeServer") and aimTarget and os.clock() <= aimUntil and E.Owns("Mastery") then
				local a = table.pack(...)
				if typeof(a[1]) == "Vector3" then
					local hrp = aimTarget:IsA("BasePart") and aimTarget or aimTarget:FindFirstChild("HumanoidRootPart")
					if hrp then
						a[1] = hrp.Position + hrp.AssemblyLinearVelocity * 0.1
						return old(self, table.unpack(a, 1, a.n))
					end
				end
			end
			return old(self, ...)
		end)
		setreadonly(mt, true)
	end)
	local prevOverride = E.WeaponOverride
	E.WeaponOverride = function()
		if E.Owns("Mastery") then
			if Flags.MasteryFinish == true and not masteryFinish then return Flags.MasteryDmgWeapon or "Melee" end
			return Flags.MasteryWeapon or "Fruit"
		end
		return prevOverride and prevOverride() or nil
	end
	local masterySkip = {}
	-- mobs that the damage weapon kills in one cycle: for them the fruit is used from the start (the enemy never stops at the chosen health)
	local mastOne = {}
	local mastHitAt = 0
	local prevBlock, prevFilter = E.AtkBlock, E.AtkFilter
	local mastTarget = nil
	local function mastPct(h) return h.MaxHealth > 0 and (h.Health / h.MaxHealth * 100) or 100 end
	-- an enemy at or below the chosen health is never hit by the damage weapon: only the fruit finishes it
	E.AtkFilter = function(m, hum)
		if E.Owns("Mastery") and Flags.MasteryFinish == true and hum and mastPct(hum) <= (Flags.MasteryFinishHP or 25) then return true end
		return prevFilter and prevFilter(m, hum) or false
	end
	E.AtkBlock = function()
		if E.Owns("Mastery") and Flags.MasteryFinish == true and not masteryFinish then
			-- close to the chosen health the damage weapon goes one cycle at a time, so the loop can see the health before the enemy dies
			local th = mastTarget and mastTarget:FindFirstChild("Humanoid")
			if th and mastPct(th) <= (Flags.MasteryFinishHP or 25) + 30 then
				local now = os.clock()
				if now - mastHitAt < 0.25 then return true end
				mastHitAt = now
			end
			return false
		end
		return prevBlock and prevBlock() or false
	end
	-- a skill is ready when its title in the skill bar is white (no cooldown)
	local function skillReady(key)
		local ch = LP.Character
		local t = ch and ch:FindFirstChildOfClass("Tool")
		if not t then return false end
		local ok, ready = pcall(function()
			local main = LP.PlayerGui:FindFirstChild("Main")
			local sk = main and main:FindFirstChild("Skills")
			local g = (sk and sk:FindFirstChild(t.Name)) or (main and main:FindFirstChild(t.Name))
			local f = g and g:FindFirstChild(key)
			local title = f and f:FindFirstChild("Title")
			if not title then return true end
			return title.TextColor3 == Color3.new(1, 1, 1)
		end)
		return not ok or ready == true
	end
	local skillAt = 0
	local mastEqAt = 0
	-- is the item that should be in the hand really in the hand
	local function heldIsWanted()
		local want = E.WeaponNow()
		if not want or want == "" then return true end
		local ch = LP.Character
		local t = ch and ch:FindFirstChildOfClass("Tool")
		if not t then return false end
		if string.sub(want, 1, 1) == "@" then return t.Name == string.sub(want, 2) end
		if want == "Fruit" then return t.ToolTip == "Blox Fruit" end
		return t:GetAttribute("WeaponType") == want or t.ToolTip == want
	end
	loop("Mastery", function()
		local root = myRoot()
		local en = WS:FindFirstChild("Enemies")
		if not root or not en then return end
		local best, bd
		local lowBest, lowD
		for _, m in ipairs(en:GetChildren()) do
			if not (masterySkip[m] and masterySkip[m] > os.clock()) then
				local h, r = m:FindFirstChild("Humanoid"), m:FindFirstChild("HumanoidRootPart")
				if h and r and h.Health > 0 and not m:GetAttribute("IsBoat") then
					local d = (r.Position - root.Position).Magnitude
					if d < 2500 and (not bd or d < bd) then best, bd = m, d end
					-- an enemy that is already at the chosen health only waits for the fruit: it goes first
					if Flags.MasteryFinish == true and d < 2500 and mastPct(h) <= (Flags.MasteryFinishHP or 25) and (not lowD or d < lowD) then lowBest, lowD = m, d end
				end
			end
		end
		if lowBest then best = lowBest end
		if not best then say("Mastery: no enemies near you") task.wait(0.5) return end
		mastTarget = best
		masteryFinish = Flags.MasteryFinish == true and mastOne[best.Name] == true
		local reached = false
		say("Mastery farm: " .. best.Name .. " (" .. tostring(Flags.MasteryWeapon or "Fruit") .. ")")
		local lastHp, lastChange = nil, os.clock()
		repeat
			task.wait()
			local hrp = best:FindFirstChild("HumanoidRootPart")
			local h = best:FindFirstChild("Humanoid")
			if best.Parent and hrp then
				local p = hrp.Position
				local stand = CFrame.new(p.X, p.Y + (Flags.Height or 15), p.Z)
				E.Kill(best, CFrame.lookAt(stand.Position, p))
			end
			-- hold the right item at every moment: the damage weapon first, the fruit once the enemy is at the chosen health
			if os.clock() - mastEqAt > 0.25 then
				mastEqAt = os.clock()
				pcall(E.Equip, E.WeaponNow())
			end
			if h then
				if lastHp ~= h.Health then lastHp, lastChange = h.Health, os.clock() end
				local pct = h.MaxHealth > 0 and (h.Health / h.MaxHealth * 100) or 100
				local finishing = true
				if Flags.MasteryFinish == true then
					masteryFinish = mastOne[best.Name] == true or pct <= (Flags.MasteryFinishHP or 25)
					if pct <= (Flags.MasteryFinishHP or 25) then reached = true end
					finishing = masteryFinish
					if masteryFinish then say("Mastery farm: finishing " .. best.Name .. " with the fruit") end
				else
					masteryFinish = false
				end
				if Flags.MasterySkills ~= false and finishing and pct <= (Flags.MasteryHP or 100) and os.clock() - skillAt > (Flags.MasteryGap or 2) * 0.15 then
					-- the skills only go out after the fruit is really in the hand (it used to press the keys before the item was equipped)
					local tEq = os.clock()
					while not heldIsWanted() and os.clock() - tEq < 1.2 and best.Parent do
						pcall(E.Equip, E.WeaponNow())
						task.wait(0.08)
					end
					skillAt = os.clock()
					if not (Flags.MKeyZ == true or Flags.MKeyX == true or Flags.MKeyC == true or Flags.MKeyV == true) then
						-- no skill chosen: the fruit hits with its normal click
						pcall(function() local tl = LP.Character and LP.Character:FindFirstChildOfClass("Tool") if tl then tl:Activate() end end)
					end
					for _, k in ipairs({ "Z", "X", "C", "V" }) do
						if Flags["MKey" .. k] == true and best.Parent and skillReady(k) then
							aimAt(best, 0.45)
							task.wait(0.08)
							pressKey(k)
							task.wait(0.25)
						end
					end
				end
			end
			if os.clock() - lastChange > 6 then masterySkip[best] = os.clock() + 15 break end
		until not E.Owns("Mastery") or not best.Parent or not best:FindFirstChild("Humanoid") or best.Humanoid.Health <= 0
		if Flags.MasteryFinish == true and not reached and not mastOne[best.Name] and (not best.Parent or not best:FindFirstChild("Humanoid") or best.Humanoid.Health <= 0) then
			mastOne[best.Name] = true   -- died before the chosen health: the next ones of this kind get the fruit from the start
			say("Mastery farm: " .. best.Name .. " dies too fast, using the fruit from the start")
		end
		masteryFinish = false
		mastTarget = nil
	end)

	tMast:Section("Mastery Farm")
	tMast:Toggle("Mastery", "Auto Farm Mastery", "Kills the nearest enemies with the weapon below to level its mastery", false, nil, IC.star)
	tMast:Dropdown("MasteryWeapon", "Mastery Weapon", "Weapon held while farming mastery", { "Fruit", "Sword", "Gun", "Melee" }, "Fruit")
	tMast:Toggle("SwordMastery", "Auto Mastery Boss", "Goes to Sea 2 and kills the Cursed Captain with the item below, changing server when he is not there", false, function(on)
		if on and Lib.Controls.Tushita then Lib.Controls.Tushita.set(false) end
	end, IC.swords)
	tMast:Dropdown("MasteryBossItem", "Boss Mastery Item", "Item used by Auto Mastery Boss", { "Sword", "Fruit", "Melee", "Gun" }, "Sword")
	E.SwordMasteryRow = tMast:Info("Boss Mastery status", "What it is doing")
	tMast:Section("Finish With Fruit")
	tMast:Toggle("MasteryFinish", "Finish With Fruit", "Hits the enemy with the weapon below until it reaches the chosen health, then switches to the fruit and uses the skills to finish it", false, nil, IC.star)
	tMast:Dropdown("MasteryDmgWeapon", "Damage Weapon", "Weapon used to bring the enemy down to the chosen health", { "Melee", "Sword", "Gun" }, "Melee")
	tMast:Slider("MasteryFinishHP", "Finish At Enemy Health %", "The fruit takes over when the enemy is at this health percent or lower", 5, 95, 25, 5)
	tMast:Section("Skills")
	tMast:Toggle("MasterySkills", "Use Skills", "Presses the skill keys below while fighting", true, nil, IC.keyboard)
	tMast:Toggle("MKeyZ", "Skill Z", "Uses the Z skill", true, nil, IC.keyboard)
	tMast:Toggle("MKeyX", "Skill X", "Uses the X skill", true, nil, IC.keyboard)
	tMast:Toggle("MKeyC", "Skill C", "Uses the C skill", true, nil, IC.keyboard)
	tMast:Toggle("MKeyV", "Skill V", "Uses the V skill", false, nil, IC.keyboard)
	tMast:Slider("MasteryHP", "Use Skills Below Enemy Health", "Skills are only used when the enemy has this much health or less (100 = always)", 10, 100, 100, 5)
	tMast:Slider("MasteryGap", "Skill Delay", "Seconds between each round of skills", 1, 8, 2, 1)

	-- ------------------------------------------------------------ island finders (Mirage / Kitsune)
	local function mapChild(name)
		local m = WS:FindFirstChild("Map")
		return m and m:FindFirstChild(name)
	end
	local function mirage() return mapChild("MysticIsland") end
	local function kitsune()
		local k = mapChild("KitsuneIsland")
		if k and (k:FindFirstChild("ShrineDialogPart") or k:FindFirstChild("ShrineInactive") or k:FindFirstChild("ShrineActive")) then return k end
	end
	local function islandPos(isl)
		local ok, cf, size = pcall(function() return isl:GetBoundingBox() end)
		if ok and cf then return cf.Position, math.max(size.X, size.Z) / 2 end
		local p = isl:FindFirstChildWhichIsA("BasePart", true)
		return p and p.Position, 400
	end
	-- sails outwards through the zones with the selected boat until the island exists
	local function searchSea(boatName, zoneLimit)
		local prev = Flags.SeaBoat
		if boatName then Flags.SeaBoat = boatName end
		local okB = ensureBoat()
		Flags.SeaBoat = prev
		if not okB then return "Getting a boat" end
		if not boardBoat() then return "Boarding the boat" end
		local root = myRoot()
		if not root then return "Waiting" end
		local tgt = ZONES[zoneLimit or 7]
		if not zoneLimit then
			tgt = ZONES[7]
			for i = 1, 6 do
				if root.Position.X > ZONES[i].X + 400 then tgt = ZONES[i] break end
			end
		end
		Sail.wp = tgt
		return "Sailing to find the island"
	end
	local function goNear(isl, then_)
		local pos, rad = islandPos(isl)
		if not pos then return end
		local root = myRoot()
		if not root then return end
		local flat = (Vector3.new(pos.X, 0, pos.Z) - Vector3.new(root.Position.X, 0, root.Position.Z)).Magnitude
		local hum = myHum()
		if hum and hum.SeatPart and flat > rad + 250 then
			Sail.wp = Vector3.new(pos.X, root.Position.Y, pos.Z)
			return "Sailing to the island"
		end
		Sail.wp = nil
		if hum and hum.SeatPart then
			local sp = hum.SeatPart
			pcall(function() hum.Sit = false end)
			pcall(function()
				for _, d in ipairs(sp:GetDescendants()) do
					if (d:IsA("Weld") or d:IsA("WeldConstraint")) and (d.Name == "SeatWeld" or d.Part1 == root or d.Part0 == root) then d:Destroy() end
				end
			end)
			pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end)
		end
		return then_ and then_(pos, rad) or "At the island"
	end

	-- ---- Mirage Island
	local TEMPLE = Vector3.new(28286, 14897, 103)
	local gearTouches, leverDone, moonAt = 0, false, 0
	local function findGear(isl)
		local best, bd
		local root = myRoot()
		for _, d in ipairs(isl:GetDescendants()) do
			if d:IsA("BasePart") and d.Material == Enum.Material.Neon and (string.find(string.lower(d.Name), "gear", 1, true) or d:IsA("MeshPart")) then
				local dist = root and (d.Position - root.Position).Magnitude or 0
				if not bd or dist < bd then best, bd = d, dist end
			end
		end
		return best
	end
	local mirStatus
	local function mirageStep()
		if not sea3() then mirStatus.Set("Only works in Sea 3", Lib.C.warn) return end
		local isl = mirage()
		if not isl then
			gearTouches, leverDone = 0, false
			mirStatus.Set("Not found: sailing", Lib.C.warn)
			say("Mirage: " .. searchSea(Flags.MirageBoat or "Beast Hunter", nil))
			return
		end
		mirStatus.Set("Found", Lib.C.good)
		local msg = goNear(isl, function(pos)
			if Flags.MirageTP ~= false and (myRoot().Position - pos).Magnitude > 700 then
				local hum = myHum()
				if hum and hum.SeatPart then Sail.wp = nil end
				E.TpFar(CFrame.new(pos + Vector3.new(0, 200, 0)))
			end
			if Flags.MirageGear == true and not leverDone then
				local gear = (gearTouches < 6) and findGear(isl)
				if gear then
					E.Tp(CFrame.new(gear.Position + Vector3.new(0, 3, 0)))
					touch(gear)
					trigger(gear:FindFirstChildWhichIsA("ProximityPrompt", true) or gear:FindFirstChildWhichIsA("ClickDetector", true))
					gearTouches = gearTouches + 1
					return "Getting the Blue Gear"
				end
				if gearTouches == 0 then
					local lt = game:GetService("Lighting").ClockTime
					if lt >= 18 or lt <= 5 then
						pcall(function()
							local cam = WS.CurrentCamera
							local dir = game:GetService("Lighting"):GetMoonDirection()
							cam.CFrame = CFrame.lookAt(cam.CFrame.Position, cam.CFrame.Position + dir * 1000)
						end)
						if os.clock() - moonAt > 1.5 then moonAt = os.clock() pressKey("T") end
						return "Looking at the moon"
					end
					return "Waiting for the night"
				end
				if Flags.MirageLever == true then
					E.Tp(CFrame.new(TEMPLE + Vector3.new(0, 5, 0)))
					local root = myRoot()
					for _, d in ipairs(WS:GetDescendants()) do
						if (d:IsA("ProximityPrompt") or d:IsA("ClickDetector")) and d.Parent and d.Parent:IsA("BasePart") then
							local nm = string.lower(d.Parent.Name .. " " .. (d:IsA("ProximityPrompt") and tostring(d.ActionText) or ""))
							if root and (d.Parent.Position - root.Position).Magnitude < 200 and (string.find(nm, "lever", 1, true) or string.find(nm, "pull", 1, true)) then
								E.Tp(CFrame.new(d.Parent.Position + Vector3.new(0, 4, 4)))
								task.wait(0.3)
								trigger(d)
								leverDone = true
								return "Lever pulled"
							end
						end
					end
					return "Looking for the lever"
				end
			end
			return "Island found"
		end)
		say("Mirage: " .. tostring(msg))
	end
	loop("MirageFind", mirageStep, 0.3)

	tMirage:Section("Mirage Island")
	tMirage:Toggle("MirageFind", "Auto Find Mirage Island", "Buys a boat and sails every zone until Mirage Island spawns (Sea 3)", false, nil, IC.wifi)
	tMirage:Dropdown("MirageBoat", "Select Boat", "Boat bought at the dealer", { "Beast Hunter", "Guardian", "Lantern", "Sleigh", "Brigade", "Grand Brigade" }, "Beast Hunter")
	tMirage:Toggle("MirageTP", "Fly To Island When Found", "Goes over the island as soon as it appears", true, nil, IC.rocket)
	tMirage:Slider("MirageSpeed", "Boat Speed", "How fast the boat sails while looking for the island", 50, 500, 250, 10, nil, IC.gauge)
	tMirage:Toggle("MirageNotify", "Notify When It Spawns", "Shows a notification when Mirage Island appears in this server", true, nil, IC.bell)
	tMirage:Section("Blue Gear")
	tMirage:Toggle("MirageGear", "Auto Blue Gear", "On the island: looks at the moon at night and touches the Blue Gear", false, nil, IC.star)
	tMirage:Toggle("MirageLever", "Pull Temple Lever", "After the gear, goes to the Temple of Time and pulls the lever", false, nil, IC.power)
	tMirage:Section("Tools")
	tMirage:Button("Teleport To Mirage Island", "Flies above the island if it exists in this server", function()
		local isl = mirage()
		if not isl then Lib.Notify("Moon Hub", "Mirage Island is not in this server", 4) return end
		local pos = islandPos(isl)
		local root = myRoot()
		if pos and root then
			local goal = CFrame.new(pos + Vector3.new(0, 250, 0))
			if E.GravOn() and E.HasGravity() and E.GravityTry(root, goal) then return end
			root.CFrame = goal
		end
	end, IC.link)
	tMirage:Section("Status")
	mirStatus = tMirage:Info("Mirage Island", "Is it in this server")
	task.spawn(function()
		while running() do
			if not E.Owns("MirageFind") then
				local f = mirage() ~= nil
				mirStatus.Set(f and "Found" or "Not found", f and Lib.C.good or Lib.C.dim)
			end
			task.wait(2)
		end
	end)

	task.spawn(function()
		local was = false
		while running() do
			local f = mirage() ~= nil
			if f and not was and Flags.MirageNotify ~= false then Lib.Notify("Mirage Island", "Mirage Island spawned in this server", 6) end
			was = f
			task.wait(3)
		end
	end)

	-- ---- Kitsune Island
	-- the closest Azure Ember: looks at the workspace and inside the island, whatever its parts are called (Part, PrimaryPart or any part)
	local function emberPart(m)
		if m:IsA("BasePart") then return m end
		return m:FindFirstChild("Part") or (m:IsA("Model") and m.PrimaryPart) or m:FindFirstChildWhichIsA("BasePart", true)
	end
	local function emberName(n)
		n = string.lower(n)
		return n == "embertemplate" or n == "azureember" or n == "azure ember" or n == "ember"
	end
	local function ember()
		local root = myRoot()
		local best, bd = nil, math.huge
		local function consider(m)
			if emberName(m.Name) then
				local p = emberPart(m)
				if p and p.Parent then
					local d = root and (p.Position - root.Position).Magnitude or 0
					if d < bd then best, bd = p, d end
				end
			end
		end
		for _, m in ipairs(WS:GetChildren()) do consider(m) end
		local k = kitsune()
		if k then
			for _, m in ipairs(k:GetDescendants()) do consider(m) end
		end
		return best
	end
	local kitStatus, kitAct
	local kitTrading, kitPrayAt, kitSummonAt = false, 0, 0
	local function shrinePos(k)
		local s = k:FindFirstChild("ShrineInactive") or k:FindFirstChild("ShrineActive")
		if s then
			local ok, pos = pcall(function() return s:GetPivot().Position end)
			if ok then return pos end
		end
		local d = k:FindFirstChild("ShrineDialogPart")
		return d and d.Position
	end
	local function kitStep()
		if not sea3() then kitStatus.Set("Only works in Sea 3", Lib.C.warn) return end
		local k = kitsune()
		if not k then
			kitStatus.Set("Not found: sailing", Lib.C.warn)
			local r = searchSea(Flags.KitBoat or "Guardian", 6)
			kitAct.Set(r)
			say("Kitsune: " .. r)
			return
		end
		kitStatus.Set("Found", Lib.C.good)
		-- trade Azure Embers at the shrine (the pray keeps going until none are left)
		local have = itemCount("Azure Ember")
		local goal = math.max(1, Flags.KitAzure or 10)
		if Flags.KitTrade == true then
			if not kitTrading and have >= goal then kitTrading = true
			elseif kitTrading and have < 1 then kitTrading = false end
		else
			kitTrading = false
		end
		local sp = shrinePos(k)
		if kitTrading and sp then
			local root = myRoot()
			if root and (root.Position - sp).Magnitude > 12 then
				kitAct.Set("Going to the shrine to trade")
				E.Tp(CFrame.new(sp + Vector3.new(0, 3, 0)))
				return
			end
			kitAct.Set("Trading Azure Ember (" .. tostring(have) .. " left)")
			if os.clock() - kitPrayAt > 5 then
				kitPrayAt = os.clock()
				local r = netRemote("RF/KitsuneStatuePray")
				if r then pcall(function() r:InvokeServer() end) end
			end
			return
		end
		if Flags.KitSummon == true and sp then
			local act = false
			pcall(function() act = k.ShrineDialogPart.ProximityPrompt.Enabled end)
			if act then
				local root = myRoot()
				if root and (root.Position - sp).Magnitude > 10 then
					kitAct.Set("Going to the shrine")
					E.Tp(CFrame.new(sp + Vector3.new(0, 3, 0)))
					return
				end
				if os.clock() - kitSummonAt > 5 then
					kitSummonAt = os.clock()
					local r = netRemote("RE/TouchKitsuneStatue")
					if r then pcall(function() r:FireServer() end) end
				end
				kitAct.Set("Summoning the Soul Ember")
				return
			end
		end
		if Flags.KitEmber ~= false then
			local e = ember()
			if not e then kitAct.Set("Island found, no Azure Ember in sight") end
			if e then
				Sail.wp = nil
				kitAct.Set("Teleporting to an Azure Ember")
				local root = myRoot()
				local goal = CFrame.new(e.Position + Vector3.new(0, 2, 0))
				if root then
					local d = (root.Position - e.Position).Magnitude
					if d > 300 and E.GravOn() and E.HasGravity() and E.GravityTry(root, goal) then
						-- far away: Gravity TP
					elseif d > 300 then
						-- far and no Gravity TP: normal travel (a raw teleport this far is moved back by the server)
						pcall(E.Tp, goal)
					else
						-- close (or no Gravity): plain teleport right onto the ember
						pcall(function() E.TweenCancel() end)
						root.AssemblyLinearVelocity = Vector3.zero
						root.CFrame = goal
					end
					task.spawn(function() pcall(function() LP:RequestStreamAroundAsync(e.Position) end) end)
				end
				touch(e)
				return
			end
		end
		local r = goNear(k, function(pos)
			if Flags.KitTP ~= false and (myRoot().Position - pos).Magnitude > 500 then
				-- Kitsune Island is always reached with the Gravity TP when it is on (any distance over 300 studs)
				pcall(E.TpFar, CFrame.new(pos + Vector3.new(0, 60, 0)))
			end
			return "At the island"
		end)
		kitAct.Set(tostring(r))
		say("Kitsune: " .. tostring(r))
	end
	loop("KitFind", kitStep, 0.3)
	tKit:Section("Kitsune Island")
	tKit:Toggle("KitFind", "Auto Kitsune Island", "Buys a boat, sails to zone 6 and waits for the island, then collects Azure Embers (Sea 3)", false, nil, IC.flame)
	tKit:Dropdown("KitBoat", "Select Boat", "Boat bought at the dealer", { "Guardian", "Beast Hunter", "Lantern", "Sleigh", "Brigade", "Grand Brigade" }, "Guardian")
	tKit:Toggle("KitTP", "Fly To Island When Found", "Goes to the island as soon as it appears", true, nil, IC.rocket)
	tKit:Toggle("KitEmber", "Collect Azure Embers", "Picks up the embers that drop around the island", true, nil, IC.star)
	tKit:Slider("KitSpeed", "Boat Speed", "How fast the boat sails to zone 6 and to the island", 50, 500, 200, 10, nil, IC.gauge)
	tKit:Toggle("KitNotify", "Notify When It Spawns", "Shows a notification when Kitsune Island appears in this server", true, nil, IC.bell)
	tKit:Section("Shrine")
	tKit:Toggle("KitTrade", "Trade Azure Ember", "Goes to the shrine and trades Azure Embers once you have the amount below", false, nil, IC.refresh)
	tKit:Slider("KitAzure", "Azure Ember To Trade", "Starts trading when you have this many Azure Embers, then keeps going until none are left", 1, 50, 10, 1)
	tKit:Toggle("KitSummon", "Summon Soul Ember", "Touches the statue to start the event when the shrine is ready", false, nil, IC.flame)
	tKit:Section("Tools")
	tKit:Button("Teleport To Kitsune Island", "Flies to the island if it exists in this server", function()
		local k = kitsune()
		if not k then Lib.Notify("Moon Hub", "Kitsune Island is not in this server", 4) return end
		local pos = islandPos(k)
		local root = myRoot()
		if pos and root then
			local goal = CFrame.new(pos + Vector3.new(0, 80, 0))
			if E.GravOn() and E.HasGravity() and E.GravityTry(root, goal) then return end
			root.CFrame = goal
		end
	end, IC.link)
	tKit:Section("Status")
	kitStatus = tKit:Info("Kitsune Island", "Is it in this server")
	kitAct = tKit:Info("Doing now", "What the boat is doing")
	task.spawn(function()
		while running() do
			if not E.Owns("KitFind") then
				local f = kitsune() ~= nil
				kitStatus.Set(f and "Found" or "Not found", f and Lib.C.good or Lib.C.dim)
				pcall(function() kitAct.Set("Azure Ember: " .. tostring(itemCount("Azure Ember"))) end)
			end
			task.wait(2)
		end
	end)
	task.spawn(function()
		local was = false
		while running() do
			local f = kitsune() ~= nil
			if f and not was and Flags.KitNotify ~= false then Lib.Notify("Kitsune Island", "Kitsune Island spawned in this server", 6) end
			was = f
			task.wait(3)
		end
	end)

	;(function()
	-- ============================================================================
	--  PREMIUM: HOP BOSS API + FULLY ROUTINES
	-- ============================================================================
	local HttpService = game:GetService("HttpService")
	local TSvc = game:GetService("TeleportService")
	local APIURL = "https://api.quantumonyx.cc/api/logs/"
	local SEC, ALPH = "QnTmOnyX", "kQ9mZ2xW7nR4vB1jY6tF3hD8pL5cG0sA"
	local SEA3_PLACES = { ["7449423635"] = true, ["100117331123089"] = true }
	local HOPF = "MoonHub/Main_V2_hop.json"
	local function dstep(a, b) return (a - SEC:byte((b - 1) % #SEC + 1) - b) % 32 end
	local function decodeJob(arg)
		local s = arg:gsub("^%.", ""):gsub("%.$", "")
		local keep, cnt = {}, 0
		for i = 1, #s do
			cnt = cnt + 1
			if cnt % 5 ~= 0 then keep[#keep + 1] = s:sub(i, i) end
		end
		local s4 = table.concat(keep)
		local out, n2, n3 = {}, 1, 1
		while n2 <= #s4 do
			local a = ALPH:find(s4:sub(n2, n2), 1, true)
			local b = ALPH:find(s4:sub(n2 + 1, n2 + 1), 1, true)
			if not a or not b then return nil end
			out[#out + 1] = string.char(dstep(a - 1, n3) + dstep(b - 1, n3 + 100) * 32)
			n2, n3 = n2 + 2, n3 + 1
		end
		return table.concat(out)
	end
	local function epochOf(v)
		local n = tonumber(v)
		if n then
			if n > 1e12 then n = n / 1000 end
			return n
		end
		if type(v) == "string" then
			local ok, dt = pcall(function() return DateTime.fromIsoDate(v) end)
			if ok and dt then return dt.UnixTimestamp end
		end
	end
	-- list of { job, e, age } for one feed of the API
	local function feed(key)
		local ok, body = pcall(function() return httpBody(APIURL .. key) end)
		local ok2, data = false, nil
		if ok and body then ok2, data = pcall(function() return HttpService:JSONDecode(body) end) end
		if not ok2 or type(data) ~= "table" then data = {} end   -- Quantum down: the Moon list below still works
		local list = type(data) == "table" and (data[key] or data) or {}
		if type(list) ~= "table" or (list[1] == nil and data) then
			for _, v in pairs(data) do if type(v) == "table" and type(v[1]) == "table" then list = v break end end
		end
		local out = {}
		for _, e in ipairs(list) do
			if type(e) == "table" and type(e.jobId) == "string" and e.jobId ~= "" then
				local job = e.jobId
				if not job:match("^%x+%-%x+%-%x+%-%x+%-%x+$") then job = decodeJob(job) end
				if job and job ~= "" then
					local t = epochOf(e.timestamp or e.time or e.createdAt)
					out[#out + 1] = { job = job, e = e, age = t and (os.time() - t) or nil }
				end
			end
		end
		-- Moon Hub API (moonhubkey site, only answers to an executor with a valid key): same shape, merged with the Quantum list
		pcall(function()
			local mh = type(genv.MoonHub) == "table" and genv.MoonHub or nil
			local mkey = mh and mh.Key
			if type(mkey) ~= "string" or mkey == "" then return end
			local hw = ""
			pcall(function() hw = (gethwid and gethwid()) or "" end)
			if hw == "" then pcall(function() hw = game:GetService("RbxAnalyticsService"):GetClientId() end) end
			local base = (mh and mh.Base) or "https://moonhubkey.squareweb.app"
			local mb = httpBody(base .. "/api/hunt/" .. key .. "?key=" .. HttpService:UrlEncode(mkey) .. "&hwid=" .. HttpService:UrlEncode(tostring(hw)))
			if not mb then return end
			local okm, md = pcall(function() return HttpService:JSONDecode(mb) end)
			local ml = okm and type(md) == "table" and md[key] or nil
			if type(ml) ~= "table" then return end
			local have = {}
			for _, it in ipairs(out) do have[it.job] = true end
			for _, e in ipairs(ml) do
				if type(e) == "table" and type(e.jobId) == "string" and not have[e.jobId] then
					have[e.jobId] = true
					out[#out + 1] = { job = e.jobId, e = e, age = tonumber(e.age) }
				end
			end
		end)
		table.sort(out, function(a, b) return (a.age or 1e9) < (b.age or 1e9) end)
		return out
	end
	local function hopLoad()
		local d = { visited = {}, mark = {} }
		pcall(function()
			if isfile and isfile(HOPF) then
				local x = HttpService:JSONDecode(readfile(HOPF))
				if type(x) == "table" then d = x d.visited = d.visited or {} d.mark = d.mark or {} end
			end
		end)
		return d
	end
	local function hopSave(d)
		pcall(function()
			if not writefile then return end
			if makefolder and isfolder and not isfolder("MoonHub") then makefolder("MoonHub") end
			local keep, n = {}, 0
			for j, t in pairs(d.visited) do
				if os.time() - (tonumber(t) or 0) < 3600 and n < 300 then keep[j] = t n = n + 1 end
			end
			d.visited = keep
			writefile(HOPF, HttpService:JSONEncode(d))
		end)
	end
	local function inMark(kind, secs)
		local d = hopLoad()
		local m = d.mark
		return m and m.kind == kind and m.job == game.JobId and os.time() - (tonumber(m.at) or 0) < (secs or 1500), m
	end
	local HF = { n = 0, job = nil }
	-- joins a server by its job id: the game's own server browser for this place (a plain teleport is usually refused), TeleportService otherwise
	local function joinJob(job, place)
		task.spawn(function()
			local sb = game:GetService("ReplicatedStorage"):FindFirstChild("__ServerBrowser")
			if sb and (tonumber(place) or game.PlaceId) == game.PlaceId then
				pcall(function() sb:InvokeServer("teleport", job) end)
			else
				pcall(function() TSvc:TeleportToPlaceInstance(tonumber(place) or game.PlaceId, job, LP) end)
			end
		end)
	end
	genv.MoonJoinJob = joinJob
	-- the player count comes as "8/12" (or as separate numbers)
	local function isFull(e)
		local cur, mx = string.match(tostring(e.players or ""), "^%s*(%d+)%s*/%s*(%d+)")
		cur = tonumber(cur) or tonumber(e.players or e.playing or e.playerCount or e.playersCount)
		mx = tonumber(mx) or tonumber(e.maxPlayers or e.max or e.maxplayers) or 12
		return cur ~= nil and cur >= mx
	end
	-- each sea has more than one place id
	local SEA_OF = { ["2753915549"] = 1, ["85211729168715"] = 1, ["4442272183"] = 2, ["79091703265657"] = 2, ["7449423635"] = 3, ["100117331123089"] = 3 }
	local function sameSea(e)
		local place = tostring(e.placeId or game.PlaceId)
		return place == tostring(game.PlaceId) or (SEA_OF[place] ~= nil and SEA_OF[place] == SEA_OF[tostring(game.PlaceId)])
	end
	-- first feed entry (newest first) that is not this server, was not visited in the last 15 minutes and passes the filters
	local function nextServer(keys, opts)
		opts = opts or {}
		local d = hopLoad()
		for _, key in ipairs(keys) do
			for _, it in ipairs(feed(key)) do
				local place = tostring(it.e.placeId or game.PlaceId)
				local seen = tonumber(d.visited[it.job]) or 0
				if it.job ~= game.JobId and os.time() - seen > 900 and not isFull(it.e) and (not opts.sea3 or SEA3_PLACES[place]) and (HF.n >= 6 or not opts.fresh or not it.age or it.age <= opts.fresh)
					and (not opts.accept or opts.accept(it)) then
					return it, place, d
				end
			end
		end
	end
	-- a server the game refuses ("restricted place", error 773 and friends) is skipped for 4 hours instead of being tried again and again
	pcall(function()
		TSvc.TeleportInitFailed:Connect(function(_, result, msg)
			HF.n = HF.n + 1
			if HF.job then
				local dd = hopLoad()
				dd.visited[HF.job] = os.time() + 4 * 3600
				hopSave(dd)
			end
			pcall(Lib.Notify, "Moon Hub", "That server is restricted (" .. tostring(result) .. "), trying another one", 4)
		end)
	end)
	local function hopTo(it, place, d, kind, extra)
		HF.job = it.job
		d.visited[it.job] = os.time()
		d.mark = { kind = kind, at = os.time(), job = it.job, pos = extra }
		hopSave(d)
		joinJob(it.job, place)
	end
	-- every Quantum feed (any of them): servers of THIS place that were not visited lately and are not marked as full
	genv.MoonQuantumServers = function()
		local out, have = {}, {}
		local d = hopLoad()
		for _, key in ipairs({ "mirage", "nearfullmoon", "fullmoon", "legendarysword", "legendaryhaki", "haki", "hakicolor", "fruit", "elites", "kitsune", "prehistoric", "factory", "fourhours", "pirate",
			"darkbeard", "soulreaper", "cursedcaptain", "ripindra", "greybeard", "cakequeen", "doughking", "tyrant" }) do
			if #out >= 40 then break end
			local okF, list = pcall(feed, key)
			if okF and type(list) == "table" then
				for _, it in ipairs(list) do
					local e = it.e or {}
					local full = isFull(e)
					if tostring(e.placeId or game.PlaceId) == tostring(game.PlaceId) and it.job ~= game.JobId and not have[it.job]
						and os.time() - (tonumber(d.visited[it.job]) or 0) > 900 and not full then
						have[it.job] = true
						out[#out + 1] = it.job
					end
				end
			end
		end
		return out
	end
	-- every server of one feed of the API that runs THIS place: { job, place, age (seconds), players, full }, newest first (used by the server list of the Teleports tab)
	genv.MoonFeedList = function(key)
		local out, seen = {}, {}
		local okF, list = pcall(feed, key)
		if not (okF and type(list) == "table") then return out end
		for _, it in ipairs(list) do
			local e = it.e or {}
			local place = tostring(e.placeId or game.PlaceId)
			if sameSea(e) and not seen[it.job] then
				seen[it.job] = true
				out[#out + 1] = { job = it.job, place = place, age = it.age, players = tostring(e.players or e.playing or e.playerCount or ""), full = isFull(e), here = it.job == game.JobId, raw = e }
			end
		end
		return out
	end
	genv.MoonQuantumMark = function(job)
		local d = hopLoad()
		HF.job = job
		d.visited[job] = os.time()
		hopSave(d)
	end
	-- teleports to a server where a rip_indra was reported (used by Auto Tushita)
	genv.MoonRipHop = function()
		local it, place, d = nextServer({ "ripindra" }, { sea3 = true })
		if not it then return false end
		hopTo(it, place, d, "ripindra")
		return true
	end
	-- teleports to a server of this sea where the Cursed Captain was reported
	genv.MoonCaptainHop = function()
		local it, place, d = nextServer({ "cursedcaptain" }, { accept = function(x) return sameSea(x.e) end })
		if not it then return false end
		hopTo(it, place, d, "cursedcaptain")
		return true
	end
	-- one random server of any feed of the API (same sea, not visited lately, not full): used by the Server Hop button
	genv.MoonApiHop = function()
		local keys = { "mirage", "nearfullmoon", "fullmoon", "legendarysword", "fruit", "elites", "kitsune", "prehistoric", "factory", "fourhours", "pirate",
			"darkbeard", "soulreaper", "cursedcaptain", "ripindra", "greybeard", "cakequeen", "doughking", "tyrant" }
		for i = #keys, 2, -1 do
			local j = math.random(1, i)
			keys[i], keys[j] = keys[j], keys[i]
		end
		for _, key in ipairs(keys) do
			local it, place, d = nextServer({ key }, { accept = function(x) return sameSea(x.e) end })
			if it then
				hopTo(it, place, d, key)
				return true
			end
		end
		return false
	end
	-- teleports to a server of this sea where the Factory Raid is running
	genv.MoonFactoryHop = function()
		local it, place, d = nextServer({ "factory" }, { accept = function(x) return sameSea(x.e) end })
		if not it then return false end
		hopTo(it, place, d, "factory")
		return true
	end
	-- same for the bosses the server list knows about (used by Auto Hop Boss)
	local BOSS_FEED = { ["cursedcaptain"] = "cursedcaptain", ["darkbeard"] = "darkbeard", ["greybeard"] = "greybeard", ["soulreaper"] = "soulreaper",
		["ripindra"] = "ripindra", ["ripindratrueform"] = "ripindra", ["doughking"] = "doughking", ["tyrantoftheskies"] = "tyrant" }
	genv.MoonBossHop = function(name)
		local key = BOSS_FEED[(string.gsub(string.lower(tostring(name)), "[^%a]", ""))]
		if not key then return false end
		local it, place, d = nextServer({ key }, { accept = function(x) return sameSea(x.e) end })
		if not it then return false end
		Lib.Notify("Moon Hub", "Joining a server with " .. tostring(name), 4)
		hopTo(it, place, d, key)
		return true
	end
	local function ctlSet(flag, v)
		local c = Lib.Controls[flag]
		if c and c.Set then pcall(c.Set, v) elseif c and c.set then pcall(c.set, v) end
		Flags[flag] = v
	end
	local function lockedMsg(name)
		Lib.Notify("Moon Hub", name .. " is locked on the freemium plan", 5)
	end
	-- premium toggle: freemium keys cannot turn it on
	local function PToggle(tab, flag, name, desc, icon)
		return tab:Toggle(flag, name .. "  [Premium]", (Lib.IsPremium() and "" or "LOCKED on the freemium plan. ") .. desc, false, function(v)
			if v and not Lib.IsPremium() then
				lockedMsg(name)
				ctlSet(flag, false)
			end
		end, icon or IC.key)
	end
	local function regPrio(flag, before)
		for _, list in ipairs({ E.Prio, E.DefaultPrio }) do
			local at = #list + 1
			for i, f in ipairs(list) do if f == before then at = i break end end
			table.insert(list, at, flag)
		end
		E.HasWork[flag] = function() return true end
	end
	local function premiumLoop(flag, name)
		if Lib.IsPremium() then return true end
		lockedMsg(name)
		ctlSet(flag, false)
		task.wait(1)
		return false
	end
	local function goTo(pos, r)
		local root = myRoot()
		if not root then return false end
		pcall(function() LP:RequestStreamAroundAsync(pos) end)
		if (root.Position - pos).Magnitude <= (r or 10) then
			root.AssemblyLinearVelocity = Vector3.zero
			return true
		end
		E.Tp(CFrame.new(pos + Vector3.new(0, 3, 0)))
		return false
	end
	local function leaveBoat()
		local hum = myHum()
		if not hum or not hum.SeatPart then return end
		local sp, root = hum.SeatPart, myRoot()
		pcall(function() hum.Sit = false end)
		pcall(function()
			for _, d in ipairs(sp:GetDescendants()) do
				if d:IsA("Weld") or d:IsA("WeldConstraint") then
					if d.Name == "SeatWeld" or (root and (d.Part1 == root or d.Part0 == root)) then d:Destroy() end
				end
			end
		end)
		pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end)
	end

	-- ---- Fully Pull Lever Hop (Mirage Island)
	tMirage:Section("Fully (Premium)")
	PToggle(tMirage, "FullMirage", "Fully Pull Lever Hop", "Hops to a server that already has Mirage Island (Hop Boss API), gets the Blue Gear at night and pulls the Temple of Time lever", IC.moon)
	local fmStat = tMirage:Info("Fully Pull Lever Hop", "What it is doing")
	regPrio("FullMirage", "MirageFind")
	local FM = { since = nil }
	loop("FullMirage", function()
		if not premiumLoop("FullMirage", "Fully Pull Lever Hop") then return end
		if not sea3() then fmStat.Set("Only works in Sea 3", Lib.C.warn) say("Fully Pull Lever Hop: needs Sea 3") task.wait(2) return end
		Flags.MirageGear, Flags.MirageLever, Flags.MirageTP = true, true, true
		if mirage() then
			FM.since = nil
			if leverDone then
				fmStat.Set("Lever pulled", Lib.C.good)
				Lib.Notify("Fully Pull Lever Hop", "Lever pulled, done", 6)
				ctlSet("FullMirage", false)
				return
			end
			fmStat.Set("On the island", Lib.C.good)
			mirageStep()
			return
		end
		FM.since = FM.since or os.clock()
		if os.clock() - FM.since < 8 then fmStat.Set("Loading the map", Lib.C.dim) return end
		local it, place, d = nextServer({ "mirage" }, { sea3 = true, fresh = 1800 })
		if not it then fmStat.Set("No Mirage server in the API, retrying", Lib.C.warn) say("Fully Pull Lever Hop: waiting for a server") task.wait(3) return end
		fmStat.Set("Hopping to a Mirage server", Lib.C.good)
		say("Fully Pull Lever Hop: hopping")
		FM.since = os.clock()
		hopTo(it, place, d, "mirage")
		task.wait(10)
	end, 0.3)

	-- ---- Fully Kitsune Island
	tKit:Section("Fully (Premium)")
	PToggle(tKit, "FullKit", "Fully Kitsune Island", "Hops to a Near Full Moon server (Hop Boss API), buys a boat, sails to zone 6 and runs the whole event: embers, shrine and Soul Ember. Hops again when the island is over", IC.flame)
	tKit:Slider("FullKitWait", "Wait For The Island (seconds)", "How long it waits at zone 6 before hopping to another server", 120, 900, 420, 30, nil, IC.hourglass)
	local fkStat = tKit:Info("Fully Kitsune Island", "What it is doing")
	regPrio("FullKit", "KitFind")
	local FK = { seen = false, waitSince = nil, hopAt = 0 }
	loop("FullKit", function()
		if not premiumLoop("FullKit", "Fully Kitsune Island") then return end
		if not sea3() then fkStat.Set("Only works in Sea 3", Lib.C.warn) say("Fully Kitsune: needs Sea 3") task.wait(2) return end
		Flags.KitEmber, Flags.KitTP, Flags.KitSummon = true, true, true
		if kitsune() then
			FK.seen, FK.waitSince = true, nil
			fkStat.Set("Event running", Lib.C.good)
			kitStep()
			return
		end
		local chosen = inMark("kit", 3000)
		if FK.seen then
			FK.seen, chosen = false, false
			fkStat.Set("Island over, hopping", Lib.C.dim)
		elseif chosen then
			FK.waitSince = FK.waitSince or os.clock()
			if os.clock() - FK.waitSince < (Flags.FullKitWait or 420) then
				fkStat.Set("Sailing to zone 6 and waiting for the island", Lib.C.dim)
				kitStep()
				return
			end
		end
		FK.waitSince = nil
		leaveBoat()
		if os.clock() - FK.hopAt < 10 then return end
		local it, place, d = nextServer({ "nearfullmoon", "fullmoon" }, { sea3 = true })
		if not it then fkStat.Set("No Near Full Moon server in the API, retrying", Lib.C.warn) say("Fully Kitsune: waiting for a server") task.wait(3) return end
		fkStat.Set("Hopping to a Near Full Moon server", Lib.C.good)
		FK.hopAt = os.clock()
		hopTo(it, place, d, "kit")
		task.wait(10)
	end, 0.3)

	-- ---- helpers for the dealer routines
	local function findNpc(pats)
		local function scan(folder)
			if not folder then return end
			for _, m in ipairs(folder:GetDescendants()) do
				if m:IsA("Model") and m:FindFirstChildOfClass("Humanoid") then
					local nm = string.lower(m.Name)
					for _, p in ipairs(pats) do
						if string.find(nm, p, 1, true) then return m end
					end
				end
			end
		end
		return scan(WS:FindFirstChild("NPCs")) or scan(WS:FindFirstChild("Characters")) or scan(WS)
	end
	local function npcPos(m)
		local ok, cf = pcall(function() return m:GetPivot() end)
		return ok and cf.Position or nil
	end
	local function hasItem(name) return itemCount(name) > 0 end
	local function swordLevel(name)
		local best = nil
		for _, c in ipairs({ LP.Backpack, LP.Character }) do
			local t = c and c:FindFirstChild(name)
			if t then
				local lv = t:FindFirstChild("Level")
				if lv and tonumber(lv.Value) then best = tonumber(lv.Value) end
				local at = t:GetAttribute("Level")
				if tonumber(at) then best = tonumber(at) end
			end
		end
		return best
	end
	local function equipSword(name)
		local hum = myHum()
		if not hum then return end
		local cur = LP.Character and LP.Character:FindFirstChild(name)
		if cur then return end
		local t = LP.Backpack:FindFirstChild(name)
		if t then pcall(function() hum:EquipTool(t) end) end
	end
	local prevFlag = {}
	local function tempFlag(flag, v)
		if prevFlag[flag] == nil then prevFlag[flag] = Flags[flag] == nil and "nil" or Flags[flag] end
		if Flags[flag] ~= v then ctlSet(flag, v) end
	end
	local function restoreFlags()
		for f, v in pairs(prevFlag) do
			ctlSet(f, v ~= "nil" and v or false)
		end
		prevFlag = {}
	end

	-- ---- Fully TTK (Sea 2 tab)
	NT.Sea2:Section("Fully TTK (Premium)")
	PToggle(NT.Sea2, "FullTTK", "Auto Fully TTK", "Hops to servers with the missing legendary swords (Hop Boss API) and buys them, goes to Sea 3, masters Shizu, Saishi and Oroshi to 400 in Sea 3 and buys the True Triple Katana from the Mysterious Man in Sea 2", IC.swords or IC.crown)
	NT.Sea2:Slider("FullTTKBeli", "Beli Needed For TTK", "How much Beli to farm before going back to Sea 2 to buy it (millions)", 1, 20, 5, 1, nil, IC.beli)
	local ttkStat = NT.Sea2:Info("Fully TTK", "Current step")
	local TTK = { sword = nil, buyAt = 0, ansAt = 0, loadAt = 0, noBeli = false }
	local SWORDS = { "Shizu", "Saishi", "Oroshi" }
	local prevWOttk = E.WeaponOverride
	E.WeaponOverride = function()
		if Flags.FullTTK == true and TTK.sword then return "@" .. TTK.sword end
		return prevWOttk and prevWOttk() or nil
	end
	local function ttkStatus(t, c) ttkStat.Set(t, c or Lib.C.dim) end
	local function ttkSea(n, label)
		if E.Sea == n then return true end
		ttkStatus("Going to Sea " .. n .. " " .. label)
		invoke(n == 2 and "TravelDressrosa" or n == 3 and "TravelZou" or "TravelMain")
		task.wait(8)
		return false
	end
	local function ttkStep()
		if not Lib.IsPremium() then lockedMsg("Auto Fully TTK") ctlSet("FullTTK", false) return end
		TTK.sword = nil
		if hasItem("True Triple Katana") then
			ttkStatus("Done: True Triple Katana owned", Lib.C.good)
			Lib.Notify("Fully TTK", "You own the True Triple Katana", 8)
			restoreFlags()
			ctlSet("FullTTK", false)
			return
		end
		local missing = {}
		for _, s in ipairs(SWORDS) do if not hasItem(s) then missing[#missing + 1] = s end end
		-- 1) buy the swords that are missing at the Legendary Sword Dealer (Sea 2)
		if #missing > 0 then
			if TTK.noBeli then
				tempFlag("FarmLevel", true)
				ttkStatus("Farming Beli for the next sword (" .. table.concat(missing, ", ") .. " missing)")
				if beli() >= (Flags.FullTTKBeli or 5) * 1000000 then TTK.noBeli = false end
				return
			end
			restoreFlags()
			if not ttkSea(2, "for the sword dealer") then return end
			if os.clock() - TTK.buyAt < 3 then return end
			TTK.buyAt = os.clock()
			local _, a = invoke("LegendarySwordDealer", "1")
			if a then
				local _, r = invoke("LegendarySwordDealer", "2")
				if r == 0 then
					TTK.noBeli = true
					ttkStatus("Not enough Beli for the next sword, farming")
				else
					ttkStatus("Dealer answered " .. tostring(r) .. " (" .. table.concat(missing, ", ") .. " missing)", Lib.C.good)
				end
				return
			end
			-- only servers of this same PlaceId whose dealer sells a sword we do not have yet
			local it, place, d = nextServer({ "legendarysword" }, { accept = function(x)
				if tostring(x.e.placeId or game.PlaceId) ~= tostring(game.PlaceId) then return false end
				local okj, txt = pcall(function() return string.lower(HttpService:JSONEncode(x.e)) end)
				if not okj or not txt then return true end
				local named = false
				for _, sw in ipairs(SWORDS) do
					if string.find(txt, string.lower(sw), 1, true) then
						named = true
						if not hasItem(sw) then return true end
					end
				end
				return not named
			end })
			if not it then ttkStatus("Dealer has nothing here and the API has no server of this place with a missing sword, retrying", Lib.C.warn) return end
			ttkStatus("Dealer has nothing here, hopping (" .. table.concat(missing, ", ") .. " missing)")
			hopTo(it, place, d, "ttk")
			task.wait(10)
			return
		end
		-- 2) all three swords owned: load them and master each one to 400 in Sea 3
		for _, s in ipairs(SWORDS) do
			if not LP.Backpack:FindFirstChild(s) and not (LP.Character and LP.Character:FindFirstChild(s)) then
				if os.clock() - TTK.loadAt > 3 then TTK.loadAt = os.clock() invoke("LoadItem", s) end
				ttkStatus("Loading " .. s)
				return
			end
		end
		local low, lowLv
		for _, s in ipairs(SWORDS) do
			local lv = swordLevel(s) or 0
			if lv < 400 and (not lowLv or lv < lowLv) then low, lowLv = s, lv end
		end
		if low then
			if not ttkSea(3, "to master the swords") then return end
			ttkStatus(("Mastering %s (%d/400)"):format(low, lowLv))
			TTK.sword = low
			tempFlag("FarmLevel", true)
			return
		end
		-- 3) mastered: back to Sea 2 and buy the True Triple Katana
		restoreFlags()
		if not ttkSea(2, "to buy the True Triple Katana") then return end
		if os.clock() - TTK.ansAt > 4 then
			TTK.ansAt = os.clock()
			local _, r = invoke("MysteriousMan", "2")
			if beli() < (Flags.FullTTKBeli or 5) * 1000000 then tempFlag("FarmLevel", true) end
			ttkStatus("Mysterious Man answered " .. tostring(r), Lib.C.warn)
		end
	end
	task.spawn(function()
		while running() do
			if Flags.FullTTK == true then
				local ok, err = pcall(ttkStep)
				if not ok then ttkStatus("Error: " .. tostring(err), Lib.C.warn) end
			elseif next(prevFlag) then
				restoreFlags()
				E.Force = false
			end
			task.wait(1)
		end
	end)

	-- ---- Fully Legendary Haki (Sub Farm)
	NT.Sub:Section("Fully Legendary Haki (Premium)")
	PToggle(NT.Sub, "FullHaki", "Auto Fully Legendary Haki", "Hops to servers where the Legendary Haki dealer sells a color (Hop Boss API) and buys it, until you have bought the amount below", IC.star)
	NT.Sub:Slider("FullHakiCount", "Colors To Buy", "How many Legendary Haki colors to buy before stopping", 1, 3, 3, 1, nil, IC.star)
	local hakiStat = NT.Sub:Info("Fully Legendary Haki", "Current step")
	local HK = { bought = 0, buyAt = 0, tries = 0 }
	pcall(function()
		if isfile and isfile("MoonHub/Main_V2_haki.txt") then HK.bought = tonumber(readfile("MoonHub/Main_V2_haki.txt")) or 0 end
	end)
	local function hakiSave()
		pcall(function()
			if writefile then
				if makefolder and isfolder and not isfolder("MoonHub") then makefolder("MoonHub") end
				writefile("MoonHub/Main_V2_haki.txt", tostring(HK.bought))
			end
		end)
	end
	local function hakiStep()
		if not Lib.IsPremium() then lockedMsg("Auto Fully Legendary Haki") ctlSet("FullHaki", false) return end
		local goal = Flags.FullHakiCount or 3
		if HK.bought >= goal then
			hakiStat.Set(("Done: %d color(s) bought"):format(HK.bought), Lib.C.good)
			Lib.Notify("Fully Legendary Haki", "Bought " .. HK.bought .. " color(s)", 8)
			HK.bought = 0
			hakiSave()
			ctlSet("FullHaki", false)
			return
		end
		local npc = findNpc({ "haki", "aura", "color" })
		local here = inMark("haki", 1200)
		HK.arr = HK.arr or os.clock()
		if here and not npc and os.clock() - HK.arr < 14 then hakiStat.Set("Loading the map") return end
		if npc and here then
			local pos = npcPos(npc)
			E.Force = true
			if pos and not goTo(pos, 8) then hakiStat.Set("Going to the Haki dealer") return end
			if os.clock() - HK.buyAt > 2.5 then
				HK.buyAt = os.clock()
				HK.tries = HK.tries + 1
				local ok1, r1 = invoke("ColorsDealer", "1")
				local ok2, r2 = invoke("ColorsDealer", "2")
				local good = ok2 and r2 ~= nil and r2 ~= false and not (type(r2) == "string" and (string.find(string.lower(r2), "not", 1, true) or string.find(string.lower(r2), "enough", 1, true)))
				if good and type(r2) ~= "table" then HK.bought = HK.bought + 1 hakiSave() end
				hakiStat.Set(("Buying (%d/%d) try %d | %s / %s"):format(HK.bought, goal, HK.tries, tostring(r1), tostring(r2)), Lib.C.warn)
			end
			E.Force = false
			if HK.tries < 3 then return end
		end
		E.Force = false
		HK.tries = 0
		local it, place, d = nextServer({ "legendaryhaki", "haki", "hakicolor" }, {})
		if not it then hakiStat.Set("No Legendary Haki server in the API, retrying", Lib.C.warn) task.wait(3) return end
		hakiStat.Set(("Hopping to a Legendary Haki server (%d/%d)"):format(HK.bought, goal))
		HK.arr = nil
		hopTo(it, place, d, "haki")
		task.wait(10)
	end
	task.spawn(function()
		while running() do
			if Flags.FullHaki == true then
				local ok, err = pcall(hakiStep)
				if not ok then hakiStat.Set("Error: " .. tostring(err), Lib.C.warn) end
			end
			task.wait(1)
		end
	end)

	-- ---- Find Fruit (Hop) inside the Main (Fruit tab)
	tHop:Section("Find Fruit Hop (Premium)")
	PToggle(tHop, "FruitHop", "Find Fruit Hop", "Hops through servers where a fruit spawned (Hop Boss API), flies to the fruit and picks it up, then hops again", IC.fruit or IC.heart)
	tHop:Toggle("FhMinOn", "Fruit Value Filter", "Only goes for fruits worth at least the value below", true, nil, IC.star)
	tHop:Slider("FhMinValue", "Min Fruit Value (K)", "1000 = 1 million", 0, 8000, 1000, 100, nil, IC.star)
	tHop:Toggle("FhPickOn", "Pick Fruits To Hop For", "Only goes for the fruits checked below, ignoring the value filter", false, nil, IC.heart)
	tHop:Multi("FhPick", "Fruits To Hop For", "Check the fruits you want. Needs Pick Fruits To Hop For turned on", { "Rocket", "Spin", "Blade", "Spring", "Bomb", "Smoke", "Spike", "Flame", "Eagle", "Ice", "Sand", "Dark", "Diamond", "Light", "Rubber", "Creation", "Ghost", "Magma", "Quake", "Buddha", "Love", "Spider", "Sound", "Phoenix", "Portal", "Lightning", "Pain", "Blizzard", "Gravity", "Mammoth", "T-Rex", "Dough", "Shadow", "Venom", "Gas", "Spirit", "Tiger", "Yeti", "Magnet", "Kitsune", "Control", "Dragon" }, {}, nil, IC.heart)
	local fhStat = tHop:Info("Find Fruit Hop", "What it is doing")
	local FV = {
		rocket = 5000, spin = 7500, blade = 30000, spring = 60000, bomb = 80000, smoke = 100000, spike = 180000, flame = 250000, ice = 350000, sand = 420000,
		dark = 500000, eagle = 550000, diamond = 600000, light = 650000, rubber = 750000, ghost = 940000, magma = 960000, quake = 1000000, buddha = 1200000,
		love = 1300000, creation = 1400000, spider = 1500000, sound = 1700000, phoenix = 1800000, portal = 1900000, lightning = 2100000, pain = 2300000,
		blizzard = 2400000, gravity = 2500000, mammoth = 2700000, trex = 2700000, dough = 2800000, shadow = 2900000, venom = 3000000, gas = 3200000,
		spirit = 3400000, tiger = 5000000, yeti = 5000000, magnet = 6000000, kitsune = 8000000, control = 9000000, dragon = 15000000,
	}
	local FALIAS = { kilo = "rocket", chop = "blade", falcon = "eagle", barrier = "creation", rumble = "lightning", paw = "pain", soul = "spirit", leopard = "tiger", door = "portal", string = "spider", dino = "trex", tyrannosaurus = "trex", empyrean = "kitsune", fiend = "yeti", werewolf = "tiger", hellfire = "gas", bird = "phoenix" }
	local FKEYS = {}
	for k in pairs(FV) do FKEYS[#FKEYS + 1] = k end
	for k in pairs(FALIAS) do FKEYS[#FKEYS + 1] = k end
	table.sort(FKEYS, function(a, b) return #a > #b end)
	local function fruitKey(text)
		local t = string.lower((string.gsub(tostring(text), "[^%a]", "")))
		for _, k in ipairs(FKEYS) do
			if string.find(t, k, 1, true) then return FALIAS[k] or k end
		end
	end
	local function pickedSet()
		local set = {}
		local v = Flags.FhPick
		if type(v) == "table" then
			for k, x in pairs(v) do
				if type(k) == "number" then set[fruitKey(x) or ""] = true elseif x then set[fruitKey(k) or ""] = true end
			end
		end
		return set
	end
	local function fruitWanted(text)
		local key = fruitKey(text)
		if Flags.FhPickOn == true then
			return key ~= nil and pickedSet()[key] == true
		end
		if Flags.FhMinOn == false then return true end
		if not key then return false end
		return FV[key] >= (Flags.FhMinValue or 1000) * 1000
	end
	local function entryPos(e)
		local fl = e.fruits
		if type(fl) == "table" then
			for _, x in ipairs(fl) do
				if type(x) == "table" and type(x.position) == "string" then
					local n = {}
					for num in x.position:gmatch("-?%d+%.?%d*") do n[#n + 1] = tonumber(num) end
					if #n >= 3 then return { n[1], n[2], n[3] } end
				end
			end
		end
	end
	local function entryWanted(it)
		local fl = it.e.fruits
		if type(fl) ~= "table" or #fl == 0 then return false end
		for _, x in ipairs(fl) do
			local nm = type(x) == "table" and x.name or x
			if nm and fruitWanted(nm) then return true end
		end
		return false
	end
	regPrio("FruitHop", "FruitCollect")
	local FH = { since = nil, hopAt = 0 }
	loop("FruitHop", function()
		if not premiumLoop("FruitHop", "Find Fruit Hop") then return end
		-- a fruit on the ground that passes the filter: go and pick it up
		local f = groundFruit()
		if f and fruitWanted(f.Name) then
			local h = f:FindFirstChild("Handle")
			if h then
				FH.since = nil
				fhStat.Set("Picking up " .. f.Name, Lib.C.good)
				say("Find Fruit Hop: picking up " .. f.Name)
				E.Tp(CFrame.new(h.Position + Vector3.new(0, 2, 0)))
				local root = myRoot()
				if root and (root.Position - h.Position).Magnitude < 15 and firetouchinterest then
					pcall(function() firetouchinterest(root, h, 0) task.wait() firetouchinterest(root, h, 1) end)
				end
				return
			end
		end
		-- arrived from a hop: the fruit may be far away and not loaded yet, fly to the position the API gave
		local here, mark = inMark("fruit", 600)
		FH.since = FH.since or os.clock()
		if here and mark and type(mark.pos) == "table" and os.clock() - FH.since < 25 then
			local p = Vector3.new(mark.pos[1], mark.pos[2], mark.pos[3])
			fhStat.Set("Flying to the fruit position", Lib.C.good)
			say("Find Fruit Hop: flying to the fruit")
			if not goTo(p + Vector3.new(0, 20, 0), 40) then return end
		end
		if os.clock() - FH.since < 6 then fhStat.Set("Loading the map", Lib.C.dim) return end
		if os.clock() - FH.hopAt < 10 then return end
		local it, place, d = nextServer({ "fruit" }, { accept = entryWanted, fresh = 900 })
		if not it then fhStat.Set("No wanted fruit in the API, retrying", Lib.C.warn) say("Find Fruit Hop: waiting for a fruit") task.wait(2) return end
		fhStat.Set("Hopping to a fruit server", Lib.C.good)
		FH.hopAt = os.clock()
		FH.since = nil
		hopTo(it, place, d, "fruit", entryPos(it.e))
		task.wait(10)
	end, 0.2)

	end)()
end

-- ============================================================================
--  BOSSES + SHOP
-- ============================================================================
do
	local HttpService = game:GetService("HttpService")
	local TeleportService = game:GetService("TeleportService")
	local function note(m, t) pcall(Lib.Notify, "Moon Hub", m, t or 4) end
	local function hopServer(why)
		task.spawn(function()
			-- 1) Quantum API (any feed): random server of this same place, not full
			local pool = {}
			pcall(function() pool = genv.MoonQuantumServers and genv.MoonQuantumServers() or {} end)
			-- jobs the Roblox list says are full are thrown out (when the server shows up there)
			pcall(function()
				local body = game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Desc&limit=100")
				local data = HttpService:JSONDecode(body)
				local fullSet = {}
				for _, s in ipairs(data.data or {}) do
					if s.playing and s.maxPlayers and s.playing >= s.maxPlayers - 1 then fullSet[s.id] = true end
				end
				local keep = {}
				for _, j in ipairs(pool) do if not fullSet[j] then keep[#keep + 1] = j end end
				pool = keep
			end)
			for i = #pool, 2, -1 do
				local k = math.random(1, i)
				pool[i], pool[k] = pool[k], pool[i]
			end
			for n = 1, math.min(#pool, 5) do
				say("Server hop (Quantum): " .. tostring(why))
				pcall(function() if genv.MoonQuantumMark then genv.MoonQuantumMark(pool[n]) end end)
				if genv.MoonJoinJob then genv.MoonJoinJob(pool[n], game.PlaceId) else pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, pool[n], LP) end) end
				task.wait(8)   -- still here after 8 s: the server was full or refused, the next one is tried
			end
			-- 2) nothing usable in the API: public server list of Roblox (same place, not full)
			local ok, body = pcall(function()
				return game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")
			end)
			if not ok then return end
			local okj, data = pcall(function() return HttpService:JSONDecode(body) end)
			if not okj or type(data) ~= "table" or type(data.data) ~= "table" then return end
			local pool2 = {}
			for _, s in ipairs(data.data) do
				if s.id ~= game.JobId and s.playing and s.maxPlayers and s.playing < s.maxPlayers - 1 then pool2[#pool2 + 1] = s.id end
			end
			if #pool2 > 0 then
				say("Server hop: " .. tostring(why))
				local pick = pool2[math.random(1, #pool2)]
				if genv.MoonJoinJob then genv.MoonJoinJob(pick, game.PlaceId) else pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, pick, LP) end) end
			end
		end)
	end
	genv.MoonHop = hopServer
	-- flies to a position (even with no farm on) and then runs fn
	local trip = 0
	local function goThen(pos, fn)
		trip = trip + 1
		local my = trip
		task.spawn(function()
			E.Force = true
			local t0 = os.clock()
			while my == trip and running() and os.clock() - t0 < 90 do
				local root = myRoot()
				if not root then break end
				if (root.Position - pos).Magnitude < 12 then break end
				E.Tp(CFrame.new(pos + Vector3.new(0, 3, 0)))
				task.wait(0.3)
			end
			if my == trip then
				local root = myRoot()
				if root and (root.Position - pos).Magnitude < 25 then pcall(fn) else note("Could not reach the NPC", 4) end
			end
			E.Force = false
		end)
	end
	local function findNpc(name)
		local n = WS:FindFirstChild("NPCs")
		local m = n and n:FindFirstChild(name)
		if m then
			local ok, p = pcall(function() return m:GetPivot().Position end)
			if ok then return p end
		end
	end

	-- ------------------------------------------------------------ bosses
	local DEFS = {
		{ "The Gorilla King", "JungleQuest", 3, 1 }, { "Chef", "BuggyQuest1", 3, 1 }, { "The Saw", nil, nil, 1 }, { "Yeti", "SnowQuest", 3, 1 },
		{ "Mob Leader", nil, nil, 1 }, { "Vice Admiral", "MarineQuest2", 2, 1 }, { "Saber Expert", nil, nil, 1 }, { "Warden", "ImpelQuest", 2, 1 },
		{ "Chief Warden", nil, nil, 1 }, { "Swan", nil, nil, 1 }, { "Magma Admiral", "MagmaQuest", 3, 1 }, { "Fishman Lord", "FishmanQuest", 3, 1 },
		{ "Wysper", "SkyExp1Quest", 3, 1 }, { "Thunder God", "SkyExp2Quest", 3, 1 }, { "Cyborg", "FountainQuest", 3, 1 }, { "Ice Admiral", nil, nil, 1 }, { "Greybeard", nil, nil, 1 },
		{ "Diamond", "Area1Quest", 3, 2 }, { "Jeremy", "Area2Quest", 3, 2 }, { "Orbitus", "MarineQuest3", 3, 2 }, { "Don Swan", nil, nil, 2 },
		{ "Smoke Admiral", "IceSideQuest", 3, 2 }, { "Tide Keeper", "ForgottenQuest", 3, 2 }, { "Darkbeard", nil, nil, 2 }, { "Order", nil, nil, 2 },
		{ "Cursed Captain", nil, nil, 2 }, { "Awakened Ice Admiral", nil, nil, 2 },
		{ "Stone", "PiratePortQuest", 3, 3 }, { "Hydra Leader", "VenomCrewQuest", 3, 3 }, { "Kilo Admiral", "MarineTreeIsland", 3, 3 },
		{ "Captain Elephant", "DeepForestIsland", 3, 3 }, { "Beautiful Pirate", "DeepForestIsland2", 3, 3 }, { "Cake Queen", "IceCreamIslandQuest", 3, 3 },
		{ "Island Empress", nil, nil, 3 }, { "Longma", nil, nil, 3 }, { "Soul Reaper", nil, nil, 3 }, { "rip_indra True Form", nil, nil, 3 },
		{ "Dough King", nil, nil, 3 }, { "Tyrant of the Skies", nil, nil, 3 }, { "Diablo", nil, nil, 3 }, { "Urban", nil, nil, 3 }, { "Deandre", nil, nil, 3 },
	}
	local names, quest = { "(none)", "All Bosses" }, {}
	local mine = {}
	for _, d in ipairs(DEFS) do
		if d[4] == (E.Sea or 3) then names[#names + 1] = d[1] mine[#mine + 1] = d[1] end
		if d[2] then quest[d[1]] = { d[2], d[3] } end
	end
	local function matches(n)
		local sel = Flags.BossSel
		if not sel or sel == "(none)" then return nil end
		if sel == "All Bosses" then
			for _, b in ipairs(mine) do
				if n == b or string.find(n, b, 1, true) == 1 then return b end
			end
			return nil
		end
		if n == sel or string.find(n, sel, 1, true) == 1 then return sel end
	end
	local function findBoss()
		local en = WS:FindFirstChild("Enemies")
		if not en then return end
		for _, m in ipairs(en:GetChildren()) do
			local nm = matches(m.Name)
			if nm then
				local h, r = m:FindFirstChild("Humanoid"), m:FindFirstChild("HumanoidRootPart")
				if h and r and h.Health > 0 then return m, nm end
			end
		end
	end
	local function storedBoss()
		local sel = Flags.BossSel
		if not sel or sel == "(none)" then return end
		local list = sel == "All Bosses" and mine or { sel }
		for _, n in ipairs(list) do
			local m = RS:FindFirstChild(n)
			local p = m and (m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart)
			if p then return p end
		end
	end
	E.HasWork.BossFarm = function()
		if findBoss() or storedBoss() then return true end
		return Flags.BossHop == true and Flags.BossSel ~= nil and Flags.BossSel ~= "(none)"
	end
	local lastQ, missSince = 0, nil
	loop("BossFarm", function()
		local boss, nm = findBoss()
		if boss then
			missSince = nil
			say("Killing boss: " .. boss.Name)
			if Flags.BossQuest == true and quest[nm] and os.clock() - lastQ > 8 then
				lastQ = os.clock()
				invoke("StartQuest", quest[nm][1], quest[nm][2])
			end
			repeat
				task.wait()
				local hrp = boss:FindFirstChild("HumanoidRootPart")
				if boss.Parent and hrp then
					local p = hrp.Position
					E.Kill(boss, CFrame.new(p.X, p.Y + (Flags.BossHeight or 20), p.Z))
				end
			until not E.Owns("BossFarm") or not boss.Parent or not boss:FindFirstChild("Humanoid") or boss.Humanoid.Health <= 0
			return
		end
		missSince = missSince or os.clock()
		local part = storedBoss()
		if part and os.clock() - missSince > 3 then
			say("Going to the boss")
			E.Tp(part.CFrame * CFrame.new(0, 20, 0))
			return
		end
		if Flags.BossHop == true and os.clock() - missSince > 10 then
			missSince = os.clock() + 20
			local ok, found = false, false
			if genv.MoonBossHop and Flags.BossSel ~= "All Bosses" then ok, found = pcall(genv.MoonBossHop, Flags.BossSel) end
			if not (ok and found) then hopServer("selected boss not found") end
		end
		say("Waiting for the boss to spawn")
	end)
	tBoss:Section("Bosses")
	local bossDD = tBoss:Dropdown("BossSel", "Select Boss", "Only the bosses that are spawned right now are listed (All Bosses hunts every boss of the sea)", { "(none)", "All Bosses" }, "(none)")
	task.spawn(function()
		local lastKey = ""
		while Lib.Gui ~= nil and Lib.Gui.Parent ~= nil do
			pcall(function()
				local alive, seen = { "(none)", "All Bosses" }, {}
				-- a boss that is spawned but far away is not loaded in the world: the game keeps it in ReplicatedStorage, so both places count
				for _, folder in ipairs({ WS:FindFirstChild("Enemies"), RS }) do
					if folder then
						for _, m in ipairs(folder:GetChildren()) do
							local h = m:FindFirstChild("Humanoid")
							if m:IsA("Model") and h and h.Health > 0 then
								for _, b in ipairs(mine) do
									if not seen[b] and (m.Name == b or string.find(m.Name, b, 1, true) == 1) then seen[b] = true alive[#alive + 1] = b end
								end
							end
						end
					end
				end
				local key = table.concat(alive, "|")
				if key ~= lastKey and bossDD and bossDD.SetValues then lastKey = key bossDD.SetValues(alive) end
			end)
			task.wait(2)
		end
	end)
	tBoss:Toggle("BossFarm", "Auto Kill Boss", "Goes to the selected boss and kills it", false, nil, IC.crown)
	tBoss:Toggle("BossQuest", "Auto Quest Boss", "Takes the boss quest before the fight when there is one", false, nil, IC.star)
	tBoss:Toggle("BossHop", "Auto Hop Boss", "Hops to another server when the boss is not found (after 10 seconds)", false, nil, IC.wifi)
	tBoss:Slider("BossHeight", "Boss Height", "How high above the boss you stay", 10, 60, 20, 1)

	-- ---- Factory Raid (Second Sea): the Core is the boss of the raid
	local function findCore()
		local en = WS:FindFirstChild("Enemies")
		local c = en and en:FindFirstChild("Core")
		local h = c and c:FindFirstChild("Humanoid")
		if c and h and h.Health > 0 and c:FindFirstChild("HumanoidRootPart") then return c end
	end
	-- a Core that is running but too far to be loaded is kept in ReplicatedStorage
	local function storedCore()
		local m = RS:FindFirstChild("Core")
		local h = m and m:IsA("Model") and m:FindFirstChild("Humanoid")
		local p = m and (m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart)
		if p and h and h.Health > 0 and p.Position.Magnitude > 200 then return p end
	end
	E.HasWork.FactoryRaid = function()
		return E.Sea == 2 and (findCore() ~= nil or storedCore() ~= nil)
	end
	loop("FactoryRaid", function()
		local core = findCore()
		if core then
			say("Factory Raid: killing the Core")
			repeat
				task.wait()
				local hrp = core:FindFirstChild("HumanoidRootPart")
				if core.Parent and hrp then
					local p = hrp.Position
					E.Kill(core, CFrame.new(p.X, p.Y + (Flags.BossHeight or 20), p.Z))
				end
			until not E.Owns("FactoryRaid") or not core.Parent or not core:FindFirstChild("Humanoid") or core.Humanoid.Health <= 0
			return
		end
		local part = storedCore()
		if part then
			say("Factory Raid: going to the Core")
			E.Tp(part.CFrame * CFrame.new(0, 20, 0))
			return
		end
		task.wait(0.5)
	end)
	NT.Sea2:Section("Factory Raid")
	NT.Sea2:Toggle("FactoryRaid", "Auto Factory Raid", "Kills the Core of the Factory Raid as soon as it spawns (it has priority over the normal farm)", false, nil, IC.swords)
	NT.Sea2:Toggle("FactoryHop", "Hop To Factory Server", "Joins servers of this sea where the Factory Raid is spawned. When there is no Core in the server you are in, it hops to another one", false, nil, IC.wifi)
	task.spawn(function()
		local since, nextTry, warnAt = nil, 0, 0
		local born = os.clock()
		while running() do
			task.wait(1)
			if Flags.FactoryHop == true and E.Sea == 2 and os.clock() - born > 12 then
				if findCore() or storedCore() then
					since = nil
				else
					since = since or os.clock()
					if os.clock() - since > 4 and os.clock() >= nextTry then
						nextTry = os.clock() + 25
						local ok, found = pcall(function() return genv.MoonFactoryHop and genv.MoonFactoryHop() end)
						if ok and found then
							say("Hop to Factory: joining a server with the Factory Raid")
						elseif os.clock() - warnAt > 60 then
							warnAt = os.clock()
							note("No server with the Factory Raid right now, trying again soon", 4)
						end
					end
				end
			else
				since = nil
			end
		end
	end)

	-- ------------------------------------------------------------ shop
	local HAKI = { Buso = { "BuyHaki", "Buso" }, Geppo = { "BuyHaki", "Geppo" }, Soru = { "BuyHaki", "Soru" }, Ken = { "KenTalk", "Buy" } }
	local STYLE = {
		["Dark Step"] = { { Vector3.new(-988, 13, 3996), Vector3.new(-4750.61, 35.08, -4846.33), Vector3.new(-5043.64, 371.35, -3183.4) }, { "BuyBlackLeg" } },
		["Electric"] = { { Vector3.new(-5382.27, 14.15, -2150.34), Vector3.new(-4863.81, 35.08, -4767.54), Vector3.new(-4993.2, 314.56, -3198.06) }, { "BuyElectro" } },
		["Water Kung Fu"] = { { Vector3.new(61584.35, 18.85, 988.89), Vector3.new(-4960.04, 35.08, -4662.67), Vector3.new(-5017.39, 371.35, -3187.53) }, { "BuyFishmanKarate" } },
		["Dragon Breath"] = { { nil, Vector3.new(1514, 15, -2982) }, { "BlackbeardReward", "DragonClaw", "2" } },
		["Superhuman"] = { { nil, Vector3.new(1378.05, 247.43, -5189.37), Vector3.new(-4997.53, 371.35, -3197.46) }, { "BuySuperhuman" } },
		["Death Step"] = { { nil, Vector3.new(6360.04, 296.67, -6763.93), Vector3.new(-4997.64, 314.56, -3220.37) }, { "BuyDeathStep" } },
		["Sharkman Karate"] = { { nil, Vector3.new(-2602.4, 239.22, -10314.75), Vector3.new(-4970.48, 314.56, -3225.04) }, { "BuySharkmanKarate" } },
		["Electric Claw"] = { { nil, nil, Vector3.new(-10369.83, 331.69, -10126.49) }, { "BuyElectricClaw" } },
		["Dragon Talon"] = { { nil, nil, Vector3.new(5662.03, 1211.32, 858.6) }, { "BuyDragonTalon" } },
		["Godhuman"] = { { nil, nil, Vector3.new(-13775.56, 334.66, -9877.67) }, { "BuyGodhuman" } },
		["Sanguine Art"] = { { nil, nil, Vector3.new(-16514.86, 23.18, -190.84) }, { "BuySanguineArt" } },
	}
	local STYLE_ORDER = { "Dark Step", "Electric", "Water Kung Fu", "Dragon Breath", "Superhuman", "Death Step", "Sharkman Karate", "Electric Claw", "Dragon Talon", "Godhuman", "Sanguine Art" }
	local ACC = { ["Tomoe Ring"] = { "BuyItem", "Tomoe Ring" }, ["Black Cape"] = { "BuyItem", "Black Cape" }, ["Swordsman Hat"] = { "BuyItem", "Swordsman Hat" },
		["Bizarre Rifle"] = { "Ectoplasm", "Buy", 1 }, ["Ghoul Mask"] = { "Ectoplasm", "Buy", 2 } }
	local ACC_ORDER = { "Tomoe Ring", "Black Cape", "Swordsman Hat", "Bizarre Rifle", "Ghoul Mask" }
	local WPN, WPN_ORDER = {}, {}
	for _, n in ipairs({ "Cutlass", "Katana", "Iron Mace", "Duel Katana", "Triple Katana", "Pipe", "Dual-Headed Blade", "Bisento", "Soul Cane", "Slingshot", "Musket", "Dual Flintlock", "Flintlock", "Refined Flintlock", "Cannon" }) do
		WPN[n] = { "BuyItem", n }
		WPN_ORDER[#WPN_ORDER + 1] = n
	end
	WPN.Kabucha = { "BlackbeardReward", "Slingshot", "2" }
	WPN_ORDER[#WPN_ORDER + 1] = "Kabucha"
	local CRAFTS = { "Dragonheart", "Dragonstorm", "DinoHood", "TRexSkull", "Volcanic Magnet", "SharkTooth", "TerrorJaw", "SharkAnchor", "LeviathanCrown", "LeviathanShield", "LeviathanBoat", "CommonScroll", "RareScroll", "LegendaryScroll", "MythicalScroll" }
	local FRAG = {
		["Reroll Race"] = { "BlackbeardReward", "Reroll", "2" }, ["Ghoul Race"] = { "Ectoplasm", "Change", 4 }, ["Cyborg Race"] = { "CyborgTrainer", "Buy" },
		["Buso Colors"] = { "ColorsDealer", "2" },
	}
	local FRAG_ORDER = { "Reroll Race", "Ghoul Race", "Cyborg Race", "Buso Colors" }
	local FRUITS = { "None", "Rocket", "Spin", "Blade", "Spring", "Bomb", "Smoke", "Spike", "Flame", "Ice", "Sand", "Dark", "Eagle", "Diamond", "Light", "Rubber", "Ghost", "Magma", "Quake", "Buddha", "Love", "Creation", "Spider", "Sound", "Phoenix", "Portal", "Lightning", "Pain", "Blizzard", "Gravity", "Mammoth", "T-Rex", "Dough", "Shadow", "Venom", "Gas", "Spirit", "Tiger", "Yeti", "Kitsune", "Control", "Dragon" }

	local function buy(label, args)
		local ok, r = invoke(table.unpack(args))
		note(label .. ": " .. (ok and r ~= false and tostring(r) or "the server refused (not enough Beli/Fragments or requirement not met)"), 5)
	end
	tShop:Section("Haki")
	tShop:Dropdown("ShopHaki", "Select Haki", "Buso, Geppo, Soru or Ken (Observation)", { "Buso", "Geppo", "Soru", "Ken" }, "Buso")
	tShop:Button("Buy Selected Haki", "Buys the selected ability from the Ability Teacher", function() buy(Flags.ShopHaki or "Buso", HAKI[Flags.ShopHaki or "Buso"]) end, IC.shield)
	tShop:Section("Fighting Styles")
	tShop:Dropdown("ShopStyle", "Select Style", "Fighting style bought by the button below", STYLE_ORDER, "Superhuman")
	tShop:Button("Go And Buy Style", "Flies to the style NPC of this sea and buys it", function()
		local st = STYLE[Flags.ShopStyle or "Superhuman"]
		local pos = st and st[1][E.Sea or 3]
		if not pos then note("That style is not sold in this sea", 4) return end
		goThen(pos, function() buy(Flags.ShopStyle, st[2]) end)
	end, IC.swords)
	tShop:Button("Stop Trip", "Cancels the trip to the NPC", function() trip = trip + 1 E.Force = false end, IC.power)
	tShop:Section("Accessories and Weapons")
	tShop:Dropdown("ShopAcc", "Select Accessory", "Tomoe Ring, Black Cape, Swordsman Hat, Bizarre Rifle, Ghoul Mask", ACC_ORDER, "Tomoe Ring")
	tShop:Button("Buy Accessory", "Buys the selected accessory", function() buy(Flags.ShopAcc or "Tomoe Ring", ACC[Flags.ShopAcc or "Tomoe Ring"]) end, IC.crown)
	tShop:Dropdown("ShopWpn", "Select Weapon", "Swords and guns sold by the shops", WPN_ORDER, "Katana")
	tShop:Button("Buy Weapon", "Buys the selected weapon", function() buy(Flags.ShopWpn or "Katana", WPN[Flags.ShopWpn or "Katana"]) end, IC.swords)
	tShop:Section("Crafting")
	tShop:Dropdown("ShopCraft", "Select Item", "Prehistoric, shark and Leviathan items (needs the materials)", CRAFTS, "Dragonheart")
	tShop:Button("Craft Item", "Crafts the selected item once", function()
		local nm = Flags.ShopCraft or "Dragonheart"
		local ok, r = invoke("CraftItem", "Craft", nm)
		if ok and r == false then
			local rf = netRemote("RF/Craft")
			if rf then ok, r = pcall(function() return rf:InvokeServer("Craft", nm, 1, {}) end) end
		end
		note(nm .. ": " .. ((ok and r ~= false) and "craft requested" or "refused (missing materials?)"), 5)
	end, IC.wrench)
	tShop:Section("Fragments")
	tShop:Dropdown("ShopFrag", "Select Item", "These spend Fragments or Ectoplasm", FRAG_ORDER, "Reroll Race")
	tShop:Button("Buy Fragments Item", "Press it twice within 4 seconds to confirm", function()
		local nm = Flags.ShopFrag or "Reroll Race"
		if os.clock() - (genv.MoonFragAt or 0) < 4 and genv.MoonFragName == nm then
			genv.MoonFragAt = 0
			buy(nm, FRAG[nm])
		else
			genv.MoonFragAt, genv.MoonFragName = os.clock(), nm
			note("Press again within 4 seconds to buy: " .. nm, 4)
		end
	end, IC.star)
	tShop:Section("Fruit Dealer")
	local function norm(s) return string.lower(string.gsub(tostring(s), "[^%w]", "")) end
	local Snipe = { n = 0, m = 0 }
	local function buyFruit(want, mirage, silent)
		local ok, msg = E.BuyFruit(want, mirage, silent)
		if msg and (not silent or ok) then note((silent and "Fruit Sniper: " or "") .. msg, ok and 6 or 4) end
		return ok
	end
	tShop:Dropdown("ShopFruitN", "Select Fruit (Normal Dealer)", "Fruit used by Buy Selected Fruit and the Sniper", FRUITS, "None")
	tShop:Button("Buy Selected Fruit", "Buys the fruit from the normal dealer if it is in stock", function()
		if (Flags.ShopFruitN or "None") == "None" then note("Select a fruit first", 3) return end
		task.spawn(function() buyFruit(Flags.ShopFruitN, false, false) end)
	end, IC.heart)
	tShop:Toggle("SnipeOn", "Fruit Sniper (Normal Dealer)", "Buys the selected fruit as soon as it is in stock (checks every 10s)", false, nil, IC.eye)
	tShop:Dropdown("SnipeMFruit", "Select Fruit (Mirage Dealer)", "Fruit for the Advanced Fruit Dealer on Mirage Island", FRUITS, "None")
	tShop:Button("Buy Selected Fruit (Mirage)", "Buys the fruit from the Advanced Fruit Dealer if it is in stock", function()
		if (Flags.SnipeMFruit or "None") == "None" then note("Select a fruit first", 3) return end
		task.spawn(function() buyFruit(Flags.SnipeMFruit, true, false) end)
	end, IC.heart)
	tShop:Toggle("SnipeMOn", "Fruit Sniper (Mirage Dealer)", "Buys the selected fruit as soon as the Advanced Dealer has it", false, nil, IC.eye)
	tShop:Button("Go To Advanced Fruit Dealer", "Flies to the dealer (only exists while Mirage Island is up)", function()
		local p = findNpc("Advanced Fruit Dealer")
		if not p then note("Mirage Island is not in this server", 4) return end
		goThen(p, function() end)
	end, IC.link)
	task.spawn(function()
		while running() do
			task.wait(3)
			pcall(function()
				local now = os.clock()
				if Flags.SnipeOn == true and (Flags.ShopFruitN or "None") ~= "None" and now - Snipe.n > 10 then
					Snipe.n = now
					if buyFruit(Flags.ShopFruitN, false, true) then Snipe.n = now + 110 end
				end
				if Flags.SnipeMOn == true and (Flags.SnipeMFruit or "None") ~= "None" and now - Snipe.m > 10 then
					Snipe.m = now
					if buyFruit(Flags.SnipeMFruit, true, true) then Snipe.m = now + 110 end
				end
			end)
		end
	end)
end

-- ============================================================================
--  RAID + FISHING
-- ============================================================================
do
local function __run()
	local function note(m, t) pcall(Lib.Notify, "Moon Hub", m, t or 4) end
	local function anyOf(a, b, c) return Flags[a] == true or Flags[b] == true or Flags[c] == true end
	local function tool(n)
		for _, c in ipairs({ LP.Character, LP.Backpack }) do
			local t = c and c:FindFirstChild(n)
			if t then return t end
		end
	end
	local function lvl()
		local v = 0
		pcall(function() v = LP.Data.Level.Value end)
		return v
	end
	local function dist(pos)
		local r = myRoot()
		return r and (r.Position - pos).Magnitude or 1e9
	end
	local function unequip()
		local _, hum = myRoot()
		if hum then pcall(function() hum:UnequipTools() end) end
	end

	-- ------------------------------------------------------------ raid
	local RAIDS = { "Flame", "Sand", "Ice", "Light", "Dark", "Magma", "Quake", "Spider", "Buddha", "Dough", "Phoenix" }
	local ADV = { Dough = true, Phoenix = true }
	local PRICE = { kilo = 5000, rocket = 5000, spin = 7500, blade = 30000, spring = 60000, bomb = 80000, smoke = 100000, spike = 180000,
		flame = 250000, falcon = 300000, ice = 350000, sand = 420000, door = 400000, dark = 500000, eagle = 550000, revive = 550000,
		diamond = 600000, light = 650000, rubber = 750000, barrier = 800000, ghost = 940000, magma = 960000, quake = 1000000,
		buddha = 1200000, love = 1300000, creation = 1400000, spider = 1500000, sound = 1700000, phoenix = 1800000, portal = 1900000,
		lightning = 2100000, tiger = 5000000, rumble = 2100000, pain = 2300000, paw = 2300000, blizzard = 2400000, gravity = 2500000, mammoth = 2700000, trex = 2700000,
		dough = 2800000, shadow = 2900000, venom = 3000000, gas = 3200000, control = 3200000, spirit = 3400000, dragon = 3500000,
		yeti = 5000000, leopard = 5000000, kitsune = 8000000 }
	local R = { pressAt = 0, doneAt = 0, was = false, lastAct = 0, payAt = 0, fails = 0, awAt = 0, travelAt = 0 }
	local function priceOf(name)
		local low = string.lower(tostring(name))
		if string.find(low, "skin", 1, true) then return nil end
		low = string.gsub(low, "[^%a]", "")
		local best
		for k, v in pairs(PRICE) do
			if string.sub(low, 1, #k) == k and (not best or #k > #best[1]) then best = { k, v } end
		end
		return best and best[2]
	end
	local function hasChip() return tool("Special Microchip") ~= nil end
	local function nearIsland()
		local wo = WS:FindFirstChild("_WorldOrigin")
		local loc = wo and wo:FindFirstChild("Locations")
		if not loc then return nil end
		local bestN, bestP = 0, nil
		for _, ch in ipairs(loc:GetChildren()) do
			local n = tonumber(string.match(ch.Name, "^Island (%d+)$") or "")
			if n and n > bestN then
				local pos
				if ch:IsA("BasePart") then pos = ch.Position
				else
					local ok, cf = pcall(function() return ch:GetPivot() end)
					if ok and cf then pos = cf.Position end
				end
				if pos then bestN, bestP = n, pos end
			end
		end
		return bestP, bestN
	end
	local function raidActive()
		-- a raid that looked stuck (nothing to kill and no new island for a long time) counts as over for a while
		if os.clock() < (R.ignoreUntil or 0) then return false end
		if LP:GetAttribute("IslandRaiding") == true then return true end
		local ok, v = pcall(function() return LP.PlayerGui.Main.TopHUDList.RaidTimer.Visible end)
		if ok and v == true then
			if nearIsland() then R.lastAct = os.clock() return true end
			if os.clock() - R.lastAct < 20 then return true end
		end
		return false
	end
	local function scientistCF()
		for _, folder in ipairs({ WS:FindFirstChild("NPCs"), WS }) do
			if folder then
				for _, d in ipairs(folder:GetChildren()) do
					local l = string.lower(d.Name)
					if d:IsA("Model") and (string.find(l, "scientist", 1, true) or string.find(l, "mysterious", 1, true)) then
						local p = d:FindFirstChild("HumanoidRootPart") or d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")
						if p then return p.CFrame end
					end
				end
			end
		end
		if E.Sea == 2 then return CFrame.new(-6438, 250, -4501) end
		if E.Sea == 3 then return CFrame.new(-5017, 313, -2832) end
	end
	local function raidButton()
		local map = WS:FindFirstChild("Map")
		if not map then return nil end
		local btn
		pcall(function()
			if E.Sea == 3 then btn = map["Boat Castle"].RaidSummon2.Button.Main
			elseif E.Sea == 2 then btn = (map.CircleIsland:FindFirstChild("RaidSummon2") or map.CircleIsland.RaidSummon).Button.Main end
		end)
		if not (btn and btn:FindFirstChildOfClass("ClickDetector")) then
			btn = nil
			local sm = map:FindFirstChild("RaidSummon2", true) or map:FindFirstChild("RaidSummon", true)
			local m = sm and sm:FindFirstChild("Main", true)
			if m and m:FindFirstChildOfClass("ClickDetector") then btn = m end
		end
		return btn
	end
	local function waitFor(fn, t)
		local t0 = os.clock()
		while os.clock() - t0 < t do
			if fn() then return true end
			task.wait(0.1)
		end
		return fn() and true or false
	end
	local function holdFruit(adv)
		-- a fruit already in the bag is used first
		local function bagFruit()
			for _, c in ipairs({ LP.Character, LP.Backpack }) do
				for _, t in ipairs(c and c:GetChildren() or {}) do
					if t:IsA("Tool") and string.find(t.Name, "Fruit", 1, true) then
						local p = priceOf(t:GetAttribute("OriginalName") or t.Name)
						if p and ((adv and p >= 1000000 and p <= 2500000) or (not adv and p < 1000000)) then return t end
					end
				end
			end
		end
		local f = bagFruit()
		if not f then
			local cands, seenN = {}, {}
			for _, src in ipairs({ "getInventoryFruits", "GetFruits" }) do
				local ok, inv = invoke(src)
				if ok and type(inv) == "table" then
					for k, it in pairs(inv) do
						local nm = type(it) == "table" and (it.Name or it.name or it.FruitName) or (type(it) == "string" and it) or (type(k) == "string" and k)
						local p = nm and (type(it) == "table" and tonumber(it.Price or it.price or it.Value) or priceOf(nm))
						if nm and p and not seenN[nm] and ((adv and p >= 1000000 and p <= 2500000) or (not adv and p < 1000000)) then
							seenN[nm] = true
							cands[#cands + 1] = { nm, p }
						end
					end
				end
				if #cands > 0 then break end
			end
			table.sort(cands, function(x, y) return x[2] < y[2] end)
			for i = 1, math.min(4, #cands) do
				local nm = cands[i][1]
				local base = string.match(nm, "^([^%-%s]+)") or nm
				local vs, vseen = {}, {}
				for _, v in ipairs({ nm, base .. "-" .. base, base .. " Fruit", base }) do
					if not vseen[v] then vseen[v] = true vs[#vs + 1] = v end
				end
				for _, v in ipairs(vs) do
					say("Auto Pay: taking " .. v .. " out of the inventory")
					invoke("LoadFruit", v)
					-- the fruit takes a moment to show up in the backpack: wait for it instead of trying the next name at once
					local tw = os.clock()
					repeat task.wait(0.1) f = bagFruit() until f or os.clock() - tw > 2.5
					if f then break end
				end
				if f then break end
			end
		end
		if f and f.Parent ~= LP.Character then
			local _, hum = myRoot()
			if hum then pcall(function() hum:EquipTool(f) end) end
			task.wait(0.3)
		end
		return f
	end
	-- stands up from the boat (the boat trip ends near the target): jump off before flying the last part
	local function leaveBoat(target)
		local root, hum = myRoot()
		if not (root and hum and hum.SeatPart) then return end
		if target and (root.Position - target).Magnitude > 700 then return end
		local seat = hum.SeatPart
		say("Leaving the boat")
		Sail.wp = nil
		pcall(function() hum.Sit = false end)
		pcall(function()
			for _, d in ipairs(seat:GetDescendants()) do
				if (d:IsA("Weld") or d:IsA("WeldConstraint")) and (d.Name == "SeatWeld" or d.Part1 == root or d.Part0 == root) then d:Destroy() end
			end
		end)
		pcall(function() seat.AssemblyLinearVelocity = Vector3.zero end)
		pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end)
		task.wait(0.15)
	end
	-- the trade and the raid button both work from the spot over the Castle (no need to walk up to the Scientist or to the button)
	local function raidSpot()
		if E.Sea == 3 then return Vector3.new(-5034.37, 315.0, -2949.36) end
		if E.Sea == 2 then return Vector3.new(-6521.95, 307.73, -4813.02) end
	end
	-- the chip is bought from wherever you are (the trade does not need the Scientist): the fruit comes out of the inventory and the trade is asked right away
	local function payChip()
		local rt = Flags.RaidType or "Flame"
		local adv = ADV[rt] == true
		if hasChip() then return true end
		if Flags.RaidFruit ~= true then
			unequip()
			task.wait(0.2)
		end
		say("Trading for the chip")
		invoke("RaidsNpc", "Check")
		local _, res0 = invoke("RaidsNpc", "Select", rt)
		R.reply = tostring(res0)
		if waitFor(hasChip, 0.8) then return true end
		if Flags.RaidFruit == true then
			if not holdFruit(adv) then say("Auto Pay: no fruit of the right price in the inventory") return false end
			for _ = 1, 3 do
				local _, res = invoke("RaidsNpc", "Select", rt)
				R.reply = tostring(res)
				if waitFor(hasChip, 1.2) then return true end
			end
		end
		-- not enough with the fruit: try with Beli
		for _, a in ipairs({ { "RaidsNpc", "Select", rt, "Beli" }, { "RaidsNpc", "Buy", rt } }) do
			if hasChip() then break end
			invoke(table.unpack(a))
			waitFor(hasChip, 1)
		end
		return hasChip()
	end
	local function startRaid()
		local btn = raidButton()
		local spot = raidSpot()
		-- first try from the Castle spot; when two tries from there did not start it, walk up to the button
		if spot and (R.spotTries or 0) < 2 then
			if dist(spot) > 5 then
				leaveBoat(spot)
				say("Going to the raid spot")
				E.TpFast(CFrame.new(spot))
				return
			end
		elseif btn then
			if dist(btn.Position) > 14 then
				leaveBoat(btn.Position)
				say("Going to the Raid button")
				E.Tp(btn.CFrame * CFrame.new(0, 3, 5))
				return
			end
		else
			local area = scientistCF()
			if area and dist(area.Position) > 25 then
				say("Going to the raid area")
				E.Tp(area * CFrame.new(0, 3, 6))
				return
			end
			say("Raid button not found near the raid area")
			return
		end
		if not btn then say("Raid button not found near the raid area") return end
		say("Starting the Raid")
		unequip()
		task.wait(0.3)
		pcall(function() fireclickdetector(btn:FindFirstChildOfClass("ClickDetector")) end)
		R.pressAt = os.clock()
		R.spotTries = (R.spotTries or 0) + 1
	end
	-- the islands of the raid ("Island 1" ... "Island 5"), nearest to the player first
	local function raidIslands()
		local out = {}
		local root = myRoot()
		local wo = WS:FindFirstChild("_WorldOrigin")
		local loc = wo and wo:FindFirstChild("Locations")
		if not (loc and root) then return out end
		for _, ch in ipairs(loc:GetChildren()) do
			local n = tonumber(string.match(ch.Name, "^Island%s*(%d+)") or "")
			if n then
				local pos
				if ch:IsA("BasePart") then pos = ch.Position
				else
					local ok, cf = pcall(function() return ch:GetPivot() end)
					if ok and cf then pos = cf.Position end
				end
				if pos and (pos - root.Position).Magnitude <= 3000 then out[#out + 1] = { n = n, pos = pos, d = (pos - root.Position).Magnitude } end
			end
		end
		table.sort(out, function(a, b) return a.d < b.d end)
		return out
	end
	local function islandByNumber(list, n)
		for _, it in ipairs(list) do if it.n == n then return it end end
	end
	-- Kill Aura: enemies within 600 studs of the island centers die at once. Island mode: only islands 4 and 5. Full mode: every island of the raid
	local function auraCenters(mode)
		local out = {}
		for _, it in ipairs(raidIslands()) do
			if mode == 2 or it.n >= 4 then out[#out + 1] = it.pos end
		end
		return out
	end
	local auraKills = 0
	task.spawn(function()
		while running() do
			task.wait(0.1)
			local mode = Flags.RaidFullAura == true and 2 or (Flags.RaidAura == true and 1 or 0)
			if mode > 0 and Flags.RaidKill == true and raidActive() then
				pcall(function()
					pcall(sethiddenproperty, LP, "SimulationRadius", math.huge)
					local centers = auraCenters(mode)
					if #centers == 0 then return end
					local en = WS:FindFirstChild("Enemies")
					for _, m in ipairs(en and en:GetChildren() or {}) do
						local h, r = m:FindFirstChild("Humanoid"), m:FindFirstChild("HumanoidRootPart")
						if h and r and h.Health > 0 then
							for _, c in ipairs(centers) do
								if (r.Position - c).Magnitude <= 600 then
									pcall(function() m:BreakJoints() end)
									h.Health = 0
									r.CanCollide = false
									local hd = m:FindFirstChild("Head")
									if hd then hd:Destroy() end
									auraKills = auraKills + 1
									break
								end
							end
						end
					end
				end)
			end
		end
	end)
	-- aura mode: stand over the middle of the island while the aura kills, go to the next island when it is empty (returns false to use the normal fight)
	local auraIdleSince, auraEnemySince
	local function auraStand(mode)
		local list = raidIslands()
		local cur = list[1]
		if not cur or (mode == 1 and cur.n < 4) then auraIdleSince, auraEnemySince = nil, nil return false end
		local has = false
		local en = WS:FindFirstChild("Enemies")
		for _, m in ipairs(en and en:GetChildren() or {}) do
			local h, r = m:FindFirstChild("Humanoid"), m:FindFirstChild("HumanoidRootPart")
			if h and r and h.Health > 0 and (r.Position - cur.pos).Magnitude <= 600 then has = true break end
		end
		local now = os.clock()
		if has then
			auraIdleSince = nil
			auraEnemySince = auraEnemySince or now
			if now - auraEnemySince > 8 then return false end   -- something does not die: the normal fight takes over
		else
			auraEnemySince = nil
			auraIdleSince = auraIdleSince or now
		end
		local goal = cur
		if not has and now - auraIdleSince >= 1 then goal = islandByNumber(list, cur.n + 1) or cur end
		say(mode == 2 and "Raid: Full Kill Aura" or "Raid: Kill Aura")
		R.fight = os.clock()
		E.Tp(CFrame.new(goal.pos + Vector3.new(0, 80, 0)))
		return true
	end
	local function raidMobs()
		local out = {}
		local en = WS:FindFirstChild("Enemies")
		local root = myRoot()
		if not en or not root then return out end
		for _, m in ipairs(en:GetChildren()) do
			local h, r = m:FindFirstChild("Humanoid"), m:FindFirstChild("HumanoidRootPart")
			if h and r and h.Health > 0 then
				local d = (r.Position - root.Position).Magnitude
				if d < 3500 then out[#out + 1] = { m, d } end
			end
		end
		table.sort(out, function(a, b) return a[2] < b[2] end)
		return out
	end
	local function fight()
		local aura = Flags.RaidFullAura == true and 2 or (Flags.RaidAura == true and 1 or 0)
		if aura > 0 and auraStand(aura) then return end
		local list = raidMobs()
		local best = list[1]
		if best then
			R.idleSince = nil
			local m = best[1]
			say("Raid: killing " .. m.Name)
			R.fight = os.clock()
			if best[2] > 250 then
				local r = m:FindFirstChild("HumanoidRootPart")
				if r then E.Tp(CFrame.new(r.Position + Vector3.new(0, 30, 0))) end
				return
			end
			-- the mobs close to this one are pulled in, and the next close ones are killed in the same pass (no idle 0.2 s between mobs)
			pcall(function() local r0 = m:FindFirstChild("HumanoidRootPart") if r0 then E.BringAt(r0.Position) end end)
			for i = 1, math.min(6, #list) do
				local mm = list[i][1]
				if i > 1 and (list[i][2] > 250 or not mm.Parent) then break end
				local t0 = os.clock()
				repeat
					task.wait()
					local hrp = mm:FindFirstChild("HumanoidRootPart")
					if mm.Parent and hrp then
						local p = hrp.Position
						E.Kill(mm, CFrame.new(p.X, p.Y + (Flags.Height or 15), p.Z))
					end
				until not E.Owns("RaidMaster") or not mm.Parent or not mm:FindFirstChild("Humanoid") or mm.Humanoid.Health <= 0 or os.clock() - t0 > 20
				if not E.Owns("RaidMaster") or not raidActive() then break end
			end
			return
		end
		-- nothing to kill and no new island for 45 s: the raid is over (the game left a flag or the timer behind), so the farm goes back to paying and starting the next one
		R.idleSince = R.idleSince or os.clock()
		-- the raid timer of the screen is gone: the raid is over, no need to wait long
		local tOk, tVis = pcall(function() return LP.PlayerGui.Main.TopHUDList.RaidTimer.Visible end)
		local limit = (tOk and tVis == false) and 12 or 25
		if os.clock() - R.idleSince > limit then
			R.idleSince = nil
			R.ignoreUntil = os.clock() + 20
			say("Raid: nothing left to kill, going for the next raid")
			return
		end
		local isl, num = nearIsland()
		if isl then
			-- the newest island is where the next wave is. When you are already on it and it is empty, the next island has not appeared yet (the boat is on its way):
			-- stay where you are instead of flying back to the middle of the island again and again
			if R.isleNum ~= num then R.isleNum, R.isleReached, R.idleSince = num, false, nil end
			local d = dist(isl)
			if d <= 450 then R.isleReached = true end
			if R.isleReached and d <= 900 then
				say("Raid: waiting for the next island")
				return
			end
			say("Raid: going to the next island")
			E.Tp(CFrame.new(isl + Vector3.new(0, 60, 0)))
			return
		end
		say("Raid: waiting for mobs")
	end
	E.HasWork.RaidMaster = function()
		if E.Sea == 1 then return false end
		if raidActive() then return true end
		if os.clock() - R.doneAt < 4 then return true end
		if R.pressAt > 0 and os.clock() - R.pressAt < 25 and not hasChip() then return true end
		if hasChip() then return Flags.RaidStart == true end
		return Flags.RaidPay == true and lvl() >= 1100 and os.clock() >= R.payAt
	end
	loop("RaidMaster", function()
		if raidActive() then
			R.was = true
			R.spotTries = 0
			if Flags.RaidKill == true then fight() else say("Raid running") task.wait(0.5) end
			return
		end
		if R.was then R.was = false R.doneAt = os.clock() R.isleNum, R.isleReached = nil, false end
		if os.clock() - R.doneAt < 4 then say("Raid finished: collecting") return end
		if Flags.RaidAwaken == true and os.clock() - R.awAt > 10 then
			R.awAt = os.clock()
			invoke("Awakener", "Check")
			invoke("Awakener", "Awaken")
		end
		local chip = hasChip()
		if not chip and R.pressAt > 0 and os.clock() - R.pressAt < 25 then say("Waiting for the raid to start") return end
		if not chip and Flags.RaidPay == true and os.clock() >= R.payAt then
			local r = payChip()
			if r == nil then return end
			if r == true then R.fails = 0 chip = true
			else
				R.fails = R.fails + 1
				R.payAt = os.clock() + (R.fails < 3 and 10 or 60)
			end
		end
		if chip and Flags.RaidStart == true and os.clock() - R.pressAt > 8 then startRaid() end
	end, 0.2)
	local function raidMaster()
		Flags.RaidMaster = (Flags.RaidStart == true or Flags.RaidPay == true or Flags.RaidKill == true)
	end
	task.spawn(function()
		while running() do
			raidMaster()
			task.wait(1)
		end
	end)
	NT.Raid:Section("Select Raid")
	NT.Raid:Dropdown("RaidType", "Raid", "Normal raids cost a chip bought with Beli or a cheap fruit. Dough and Phoenix cost a 1M+ fruit or fragments", RAIDS, "Flame")
	NT.Raid:Section("Raid")
	NT.Raid:Toggle("RaidPay", "Auto Pay", "Goes to the Mysterious Scientist and buys the chip of the selected raid (level 1100+)", false, raidMaster, IC.star)
	NT.Raid:Toggle("RaidFruit", "Pay With Fruit", "Uses a fruit from the bag or storage instead of Beli (cheapest one that fits the raid)", false, nil, IC.heart)
	NT.Raid:Toggle("RaidStart", "Auto Start Raid", "Flies to the raid button and starts the selected raid when you have the chip", false, raidMaster, IC.power)
	NT.Raid:Toggle("RaidKill", "Auto Raid", "Kills the raid mobs and moves to the next island until the raid ends", false, raidMaster, IC.swords)
	NT.Raid:Toggle("RaidAura", "Kill Aura (Islands 4 And 5)", "While Auto Raid is on, kills every enemy near the middle of islands 4 and 5 at once, standing over the island, and goes to the next one when it is empty", false, nil, IC.swords)
	NT.Raid:Toggle("RaidFullAura", "Full Kill Aura (All Islands)", "While Auto Raid is on, kills every enemy near the middle of every island of the raid at once and moves from island to island", false, nil, IC.swords)
	NT.Raid:Toggle("RaidAwaken", "Auto Awaken", "Awakens the fruit skills with the Awakener when you have the fragments", false, nil, IC.flame)
	local raidInfo = NT.Raid:Info("Raid status", "What the raid is doing")
	task.spawn(function()
		while running() do
			pcall(function()
				local s = E.Sea == 1 and "Raids only exist in Seas 2 and 3" or (raidActive() and "A raid is running" or (hasChip() and "You have the Special Microchip" or "No chip yet"))
				raidInfo.Set(s .. (R.reply and (" | last reply: " .. R.reply) or ""))
			end)
			task.wait(1)
		end
	end)

	-- ------------------------------------------------------------ fishing
	local RODS_BAITS = { "Basic Bait", "Kelp Bait", "Good Bait", "Abyssal Bait", "Frozen Bait", "Epic Bait", "Carnivore Bait" }
	local Fish = { caught = 0, sold = 0, busy = false, busyAt = 0, castAt = 0, at = {}, stateAt = 0, lastState = nil }
	local function net(name) return netRemote(name) end
	local function request()
		local f = RS:FindFirstChild("FishReplicated")
		return f and f:FindFirstChild("FishingRequest")
	end
	local function call(rf, ...)
		if not rf then return false, "remote not found" end
		local args = table.pack(...)
		local done, ok, res = false, false, nil
		task.spawn(function()
			ok, res = pcall(function() return rf:InvokeServer(table.unpack(args, 1, args.n)) end)
			done = true
		end)
		local t0 = os.clock()
		while not done and os.clock() - t0 < 6 do task.wait(0.05) end
		if not done then return false, "no response" end
		return ok, res
	end
	local function jobs(...) return call(net("RF/JobsRemoteFunction"), ...) end
	local function isRod(t)
		if not (t and t:IsA("Tool")) then return false end
		return string.find(t.Name, "Rod", 1, true) ~= nil or t:FindFirstChild("FishingRodData") ~= nil
	end
	local function findRod()
		local c = LP.Character
		for _, t in ipairs(c and c:GetChildren() or {}) do if isRod(t) then return t, true end end
		for _, t in ipairs(LP.Backpack:GetChildren()) do if isRod(t) then return t, false end end
	end
	local waterFn
	pcall(function()
		local u = RS:FindFirstChild("Util")
		local w = u and u:FindFirstChild("GetWaterHeightAtLocation")
		if w then waterFn = require(w) end
	end)
	local function castTarget(char, hrp, rod)
		local maxDist = tonumber(rod:GetAttribute("MaxLaunchDistance")) or 100
		local water = 0
		if waterFn then
			local ok, h = pcall(waterFn, hrp.Position)
			if ok and tonumber(h) then water = h end
		end
		local head = char:FindFirstChild("Head")
		local origin = head and head.Position or hrp.Position
		local look = hrp.CFrame.LookVector
		local flat = Vector3.new(look.X, 0, look.Z)
		flat = flat.Magnitude > 0.05 and flat.Unit or Vector3.new(0, 0, -1)
		local dist = math.clamp(maxDist * 0.7, 30, 90)
		local top = origin + flat * dist
		local y = nil
		pcall(function()
			local rp = RaycastParams.new()
			rp.FilterType = Enum.RaycastFilterType.Exclude
			rp.FilterDescendantsInstances = { char, WS:FindFirstChild("Characters") or char, WS:FindFirstChild("Enemies") or char }
			local r = WS:Raycast(top + Vector3.new(0, 60, 0), Vector3.new(0, -400, 0), rp)
			if r and r.Position then y = r.Position.Y end
		end)
		if waterFn and water ~= 0 then y = water end
		if not y then y = hrp.Position.Y - 4 end
		return Vector3.new(top.X, y, top.Z)
	end
	local function selectedBait()
		local ok, v = pcall(function() return LP.Data.FishingData:GetAttribute("SelectedBait") end)
		if ok and type(v) == "string" and v ~= "" then return v end
		local ok2, t = pcall(function() return LP.PlayerGui.Main.BottomHUDList.CurrentBait.Text end)
		if ok2 and type(t) == "string" then return string.match(t, "Selected Bait: (.-) x%d+") end
	end
	local function ensureBait()
		local want = Flags.FishBait
		if type(want) ~= "string" or want == "" then return end
		if selectedBait() == want then return end
		if os.clock() - (Fish.at.load or 0) < 5 then return end
		Fish.at.load = os.clock()
		task.spawn(function() invoke("LoadItem", want, { "Usables" }) end)
	end
	local function questActive()
		local pg = LP:FindFirstChild("PlayerGui")
		local q = pg and (pg:FindFirstChild("Quest") or pg:FindFirstChild("QuestGui"))
		return q ~= nil and q:FindFirstChild("Container") ~= nil and q.Container:FindFirstChild("QuestTitle") ~= nil
	end
	local function savedGoal()
		local p = Flags.FishPos
		if type(p) ~= "table" or not tonumber(p.x) then return nil end
		local pos = Vector3.new(p.x, p.y, p.z)
		return CFrame.new(pos, pos + Vector3.new(tonumber(p.lx) or 0, 0, tonumber(p.lz) or -1))
	end
	local function savePos()
		local r = myRoot()
		if not r then return false end
		local look = r.CFrame.LookVector
		Flags.FishPos = { x = r.Position.X, y = r.Position.Y, z = r.Position.Z, lx = look.X, lz = look.Z }
		return true
	end
	local FV = { part = nil, stand = nil, scanning = false }
	function FV.pos(v) return v:IsA("BasePart") and v.Position or (v.PrimaryPart and v.PrimaryPart.Position) end
	function FV.find(root)
		local f = WS:FindFirstChild("ActiveFishingSpots")
		local best, bd = nil, math.huge
		if f then
			for _, v in ipairs(f:GetChildren()) do
				if v.Name == "GoldenVortex" then
					local pos = FV.pos(v)
					if pos then
						local d = (root.Position - pos).Magnitude
						if d < bd then best, bd = v, d end
					end
				end
			end
		end
		return best
	end
	function FV.scan(v)
		if FV.scanning then return end
		FV.scanning = true
		task.spawn(function()
			local vp = FV.pos(v)
			local map = WS:FindFirstChild("Map")
			local best, bd = nil, math.huge
			if vp and map then
				local n = 0
				for _, p in ipairs(map:GetDescendants()) do
					n = n + 1
					if n % 400 == 0 then task.wait() end
					if p:IsA("BasePart") and p.CanCollide and p.Size.X > 4 and p.Size.Z > 4 then
						local top = p.Position.Y + p.Size.Y / 2
						local d = (p.Position - vp).Magnitude
						if top > vp.Y + 1 and d < bd and d < 400 then best, bd = Vector3.new(p.Position.X, top + 3, p.Position.Z), d end
					end
				end
			end
			FV.part, FV.stand, FV.scanning = v, best, false
		end)
	end
	E.HasWork.FishFarm = function() return true end
	loop("FishFarm", function()
		local root, hum, char = myRoot()
		if not char or not root then say("Waiting for your character") return end
		local now = os.clock()
		local skipStay = false
		if Flags.FishVortex == true then
			local v = FV.find(root)
			if v then
				if FV.part ~= v and not FV.scanning then FV.scan(v) end
				if FV.part == v and FV.stand then
					local vp = FV.pos(v)
					if (root.Position - FV.stand).Magnitude > 8 then
						say("Going to the Golden Vortex")
						E.Tp(CFrame.new(FV.stand))
						return
					end
					if vp then
						local face = Vector3.new(vp.X - root.Position.X, 0, vp.Z - root.Position.Z)
						if face.Magnitude > 0.1 and root.CFrame.LookVector:Dot(face.Unit) < 0.98 then
							root.CFrame = CFrame.new(root.Position, root.Position + face.Unit)
						end
					end
					skipStay = true
				else
					say("Golden Vortex found: looking for solid ground nearby")
					return
				end
			end
		end
		if Flags.FishStay == true and not skipStay then
			if not savedGoal() then savePos() end
			local goal = savedGoal()
			if goal and (root.Position - goal.Position).Magnitude > 6 then
				say("Going to the saved fishing spot")
				E.Tp(goal)
				return
			end
			if goal and root.CFrame.LookVector:Dot(goal.LookVector) < 0.98 then
				root.CFrame = CFrame.new(root.Position, root.Position + Vector3.new(goal.LookVector.X, 0, goal.LookVector.Z))
			end
		end
		local rod, equipped = findRod()
		if not rod then say("No fishing rod in your backpack") task.wait(1) return end
		if not equipped then
			say("Equipping the rod")
			pcall(function() hum:EquipTool(rod) end)
			task.wait(0.3)
			return
		end
		if Fish.busy and now - Fish.busyAt > 12 then Fish.busy = false end
		if Fish.busy then return end
		if Flags.FishChest == true and now - (Fish.at.chest or 0) > 1.5 then
			local chest = LP.Backpack:FindFirstChild("Sunken Chest")
			if chest then
				Fish.at.chest = now
				Fish.busy, Fish.busyAt = true, now
				say("Opening a Sunken Chest")
				task.spawn(function()
					pcall(function()
						hum:EquipTool(chest)
						task.wait(0.5)
						local re = chest:FindFirstChild("RemoteEvent")
						if re then
							re:FireServer("Visual")
							task.wait(0.3)
							re:FireServer("Open")
						end
					end)
					Fish.busy = false
				end)
				return
			end
		end
		ensureBait()
		local state, server = rod:GetAttribute("State"), rod:GetAttribute("ServerState")
		local cur = tostring(server or state)
		if cur ~= Fish.lastState then Fish.lastState, Fish.stateAt = cur, now end
		if Flags.FishSkill == true and now - (Fish.at.skill or 0) > 0.5 then
			local charge = rod:GetAttribute("SkillChargeAlpha")
			if charge == nil or tonumber(charge) >= 1 then
				Fish.at.skill = now
				task.spawn(function() call(net("RF/JobToolAbilities"), "Z", true) end)
			end
		end
		if server == "Biting" then
			Fish.busy, Fish.busyAt = true, now
			say("Fish biting: catching it")
			task.spawn(function()
				local rf = request()
				if rf then
					pcall(function()
						rf:InvokeServer("Catching", true)
						task.wait(0.1)
						local ok, r = pcall(function() return rf:InvokeServer("Catch", 1, 1, 1) end)
						task.wait(0.1)
						pcall(function() rf:InvokeServer("Catching", false) end)
						if ok and r ~= false then Fish.caught = Fish.caught + 1 end
						local w = 0
						while w < 3 and rod.Parent and rod:GetAttribute("ServerState") == "Biting" do task.wait(0.1) w = w + 0.1 end
					end)
				end
				Fish.castAt = os.clock() - 1.5
				Fish.busy = false
			end)
		elseif (state == "ReeledIn" or server == "ReeledIn") and now - Fish.castAt > 2.5 then
			Fish.castAt = now
			Fish.busy, Fish.busyAt = true, now
			say("Casting the line" .. (Fish.reply and (" (last: " .. Fish.reply .. ")") or ""))
			task.spawn(function()
				local rf = request()
				if rf then
					pcall(function()
						local target = castTarget(char, root, rod)
						rf:InvokeServer("StartCasting")
						task.wait()
						local okc, rc = pcall(function() return rf:InvokeServer("CastLineAtLocation", target, 100, true) end)
						Fish.reply = tostring(okc) .. " / " .. tostring(rc)
					end)
				end
				Fish.busy = false
			end)
		else
			say("Waiting for a fish (" .. cur .. ")")
			if now - Fish.stateAt > 25 then
				Fish.stateAt = now
				pcall(function() hum:UnequipTools() end)
			end
		end
	end, 0.12)
	task.spawn(function()
		while running() do
			task.wait(0.5)
			pcall(function()
				local now = os.clock()
				if Flags.FishBuyBait == true and now - (Fish.at.craft or 0) > 2 then
					Fish.at.craft = now
					task.spawn(function() call(net("RF/Craft"), "Craft", Flags.FishBait or "Basic Bait", 1, {}) end)
				end
				if Flags.FishQuest == true and now - (Fish.at.ask or 0) > 1 and not questActive() then
					Fish.at.ask = now
					task.spawn(function() jobs("FishingNPC", "Angler", "AskQuest") end)
				end
				if Flags.FishQuestDone == true and now - (Fish.at.done or 0) > 5 then
					Fish.at.done = now
					task.spawn(function() jobs("FishingNPC", "Angler", "CheckQuest") end)
				end
				if Flags.FishSell == true and now - (Fish.at.sell or 0) > 5 then
					Fish.at.sell = now
					task.spawn(function() jobs("FishingNPC", "SellFish") end)
				end
			end)
		end
	end)
	RunService.RenderStepped:Connect(function()
		if Flags.FishSlap ~= true then return end
		pcall(function()
			local pg = LP:FindFirstChildOfClass("PlayerGui")
			local g = pg and pg:FindFirstChild("FishSlapMinigame")
			if not g then return end
			local bar = g:FindFirstChild("Bar")
			local zone, tk, btn = bar and bar:FindFirstChild("GreenZone"), bar and bar:FindFirstChild("Tick"), g:FindFirstChild("SlapButton")
			if zone and tk and btn then
				local p, s, zp, zs = tk.AbsolutePosition, tk.AbsoluteSize, zone.AbsolutePosition, zone.AbsoluteSize
				if p.X < zp.X + zs.X and zp.X < p.X + s.X and p.Y < zp.Y + zs.Y and zp.Y < p.Y + s.Y then firesignal(btn.Activated) end
			end
			local cs = pg:FindFirstChild("ContinueScreen")
			local cont = cs and cs:FindFirstChild("Continue")
			if cont and cont.Visible then firesignal(cont.Activated) end
		end)
	end)
	NT.Fish:Section("Auto Fishing")
	NT.Fish:Toggle("FishFarm", "Auto Fishing", "Equips the rod, casts, and catches every fish by itself", false, nil, IC.wifi)
	NT.Fish:Toggle("FishStay", "Stay At Saved Spot", "Goes back to the saved spot and fishes there (saves your current spot the first time)", true, nil, IC.link)
	NT.Fish:Button("Save Current Spot", "Saves where you are standing as the fishing spot", function()
		note(savePos() and "Fishing spot saved" or "Character not found", 3)
	end, IC.save)
	NT.Fish:Toggle("FishVortex", "Go To Golden Vortex", "During the Golden Vortex event, stands on solid ground near it and fishes toward it", false, nil, IC.rocket)
	NT.Fish:Toggle("FishSkill", "Use Rod Skill", "Uses the rod ability as soon as it is charged", false, nil, IC.flame)
	NT.Fish:Toggle("FishSlap", "Auto Fish Slap", "Hits the minigame button when the marker is over the green zone", false, nil, IC.finger)
	NT.Fish:Toggle("FishChest", "Open Sunken Chests", "Opens Sunken Chests from the backpack while fishing", false, nil, IC.star)
	NT.Fish:Section("Bait")
	NT.Fish:Dropdown("FishBait", "Select Bait", "Bait loaded onto the rod when you own it", RODS_BAITS, "Basic Bait")
	NT.Fish:Toggle("FishBuyBait", "Auto Craft Bait", "Crafts the selected bait over and over", false, nil, IC.wrench)
	NT.Fish:Section("Angler")
	NT.Fish:Toggle("FishQuest", "Auto Fishing Quest", "Asks the Angler for a quest whenever you have none", false, nil, IC.check)
	NT.Fish:Toggle("FishQuestDone", "Auto Finish Quest", "Turns in the Angler quest when it is done", false, nil, IC.check)
	NT.Fish:Toggle("FishSell", "Auto Sell Fish", "Sells the fish you caught every few seconds", false, nil, IC.crown)
	local fishInfo = NT.Fish:Info("Fishing", "Caught so far")
	task.spawn(function()
		while running() do
			pcall(function() fishInfo.Set("Caught " .. Fish.caught .. " | " .. (Fish.lastState and ("rod state " .. Fish.lastState) or "rod idle")) end)
			task.wait(1)
		end
	end)
end
__run()
end

-- ============================================================================
--  RACES + SUB FARM
-- ============================================================================
do
local function __run()
	local V3 = Vector3.new
	local function note(m, t) pcall(Lib.Notify, "Moon Hub", m, t or 4) end
	local function inv(...)
		local ok, res = invoke(...)
		if ok then return res end
		return nil
	end
	local function pdata() return LP:FindFirstChild("Data") end
	-- the race lives in Data.Race (Data.World is the fallback for the other layout); V2 or higher = the race value has an "Evolved" child
	local function raceObj()
		local d = pdata()
		return d and (d:FindFirstChild("Race") or d:FindFirstChild("World"))
	end
	local function raceVal()
		local r = raceObj()
		return r and tostring(r.Value) or "?"
	end
	local function evolved()
		local r = raceObj()
		return r ~= nil and r:FindFirstChild("Evolved") ~= nil
	end
	local function dval(n)
		local d = pdata()
		local v = d and d:FindFirstChild(n)
		return v and tonumber(v.Value) or 0
	end
	local function near(v, r)
		local root = myRoot()
		return root ~= nil and (root.Position - v).Magnitude <= (r or 8)
	end
	local function goTo(v, up) E.Tp(CFrame.new(v.X, v.Y + (up or 0), v.Z)) end
	local function toolByName(n)
		local low = string.lower(n)
		for _, c in ipairs({ LP.Character, LP.Backpack }) do
			for _, t in ipairs(c and c:GetChildren() or {}) do
				if t:IsA("Tool") and string.lower(t.Name) == low then return t end
			end
		end
	end
	local function equipByName(n)
		local t = toolByName(n)
		if t and t.Parent ~= LP.Character then
			local _, hum = myRoot()
			if hum then pcall(function() hum:EquipTool(t) end) end
		end
		return t
	end
	local function findMob(names)
		local en = WS:FindFirstChild("Enemies")
		local root = myRoot()
		if not en then return nil end
		local best, bd
		for _, m in ipairs(en:GetChildren()) do
			for _, n in ipairs(names) do
				if m.Name == n or string.find(m.Name, n, 1, true) == 1 then
					local h, r = m:FindFirstChild("Humanoid"), m:FindFirstChild("HumanoidRootPart")
					if h and r and h.Health > 0 then
						local d = root and (r.Position - root.Position).Magnitude or 0
						if not bd or d < bd then best, bd = m, d end
					end
				end
			end
		end
		return best
	end
	local function kill(m, owner)
		local t0 = os.clock()
		repeat
			task.wait()
			local hrp = m:FindFirstChild("HumanoidRootPart")
			if m.Parent and hrp then
				local p = hrp.Position
				E.Kill(m, CFrame.new(p.X, p.Y + (Flags.Height or 15), p.Z))
			end
		until not E.Owns(owner) or not m.Parent or not m:FindFirstChild("Humanoid") or m.Humanoid.Health <= 0 or os.clock() - t0 > 30
	end
	local hopAt = {}
	local function hop(key, why, secs)
		if os.clock() - (hopAt[key] or 0) < (secs or 30) then return end
		hopAt[key] = os.clock()
		if genv.MoonHop then genv.MoonHop(why) end
	end
	local travelAt = {}
	local function toSea(n)
		if E.Sea == n then return true end
		if os.clock() - (travelAt[n] or 0) > 15 then
			travelAt[n] = os.clock()
			invoke(n == 2 and "TravelDressrosa" or (n == 3 and "TravelZou" or "TravelMain"))
		end
		say("Travelling to Sea " .. n)
		return false
	end

	-- ------------------------------------------------------------ Sea 3 tab: Auto Tushita and Auto Mastery Sword
	;(function()
		local RIP = "rip_indra True Form"
		local SHIP_AT = Vector3.new(923.21252441406, 126.9760055542, 32852.83203125)
		local SHIP_DOOR = Vector3.new(-6508.56, 89.03, -132.84)
		local function bossItem() return Flags.MasteryBossItem or "Sword" end
		local LONGMA_AT = Vector3.new(-10237, 339, 8758)
		local T = { joinAt = os.clock(), invAt = 0, progAt = 0, progress = nil, phase = "scan", guestAt = nil, since = nil, holdUntil = 0, enterAt = 0, noCap = nil, extra = {} }
		local tRow, sRow
		local function tell(row, text) if row then row.Set(text) end say(text) end

		-- Guests and Longma can be outside Workspace.Enemies
		local function living(name, contains)
			local out = {}
			local root = myRoot()
			if not root then return out end
			for _, folderName in ipairs({ "Enemies", "Characters", "NPCs" }) do
				local folder = WS:FindFirstChild(folderName)
				if folder then
					for _, m in ipairs(folder:GetChildren()) do
						local match = m.Name == name or (contains and string.find(string.lower(m.Name), string.lower(name), 1, true) ~= nil)
						if match and m:IsA("Model") and m ~= LP.Character and not game:GetService("Players"):GetPlayerFromCharacter(m) then
							local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
							if h and r and h.Health > 0 then out[#out + 1] = { m, r, (r.Position - root.Position).Magnitude } end
						end
					end
				end
			end
			table.sort(out, function(a, b) return a[3] < b[3] end)
			return out
		end
		local prevET = E.ExtraTargets
		E.ExtraTargets = function(root)
			if not E.Owns("Tushita") then return prevET and prevET(root) or nil end
			local list = {}
			for _, it in ipairs(T.extra) do
				if it[1].Parent and it[2].Parent and it[1].Parent.Name ~= "Enemies" and (it[2].Position - root.Position).Magnitude <= 90 then list[#list + 1] = { it[1], it[2] } end
			end
			return list
		end
		local function hasTool(name)
			for _, c in ipairs({ LP.Character, LP:FindFirstChild("Backpack") }) do
				local t = c and c:FindFirstChild(name)
				if t and t:IsA("Tool") then return true end
			end
			return false
		end
		local prevWO = E.WeaponOverride
		E.WeaponOverride = function()
			if E.Owns("Tushita") then return hasTool("Holy Torch") and "@Holy Torch" or "Melee" end
			if E.Owns("SwordMastery") then return bossItem() end
			return prevWO and prevWO() or nil
		end

		local function attack(model)
			local r = model:FindFirstChild("HumanoidRootPart")
			if not r then return end
			E.Equip(E.WeaponNow())
			E.Kill(model, CFrame.new(r.Position + Vector3.new(0, Flags.Height or 15, 0), r.Position))
		end
		local function waterfall()
			local map = WS:FindFirstChild("Map")
			return map and map:FindFirstChild("Waterfall")
		end
		local function posOf(fn)
			local ok, inst = pcall(fn)
			if not ok or not inst then return nil end
			if inst:IsA("BasePart") then return inst.Position end
			if inst:IsA("Model") then return inst:GetPivot().Position end
			local part = inst:FindFirstChildWhichIsA("BasePart", true)
			return part and part.Position or nil
		end
		local function waterfallPoint() return posOf(function() return waterfall().IslandModel.IslandChunks.F:GetChildren()[44].Model:GetChildren()[27] end) end
		local function katanaPoint() return posOf(function() return waterfall().SealedKatana.Hitbox end) end
		local function gatePoint() return posOf(function() return waterfall().IslandModel:GetChildren()[328].Model["Meshes/cavegate_Cube.010"] end) end
		local function go(pos) E.Tp(CFrame.new(pos)) end
		local function near(pos, range)
			local root = myRoot()
			return root ~= nil and (root.Position - pos).Magnitude <= range
		end
		local function ripUp()
			return #living(RIP) > 0 or game:GetService("ReplicatedStorage"):FindFirstChild(RIP) ~= nil
		end
		local function finishTushita()
			tell(tRow, "Tushita obtained!")
			Lib.Notify("Moon Hub", "Tushita obtained!", 5)
			local c = Lib.Controls and Lib.Controls.Tushita
			if c then c.set(false) end
		end

		loop("Tushita", function()
			if E.Sea ~= 3 then tell(tRow, "Tushita: only works in Sea 3") task.wait(2) return end
			local root = myRoot()
			if not root then return end
			if hasTool("Tushita") then finishTushita() return end
			if os.clock() - T.invAt > 20 then
				T.invAt = os.clock()
				local _, inventory = invoke("getInventory")
				if type(inventory) == "table" then
					for _, item in pairs(inventory) do
						if type(item) == "table" and item.Name == "Tushita" then finishTushita() return end
					end
				end
			end
			if os.clock() - T.progAt > 1.5 then
				T.progAt = os.clock()
				local _, progress = invoke("TushitaProgress")
				T.progress = type(progress) == "table" and progress or nil
				T.fresh = true
			end
			local progress = T.progress or {}
			local torches = type(progress.Torches) == "table" and progress.Torches or {}
			local lit = 0
			for i = 1, #torches do
				if torches[i] then lit = lit + 1 end
			end

			-- torches lit or door open: kill Longma
			if progress.OpenedDoor or (#torches > 0 and lit == #torches) then
				T.extra = living("Longma")
				if #T.extra > 0 then
					tell(tRow, "Tushita: killing Longma")
					attack(T.extra[1][1])
				else
					tell(tRow, "Tushita: going to Longma")
					local far = game:GetService("ReplicatedStorage"):FindFirstChild("Longma")
					local part = far and far:FindFirstChild("HumanoidRootPart")
					go(part and (part.Position + Vector3.new(0, Flags.Height or 15, 0)) or LONGMA_AT)
				end
				return
			end

			-- with the Holy Torch: light the torches at the cave gate
			if hasTool("Holy Torch") then
				T.holdUntil = os.clock() + 20
				T.since = T.since or os.clock()
				E.Equip("@Holy Torch")
				local gate = gatePoint()
				if gate then
					go(gate)
					if not near(gate, 60) and os.clock() - T.since < 20 then tell(tRow, "Tushita: going to the cave gate") return end
				end
				tell(tRow, "Tushita: lighting torches " .. lit .. "/" .. #torches)
				if T.fresh then
					T.fresh = false
					for i = 1, math.max(#torches, 5) do
						if not torches[i] then task.spawn(invoke, "TushitaProgress", "Torch", i) end
					end
				end
				return
			end
			T.since = nil
			if os.clock() < T.holdUntil then tell(tRow, "Tushita: waiting for the door") return end

			local up = ripUp()
			if up and T.phase == "scan" then T.phase, T.arrived, T.guestAt = "katana", nil, nil
			elseif not up and T.phase ~= "scan" then T.phase = "scan" end

			-- Sealed Katana: kill the Guests
			if T.phase == "katana" then
				T.extra = living("Guest", true)
				if #T.extra > 0 then
					T.guestAt = os.clock()
					tell(tRow, "Tushita: killing Guests (" .. #T.extra .. ")")
					attack(T.extra[1][1])
					return
				end
				local hit = katanaPoint()
				if not hit then T.phase, T.arrived = "cave", nil return end
				go(hit + Vector3.new(0, 12, 0))
				tell(tRow, "Tushita: at the Sealed Katana")
				if near(hit + Vector3.new(0, 12, 0), 60) then
					T.arrived = T.arrived or os.clock()
					if (T.guestAt and os.clock() - T.guestAt >= 3) or (not T.guestAt and os.clock() - T.arrived >= 15) then T.phase, T.arrived = "cave", nil end
				end
				return
			end
			if T.phase == "cave" then
				local gate = gatePoint()
				if gate then go(gate) end
				tell(tRow, "Tushita: waiting for the Holy Torch at the cave gate")
				if not gate or near(gate, 60) then
					T.arrived = T.arrived or os.clock()
					if os.clock() - T.arrived >= 20 then T.phase, T.arrived, T.guestAt = "katana", nil, nil end
				end
				return
			end

			-- no rip_indra here: wait at the Waterfall and change server
			local point = waterfallPoint()
			if point then
				go(point)
				if not near(point, 40) and os.clock() - T.joinAt < 60 then tell(tRow, "Tushita: going to the Waterfall") return end
			end
			if os.clock() - T.joinAt < 8 then tell(tRow, "Tushita: looking for rip_indra") return end
			if os.clock() - (T.hopAt or 0) < 10 then return end
			T.hopAt = os.clock()
			tell(tRow, "Tushita: looking for a rip_indra server")
			local ok, found = false, false
			if genv.MoonRipHop then ok, found = pcall(genv.MoonRipHop) end
			if not (ok and found) then
				tell(tRow, "Tushita: no rip_indra server listed, changing server")
				hop("tushita", "no rip_indra", 30)
			end
		end)

		local function hasKind(kind)
			for _, c in ipairs({ LP.Character, LP:FindFirstChild("Backpack") }) do
				for _, t in ipairs(c and c:GetChildren() or {}) do
					if t:IsA("Tool") then
						if kind == "Fruit" then
							if t.ToolTip == "Blox Fruit" then return true end
						elseif t:GetAttribute("WeaponType") == kind then
							return true
						end
					end
				end
			end
			return false
		end
		loop("SwordMastery", function()
			if not toSea(2) then tell(sRow, "Auto Mastery: travelling to Sea 2") task.wait(1) return end
			local root = myRoot()
			if not root then return end
			local item = bossItem()
			if not hasKind(item) then tell(sRow, "Auto Mastery: no " .. item .. " in your inventory") task.wait(2) return end
			E.Equip(item)
			local inside = (root.Position - SHIP_AT).Magnitude <= 1500
			if not inside then
				T.enterFrom = T.enterFrom or os.clock()
				-- the portal request did not work from here: fly to the ship door and ask again from there
				if os.clock() - T.enterFrom > 8 and (root.Position - SHIP_DOOR).Magnitude > 60 then
					tell(sRow, "Auto Mastery: flying to the ship door")
					E.Tp(CFrame.new(SHIP_DOOR))
				else
					tell(sRow, "Auto Mastery: entering the Ghost Ship")
				end
				if os.clock() - T.enterAt > 3 then
					T.enterAt = os.clock()
					local ok, res = invoke("requestEntrance", SHIP_AT)
					if not ok then say("Ship entrance error: " .. tostring(res)) end
				end
				return
			end
			T.enterFrom = nil
			local cap = findMob({ "Cursed Captain" })
			if cap then
				T.noCap = nil
				tell(sRow, "Auto Mastery: killing the Cursed Captain with " .. item)
				attack(cap)
				return
			end
			T.noCap = T.noCap or os.clock()
			tell(sRow, "Auto Mastery: no Cursed Captain here")
			E.Tp(CFrame.new(SHIP_AT + Vector3.new(0, 30, 0)))
			if os.clock() - T.noCap > 10 and os.clock() - (T.capHopAt or 0) > 25 then
				T.capHopAt = os.clock()
				local ok, found = false, false
				if genv.MoonCaptainHop then ok, found = pcall(genv.MoonCaptainHop) end
				if not (ok and found) then hop("swordcap", "Cursed Captain not found", 25) end
			end
		end)

		NT.Sea3:Section("Tushita")
		NT.Sea3:Toggle("Tushita", "Auto Tushita", "Changes server until there is a rip_indra, kills the Guests, lights the torches and kills Longma", false, function(on)
			if on and Lib.Controls.SwordMastery then Lib.Controls.SwordMastery.set(false) end
		end, IC.flame)
		tRow = NT.Sea3:Info("Tushita status", "What it is doing")
		sRow = E.SwordMasteryRow   -- the toggle and this row are in the Mastery Farm tab
	end)()

	-- ------------------------------------------------------------ races
	local RACES = { "Human", "Skypiea", "Fishman", "Mink", "Cyborg", "Ghoul" }
	local SHIP = V3(923.213, 125.39765, 32852.832)
	local SHIP_MOBS = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer" }
	local BUY_POS = V3(921, 125, 33453)
	local MACHINE = V3(-5544, 229, -5938)
	local ORDER_AT = V3(-6300, 16, -4997)
	local ALCH = V3(-2777, 73, -3570)
	local WEN = V3(-1992, 125, -73)
	local LEVER, LDOOR, GREAT = V3(28575, 14937, 72), V3(28610, 14897, 106), V3(2956, 2282, -7216)
	local St = { enterAt = 0, change = 0, reroll = 0, chip = 0, noMobs = nil }
	local function insideShip() return near(SHIP, 1000) end
	local function enterShip()
		if insideShip() then return true end
		if os.clock() - St.enterAt > 4 then St.enterAt = os.clock() inv("requestEntrance", SHIP) end
		return false
	end
	local function fightNames(names, label)
		local m = findMob(names)
		if m then say(label .. ": " .. m.Name) kill(m, "RaceMaster") return true end
		return false
	end

	local function stepReroll()
		if Flags.RcReroll ~= true then return false end
		local want = tostring(Flags.RcTarget or "Ghoul")
		if raceVal() == want then say("Reroll: already " .. want) return false end
		if dval("Fragments") < 3000 then say("Reroll: need 3000 fragments") return false end
		if os.clock() - St.reroll < 3 then return true end
		St.reroll = os.clock()
		say("Rerolling race (now " .. raceVal() .. " -> " .. want .. ")")
		inv("BlackbeardReward", "Reroll", "1")
		inv("BlackbeardReward", "Reroll", "2")
		return true
	end

	local function stepGhoul()
		if Flags.RcGhoul ~= true then return false end
		if raceVal() == "Ghoul" then say("You are a Ghoul already") return false end
		if not toSea(2) then return true end
		if os.clock() - St.change > 12 then St.change = os.clock() inv("Ectoplasm", "Change", 4) end
		local ecto = itemCount("Ectoplasm")
		if ecto < 100 then
			if not enterShip() then say("Entering the Ghost Ship") return true end
			if fightNames(SHIP_MOBS, "Ghoul: Ectoplasm " .. ecto .. "/100") then St.noMobs = nil return true end
			say("Ectoplasm " .. ecto .. "/100: waiting for ship mobs")
			goTo(SHIP, 30)
			St.noMobs = St.noMobs or os.clock()
			if Flags.RcGhoulHop == true and os.clock() - St.noMobs > 25 then hop("ship", "no ship mobs") end
			return true
		end
		St.noMobs = nil
		if toolByName("Hellfire Torch") then
			if near(BUY_POS, 10) then
				say("Buying the race with the Hellfire Torch")
				inv("Ectoplasm", "BuyCheck", 4)
				task.wait(0.2)
				inv("Ectoplasm", "Buy", 4)
			else
				say("Going to the Ectoplasm shop")
				goTo(BUY_POS)
			end
			return true
		end
		local cap = findMob({ "Cursed Captain" })
		if cap then
			if not insideShip() and not enterShip() then say("Entering the Ghost Ship") return true end
			say("Killing the Cursed Captain")
			kill(cap, "RaceMaster")
			return true
		end
		if Flags.RcGhoulHop == true then
			say("No Cursed Captain here: changing server")
			if not insideShip() then enterShip() end
			hop("cap", "Cursed Captain not found", 25)
			return true
		end
		say("The Cursed Captain is not in this server (turn on Ghoul Server Hop)")
		return false
	end

	local function machine()
		local m = WS:FindFirstChild("Map")
		local ci = m and m:FindFirstChild("CircleIsland")
		local rs = ci and ci:FindFirstChild("RaidSummon")
		local b = rs and rs:FindFirstChild("Button")
		local mn = b and b:FindFirstChild("Main")
		return mn, mn and mn:FindFirstChildOfClass("ClickDetector"), ci
	end
	local function useMachine(label)
		local _, cd = machine()
		if not near(MACHINE, 8) then say(label .. ": going to the machine") goTo(MACHINE) return true end
		if cd and fireclickdetector then pcall(fireclickdetector, cd) end
		task.wait(0.6)
		return true
	end
	local function labUnlocked(ci)
		local d = ci and ci:FindFirstChild("SecretLabDoors")
		local c = d and d:FindFirstChild("colormodel")
		return c ~= nil and c.Color.G > c.Color.R
	end
	local function stepCyborg()
		if Flags.RcCyborg ~= true then return false end
		if raceVal() == "Cyborg" then say("You are a Cyborg already") return false end
		if not toSea(2) then return true end
		local chk = inv("CyborgTrainer", "Check")
		local mn, _, ci = machine()
		if chk == 1 or chk == true or (mn and not mn.CanCollide) then
			if dval("Fragments") >= 2500 then
				say("Buying the race (2500 fragments)")
				inv("CyborgTrainer", "Buy")
				task.wait(1)
				return true
			end
			say("Need 2500 fragments (you have " .. dval("Fragments") .. ")")
			return false
		end
		if toolByName("Core Brain") then equipByName("Core Brain") say("Putting the Core Brain in the machine") return useMachine("Cyborg") end
		local order = findMob({ "Order" })
		if order then St.chip = os.clock() say("Killing Order (drops the Core Brain)") kill(order, "RaceMaster") return true end
		if os.clock() - St.chip < 25 then
			say("Microchip used: waiting for Order to spawn")
			goTo(ORDER_AT, 40)
			return true
		end
		if toolByName("Microchip") then
			equipByName("Microchip")
			St.chip = os.clock()
			say("Putting the Microchip in the machine")
			return useMachine("Cyborg")
		end
		if not labUnlocked(ci) then
			if toolByName("Fist of Darkness") then equipByName("Fist of Darkness") say("Opening the lab with the Fist of Darkness") return useMachine("Cyborg") end
			if Flags.RcCyborgHop == true and WS.DistributedGameTime < 4 * 3600 then
				say("Server younger than 4h: hopping for an older one (more chests)")
				hop("old", "looking for an older server", 20)
				return true
			end
			say("Collecting chests for the Fist of Darkness")
			local ok, busy = pcall(genv.MoonChestStep or function() return false end)
			if ok and busy then return true end
			if Flags.RcCyborgHop == true then hop("chest", "no chests here", 25) return true end
			return false
		end
		if dval("Fragments") >= 1000 then
			say("Buying a Microchip (1000 fragments)")
			inv("BlackbeardReward", "Microchip", "2")
			task.wait(1)
			return true
		end
		say("Need 1000 fragments for the Microchip (you have " .. dval("Fragments") .. ")")
		return false
	end

	local function flowerPart(n)
		local p = WS:FindFirstChild(n)
		return (p and p:IsA("BasePart") and p.Transparency ~= 1) and p or nil
	end
	local function stepV2()
		if Flags.RcV2 ~= true or evolved() then return false end
		if raceVal() == "Draco" then say("V2: Draco cannot use the Alchemist") return false end
		if not toSea(2) then return true end
		if dval("Beli") < 500000 then say("V2: need 500,000 Beli") return false end
		local a = inv("Alchemist", "1")
		if a == 0 or a == 2 then
			if near(ALCH, 6) then
				say("V2: talking to the Alchemist")
				inv("Alchemist", a == 0 and "2" or "3")
				task.wait(1)
			else
				say("V2: going to the Alchemist")
				goTo(ALCH)
			end
			return true
		elseif a == 1 then
			for i = 1, 2 do
				if not toolByName("Flower " .. i) then
					local p = flowerPart("Flower" .. i)
					if p then say("V2: collecting Flower " .. i) E.Tp(p.CFrame) return true end
				end
			end
			if not toolByName("Flower 3") then
				local y = flowerPart("Flower3")
				if y then say("V2: collecting Flower 3") E.Tp(y.CFrame) return true end
				local sw = findMob({ "Swan Pirate" })
				if sw then
					say("V2: killing Swan Pirates (Flower 3 drop)")
					kill(sw, "RaceMaster")
					return true
				end
				say("V2: going to the Swan Pirates (Flower 3 drop)")
				E.Tp(CFrame.new(638, 96, 918))
				return true
			end
			if not (toolByName("Flower 1") and toolByName("Flower 2") and toolByName("Flower 3")) then
				say("V2: waiting for night (flowers)")
				goTo(V3(-382, 73, 290))
				return true
			end
		end
		return false
	end

	local function stepV3()
		if Flags.RcV3 ~= true or not evolved() then return false end
		if inv("Wenlocktoad") ~= nil then say("V3: already unlocked") return false end
		if dval("Level") < 1000 then say("V3: need level 1000") return false end
		if dval("Beli") < 2000000 then say("V3: need 2,000,000 Beli") return false end
		if not toSea(2) then return true end
		local w = inv("Wenlocktoad", "1")
		if w == 0 or w == 2 then
			if near(WEN, 6) then
				say("V3: talking to Wenlocktoad")
				inv("Wenlocktoad", w == 0 and "2" or "3")
				task.wait(1)
			else
				say("V3: going to Wenlocktoad")
				goTo(WEN)
			end
			return true
		elseif w == 1 then
			local race = raceVal()
			if race == "Mink" then
				say("V3 (Mink): opening chests")
				local ok, busy = pcall(genv.MoonChestStep or function() return false end)
				return ok and busy and true or false
			elseif race == "Human" then
				if fightNames({ "Diamond", "Orbitus", "Jeremy" }, "V3 (Human)") then return true end
				say("V3 (Human): Diamond / Orbitus / Jeremy not spawned")
				goTo(V3(-382, 73, 290))
				return true
			end
			say("V3 (" .. race .. "): this race needs PvP and is not automated")
		end
		return false
	end

	local function stepLever()
		if Flags.RcLever ~= true then return false end
		local p = inv("RaceV4Progress", "Check")
		if p == 1 then say("V4: beginning") inv("RaceV4Progress", "Begin") return true end
		if p == 2 then
			if not near(LDOOR, 500) then
				say("V4: entering the temple")
				inv("requestEntrance", V3(28283, 14897, 105))
				goTo(LDOOR)
				return true
			end
			if near(LDOOR, 20) then
				task.wait(1)
				inv("RaceV4Progress", "TeleportBack")
				task.wait(0.5)
				goTo(GREAT)
				inv("RaceV4Progress", "Teleport")
			else
				goTo(LDOOR)
			end
			say("V4: progressing")
			return true
		end
		if p == 3 then say("V4: continuing") inv("RaceV4Progress", "Continue") return true end
		local map = WS:FindFirstChild("Map")
		local mystic = map and map:FindFirstChild("MysticIsland")
		local door = inv("CheckTempleDoor")
		if mystic and not door then
			local ct = Lighting.ClockTime
			if ct > 16 or ct < 5 then
				local c = mystic:FindFirstChild("Center")
				if c then
					local top = V3(c.Position.X, 500, c.Position.Z)
					local gear
					for _, ch in ipairs(mystic:GetChildren()) do
						if ch.Name == "Part" and ch:IsA("MeshPart") and ch.Transparency == 0 then gear = ch end
					end
					if gear then
						say("V4: going to the Blue Gear")
						E.Tp(gear.CFrame)
					else
						say("V4: looking at the moon")
						goTo(top)
						if near(top, 200) then
							pcall(function()
								local cam = WS.CurrentCamera
								cam.CFrame = CFrame.lookAt(cam.CFrame.Position, cam.CFrame.Position + Lighting:GetMoonDirection() * 100)
							end)
							task.wait(0.5)
							pcall(function() RS.Remotes.CommE:FireServer("ActivateAbility") end)
						end
					end
					return true
				end
			end
			say("V4: waiting for night (Mirage Island)")
			return false
		elseif door then
			if not near(LEVER, 10) then say("V4: going to the lever") goTo(LEVER) return true end
			pcall(function() fireproximityprompt(map["Temple of Time"].Lever.Prompt.ProximityPrompt, math.huge) end)
			say("V4: pulling the lever")
			return true
		end
		say("V4: Mirage Island not found in this server")
		return false
	end

	local GEARS = { {}, { "Gear1" }, { "Gear2", "Omega" }, { "Gear2", "Alpha" }, { "Gear2", true }, { "Gear2", false }, { "Gear3", "Alpha" }, { "Gear3", "Omega" },
		{ "Gear3", true }, { "Gear3", false }, { "Gear4", "Alpha" }, { "Gear4", true }, { "Gear4", false }, { "Gear5", "Default" }, { "Gear5", true }, { "Gear5", false } }
	local gearAt = 0
	local function chooseGear()
		if os.clock() - gearAt < 20 then return end
		gearAt = os.clock()
		local res = inv("TempleClock", "Check")
		if type(res) == "table" and res.HadPoint ~= true then return end
		local g4 = (type(res) == "table" and res.RaceDetails and res.RaceDetails.B == 2) and "Omega" or "Alpha"
		for _, a in ipairs(GEARS) do
			local args = { "TempleClock", "SpendPoint", table.unpack(a) }
			if a[1] == "Gear4" and a[2] == "Alpha" then args[4] = g4 end
			pcall(invoke, table.unpack(args))
		end
	end
	local function activateV4()
		local c = LP.Character
		local en, tr = c and c:FindFirstChild("RaceEnergy"), c and c:FindFirstChild("RaceTransformed")
		if en and tr and en.Value >= 1 and not tr.Value then
			pcall(function() LP.Backpack.Awakening.RemoteFunction:InvokeServer({ true }) end)
		end
	end
	local idleRace = 0
	local RACE_STEPS = { stepReroll, stepGhoul, stepCyborg, stepV2, stepV3, stepLever }
	E.HasWork.RaceMaster = function()
		if os.clock() < idleRace then return false end
		return Flags.RcReroll == true or Flags.RcGhoul == true or Flags.RcCyborg == true or Flags.RcV2 == true or Flags.RcV3 == true or Flags.RcLever == true
	end
	loop("RaceMaster", function()
		for _, f in ipairs(RACE_STEPS) do
			local ok, busy = pcall(f)
			if not ok then say("Races error: " .. tostring(busy)) elseif busy then return end
		end
		idleRace = os.clock() + 20
	end, 0.2)
	local function raceMaster()
		Flags.RaceMaster = Flags.RcReroll == true or Flags.RcGhoul == true or Flags.RcCyborg == true or Flags.RcV2 == true or Flags.RcV3 == true or Flags.RcLever == true
	end
	task.spawn(function()
		while running() do
			raceMaster()
			if Flags.RcGear == true then pcall(chooseGear) end
			if Flags.RcV4Auto == true then pcall(activateV4) end
			task.wait(2)
		end
	end)

	NT.Race:Section("Race Info")
	local raceInfo = NT.Race:Info("Race", "Current race")
	local resInfo = NT.Race:Info("Resources", "Fragments, Beli and Ectoplasm", IC.frag)
	task.spawn(function()
		while running() do
			pcall(function()
				raceInfo.Set(raceVal() .. (evolved() and " (V2 or higher)" or " (V1)"))
				resInfo.Set("Fragments " .. dval("Fragments") .. " | Beli " .. dval("Beli") .. " | Level " .. dval("Level"))
			end)
			task.wait(2)
		end
	end)
	NT.Race:Section("Reroll")
	NT.Race:Dropdown("RcTarget", "Target Race", "Race the reroll stops at", RACES, "Ghoul")
	NT.Race:Toggle("RcReroll", "Auto Reroll Race", "Rerolls (3000 fragments each) until you get the selected race", false, raceMaster, IC.refresh)
	NT.Sea2:Section("Ghoul Race")
	NT.Sea2:Toggle("RcGhoul", "Auto Fully Ghoul", "100 Ectoplasm on the Ghost Ship + Hellfire Torch from the Cursed Captain, then buys the race", false, raceMaster, IC.flame)
	NT.Sea2:Toggle("RcGhoulHop", "Ghoul: Server Hop", "Changes server when there are no ship mobs or no Cursed Captain", true, nil, IC.wifi)
	NT.Sea2:Section("Cyborg Race")
	NT.Sea2:Toggle("RcCyborg", "Auto Fully Cyborg", "2500 fragments, Fist of Darkness from chests, Microchip, kills Order for the Core Brain", false, raceMaster, IC.cpu)
	NT.Sea2:Toggle("RcCyborgHop", "Cyborg: Server Hop", "Hops to servers with 4h+ uptime and when there are no chests", true, nil, IC.wifi)
	NT.Sea3:Section("Race Trial Areas")
	do
		local function tpArea(p)
			local root = myRoot()
			if not (root and p) then return end
			root.CFrame = CFrame.new(p + Vector3.new(0, 3, 0))
		end
		local DOORS = { Fishman = Vector3.new(28224, 14889, -210), Human = Vector3.new(29237, 14889, -207), Cyborg = Vector3.new(28492, 14901, -426), Skypiea = Vector3.new(28967, 14918, 234), Ghoul = Vector3.new(28672, 14889, 454), Mink = Vector3.new(29020, 14889, -379) }
		local AREAS = {
			{ "Your Race Door", nil }, { "Top Of Great Tree", Vector3.new(2948, 2282, -7214) }, { "Temple Of Time", Vector3.new(28286, 14895, 103) },
			{ "Ancient One", Vector3.new(28982, 14888, -120) }, { "Safe Zone", Vector3.new(28273, 14897, 157) }, { "Ancient Clock", Vector3.new(29552, 15069, -86) },
		}
		for _, a in ipairs(AREAS) do
			NT.Sea3:Button("Go To " .. a[1], "Moves you there right away", function()
				local p = a[2]
				if not p then
					local r
					pcall(function() r = LP.Data.Race.Value end)
					p = DOORS[tostring(r)]
				end
				if p then tpArea(p) else Lib.Notify("Races", "Could not read your race", 4) end
			end, IC.link)
		end
	end
	NT.Race:Section("Race Upgrades")
	NT.Race:Toggle("RcV2", "Auto Upgrade Race V2", "Alchemist quest: collects the 3 flowers (needs 500,000 Beli)", false, raceMaster, IC.rocket)
	NT.Race:Toggle("RcV3", "Auto Upgrade Race V3", "Wenlocktoad quest (level 1000, 2M Beli). Works for Mink and Human", false, raceMaster, IC.rocket)
	NT.Sea3:Section("Race V4")
	NT.Sea3:Toggle("RcLever", "Auto Pull Lever (V4)", "Mirage Island Blue Gear, moon, Temple of Time door and the lever", false, raceMaster, IC.crown)
	NT.Sea3:Toggle("RcGear", "Auto Gears (Ancient Clock)", "Spends the Temple of Time gear points by itself", false, nil, IC.settings)
	NT.Sea3:Toggle("RcV4Auto", "Auto Activate V4", "Turns on the awakening as soon as the race energy is full", false, nil, IC.power)

	-- ------------------------------------------------------------ sub farm
	local SF = { at = {}, cool = {} }
	local function every(key, sec)
		if os.clock() - (SF.at[key] or 0) < sec then return false end
		SF.at[key] = os.clock()
		return true
	end
	local function lvl() return dval("Level") end
	local function equipTool(t)
		local _, hum = myRoot()
		if hum and t and t.Parent ~= LP.Character and every("equip" .. t.Name, 1) then pcall(function() hum:EquipTool(t) end) end
	end
	local function goCF(cf, r, label)
		local root = myRoot()
		if not root then return false end
		if (root.Position - cf.Position).Magnitude <= (r or 10) then return true end
		say("Flying to " .. label)
		E.Tp(cf * CFrame.new(0, 3, 0))
		return false
	end
	local ICE_DOOR = CFrame.new(1347.7124, 37.3751, -1325.6488)
	local BARTILO_NPC = CFrame.new(-456.28952, 73.0200958, 299.895966)
	local JEREMY_POS = CFrame.new(2316, 449, 787)
	local SWAN_AREA = CFrame.new(638, 71, 918)
	local DON_SWAN_ROOM = CFrame.new(2288, 15, 863)
	local PLATES = {
		V3(-1836, 11, 1714), V3(-1850.49, 13.17, 1750.89), V3(-1858.87, 19.37, 1712.01), V3(-1803.94, 16.58, 1750.89), V3(-1858.55, 16.88, 1724.79),
		V3(-1869.54, 15.98, 1681.00), V3(-1800.09, 16.49, 1684.52), V3(-1819.26, 14.79, 1717.90), V3(-1813.51, 14.86, 1724.79),
	}
	local function npcCF(pat)
		for _, root in ipairs({ WS:FindFirstChild("NPCs"), RS:FindFirstChild("NPCs") }) do
			for _, n in ipairs(root and root:GetChildren() or {}) do
				if string.find(string.lower(n.Name), pat, 1, true) then
					local ok, cf = pcall(function() return n:GetPivot() end)
					if ok and cf and cf.Position.Magnitude > 5 then return cf end
				end
			end
		end
	end
	local function iceDoorOpen()
		local ok, door = pcall(function() return WS.Map.Ice.Door end)
		if ok and door and door:IsA("BasePart") then return door.CanCollide == false and door.Transparency >= 0.9 end
		return false
	end
	local function sea2Step()
		if E.Sea ~= 1 then return false end
		if lvl() < 700 then say("Auto Sea 2: needs level 700 (you are " .. lvl() .. ")") return false end
		if (SF.cool.sea2 or 0) > os.clock() then say("Auto Sea 2: paused for a few minutes") return false end
		if not SF.s2Tried then
			SF.s2Tried = true
			SF.s2Wait = os.clock() + 8
			invoke("TravelDressrosa")
		end
		if os.clock() < (SF.s2Wait or 0) then say("Auto Sea 2: trying to travel") return true end
		local boss = findMob({ "Ice Admiral" })
		if boss then say("Auto Sea 2: killing the Ice Admiral") kill(boss, "SubMaster") return true end
		local open = iceDoorOpen()
		local key = toolByName("Key")
		if not key and not open then
			if (SF.cool.s2key or 0) > os.clock() then say("Auto Sea 2: the Detective gave no Key, paused for 2 minutes") return false end
			local dn = npcCF("detective")
			if dn and not goCF(dn, 20, "the Detective") then return true end
			if every("s2key", 5) then
				SF.keyN = (SF.keyN or 0) + 1
				if SF.keyN > 6 then SF.keyN = 0 SF.cool.s2key = os.clock() + 120 return false end
				local _, r = invoke("DressrosaQuestProgress", "Detective")
				SF.s2Reply = tostring(r)
			end
			say("Auto Sea 2: asking the Detective for the Key")
			return true
		end
		SF.keyN = 0
		if key then equipTool(key) end
		if not goCF(ICE_DOOR, 12, "the Ice Castle door") then return true end
		if every("s2travel", 15) then
			SF.s2N = (SF.s2N or 0) + 1
			if SF.s2N > 40 then SF.s2N = 0 SF.cool.sea2 = os.clock() + 300 return false end
			invoke("TravelDressrosa")
		end
		say(open and "Auto Sea 2: door open, waiting for the Ice Admiral" or "Auto Sea 2: at the Ice Castle door with the Key")
		return true
	end
	local function bartiloStep()
		if os.clock() - (SF.bartAt or 0) > 2 then
			SF.bartAt = os.clock()
			local ok, p = invoke("BartiloQuestProgress", "Bartilo")
			SF.bartVal = ok and p or "err"
		end
		local p = SF.bartVal
		if p == "err" then say("Auto Sea 3: could not read Bartilo's quest") return false, false end
		if p == 0 then
			local e = findMob({ "Swan Pirate" })
			if every("s3quest", 30) and not e then
				if not goCF(BARTILO_NPC, 14, "Bartilo") then SF.at.s3quest = 0 return true, false end
				invoke("StartQuest", "BartiloQuest", 1)
				say("Auto Sea 3: took Bartilo's quest")
				return true, false
			end
			if e then say("Auto Sea 3: killing Swan Pirates") kill(e, "SubMaster") return true, false end
			say("Auto Sea 3: going to the Swan Pirates")
			E.Tp(SWAN_AREA * CFrame.new(0, 25, 0))
			return true, false
		elseif p == 1 then
			local e = findMob({ "Jeremy" })
			if e then say("Auto Sea 3: killing Jeremy") kill(e, "SubMaster") return true, false end
			if not goCF(JEREMY_POS, 15, "Jeremy") then return true, false end
			say("Auto Sea 3: waiting for Jeremy to spawn")
			return true, false
		elseif p == 2 then
			local root = myRoot()
			if not root then return true, false end
			SF.plate = SF.plate or 1
			local tgt = PLATES[SF.plate] + V3(0, 1, 0)
			if (root.Position - tgt).Magnitude > 4 then
				say("Auto Sea 3: stepping on the plates " .. SF.plate .. "/" .. #PLATES)
				E.Tp(CFrame.new(tgt))
				return true, false
			end
			SF.plateAt = SF.plateAt or os.clock()
			if os.clock() - SF.plateAt < 0.7 then return true, false end
			SF.plateAt = nil
			SF.plate = SF.plate + 1
			if SF.plate > #PLATES then SF.plate = 1 end
			return true, false
		end
		return false, true
	end
	local function sea3Step()
		local sea = E.Sea
		if sea == 3 then return false end
		if sea == 1 then return sea2Step() end
		if lvl() < 850 then say("Auto Sea 3: needs level 850 (you are " .. lvl() .. ")") return false end
		if (SF.cool.sea3 or 0) > os.clock() then say("Auto Sea 3: paused for a few minutes") return false end
		local busy, done = bartiloStep()
		if busy then return true end
		if not done then return false end
		if lvl() < 1500 then say("Auto Sea 3: the Third Sea needs level 1500 (you are " .. lvl() .. ")") return false end
		if not SF.s3Tried then
			SF.s3Tried = true
			SF.s3Wait = os.clock() + 8
			invoke("TravelZou")
		end
		if os.clock() < (SF.s3Wait or 0) then say("Auto Sea 3: trying to travel") return true end
		local boss = findMob({ "rip_indra", "Rip_Indra", "Don Swan" })
		if boss then say("Auto Sea 3: killing " .. boss.Name) kill(boss, "SubMaster") return true end
		if every("s3z", 15) then
			SF.s3N = (SF.s3N or 0) + 1
			if SF.s3N > 20 then SF.s3N = 0 SF.cool.sea3 = os.clock() + 300 return false end
			local _, c = invoke("ZQuestProgress", "Check")
			if c == 0 then invoke("ZQuestProgress", "Begin") end
			invoke("TravelZou")
		end
		if not goCF(DON_SWAN_ROOM, 25, "Don Swan's room") then return true end
		say("Auto Sea 3: waiting at Don Swan's room")
		return true
	end

	local function legSwordStep()
		if Flags.SubLegSword ~= true then return false end
		if E.Sea ~= 2 then
			if Flags.SubTravel ~= false and every("legtravel", 30) then invoke("TravelDressrosa") end
			say("Legendary Swords: needs Sea 2")
			return Flags.SubTravel ~= false
		end
		if not every("leg", 4) then return false end
		local _, a = invoke("LegendarySwordDealer", "1")
		if a then
			local _, b = invoke("LegendarySwordDealer", "2")
			if b == 0 then say("Legendary Swords: not enough Beli")
			elseif b == 2 then say("Legendary Swords: you already have this sword")
			else say("Legendary Swords: bought " .. tostring(b)) end
		else
			say("Legendary Swords: the dealer has nothing in this server")
			if Flags.SubLegHop == true then hop("leg", "Legendary Sword Dealer empty", 20) end
		end
		return false
	end
	local function ttkStep()
		if Flags.SubTTK ~= true or not every("ttk", 5) then return false end
		local _, r = invoke("MysteriousMan", "2")
		say("TTK: Mysterious Man replied " .. tostring(r))
		return false
	end

	-- ------------------------------------------------------------ Auto Electro (quest of the Mad Scientist, Sea 1)
	-- Sea 1 -> needs 500k Beli (until then it does nothing) -> Mad Scientist: InteractQuestGiver("SkyElectroTeacher") -> flies to the cloud that has the
	-- Cloud_Rumble indicator and hits it with the Gravity click (melee when there is no Gravity fruit) until the indicator is gone -> back to the Mad Scientist
	-- -> last remote (electroFinal, not sent yet)
	do
		local COST = 500000
		local NPC_POS = V3(-5382.27, 14.15, -2150.34)
		local INDICATOR = "Cloud_Rumble_Indicator_Loop_01"

		local function brief(v, depth)
			if type(v) ~= "table" then return tostring(v) end
			if (depth or 0) >= 1 then return "{...}" end
			local out, n = {}, 0
			for k, x in pairs(v) do
				n = n + 1
				if n > 6 then out[#out + 1] = "..." break end
				out[#out + 1] = tostring(k) .. "=" .. brief(x, 1)
			end
			return "{" .. table.concat(out, ", ") .. "}"
		end
		local function money(n)
			if n >= 1000000 then return string.format("%.2fm", n / 1000000) end
			return string.format("%dk", math.floor(n / 1000))
		end
		local function npcCFrame()
			local folder = WS:FindFirstChild("NPCs")
			local n = folder and folder:FindFirstChild("Mad Scientist")
			if n then
				local ok, cf = pcall(function() return n:GetPivot() end)
				if ok and cf and cf.Position.Magnitude > 5 then return cf end
			end
			return CFrame.new(NPC_POS)
		end
		local function skyRoot()
			local map = WS:FindFirstChild("Map")
			return map and (map:FindFirstChild("Sky") or map)
		end
		-- the cloud that has the indicator item (searched by name, not by its place in the list); looked up at most every 0.4 s
		local function findIndicator(st)
			local c = st.ind
			if c and c.Parent and c:IsDescendantOf(WS) then return c end
			st.ind = nil
			if os.clock() - (st.scanAt or 0) < 0.4 then return nil end
			st.scanAt = os.clock()
			local sky = skyRoot()
			if not sky then return nil end
			local found
			for _, cl in ipairs(sky:GetChildren()) do
				local f = cl:FindFirstChild(INDICATOR)
				if f and not st.skip[f] then found = f break end
			end
			if not found then
				local f = sky:FindFirstChild(INDICATOR, true)
				if f and not st.skip[f] then found = f end
			end
			st.ind = found
			return found
		end
		local function indicatorPos(i)
			local sky = skyRoot()
			local p = i
			for _ = 1, 12 do
				if not p or p == sky or p == WS then break end
				if p:IsA("Attachment") then return p.WorldPosition end
				if p:IsA("BasePart") then return p.Position end
				if p:IsA("Model") then
					local ok, cf = pcall(function() return p:GetPivot() end)
					if ok and cf then return cf.Position end
				end
				p = p.Parent
			end
		end
		local function talk(st)
			local rem = netRemote("RF/BonusMomentsGuide")
			if not rem then say("Auto Electro: the remote RF/BonusMomentsGuide was not found") return false end
			st.tries = st.tries + 1
			st.talked = true
			st.fireAt = os.clock()
			task.spawn(function()
				local ok, res = pcall(function() return rem:InvokeServer("InteractQuestGiver", "SkyElectroTeacher") end)
				say("Auto Electro: the Mad Scientist answered " .. (ok and brief(res) or ("with an error: " .. tostring(res))))
			end)
			return true
		end
		-- fallback click with the melee in the hand: tool activation + the game's own swing + a virtual click in the middle of the screen
		local function swing()
			local ch = LP.Character
			local tool = ch and ch:FindFirstChildOfClass("Tool")
			if tool then pcall(function() tool:Activate() end) end
			pcall(E.GameSwing)
			pcall(function()
				VUser:CaptureController()
				local cam = WS.CurrentCamera
				local vp = cam and cam.ViewportSize or Vector2.new(1280, 672)
				VUser:Button1Down(Vector2.new(vp.X / 2, vp.Y / 2))
				VUser:Button1Up(Vector2.new(vp.X / 2, vp.Y / 2))
			end)
		end
		-- the Gravity click on the cloud (the same remote the Gravity click uses on enemies: "TAP", <target position>, <your position>), two taps per click,
		-- with the Gravity fruit kept in the hand. The melee click above is only the fallback for when there is no Gravity fruit (or its remote never shows up)
		local function gravityTool()
			for _, c in ipairs({ LP.Character, LP:FindFirstChild("Backpack") }) do
				for _, t in ipairs(c and c:GetChildren() or {}) do
					if t:IsA("Tool") and string.find(string.lower(t.Name), "gravity", 1, true) then return t end
				end
			end
		end
		local function wantGravity(st)
			return os.clock() >= (st.gravOffUntil or 0) and gravityTool() ~= nil
		end
		-- returns false when the Gravity click cannot be used (no fruit, or its remote did not show up for 3 s): the caller falls back to the melee
		local function gravityClick(st, root, hum, pos)
			local g = gravityTool()
			if not g then return false end
			if g.Parent ~= LP.Character then
				if os.clock() - (st.equipAt or 0) > 0.5 then
					st.equipAt = os.clock()
					pcall(function() hum:EquipTool(g) end)
				end
				task.wait(0.1)
				return true
			end
			local rf = hum:FindFirstChild("")
			if not (rf and rf:IsA("RemoteFunction")) then
				st.noRf = (st.noRf or 0) + 1
				if st.noRf > 30 then
					st.noRf = 0
					st.gravOffUntil = os.clock() + 60
					say("Auto Electro: the Gravity click remote did not show up, using the melee for a minute")
					return false
				end
				task.wait(0.1)
				return true
			end
			st.noRf = 0
			E.GravCloudAt = os.clock()
			if os.clock() - (st.tapAt or 0) >= 0.15 then
				st.tapAt = os.clock()
				local me = root.Position
				for _ = 1, 2 do
					if (st.inflight or 0) < 12 then
						st.inflight = (st.inflight or 0) + 1
						task.spawn(function()
							pcall(function() rf:InvokeServer("TAP", pos, me) end)
							st.inflight = st.inflight - 1
						end)
					end
				end
			end
			task.wait(0.05)
			return true
		end
		-- >>> LAST REMOTE of the quest: fired at the Mad Scientist after the cloud is gone. It is not known yet: it goes here when it is sent.
		-- return true once it was fired; while it returns nil the flow stops at the NPC and says so
		local function electroFinal(st)
			return nil
		end

		-- while the cloud is being hit nothing else (fast attack, weapon loop) swaps the weapon in the hand: the Gravity fruit, or the melee when there is no Gravity
		local prevWOel = E.WeaponOverride
		E.WeaponOverride = function()
			local st = SF.el
			if st and st.phase == "cloud" and E.Owns("SubMaster") then
				local g = wantGravity(st) and gravityTool()
				if g then return "@" .. g.Name end
				return "Melee"
			end
			return prevWOel and prevWOel() or nil
		end

		SF.electro = function()
			if E.Sea ~= 1 then
				toSea(1)
				return true
			end
			local st = SF.el
			if not st then
				st = { phase = "npc", tries = 0, fireAt = 0, skip = setmetatable({}, { __mode = "k" }) }
				SF.el = st
			end
			if st.hold then
				say(st.hold)
				return false
			end
			-- the indicator decides the phase: while one exists the melee goes to it; two seconds without any means the cloud is done
			local ind = findIndicator(st)
			if ind then
				st.goneAt = nil
				st.phase = "cloud"
			elseif st.phase == "cloud" then
				st.goneAt = st.goneAt or os.clock()
				if os.clock() - st.goneAt < 2 then return true end
				st.phase, st.goneAt, st.cur = "back", nil, nil
				say("Auto Electro: the cloud is gone, going back to the Mad Scientist")
			end

			if st.phase == "cloud" then
				if st.cur ~= ind then st.cur, st.cloudT0 = ind, os.clock() end
				if os.clock() - st.cloudT0 > 90 then
					st.skip[ind] = true
					st.ind, st.cur = nil, nil
					say("Auto Electro: the cloud did not go away after 90 s, skipping it")
					return true
				end
				local pos = indicatorPos(ind)
				if not pos then
					st.skip[ind] = true
					st.ind, st.cur = nil, nil
					return true
				end
				local target = pos + V3(0, 4, 0)
				if not near(target, 12) then
					say("Auto Electro: flying to the rumbling cloud")
					E.Tp(CFrame.new(target))
					return true
				end
				local grav = wantGravity(st)
				say(grav and "Auto Electro: hitting the cloud with the Gravity click" or "Auto Electro: hitting the cloud with the melee (no Gravity fruit)")
				local t0 = os.clock()
				while running() and E.Owns("SubMaster") and (Flags.SubEl == true or Flags.SubV2 == true) and ind.Parent and os.clock() - t0 < 4 do
					local root, hum = myRoot()
					local p2 = indicatorPos(ind)
					if not root or not hum or not p2 or (root.Position - (p2 + V3(0, 4, 0))).Magnitude > 20 then break end
					if grav then
						-- the Gravity fruit in the hand, TAP on the cloud; false = it cannot be used, the next round goes with the melee
						if not gravityClick(st, root, hum, p2) then break end
					else
						E.Equip("Melee")
						local ch = LP.Character
						local tool = ch and ch:FindFirstChildOfClass("Tool")
						if tool and tool:GetAttribute("WeaponType") == "Melee" then swing() else task.wait(0.1) end
						task.wait(0.05)
					end
				end
				return true
			end

			if st.phase == "back" then
				if not goCF(npcCFrame(), 8, "the Mad Scientist") then return true end
				local fired = electroFinal(st)
				if fired == nil then
					st.hold = "Auto Electro: back at the Mad Scientist, the last remote is not in the script yet"
					note("Auto Electro: reached the Mad Scientist again. The last remote is not in the script yet", 8)
				else
					st.hold = "Auto Electro: the last remote was sent, waiting for Electro to show up"
				end
				return false
			end

			-- phase npc: money first, then the Mad Scientist
			if st.coolUntil and os.clock() < st.coolUntil then
				say("Auto Electro: the cloud did not show up, trying again in a moment")
				return false
			end
			if not st.talked then
				local have = beli()
				if have < COST then
					say("Auto Electro: waiting for 500k Beli (you have " .. money(have) .. ")")
					if not st.waitNoted then
						st.waitNoted = true
						note("Auto Electro: waiting for 500k Beli (you have " .. money(have) .. ")", 5)
					end
					return false
				end
				st.waitNoted = nil
			end
			if not goCF(npcCFrame(), 8, "the Mad Scientist") then return true end
			if st.tries == 0 or os.clock() - st.fireAt > 15 then
				if st.tries >= 3 then
					st.tries = 0
					st.coolUntil = os.clock() + 60
					return false
				end
				if not talk(st) then return false end
			end
			say("Auto Electro: talking to the Mad Scientist, waiting for the cloud")
			return true
		end

		-- ------------------------------------------------------------ Auto Electric Claw
		-- Electro in the hand -> the Electric Claw teacher (Sea 3) -> remote "BuyElectricClaw","Start" -> Gravity TP (the way used after a reset) to the Mansion
		-- -> 5 s there -> back to the teacher -> the last remote (not sent yet)
		local CLAW_NPC = V3(-10369.83, 331.69, -10126.49)
		local MANSION = CFrame.new(-12471.17, 374.94, -7551.68)
		-- last remote of the Electric Claw quest: fired at the teacher after the 5 s at the Mansion
		local function clawFinal(st)
			invoke("BuyElectricClaw")
			return true
		end
		SF.claw = function()
			if E.Sea ~= 3 then
				toSea(3)
				return true
			end
			local st = SF.cl
			if not st then
				st = { phase = "npc", tries = 0 }
				SF.cl = st
			end
			if st.hold then
				-- the last remote went out 20 s ago and the claw is still not here: the quest starts again
				if st.fired and os.clock() - st.holdAt > 20 then
					SF.cl = nil
					return true
				end
				say(st.hold)
				return false
			end
			local root, hum = myRoot()
			if not root or not hum then return true end
			if st.phase == "npc" or st.phase == "back" then
				-- Electro in the hand first
				local el = toolByName("Electro")
				if not el then
					say("Auto Electric Claw: the Electro melee was not found")
					return false
				end
				local held = LP.Character and LP.Character:FindFirstChildOfClass("Tool")
				if held ~= el then pcall(function() hum:EquipTool(el) end) end
				if not goCF(CFrame.new(CLAW_NPC), 8, "the Electric Claw teacher") then return true end
				if st.phase == "npc" then
					if every("clawStart", 4) then
						say("Auto Electric Claw: starting the quest")
						invoke("BuyElectricClaw", "Start")
						st.started = true
						st.phase = "mansion"
						st.tries = 0
					end
					return true
				end
				-- back at the teacher after the Mansion
				clawFinal(st)
				st.fired, st.holdAt = true, os.clock()
				st.hold = "Auto Electric Claw: the last remote was sent, waiting for the Electric Claw to show up"
				return false
			end
			if st.phase == "mansion" then
				if (root.Position - MANSION.Position).Magnitude < 80 then
					st.arrive, st.phase = os.clock(), "wait"
					return true
				end
				-- Gravity TP only when its toggle is on (and the fruit is there); otherwise the normal tween
				local useGrav = Flags.GravityTP == true and gravityTool() ~= nil
				say(useGrav and "Auto Electric Claw: Gravity TP to the Mansion" or "Auto Electric Claw: flying to the Mansion")
				local g = useGrav and gravityTool()
				if g and st.tries < 6 then
					st.tries = st.tries + 1
					E.GravityTry(root, MANSION)
				else
					E.Tp(MANSION)
				end
				return true
			end
			if st.phase == "wait" then
				local left = 5 - (os.clock() - st.arrive)
				if left > 0 then
					say(string.format("Auto Electric Claw: waiting at the Mansion (%.0f s)", left))
					return true
				end
				st.phase = "back"
				return true
			end
			return true
		end
		-- Electro stays in the hand while the quest walks to the teacher (not while the Gravity fruit teleports)
		local prevWOcl = E.WeaponOverride
		E.WeaponOverride = function()
			local st = SF.cl
			if st and (st.phase == "npc" or st.phase == "back") and E.Owns("SubMaster") and Flags.SubEC == true then
				local el = toolByName("Electro")
				if el then return "@" .. el.Name end
			end
			return prevWOcl and prevWOcl() or nil
		end
	end

	local STYLE = {
		BL = { "Black Leg", { V3(-988, 13, 3996), V3(-4750.61, 35.08, -4846.33) }, { "BuyBlackLeg" } },
		EL = { "Electro", { V3(-5382.27, 14.15, -2150.34), V3(-4863.81, 35.08, -4767.54) }, { "BuyElectro" } },
		FK = { "Fishman Karate", { V3(61584.35, 18.85, 988.89), V3(-4960.04, 35.08, -4662.67) }, { "BuyFishmanKarate" } },
		DC = { "Dragon Breath", { nil, V3(1514, 15, -2982) }, { "BlackbeardReward", "DragonClaw", "2" }, { "BlackbeardReward", "DragonClaw", "1" } },
		SH = { "Superhuman", { nil, V3(1378.05, 247.43, -5189.37), V3(-4997.53, 371.35, -3197.46) }, { "BuySuperhuman" } },
		DS = { "Death Step", { nil, V3(6360.04, 296.67, -6763.93), V3(-4997.64, 314.56, -3220.37) }, { "BuyDeathStep" } },
		SK = { "Sharkman Karate", { nil, V3(-2602.4, 239.22, -10314.75), V3(-4970.48, 314.56, -3225.04) }, { "BuySharkmanKarate" } },
		EC = { "Electric Claw", { nil, nil, V3(-10369.83, 331.69, -10126.49) }, { "BuyElectricClaw" } },
		DT = { "Dragon Talon", { nil, nil, V3(5662.03, 1211.32, 858.6) }, { "BuyDragonTalon" } },
		GH = { "Godhuman", { nil, nil, V3(-13775.56, 334.66, -9877.67) }, { "BuyGodhuman" } },
		SA = { "Sanguine Art", { nil, nil, V3(-16514.86, 23.18, -190.84) }, { "BuySanguineArt" } },
	}
	local function melee(n)
		local t = toolByName(n) or toolByName(n == "Dragon Breath" and "Dragon Claw" or n)
		return t
	end
	local function mastery(n)
		local t = melee(n)
		local l = t and t:FindFirstChild("Level")
		return l and tonumber(l.Value) or 0
	end
	local function buyStyle(key, need)
		local st = STYLE[key]
		if melee(st[1]) then return false end
		for _, req in ipairs(need or {}) do
			local t = melee(req[1])
			if not t then return false end
			local lv = t:FindFirstChild("Level")
			if lv and (tonumber(lv.Value) or 0) < req[2] then return false end
		end
		if key == "EL" then return SF.electro() end   -- Electro is a quest now (Mad Scientist in Sea 1): see SF.electro above
		if key == "EC" then return SF.claw() end      -- Electric Claw: see SF.claw above
		local pos = st[2][E.Sea]
		if not pos then
			-- you already meet the requirements: go to the sea where the teacher is
			for sea = 1, 3 do
				if st[2][sea] and Flags.SubTravel ~= false then
					toSea(sea)
					return true
				end
			end
			return false
		end
		if not near(pos, 12) then
			say("Flying to the " .. st[1] .. " teacher")
			E.Tp(CFrame.new(pos + V3(0, 3, 0)))
			return true
		end
		if every("buy" .. key, 4) then
			say("Buying " .. st[1])
			if st[4] then invoke(table.unpack(st[4])) end
			invoke(table.unpack(st[3]))
		end
		return true
	end
	local ALL4 = { { "Black Leg", 300 }, { "Electro", 300 }, { "Fishman Karate", 300 }, { "Dragon Breath", 300 } }
	local function styleStep()
		if Flags.SubBL == true and buyStyle("BL") then return true end
		if Flags.SubEl == true and buyStyle("EL") then return true end
		if Flags.SubFK == true and buyStyle("FK") then return true end
		if Flags.SubDC == true and buyStyle("DC") then return true end
		if Flags.SubV2 == true then
			for _, k in ipairs({ "BL", "EL", "FK", "DC" }) do
				if buyStyle(k) then return true end
			end
			if buyStyle("SH", ALL4) then return true end
		end
		if Flags.SubDS == true and buyStyle("DS", { { "Black Leg", 400 } }) then return true end
		if Flags.SubSK == true and buyStyle("SK", { { "Fishman Karate", 400 } }) then return true end
		if Flags.SubEC == true and buyStyle("EC", { { "Electro", 400 } }) then return true end
		if Flags.SubDT == true and buyStyle("DT", { { "Dragon Breath", 400 } }) then return true end
		if Flags.SubGod == true and buyStyle("GH", { { "Superhuman", 400 }, { "Death Step", 400 }, { "Sharkman Karate", 400 }, { "Electric Claw", 400 }, { "Dragon Talon", 400 } }) then return true end
		if Flags.SubSan == true and buyStyle("SA") then return true end
		return false
	end

	local SUBKEYS = { "SubSea2", "SubSea3", "SubLegSword", "SubTTK", "SubBL", "SubEl", "SubFK", "SubDC", "SubV2", "SubDS", "SubSK", "SubEC", "SubDT", "SubGod", "SubSan" }
	local function subAny()
		for _, k in ipairs(SUBKEYS) do if Flags[k] == true then return true end end
		return false
	end
	local idleSub = 0
	E.HasWork.SubMaster = function() return os.clock() >= idleSub and subAny() end
	loop("SubMaster", function()
		local steps = {}
		if Flags.SubSea3 == true then steps[#steps + 1] = sea3Step end
		if Flags.SubSea2 == true then steps[#steps + 1] = sea2Step end
		steps[#steps + 1] = legSwordStep
		steps[#steps + 1] = ttkStep
		steps[#steps + 1] = styleStep
		for _, f in ipairs(steps) do
			local ok, busy = pcall(f)
			if not ok then say("Sub Farm error: " .. tostring(busy)) elseif busy then return end
		end
		idleSub = os.clock() + 15
	end, 0.2)
	local function subMaster() Flags.SubMaster = subAny() end
	task.spawn(function()
		while running() do
			subMaster()
			task.wait(1)
		end
	end)

	NT.Sub:Section("Sub Farm")
	local subInfo = NT.Sub:Info("Melee mastery", "Mastery of the melees you own")
	task.spawn(function()
		while running() do
			pcall(function()
				local parts = {}
				for _, n in ipairs({ "Black Leg", "Electro", "Fishman Karate", "Dragon Breath", "Superhuman", "Death Step", "Sharkman Karate", "Electric Claw", "Dragon Talon", "Godhuman", "Sanguine Art" }) do
					if melee(n) then parts[#parts + 1] = n .. " " .. mastery(n) end
				end
				subInfo.Set(#parts > 0 and table.concat(parts, " | ") or "No melee found yet")
			end)
			task.wait(2)
		end
	end)
	NT.Sub:Toggle("SubTravel", "Auto Travel Between Seas", "Lets the options below switch sea by themselves when a step needs another sea", true, nil, IC.link)
	NT.Sea1:Section("Quests")
	NT.Sea1:Toggle("SubSea2", "Auto Sea 2", "Level 700+: Detective Key, Ice Castle door, Ice Admiral, then travels to the Second Sea", false, subMaster, IC.rocket)
	NT.Sea2:Section("Quests")
	NT.Sea2:Toggle("SubSea3", "Auto Sea 3", "Bartilo's quest (50 Swan Pirates, Jeremy, plates), Don Swan, then the Third Sea at level 1500", false, subMaster, IC.rocket)
	NT.Sea1:Section("Fighting Styles")
	NT.Sea1:Toggle("SubBL", "Auto Black Leg (Dark Step)", "Flies to the teacher and buys it", false, subMaster, IC.swords)
	NT.Sea1:Toggle("SubEl", "Auto Electro", "Goes to Sea 1, waits until you have 500k Beli (does nothing before that), talks to the Mad Scientist, hits the rumbling cloud with the Gravity click (melee if you have no Gravity fruit) until it is gone and goes back to him", false, function() SF.el = nil subMaster() end, IC.swords)
	NT.Sea1:Toggle("SubFK", "Auto Fishman Karate", "Flies to the Water Kung Fu teacher and buys it", false, subMaster, IC.swords)
	NT.Sea2:Section("Fighting Styles")
	NT.Sea2:Toggle("SubDC", "Auto Dragon Breath", "Buys it with fragments in the Second Sea", false, subMaster, IC.swords)
	NT.Sea2:Toggle("SubV2", "Auto Superhuman", "Buys the 4 basic styles and then Superhuman once all are at 300 mastery", false, subMaster, IC.crown)
	NT.Sea2:Toggle("SubDS", "Auto Death Step", "Buys it when Black Leg is at 400 mastery", false, subMaster, IC.crown)
	NT.Sea2:Toggle("SubSK", "Auto Sharkman Karate", "Buys it when Fishman Karate is at 400 mastery", false, subMaster, IC.crown)
	NT.Sea3:Section("Fighting Styles")
	NT.Sea3:Toggle("SubEC", "Auto Electric Claw", "When Electro is at 400 mastery: goes to Sea 3, holds Electro, talks to the Electric Claw teacher (starts the quest), goes to the Mansion (Gravity TP only when its toggle is on, otherwise the tween), waits 5 seconds there, goes back to the teacher and fires the last remote", false, function() SF.cl = nil subMaster() end, IC.crown)
	NT.Sea3:Toggle("SubDT", "Auto Dragon Talon", "Buys it when Dragon Breath is at 400 mastery", false, subMaster, IC.crown)
	NT.Sea3:Toggle("SubGod", "Auto God Human", "Buys it when the five styles before it are at 400 mastery", false, subMaster, IC.crown)
	NT.Sea3:Toggle("SubSan", "Auto Sanguine Art", "Buys it in the Third Sea (needs the materials)", false, subMaster, IC.crown)
	NT.Sea2:Section("Swords")
	NT.Sea2:Toggle("SubLegSword", "Auto Buy Legendary Swords", "Second Sea: asks the Legendary Sword Dealer for a sword every few seconds", false, subMaster, IC.swords)
	NT.Sea2:Toggle("SubLegHop", "Hop When The Dealer Is Empty", "Changes server when the dealer has no sword", false, nil, IC.wifi)
	NT.Sea2:Toggle("SubTTK", "Auto Buy TTK", "Asks the Mysterious Man for the True Triple Katana (needs Shizu, Saishi and Oroshi at 300)", false, subMaster, IC.crown)
	NT.Sub:Section("Train Mastery")
	NT.Sub:Info("Mastery", "Use the Mastery Farm section of Normal Farm with the Melee or Sword weapon to raise the mastery these options need")
end
__run()
end
-- ============================================================================
--  MEGA UPDATE 2: STATUS, SERVER, LOCAL PLAYER, ACTIVITY LOG, FLOATING STOP, CONFIRM DIALOG
-- ============================================================================
do
	local TSvc2 = game:GetService("TeleportService")
	local StatsSvc = game:GetService("Stats")
	local RunSvc2 = game:GetService("RunService")
	local New, Corner, Stroke = Lib.New, Lib.Corner, Lib.Stroke
	local CC = Lib.C
	local function alive2() return Lib.Gui ~= nil and Lib.Gui.Parent ~= nil end
	local function note2(m, t) pcall(Lib.Notify, "Moon Hub", m, t or 4) end
	local function root2() local c = LP.Character return c and c:FindFirstChild("HumanoidRootPart") end
	local function hum2() local c = LP.Character return c and c:FindFirstChildOfClass("Humanoid") end
	local lastStatus = "Idle"
	local startAt = os.clock()
	-- E.Current() walks the whole priority list: per-frame code asks this cached copy instead (refreshed 5 times a second)
	do
		local busyAt, busyV = -1, false
		function E.Busy()
			local n = os.clock()
			if n - busyAt > 0.2 then busyAt = n busyV = E.Current() ~= nil end
			return busyV
		end
	end
	local function copy(t)
		if setclipboard then pcall(setclipboard, t) return true end
		if toclipboard then pcall(toclipboard, t) return true end
		return false
	end

	-- ------------------------------------------------------------ confirm dialog (shared)
	function Lib.Confirm(title, msg, onYes, yesText)
		if not alive2() then return end
		local ov = New("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 300 }, Lib.Gui)
		local box = New("CanvasGroup", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(330, 150), BackgroundColor3 = CC.bg, BorderSizePixel = 0, GroupTransparency = 1 }, ov)
		Corner(box, 14)
		Stroke(box, CC.accent, 1.2, 0.5)
		local sc = New("UIScale", { Scale = 0.88 }, box)
		New("TextLabel", { Position = UDim2.fromOffset(18, 14), Size = UDim2.new(1, -36, 0, 20), BackgroundTransparency = 1, Text = tostring(title), Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = CC.text, TextXAlignment = Enum.TextXAlignment.Left }, box)
		New("TextLabel", { Position = UDim2.fromOffset(18, 40), Size = UDim2.new(1, -36, 0, 54), BackgroundTransparency = 1, Text = tostring(msg), Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = CC.dim, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top }, box)
		local function close()
			pcall(function()
				Lib.tw(box, 0.18, { GroupTransparency = 1 })
				Lib.tw(ov, 0.18, { BackgroundTransparency = 1 })
				task.wait(0.2)
				ov:Destroy()
			end)
		end
		local function btn(txt, x, primary, cb)
			local b = New("TextButton", { Position = UDim2.new(0, x, 1, -46), Size = UDim2.fromOffset(142, 32), BackgroundColor3 = primary and CC.accent or CC.white, BackgroundTransparency = primary and 0.1 or 0.9, Text = txt, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = primary and Color3.new(1, 1, 1) or CC.text, AutoButtonColor = false }, box)
			Corner(b, 9)
			b.MouseButton1Click:Connect(function() task.spawn(close) if cb then task.spawn(cb) end end)
		end
		btn("Cancel", 18, false, nil)
		btn(yesText or "Confirm", 170, true, onYes)
		Lib.tw(ov, 0.2, { BackgroundTransparency = 0.5 })
		Lib.tw(box, 0.25, { GroupTransparency = 0 })
		Lib.tw(sc, 0.35, { Scale = 1 }, Enum.EasingStyle.Back)
	end
	local function confirm(title, msg, cb, yes) Lib.Confirm(title, msg, cb, yes) end

	-- ------------------------------------------------------------ activity log (records every notification + status change)
	local LOG = { items = {}, dirty = true }
	local function logAdd(kind, text)
		LOG.items[#LOG.items + 1] = { t = os.date("%H:%M:%S"), k = tostring(kind), m = tostring(text) }
		if #LOG.items > 200 then table.remove(LOG.items, 1) end
		LOG.dirty = true
	end
	do
		local prevN = Lib.Notify
		Lib.Notify = function(title, msg, dur)
			logAdd(title, msg)
			return prevN(title, msg, dur)
		end
		local prevS = E.OnStatus
		local lastKey = ""
		E.OnStatus = function(t)
			lastStatus = tostring(t)
			local key = string.gsub(lastStatus, "%d+", "#")
			if key ~= lastKey then lastKey = key logAdd("Status", lastStatus) end
			if prevS then return prevS(t) end
		end
	end
	logAdd("Moon Hub", "Script started")
	do
		local page = NT.Log:Raw()
		local bar = New("Frame", { Size = UDim2.new(1, -10, 0, 34), BackgroundTransparency = 1 }, page)
		local function mk(txt, x, cb)
			local b = New("TextButton", { Position = UDim2.fromOffset(x, 2), Size = UDim2.fromOffset(110, 28), BackgroundColor3 = CC.accent, BackgroundTransparency = 0.72, Text = txt, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = CC.text, AutoButtonColor = false }, bar)
			Corner(b, 8)
			b.MouseButton1Click:Connect(cb)
		end
		mk("Copy Log", 0, function()
			local out = {}
			for _, it in ipairs(LOG.items) do out[#out + 1] = "[" .. it.t .. "] " .. it.k .. ": " .. it.m end
			note2(copy(table.concat(out, "\n")) and "Log copied" or "Your executor cannot copy to the clipboard", 3)
		end)
		mk("Save File", 240, function()
			local out = {}
			for _, it in ipairs(LOG.items) do out[#out + 1] = "[" .. it.t .. "] " .. it.k .. ": " .. it.m end
			if writefile then
				local fn = "MoonHub_Log_" .. os.date("%Y%m%d_%H%M%S") .. ".txt"
				local ok = pcall(writefile, fn, table.concat(out, "\n"))
				note2(ok and ("Saved as " .. fn) or "Could not save the file", 4)
			else
				note2("Your executor cannot write files", 4)
			end
		end)
		do
			local fb = New("TextBox", { Position = UDim2.fromOffset(360, 2), Size = UDim2.fromOffset(170, 28), BackgroundColor3 = CC.white, BackgroundTransparency = 0.92, Text = "", PlaceholderText = "Filter (e.g. Status)", Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = CC.text, PlaceholderColor3 = CC.dim, ClearTextOnFocus = false }, bar)
			Corner(fb, 8)
			fb:GetPropertyChangedSignal("Text"):Connect(function() LOG.filter = string.lower(fb.Text) LOG.dirty = true end)
		end
		mk("Clear Log", 120, function()
			confirm("Clear the log?", "All saved entries of this session will be removed.", function() LOG.items = {} LOG.dirty = true end, "Clear")
		end)
		local scroll = New("ScrollingFrame", { Position = UDim2.fromOffset(0, 40), Size = UDim2.new(1, -10, 1, -48), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = CC.off, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y }, page)
		New("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, scroll)
		task.spawn(function()
			while alive2() do
				if LOG.dirty and page.Visible then
					LOG.dirty = false
					pcall(function()
						for _, c in ipairs(scroll:GetChildren()) do if c:IsA("TextLabel") then c:Destroy() end end
						local n = #LOG.items
						local shown = 0
						for i = n, 1, -1 do
							local it = LOG.items[i]
							if LOG.filter and LOG.filter ~= "" and not string.find(string.lower(it.k .. " " .. it.m), LOG.filter, 1, true) then continue end
							shown = shown + 1
							if shown > 100 then break end
							New("TextLabel", { Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, LayoutOrder = shown, Text = "[" .. it.t .. "]  " .. it.k .. "  \u{2022}  " .. it.m, Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = CC.dim, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd }, scroll)
						end
					end)
				end
				task.wait(0.8)
			end
		end)
	end

	-- ------------------------------------------------------------ STATUS tab
	local fps, fpsN, fpsT = 60, 0, os.clock()
	RunSvc2.RenderStepped:Connect(function()
		fpsN = fpsN + 1
		local now = os.clock()
		if now - fpsT >= 1 then fps = math.floor(fpsN / (now - fpsT) + 0.5) fpsN = 0 fpsT = now end
	end)
	local function ping()
		local v = 0
		pcall(function() v = math.floor(StatsSvc.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5) end)
		return v
	end
	local function fmtTime(s)
		s = math.floor(s)
		return string.format("%02d:%02d:%02d", math.floor(s / 3600), math.floor(s / 60) % 60, s % 60)
	end
	local function short(n)
		n = tonumber(n) or 0
		if n >= 1e9 then return string.format("%.2fB", n / 1e9) end
		if n >= 1e6 then return string.format("%.2fM", n / 1e6) end
		if n >= 1e3 then return string.format("%.1fK", n / 1e3) end
		return tostring(math.floor(n))
	end
	local BOSSES = { "Rip_Indra", "Dough King", "Cake Prince", "Darkbeard", "Soul Reaper", "Order", "Tyrant of the Skies", "Cursed Captain", "Greybeard", "Stone", "Island Empress", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate", "Cake Queen", "Longma", "Don Swan", "Smoke Admiral", "Awakened Ice Admiral", "Tide Keeper", "Diamond", "Jeremy", "Fajita", "Saber Expert", "The Gorilla King", "Bobby", "Yeti", "Mob Leader", "Vice Admiral", "Warden", "Chief Warden", "Swan", "Magma Admiral", "Fishman Lord", "Wysper", "Thunder God", "Cyborg", "Ice Admiral", "Gladiator" }
	local BOSSSET = {}
	for _, b in ipairs(BOSSES) do BOSSSET[b] = true end
	local function scanEvents()
		local f = {}
		local function nameHit(n)
			n = string.lower(n)
			if string.find(n, "mirage") or string.find(n, "mystic") then f.Mirage = true end
			if string.find(n, "prehistoric") then f.Prehistoric = true end
			if string.find(n, "kitsune") then f.Kitsune = true end
			if string.find(n, "frozen") then f.Frozen = true end
		end
		pcall(function()
			local map = WS:FindFirstChild("Map")
			if map then for _, c in ipairs(map:GetChildren()) do nameHit(c.Name) end end
			local wo = WS:FindFirstChild("_WorldOrigin")
			local loc = wo and wo:FindFirstChild("Locations")
			if loc then for _, c in ipairs(loc:GetChildren()) do nameHit(c.Name) end end
			local sb = WS:FindFirstChild("SeaBeasts")
			if sb then
				for _, c in ipairs(sb:GetChildren()) do
					if string.find(string.lower(c.Name), "leviathan") then f.Leviathan = true else f.Beast = true end
				end
			end
			local en = WS:FindFirstChild("Enemies")
			if en then
				local seen = {}
				for _, m in ipairs(en:GetChildren()) do
					local b = m.Name
					if BOSSSET[b] and not seen[b] then seen[b] = true f.Boss = (f.Boss and (f.Boss .. ", ") or "") .. b end
				end
			end
			local sky = Lighting:FindFirstChildOfClass("Sky")
			if sky and string.find(tostring(sky.MoonTextureId), "9709149431") then f.FullMoon = true end
		end)
		return f
	end
	-- one shared scan for the Status tab, the ESP and the alerts: at most once every 2 seconds (6 in Low CPU mode)
	local evCache, evAt = {}, -100
	local function scanEventsCached()
		if os.clock() - evAt < (Flags.LowCpu == true and 4 or 0.8) then return evCache end
		evAt = os.clock()
		evCache = scanEvents()
		return evCache
	end
	E.Bosses, E.ScanEvents = BOSSES, scanEventsCached
	do
		local t = NT.Status
		t:Section("Account")
		local rPlayer = t:Info("Player", "Your name and the current sea", IC.user)
		local rLevel = t:Info("Level", "Current level", IC.crown)
		local rMoney = t:Info("Beli / Fragments", "Money you have right now", IC.beli)
		t:Section("Server")
		local rPlace = t:Info("Server", "Players in this server and your job id", IC.wifi)
		local rPerf = t:Info("Performance", "Frames per second and ping", IC.cpu)
		local rTime = t:Info("Script Time", "How long the script has been running", IC.clock)
		t:Section("Doing Now")
		local rTask = t:Info("Current Task", "What the farm is doing right now", IC.rocket)
		t:Section("World Events")
		local rIsl = t:Info("Islands", "Special islands detected in this server", IC.sun)
		local rSea = t:Info("Sea Events", "Leviathan and sea beasts", IC.sea)
		local rBoss = t:Info("Bosses", "Bosses alive right now", IC.crown)
		local rMoon = t:Info("Moon / Time", "Day, night and full moon", IC.sun)
		t:Section("Display")
		t:Toggle("StatusHud", "Status Overlay", "A small floating box on the screen with level, task and fps", false, nil, IC.monitor)
		-- overlay (same look as the menu; the "-" button folds it into a small bar)
		-- built inside a function: the main chunk is close to the limit of local variables
		local H = (function()
			local HC = Lib.C
			local hud = New("Frame", { Visible = false, Position = UDim2.new(0, 14, 0, 70), Size = UDim2.fromOffset(340, 392), BackgroundColor3 = HC.bg, BackgroundTransparency = 0.06, BorderSizePixel = 0, ZIndex = 40 }, Lib.Gui)
			Corner(hud, 14)
			local hudStroke = Lib.Stroke(hud, HC.accent, 1.4, 0.35)
			local function hl(props, parent)
				props.BackgroundTransparency = 1
				props.ZIndex = 42
				props.Font = props.Font or Enum.Font.GothamMedium
				props.TextColor3 = props.TextColor3 or HC.text
				props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
				props.TextTruncate = Enum.TextTruncate.AtEnd
				return New("TextLabel", props, parent)
			end
			-- things that follow the theme color
			local function tint(obj, prop) Lib.bind(function() obj[prop] = Lib.C.accent end) return obj end
			tint(hudStroke, "Color")
			local function box(x, y, w, h, parent)
				local f = New("Frame", { Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BackgroundColor3 = HC.white, BackgroundTransparency = 0.95, BorderSizePixel = 0, ZIndex = 41 }, parent)
				Corner(f, 10)
				tint(Lib.Stroke(f, HC.accent, 1, 0.78), "Color")
				return f
			end
			-- header: logo, title and the minimize button
			local badge = tint(New("Frame", { Position = UDim2.fromOffset(10, 8), Size = UDim2.fromOffset(24, 24), BackgroundColor3 = HC.accent, BorderSizePixel = 0, ZIndex = 42 }, hud), "BackgroundColor3")
			Corner(badge, 8)
			New("ImageLabel", { Position = UDim2.fromOffset(5, 5), Size = UDim2.fromOffset(14, 14), BackgroundTransparency = 1, Image = IC.cmoon, ImageColor3 = Color3.new(1, 1, 1), ZIndex = 43 }, badge)
			hl({ Position = UDim2.fromOffset(42, 8), Size = UDim2.fromOffset(78, 24), Text = "Moon Hub", Font = Enum.Font.GothamBold, TextSize = 15 }, hud)
			local hudSub = tint(hl({ Position = UDim2.fromOffset(122, 8), Size = UDim2.fromOffset(60, 24), Text = "Status", TextSize = 11 }, hud), "TextColor3")
			local hudMini = hl({ Position = UDim2.fromOffset(122, 8), Size = UDim2.new(1, -160, 0, 24), Text = "", TextSize = 11, TextColor3 = HC.dim, Visible = false }, hud)
			local minBtn = New("TextButton", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = UDim2.fromOffset(24, 24), BackgroundColor3 = HC.white, BackgroundTransparency = 0.92, BorderSizePixel = 0, Text = "-", Font = Enum.Font.GothamBold, TextSize = 16, TextColor3 = HC.text, AutoButtonColor = false, ZIndex = 45 }, hud)
			Corner(minBtn, 8)
			local hudAv = New("ImageLabel", { Position = UDim2.fromOffset(10, 42), Size = UDim2.fromOffset(40, 40), BackgroundColor3 = HC.off, BorderSizePixel = 0, Image = "", ZIndex = 42 }, hud)
			Corner(hudAv, 20)
			tint(Lib.Stroke(hudAv, HC.accent, 1.5, 0.2), "Color")
			task.spawn(function()
				local okT, img = pcall(function() return Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100) end)
				if okT and img then hudAv.Image = img end
			end)
			local hudNick = hl({ Position = UDim2.fromOffset(60, 43), Size = UDim2.new(1, -70, 0, 20), Text = LP.Name, Font = Enum.Font.GothamBold, TextSize = 14 }, hud)
			local hudPerf = hl({ Position = UDim2.fromOffset(60, 63), Size = UDim2.new(1, -70, 0, 16), Text = "FPS: 0  |  Ping: 0 ms", TextSize = 11, TextColor3 = HC.dim }, hud)
			-- the title area is the handle that drags the card (the panel below scrolls)
			local hudHdr = New("Frame", { Size = UDim2.new(1, 0, 0, 88), BackgroundTransparency = 1, Active = true, ZIndex = 43 }, hud)
			local panel = New("ScrollingFrame", { Position = UDim2.fromOffset(8, 90), Size = UDim2.new(1, -16, 1, -98), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 41,
				CanvasSize = UDim2.fromOffset(0, 760), ScrollBarThickness = 3, ScrollingDirection = Enum.ScrollingDirection.Y }, hud)
			tint(panel, "ScrollBarImageColor3")
			local DIM = HC.dim
			-- four tiles: farm time, level, fragments and money
			local function tile(x, y, title, hint, asset)
				local f = box(x, y, 156, 58, panel)
				hl({ Position = UDim2.fromOffset(10, 6), Size = UDim2.fromOffset(110, 12), Text = title, TextSize = 10, TextColor3 = DIM }, f)
				local v = hl({ Position = UDim2.fromOffset(10, 20), Size = UDim2.fromOffset(112, 18), Text = "0", Font = Enum.Font.GothamBold, TextSize = 15 }, f)
				hl({ Position = UDim2.fromOffset(10, 41), Size = UDim2.fromOffset(142, 11), Text = hint, TextSize = 9, TextColor3 = DIM }, f)
				if asset then
					New("ImageLabel", { Position = UDim2.fromOffset(126, 10), Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 1, Image = asset, ScaleType = Enum.ScaleType.Fit, ZIndex = 42 }, f)
				end
				return v
			end
			local hudFarm = tile(1, 1, "Farm time", "time farming")
			local hudLvl = tile(163, 1, "Level", "current level")
			local hudFrag = tile(1, 65, "Fragments", "raids and rerolls", IC.frag)
			local hudBeli = tile(163, 65, "Money (Beli)", "the game currency", IC.beli)
			hudFarm.Text = "00:00:00"
			-- what the script is doing right now
			local taskBox = box(1, 129, 318, 40, panel)
			tint(hl({ Position = UDim2.fromOffset(10, 0), Size = UDim2.fromOffset(40, 40), Text = "Farm", Font = Enum.Font.GothamBold, TextSize = 12 }, taskBox), "TextColor3")
			local hudTask = hl({ Position = UDim2.fromOffset(54, 0), Size = UDim2.fromOffset(256, 40), Text = "Idle", TextSize = 12 }, taskBox)
			local function section(y, text, h)
				local f = box(1, y, 318, h, panel)
				local mark = tint(New("Frame", { Position = UDim2.fromOffset(10, 9), Size = UDim2.fromOffset(3, 13), BackgroundColor3 = HC.accent, BorderSizePixel = 0, ZIndex = 42 }, f), "BackgroundColor3")
				Corner(mark, 2)
				hl({ Position = UDim2.fromOffset(19, 7), Size = UDim2.fromOffset(200, 17), Text = text, Font = Enum.Font.GothamBold, TextSize = 12 }, f)
				return f
			end
			-- server status: what exists in this server right now
			local srvBox = section(175, "Server status", 94)
			local srvVals = {}
			local function srvRow(x, y, name)
				hl({ Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(96, 16), Text = name, TextSize = 10, TextColor3 = DIM }, srvBox)
				return hl({ Position = UDim2.fromOffset(x + 96, y), Size = UDim2.fromOffset(48, 16), Text = "no", Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = DIM, TextXAlignment = Enum.TextXAlignment.Right }, srvBox)
			end
			srvVals.Mirage = srvRow(10, 31, "Mirage Island")
			srvVals.Prehistoric = srvRow(10, 51, "Prehistoric Island")
			srvVals.Kitsune = srvRow(10, 71, "Kitsune Island")
			srvVals.Frozen = srvRow(166, 31, "Frozen Island")
			srvVals.Leviathan = srvRow(166, 51, "Leviathan")
			srvVals.Fruit = srvRow(166, 71, "Fruit in server")
			-- every other status, one row each (name, what it is, value on the right); the panel scrolls
			local xv, xy = {}, 30
			local moreBox = section(275, "More status", 30)
			local function xRow(key, name, hint)
				hl({ Position = UDim2.fromOffset(10, xy), Size = UDim2.fromOffset(136, 16), Text = name, Font = Enum.Font.GothamBold, TextSize = 11 }, moreBox)
				hl({ Position = UDim2.fromOffset(10, xy + 15), Size = UDim2.fromOffset(180, 12), Text = hint, TextSize = 9, TextColor3 = DIM }, moreBox)
				xv[key] = tint(hl({ Position = UDim2.fromOffset(148, xy), Size = UDim2.fromOffset(160, 16), Text = "-", Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right }, moreBox), "TextColor3")
				xy = xy + 32
			end
			xRow("sea", "Sea", "which sea you are in")
			xRow("players", "Players", "players in this server")
			xRow("age", "Server age", "how long this server has been up")
			xRow("time", "Moon / Time", "day, night and full moon")
			xRow("boss", "Bosses", "bosses alive right now")
			xRow("beast", "Sea beasts", "Leviathan and other sea beasts")
			xRow("hp", "Health", "current and maximum health")
			xRow("race", "Race / Fruit", "your race and the fruit you carry")
			xRow("bounty", "Bounty / Honor", "your current bounty")
			xRow("farm", "Current farm", "which farm owns the character")
			xRow("lvgain", "Levels gained", "since the script started")
			xRow("beligain", "Beli gained", "since the script started")
			xRow("belih", "Beli per hour", "average Beli per hour")
			xRow("fraggain", "Fragments gained", "since the script started")
			xRow("fruits", "Fruits collected", "fruits that entered your backpack")
			xRow("deaths", "Deaths", "times your character died")
			moreBox.Size = UDim2.fromOffset(318, xy + 4)
			panel.CanvasSize = UDim2.fromOffset(0, 275 + xy + 8)
			-- minimize: only the header bar stays (remembered between sessions)
			local function setMin(on)
				Flags.StatusHudMin = on
				hud.Size = on and UDim2.fromOffset(280, 40) or UDim2.fromOffset(340, 392)
				hudHdr.Size = UDim2.new(1, 0, 0, on and 40 or 88)
				for _, o in ipairs({ panel, hudAv, hudNick, hudPerf, hudSub }) do o.Visible = not on end
				hudMini.Visible = on
				minBtn.Text = on and "+" or "-"
			end
			setMin(Flags.StatusHudMin == true)
			minBtn.MouseButton1Click:Connect(function()
				setMin(not (Flags.StatusHudMin == true))
				pcall(Lib.Save)
			end)
			do
				local drag, off
				hudHdr.InputBegan:Connect(function(i)
					if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = true off = Vector2.new(i.Position.X, i.Position.Y) - hud.AbsolutePosition end
				end)
				UIS.InputEnded:Connect(function(i)
					if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end
				end)
				UIS.InputChanged:Connect(function(i)
					if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
						local p = Vector2.new(i.Position.X, i.Position.Y) - off
						hud.Position = UDim2.fromOffset(p.X, p.Y)
					end
				end)
			end
			return { hud = hud, hudPerf = hudPerf, hudTask = hudTask, hudFarm = hudFarm, hudLvl = hudLvl, hudFrag = hudFrag, hudBeli = hudBeli, hudMini = hudMini, srvVals = srvVals, xv = xv }
		end)()
		local hudBase, hudT0
		local function dataVal(name)
			local d = LP:FindFirstChild("Data")
			local v = d and d:FindFirstChild(name)
			return v and v.Value or 0
		end
		task.spawn(function()
			while alive2() do
				pcall(function()
					local lvl, beli, frag = dataVal("Level"), dataVal("Beli"), dataVal("Fragments")
					local cur = E.Current()
					local taskTxt = cur and tostring(lastStatus) or (Flags.PauseAll and "Paused" or "Idle")
					if #taskTxt > 34 then taskTxt = string.sub(taskTxt, 1, 33) .. "\u{2026}" end
					rPlayer.Set(LP.Name .. "  \u{2022}  Sea " .. tostring(E.Sea))
					rLevel.Set(tostring(lvl))
					rMoney.Set(short(beli) .. "  /  " .. short(frag))
					rPlace.Set(#Players:GetPlayers() .. "/" .. Players.MaxPlayers .. "  \u{2022}  " .. string.sub(game.JobId, 1, 8))
					rPerf.Set(fps .. " fps  \u{2022}  " .. ping() .. " ms")
					rTime.Set(fmtTime(os.clock() - startAt))
					rTask.Set(taskTxt)
					local ev = scanEventsCached()
					local isl = {}
					for _, k in ipairs({ "Mirage", "Prehistoric", "Kitsune", "Frozen" }) do if ev[k] then isl[#isl + 1] = k end end
					rIsl.Set(#isl > 0 and table.concat(isl, ", ") or "None", #isl > 0 and CC.accent or CC.dim)
					rSea.Set(ev.Leviathan and "Leviathan!" or (ev.Beast and "Sea beast" or "None"), (ev.Leviathan or ev.Beast) and CC.accent or CC.dim)
					rBoss.Set(ev.Boss or "None", ev.Boss and CC.accent or CC.dim)
					local clock = Lighting.ClockTime
					local night = clock >= 18 or clock < 5.5
					rMoon.Set((ev.FullMoon and "Full moon  \u{2022}  " or "") .. (night and "Night" or "Day"), ev.FullMoon and CC.accent or CC.dim)
					H.hud.Visible = Flags.StatusHud == true
					if H.hud.Visible then
						H.hudPerf.Text = "FPS: " .. fps .. "  |  Ping: " .. ping() .. " ms"
						H.hudTask.Text = taskTxt
						H.hudFarm.Text = fmtTime(os.clock() - startAt)
						H.hudLvl.Text = tostring(lvl)
						H.hudMini.Text = "Lv " .. tostring(lvl) .. "  |  " .. fmtTime(os.clock() - startAt)
						H.hudFrag.Text = short(frag)
						H.hudBeli.Text = short(beli)
						local function setYN(lbl, on, txt2)
							lbl.Text = on and (txt2 or "yes") or "no"
							lbl.TextColor3 = on and Color3.fromRGB(80, 220, 130) or Color3.fromRGB(240, 95, 105)
						end
						for _, k in ipairs({ "Mirage", "Prehistoric", "Kitsune", "Frozen", "Leviathan" }) do setYN(H.srvVals[k], ev[k] == true) end
						local fr
						pcall(function()
							for _, v in ipairs(WS:GetChildren()) do
								if v:IsA("Tool") and string.find(v.Name, "Fruit", 1, true) then fr = v.Name break end
							end
						end)
						setYN(H.srvVals.Fruit, fr ~= nil, fr and (string.gsub(fr, "%s*Fruit%s*$", "")) or nil)
						-- the extra rows
						local function shortS(n)
							n = tonumber(n) or 0
							local a2, sg = math.abs(n), n < 0 and "-" or ""
							if a2 >= 1e9 then return sg .. string.format("%.2fB", a2 / 1e9) end
							if a2 >= 1e6 then return sg .. string.format("%.2fM", a2 / 1e6) end
							if a2 >= 1e3 then return sg .. string.format("%.1fK", a2 / 1e3) end
							return sg .. tostring(math.floor(a2))
						end
						if not hudBase and tonumber(lvl) and tonumber(beli) then hudBase, hudT0 = { lvl = tonumber(lvl), beli = tonumber(beli), frag = tonumber(frag) or 0 }, os.clock() end
						H.xv.sea.Text = "Sea " .. tostring(E.Sea)
						H.xv.players.Text = #Players:GetPlayers() .. "/" .. Players.MaxPlayers
						local age = WS.DistributedGameTime
						H.xv.age.Text = string.format("%dh %02dm", math.floor(age / 3600), math.floor(age / 60) % 60)
						H.xv.time.Text = (ev.FullMoon and "Full moon  \u{2022}  " or "") .. (night and "Night" or "Day")
						H.xv.boss.Text = ev.Boss or "None"
						H.xv.beast.Text = ev.Leviathan and "Leviathan!" or (ev.Beast and "Sea beast" or "None")
						local hh = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
						H.xv.hp.Text = hh and (math.floor(hh.Health) .. " / " .. math.floor(hh.MaxHealth)) or "-"
						local race, dfruit = dataVal("Race"), dataVal("DevilFruit")
						H.xv.race.Text = tostring(race ~= 0 and race or "?") .. "  \u{2022}  " .. ((dfruit and dfruit ~= 0 and dfruit ~= "") and tostring(dfruit) or "No fruit")
						local lsx = LP:FindFirstChild("leaderstats")
						local bx = lsx and (lsx:FindFirstChild("Bounty/Honor") or lsx:FindFirstChild("Bounty"))
						H.xv.bounty.Text = bx and shortS(bx.Value) or "n/a"
						local curF = E.Current and E.Current()
						H.xv.farm.Text = curF and tostring(curF) or (Flags.PauseAll and "Paused" or "Idle")
						if hudBase then
							local gb = (tonumber(beli) or hudBase.beli) - hudBase.beli
							H.xv.lvgain.Text = "+" .. tostring((tonumber(lvl) or hudBase.lvl) - hudBase.lvl)
							H.xv.beligain.Text = (gb >= 0 and "+" or "") .. shortS(gb)
							H.xv.belih.Text = shortS(gb / math.max((os.clock() - hudT0) / 3600, 0.01)) .. " / h"
							H.xv.fraggain.Text = "+" .. shortS((tonumber(frag) or hudBase.frag) - hudBase.frag)
						end
						local ssx = E.SS
						H.xv.fruits.Text = ssx and tostring(ssx.fruits) or "0"
						H.xv.deaths.Text = ssx and tostring(ssx.deaths) or "0"
					end
				end)
				local pg = NT.Status.page
				local seen = Flags.StatusHud == true or pg == nil or pg.Visible
				task.wait(Flags.LowCpu == true and (seen and 3 or 8) or (seen and 1 or 4))
			end
		end)
	end

	-- ------------------------------------------------------------ SERVER tab
	do
		local t = NT.Server
		t:Section("Current Server")
		t:Info("Place / Job", "Your current server", IC.wifi).Set(tostring(game.PlaceId) .. "  \u{2022}  " .. string.sub(game.JobId, 1, 8))
		t:Button("Copy Job ID", "Copies the id of this server", function()
			note2(copy(game.JobId) and "Job ID copied" or "Your executor cannot copy to the clipboard", 3)
		end, IC.copy)
		t:Button("Copy Join Script", "Copies a line that joins this exact server when executed", function()
			local s = 'game:GetService("TeleportService"):TeleportToPlaceInstance(' .. game.PlaceId .. ', "' .. game.JobId .. '", game.Players.LocalPlayer)'
			note2(copy(s) and "Join script copied" or "Your executor cannot copy to the clipboard", 3)
		end, IC.code)
		t:Button("Rejoin Server", "Leaves and joins this same server again", function()
			confirm("Rejoin this server?", "The script will stop and the game will reload.", function()
				pcall(function() TSvc2:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP) end)
			end, "Rejoin")
		end, IC.refresh)

		t:Section("Join By Job ID")
		t:Input("JoinJobId", "Job ID", "Paste the job id of the server you want", "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx", "")
		t:Button("Join Job ID", "Teleports to the server typed above", function()
			local id = tostring(Flags.JoinJobId or ""):gsub("%s", "")
			if #id < 10 then note2("Type a valid job id first", 4) return end
			confirm("Join this server?", id, function()
				pcall(function() TSvc2:TeleportToPlaceInstance(game.PlaceId, id, LP) end)
			end, "Join")
		end, IC.link)

		t:Section("Server Hop")
		t:Button("Server Hop", "Joins a random server of this same game taken from the Quantum API (any feed) that is not full. If the API has nothing, it uses the public server list", function()
			confirm("Hop server?", "You will leave this server and join a random one from the Quantum API.", function()
				note2("Looking for a server...", 4)
				if genv.MoonHop then genv.MoonHop("Server Hop button") else note2("Hop is not ready yet", 4) end
			end, "Hop")
		end, IC.refresh)
		local function fetch(order)
			local ok, body = pcall(function()
				return game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=" .. order .. "&limit=100")
			end)
			if not ok then return nil end
			local okj, d = pcall(function() return HttpService:JSONDecode(body) end)
			if okj and type(d) == "table" and type(d.data) == "table" then return d.data end
		end
		t:Button("Hop To Emptier Server", "Joins the public server with the fewest players", function()
			confirm("Hop server?", "You will leave this server and join one with fewer players.", function()
				note2("Looking for a server...", 4)
				task.spawn(function()
					local list = fetch("Asc")
					if not list then note2("Could not read the server list", 5) return end
					for _, s in ipairs(list) do
						if s.id ~= game.JobId and (s.playing or 0) < (s.maxPlayers or 12) - 1 then
							pcall(function() TSvc2:TeleportToPlaceInstance(game.PlaceId, s.id, LP) end)
							return
						end
					end
					note2("No free server was found", 5)
				end)
			end, "Hop")
		end, IC.users)
		t:Button("Hop To Fuller Server", "Joins the public server with the most players that still has room", function()
			confirm("Hop server?", "You will leave this server and join a fuller one.", function()
				task.spawn(function()
					local list = fetch("Desc")
					if not list then note2("Could not read the server list", 5) return end
					for _, s in ipairs(list) do
						if s.id ~= game.JobId and (s.playing or 0) < (s.maxPlayers or 12) - 1 then
							pcall(function() TSvc2:TeleportToPlaceInstance(game.PlaceId, s.id, LP) end)
							return
						end
					end
					note2("No free server was found", 5)
				end)
			end, "Hop")
		end, IC.users)

		t:Section("Server Browser")
		local SV = {}
		local rows = {}
		for i = 1, 8 do rows[i] = t:Info("Server " .. i, "Players and ping of this server", IC.cloud) end
		t:Button("Load Server List", "Reads the public servers, fewest players first", function()
			task.spawn(function()
				local list = fetch("Asc")
				if not list then note2("Could not read the server list", 5) return end
				SV = {}
				for _, s in ipairs(list) do
					if s.id ~= game.JobId and (s.playing or 0) < (s.maxPlayers or 12) then SV[#SV + 1] = s end
					if #SV >= 8 then break end
				end
				for i = 1, 8 do
					local s = SV[i]
					rows[i].Set(s and ((s.playing or 0) .. "/" .. (s.maxPlayers or 12) .. "  \u{2022}  " .. (s.ping and (s.ping .. " ms") or "n/a")) or "-", s and CC.accent or CC.dim)
				end
				note2("Loaded " .. #SV .. " servers", 3)
			end)
		end, IC.refresh)
		t:Slider("ServerPick", "Server To Join", "Number of the server in the list above", 1, 8, 1, 1)
		t:Button("Join Selected Server", "Joins the server chosen above", function()
			local s = SV[math.floor(tonumber(Flags.ServerPick) or 1)]
			if not s then note2("Load the server list first", 4) return end
			confirm("Join server " .. math.floor(tonumber(Flags.ServerPick) or 1) .. "?", (s.playing or 0) .. " players in this server.", function()
				pcall(function() TSvc2:TeleportToPlaceInstance(game.PlaceId, s.id, LP) end)
			end, "Join")
		end, IC.link)
	end

	-- ------------------------------------------------------------ LOCAL PLAYER tab
	do
		local t = NT.Local
		t:Section("Flight")
		t:Toggle("FlyOn", "Fly", "Fly with WASD, Space to go up and Left Ctrl to go down. Does not work while a farm is running", false, function(on)
			if not on then
				local r = root2()
				if r then pcall(function() r.AssemblyLinearVelocity = Vector3.zero end) end
			end
		end, IC.rocket)
		t:Slider("FlySpeed", "Fly Speed", "How fast you fly", 20, 300, 80, 5)
		RunSvc2.Heartbeat:Connect(function()
			if Flags.FlyOn ~= true or not alive2() or E.Busy() then return end
			local r, h, cam = root2(), hum2(), WS.CurrentCamera
			if not (r and h and cam) then return end
			local cf = cam.CFrame
			local md = h.MoveDirection
			local v = Vector3.zero
			if md.Magnitude > 0.05 then
				local flat = Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z)
				flat = flat.Magnitude > 0 and flat.Unit or Vector3.new(0, 0, -1)
				local fwd = md:Dot(flat)
				local rgt = md:Dot(Vector3.new(cf.RightVector.X, 0, cf.RightVector.Z).Unit)
				v = cf.LookVector * fwd + cf.RightVector * rgt
			end
			local up = 0
			if UIS:IsKeyDown(Enum.KeyCode.Space) or h.Jump then up = up + 1 end
			if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then up = up - 1 end
			v = v + Vector3.new(0, up, 0)
			if v.Magnitude > 1 then v = v.Unit end
			r.AssemblyLinearVelocity = v * (Flags.FlySpeed or 80)
		end)
		t:Toggle("ClickTp", "Click Teleport", "Hold Left Ctrl and click to teleport to the clicked spot", false, nil, IC.finger)
		UIS.InputBegan:Connect(function(i, gp)
			if gp or Flags.ClickTp ~= true then return end
			if i.UserInputType == Enum.UserInputType.MouseButton1 and UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
				local r = root2()
				local ok, pos = pcall(function() return LP:GetMouse().Hit.Position end)
				if r and ok and pos then r.CFrame = CFrame.new(pos + Vector3.new(0, 4, 0)) end
			end
		end)

		t:Section("Protection")
		t:Toggle("AntiStun", "Anti Stun", "Clears the stun and busy marks from your character", false, nil, IC.shield)
		t:Toggle("SafeHp", "Safe Health", "When your health gets low, flies up out of reach until it recovers", false, nil, IC.heart)
		t:Slider("SafeHpPct", "Safe Health At (%)", "Health percentage that triggers the escape", 10, 70, 30, 5)
		local safeUp = false
		task.spawn(function()
			while alive2() do
				pcall(function()
					local c, h = LP.Character, hum2()
					if Flags.AntiStun == true and c then
						for _, n in ipairs({ "Stun", "Busy" }) do
							local o = c:FindFirstChild(n)
							if o and o:IsA("NumberValue") and o.Value ~= 0 then o.Value = 0
							elseif o and o:IsA("BoolValue") and o.Value then o.Value = false end
						end
					end
					if Flags.SafeHp == true and h and h.MaxHealth > 0 then
						local pct = h.Health / h.MaxHealth * 100
						local r = root2()
						if r and h.Health > 0 and pct < (Flags.SafeHpPct or 30) and not safeUp then
							safeUp = true
							logAdd("Safe Health", "Health low, escaping upwards")
							pcall(E.Tp, r.CFrame + Vector3.new(0, 260, 0))
						elseif safeUp and pct >= 90 then
							safeUp = false
						end
					end
				end)
				task.wait(0.25)
			end
		end)

		t:Section("Players")
		-- the list is the players of this server ("Display Name (@user)"); it refreshes by itself
		local function labelOf(p) return p.DisplayName .. " (@" .. p.Name .. ")" end
		local function playerLabels()
			local out = { "(none)" }
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= LP then out[#out + 1] = labelOf(p) end
			end
			return out
		end
		local playerDD = t:Dropdown("TpPlayerName", "Select Player", "Pick a player of this server", playerLabels(), "(none)", nil, IC.users)
		task.spawn(function()
			local lastKey = ""
			while alive2() do
				pcall(function()
					local l = playerLabels()
					local key = table.concat(l, "|")
					if key ~= lastKey and playerDD and playerDD.SetValues then lastKey = key playerDD.SetValues(l) end
				end)
				task.wait(3)
			end
		end)
		local function findPlayer()
			local sel = Flags.TpPlayerName
			if not sel or sel == "(none)" then return nil end
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= LP and labelOf(p) == sel then return p end
			end
		end
		-- follows the selected player: flies next to him and keeps up while he moves, until the toggle is turned off
		local followRun = 0
		t:Toggle("TweenToPlayer", "Tween To Player", "Flies to the selected player and stays next to him while it is on. Turn it off to stop", false, function(on)
			followRun = followRun + 1
			local tok = followRun
			if not on then
				pcall(E.TweenCancel)
				return
			end
			if not findPlayer() then
				note2("Select a player first", 3)
				pcall(function() Lib.Controls.TweenToPlayer.set(false) end)
				return
			end
			task.spawn(function()
				local was = E.Force
				E.Force = true
				while alive2() and tok == followRun and Flags.TweenToPlayer == true do
					local p = findPlayer()
					local pr = p and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
					local r = root2()
					if not pr then
						note2("The player left or has no character", 4)
						break
					end
					if r and (r.Position - pr.Position).Magnitude > 10 then
						pcall(E.Tp, pr.CFrame * CFrame.new(0, 0, 4), true)
					end
					task.wait(0.25)
				end
				if tok == followRun then
					E.Force = was
					Flags.TweenToPlayer = false
					pcall(function() Lib.Controls.TweenToPlayer.set(false) end)
					pcall(E.TweenCancel)
				end
			end)
		end, IC.rocket)
		t:Toggle("Spectate", "Spectate Player", "Watches the player typed above through the camera", false, function(on)
			local cam = WS.CurrentCamera
			if not cam then return end
			if on then
				local p = findPlayer()
				local h = p and p.Character and p.Character:FindFirstChildOfClass("Humanoid")
				if h then cam.CameraSubject = h else note2("Player not found", 4) pcall(function() Lib.Controls.Spectate.set(false) end) end
			else
				local h = hum2()
				if h then cam.CameraSubject = h end
			end
		end, IC.eye)
		t:Button("Players In Server", "Posts the names of everyone here in the activity log", function()
			local names = {}
			for _, p in ipairs(Players:GetPlayers()) do names[#names + 1] = p.Name end
			logAdd("Players", table.concat(names, ", "))
			note2(#names .. " players listed in the Activity Log", 3)
		end, IC.users)

		t:Section("Quick Actions")
		t:Button("Reset Character", "Kills your character so it respawns", function()
			confirm("Reset character?", "Your character will die and respawn.", function()
				local h = hum2()
				if h then h.Health = 0 end
			end, "Reset")
		end, IC.power)
	end

	-- ------------------------------------------------------------ VISUAL: black screen
	do
		local t = NT.Visual
		t:Section("Black Screen")
		local cover = New("Frame", { Visible = false, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, ZIndex = 30 }, Lib.Gui)
		local ct = New("TextLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(420, 80), BackgroundTransparency = 1, Text = "", Font = Enum.Font.GothamBold, TextSize = 16, TextColor3 = Color3.fromRGB(200, 200, 215), ZIndex = 31 }, cover)
		t:Toggle("BlackScreen", "Black Screen", "Covers the game with a black screen and shows what the farm is doing. Saves your eyes while AFK", false, function(on)
			cover.Visible = on
		end, IC.monitor)
		task.spawn(function()
			while alive2() do
				if cover.Visible then
					local cur = E.Current()
					ct.Text = "Moon Hub\n" .. (cur and tostring(lastStatus) or "Idle")
				end
				task.wait(1)
			end
		end)
	end

	-- ------------------------------------------------------------ floating stop / pause button
	do
		local b = New("TextButton", { Position = UDim2.new(0, 14, 0.5, 0), Size = UDim2.fromOffset(46, 46), BackgroundColor3 = Color3.fromRGB(230, 70, 80), BackgroundTransparency = 0.12, Text = "STOP", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.new(1, 1, 1), AutoButtonColor = false, ZIndex = 50 }, Lib.Gui)
		Corner(b, 23)
		Stroke(b, Color3.new(1, 1, 1), 1.4, 0.55)
		-- only visible while a farm is on (turning every farm off hides it); stays visible while paused so it can be resumed
		local function show() b.Visible = Flags.StopButton ~= false and (Flags.PauseAll == true or E.Current() ~= nil) end
		local dragging, moved, start, off = false, false, nil, nil
		b.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging, moved = true, false
				start = Vector2.new(i.Position.X, i.Position.Y)
				off = start - b.AbsolutePosition
			end
		end)
		UIS.InputChanged:Connect(function(i)
			if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				local p = Vector2.new(i.Position.X, i.Position.Y)
				if (p - start).Magnitude > 6 then moved = true end
				if moved then b.Position = UDim2.fromOffset(p.X - off.X, p.Y - off.Y) end
			end
		end)
		UIS.InputEnded:Connect(function(i)
			if dragging and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
				dragging = false
				if not moved then
					if Flags.PauseAll == true then
						pcall(function() Lib.Controls.PauseAll.set(false) end)
						Flags.PauseAll = false
						note2("Farms resumed", 3)
					else
						confirm("Pause every farm?", "All farms stop right now. Tap the button again to continue exactly where you were.", function()
							pcall(function() Lib.Controls.PauseAll.set(true) end)
							Flags.PauseAll = true
							pcall(E.TweenCancel)
							pcall(E.StopFarmState)
						end, "Pause")
					end
				end
			end
		end)
		task.spawn(function()
			while alive2() do
				show()
				b.Text = Flags.PauseAll == true and "PLAY" or "STOP"
				b.BackgroundColor3 = Flags.PauseAll == true and Color3.fromRGB(70, 190, 120) or Color3.fromRGB(230, 70, 80)
				task.wait(0.5)
			end
		end)
		tSettings:Toggle("StopButton", "Floating Stop Button", "Shows a draggable button on the screen that pauses or resumes every farm", true, nil, IC.power)
	end
end

-- ============================================================================
--  MEGA UPDATE 2.1: BOAT HELPERS, BOSS / ISLAND ESP, EVENT ALERTS
-- ============================================================================
do
	local RunSvc3 = game:GetService("RunService")
	local function alive3() return Lib.Gui ~= nil and Lib.Gui.Parent ~= nil end
	local function note3(m, t) pcall(Lib.Notify, "Moon Hub", m, t or 4) end

	-- ------------------------------------------------------------ boat helpers (Sea Events tab)
	do
		local t = tSea
		t:Section("My Boat")
		t:Button("Bring My Boat", "Pulls your boat next to you", function()
			local boat = myBoat()
			local r = myRoot()
			if not (boat and r) then note3("No boat of yours was found", 4) return end
			local ok = pcall(function() boat:PivotTo(CFrame.new(r.Position + Vector3.new(0, 4, 18))) end)
			note3(ok and "Boat brought to you" or "Could not move the boat", 3)
		end, IC.rocket)
		t:Button("Go To My Boat", "Teleports you to your boat seat", function()
			local boat, seat = myBoat()
			if not (boat and seat) then note3("No boat of yours was found", 4) return end
			pcall(E.Tp, seat.CFrame + Vector3.new(0, 4, 0))
		end, IC.link)
		t:Button("Sit On My Boat", "Teleports and sits in the driver seat", function()
			local boat, seat = myBoat()
			local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
			if not (boat and seat and h) then note3("No boat of yours was found", 4) return end
			pcall(E.Tp, seat.CFrame + Vector3.new(0, 4, 0))
			task.wait(0.5)
			pcall(function() seat:Sit(h) end)
		end, IC.key)
	end

	-- ------------------------------------------------------------ boss / event ESP (Visual tab)
	do
		local t = NT.Visual
		t:Section("Boss And Event ESP")
		t:Toggle("EspBosses", "Boss ESP", "Marks every boss that is alive, with name and distance", false, nil, IC.crown)
		t:Toggle("EspEvents", "Island And Sea Event ESP", "Marks special islands, Leviathan and sea beasts", false, nil, IC.sun)
		local marks = {}
		local function mark(obj, text, color)
			local part = obj:IsA("BasePart") and obj or (obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true)))
			if not part then return end
			local m = marks[obj]
			if not m then
				local g = Instance.new("BillboardGui")
				g.Name = "MoonEsp"
				g.AlwaysOnTop = true
				g.Size = UDim2.fromOffset(160, 34)
				g.StudsOffset = Vector3.new(0, 6, 0)
				local l = Instance.new("TextLabel", g)
				l.Size = UDim2.fromScale(1, 1)
				l.BackgroundTransparency = 1
				l.Font = Enum.Font.GothamBold
				l.TextSize = 13
				l.TextStrokeTransparency = 0.4
				g.Parent = part
				m = { g = g, l = l, part = part }
				marks[obj] = m
			end
			if m.part ~= part then m.g.Parent = part m.part = part end
			local r = myRoot()
			local d = r and math.floor((part.Position - r.Position).Magnitude) or 0
			m.l.Text = text .. "\n" .. d .. " studs"
			m.l.TextColor3 = color
			m.seen = true
		end
		task.spawn(function()
			while alive3() do
				pcall(function()
					for _, m in pairs(marks) do m.seen = false end
					if Flags.EspBosses == true then
						local en = WS:FindFirstChild("Enemies")
						local list = E.Bosses or {}
						if en then
							for _, mob in ipairs(en:GetChildren()) do
								for _, b in ipairs(list) do
									if mob.Name == b then mark(mob, b, Color3.fromRGB(255, 90, 90)) break end
								end
							end
						end
					end
					if Flags.EspEvents == true then
						local function scan(folder)
							if not folder then return end
							for _, c in ipairs(folder:GetChildren()) do
								local n = string.lower(c.Name)
								if string.find(n, "mirage") or string.find(n, "mystic") then mark(c, "Mirage Island", Color3.fromRGB(120, 200, 255))
								elseif string.find(n, "prehistoric") then mark(c, "Prehistoric Island", Color3.fromRGB(255, 170, 80))
								elseif string.find(n, "kitsune") then mark(c, "Kitsune Island", Color3.fromRGB(255, 120, 200))
								elseif string.find(n, "frozen") then mark(c, "Frozen Dimension", Color3.fromRGB(160, 230, 255)) end
							end
						end
						scan(WS:FindFirstChild("Map"))
						local wo = WS:FindFirstChild("_WorldOrigin")
						scan(wo and wo:FindFirstChild("Locations"))
						local sb = WS:FindFirstChild("SeaBeasts")
						if sb then
							for _, c in ipairs(sb:GetChildren()) do
								local lev = string.find(string.lower(c.Name), "leviathan") ~= nil
								mark(c, lev and "LEVIATHAN" or c.Name, lev and Color3.fromRGB(255, 70, 70) or Color3.fromRGB(110, 190, 255))
							end
						end
					end
					for o, m in pairs(marks) do
						if not m.seen or not o.Parent then
							pcall(function() m.g:Destroy() end)
							marks[o] = nil
						end
					end
				end)
				task.wait(0.6)
			end
		end)
	end

	-- ------------------------------------------------------------ event alerts (notification + log + sound-free)
	do
		NT.Status:Section("Alerts")
		NT.Status:Toggle("EventAlerts", "Event Alerts", "Shows a notification when an island, full moon, Leviathan or boss appears in the server", true, nil, IC.bell)
		local prev, first = {}, true
		task.spawn(function()
			while alive3() do
				pcall(function()
					local ev = E.ScanEvents and E.ScanEvents() or {}
					local names = { Mirage = "Mirage Island appeared", Prehistoric = "Prehistoric Island appeared", Kitsune = "Kitsune Island appeared", Frozen = "Frozen Dimension is open", Leviathan = "A Leviathan spawned", FullMoon = "Full moon tonight", Boss = "Boss alive" }
					for k, txt in pairs(names) do
						local now = ev[k]
						if now and not prev[k] and not first and Flags.EventAlerts ~= false then
							note3(txt .. (k == "Boss" and (": " .. tostring(ev.Boss)) or ""), 6)
						end
						prev[k] = now and true or nil
					end
					first = false
				end)
				task.wait(3)
			end
		end)
	end
end

-- ============================================================================
--  MEGA UPDATE 2.2: MORE LOCAL PLAYER, VISUAL, STATUS, SERVER AND HOTKEYS
-- ============================================================================
do
	local RunSvc4 = game:GetService("RunService")
	local TSvc3 = game:GetService("TeleportService")
	local CC = Lib.C
	local function alive4() return Lib.Gui ~= nil and Lib.Gui.Parent ~= nil end
	local function note4(m, t) pcall(Lib.Notify, "Moon Hub", m, t or 4) end
	local function root4() local c = LP.Character return c and c:FindFirstChild("HumanoidRootPart") end
	local function hum4() local c = LP.Character return c and c:FindFirstChildOfClass("Humanoid") end
	local function ctlSet4(flag, v)
		local c = Lib.Controls[flag]
		if c and c.set then pcall(c.set, v) end
		Flags[flag] = v
	end

	-- ------------------------------------------------------------ VISUAL: lighting + mob ESP + chams
	do
		local t = NT.Visual
		t:Section("Time Of Day")
		local savedClock
		t:Toggle("LockTime", "Lock Time Of Day", "Keeps the sky at the hour chosen below", false, function(on)
			if on then savedClock = savedClock or Lighting.ClockTime
			elseif savedClock then pcall(function() Lighting.ClockTime = savedClock end) savedClock = nil end
		end, IC.clock)
		t:Slider("TimeVal", "Hour", "0 is midnight, 12 is noon", 0, 24, 14, 0.5)
		RunSvc4.RenderStepped:Connect(function()
			if Flags.LockTime == true then Lighting.ClockTime = Flags.TimeVal or 14 end
		end)

		t:Section("Mob ESP and Chams")
		t:Toggle("EspMobs", "Mob ESP", "Shows name and health of enemies near you", false, nil, IC.swords)
		t:Slider("EspMobRange", "Mob ESP Range", "Only enemies closer than this many studs are marked", 100, 3000, 600, 50)
		t:Toggle("ChamsPlayers", "Player Chams", "Colors other players through walls", false, nil, IC.users)
		local marks = {}
		local chams = {}
		task.spawn(function()
			while alive4() do
				pcall(function()
					for _, m in pairs(marks) do m.seen = false end
					if Flags.EspMobs == true then
						local en = WS:FindFirstChild("Enemies")
						local r = root4()
						if en and r then
							local range = Flags.EspMobRange or 600
							local count = 0
							for _, mob in ipairs(en:GetChildren()) do
								local mh = mob:FindFirstChildOfClass("Humanoid")
								local mr = mob:FindFirstChild("HumanoidRootPart")
								if mh and mr and mh.Health > 0 and (mr.Position - r.Position).Magnitude <= range then
									count = count + 1
									if count > 40 then break end
									local m = marks[mob]
									if not m then
										local g = Instance.new("BillboardGui")
										g.Name = "MoonMob"
										g.AlwaysOnTop = true
										g.Size = UDim2.fromOffset(140, 28)
										g.StudsOffset = Vector3.new(0, 4, 0)
										local l = Instance.new("TextLabel", g)
										l.Size = UDim2.fromScale(1, 1)
										l.BackgroundTransparency = 1
										l.Font = Enum.Font.GothamBold
										l.TextSize = 11
										l.TextStrokeTransparency = 0.5
										l.TextColor3 = Color3.fromRGB(255, 190, 90)
										g.Parent = mr
										m = { g = g, l = l }
										marks[mob] = m
									end
									m.l.Text = mob.Name .. "\n" .. math.floor(mh.Health / math.max(mh.MaxHealth, 1) * 100) .. "%"
									m.seen = true
								end
							end
						end
					end
					for o, m in pairs(marks) do
						if not m.seen or not o.Parent then pcall(function() m.g:Destroy() end) marks[o] = nil end
					end
					for _, p in ipairs(Players:GetPlayers()) do
						if p ~= LP then
							local c = p.Character
							local h = chams[p]
							if Flags.ChamsPlayers == true and c then
								if not h or h.Parent ~= c then
									if h then pcall(function() h:Destroy() end) end
									h = Instance.new("Highlight")
									h.Name = "MoonCham"
									h.FillColor = Color3.fromRGB(255, 80, 120)
									h.FillTransparency = 0.6
									h.OutlineColor = Color3.new(1, 1, 1)
									h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
									h.Parent = c
									chams[p] = h
								end
							elseif h then
								pcall(function() h:Destroy() end)
								chams[p] = nil
							end
						end
					end
				end)
				task.wait(0.5)
			end
		end)
	end

	-- ------------------------------------------------------------ STATUS: session gains
	do
		local t = NT.Status
		t:Section("Session Gains")
		local rGain = t:Info("Levels Gained", "Levels since the script started", IC.crown)
		local rBeli = t:Info("Beli Gained", "Beli earned since the script started", IC.beli)
		local rRate = t:Info("Beli Per Hour", "Average Beli per hour", IC.beli)
		local rFrag = t:Info("Fragments Gained", "Fragments earned since the script started", IC.frag)
		t:Section("Character")
		local rHp = t:Info("Health", "Current and maximum health", IC.heart)
		local rRace = t:Info("Race / Fruit", "Your race and equipped fruit", IC.flame)
		local rBounty = t:Info("Bounty / Honor", "Your current bounty", IC.crown)
		local rAge = t:Info("Server Age", "How long this server has been running", IC.cloud)
		local function dv(n)
			local d = LP:FindFirstChild("Data")
			local v = d and d:FindFirstChild(n)
			return v and v.Value
		end
		local base
		local t0 = os.clock()
		local function short(n)
			n = tonumber(n) or 0
			local a = math.abs(n)
			local s = n < 0 and "-" or ""
			if a >= 1e9 then return s .. string.format("%.2fB", a / 1e9) end
			if a >= 1e6 then return s .. string.format("%.2fM", a / 1e6) end
			if a >= 1e3 then return s .. string.format("%.1fK", a / 1e3) end
			return s .. tostring(math.floor(a))
		end
		task.spawn(function()
			while alive4() do
				pcall(function()
					local lvl, beli, frag = tonumber(dv("Level")), tonumber(dv("Beli")), tonumber(dv("Fragments"))
					if not base and lvl and beli then base = { lvl = lvl, beli = beli, frag = frag or 0 } end
					if base then
						rGain.Set("+" .. tostring((lvl or base.lvl) - base.lvl))
						local gb = (beli or base.beli) - base.beli
						rBeli.Set((gb >= 0 and "+" or "") .. short(gb))
						local hrs = math.max((os.clock() - t0) / 3600, 0.01)
						rRate.Set(short(gb / hrs) .. " / h")
						rFrag.Set("+" .. short((frag or base.frag) - base.frag))
					end
					local h = hum4()
					if h then rHp.Set(math.floor(h.Health) .. " / " .. math.floor(h.MaxHealth)) end
					local race = dv("Race")
					local fruit = dv("DevilFruit")
					rRace.Set(tostring(race or "?") .. "  \u{2022}  " .. ((fruit and fruit ~= "") and tostring(fruit) or "No fruit"))
					local ls = LP:FindFirstChild("leaderstats")
					local b = ls and (ls:FindFirstChild("Bounty/Honor") or ls:FindFirstChild("Bounty"))
					rBounty.Set(b and short(b.Value) or "n/a")
					local age = WS.DistributedGameTime
					rAge.Set(string.format("%dh %02dm", math.floor(age / 3600), math.floor(age / 60) % 60))
				end)
				local pg = NT.Status.page
				task.wait((pg == nil or pg.Visible) and (Flags.LowCpu == true and 5 or 2) or 8)
			end
		end)
	end

	-- ---------------------------------------------------------------- STATUS: session extras (what Status did not have yet)
	do
		local T = NT.Status
		local SS = { names = {}, start = os.clock(), lv = nil, beli = nil, frag = nil, fruits = 0, deaths = 0, hops = 0, bestFps = 0 }
		local function dv(n) local d = LP:FindFirstChild("Data") local o = d and d:FindFirstChild(n) return o and tonumber(o.Value) end
		local function fmt(n) n = tonumber(n) if not n then return "-" end local x = tostring(math.floor(n)) return (x:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")) end
		local function signed(n) if not n then return "-" end return (n >= 0 and "+" or "-") .. fmt(math.abs(n)) end
		local function hms(sec) sec = math.floor(sec) return string.format("%dh %02dm %02ds", sec // 3600, (sec % 3600) // 60, sec % 60) end
		for _, x in ipairs(PRIO) do SS.names[x[2]] = x[1] end
		Engine.SS = SS   -- the Status Overlay reads the fruit and death counters from here
		T:Section("Session")
		local rMode = T:Info("Current Farm", "Which farm owns the character right now", IC.repeatI)
		local rEta = T:Info("Max Level ETA", "Estimated time to level 2550 at the current speed", IC.clock)
		local rFruit = T:Info("Fruits Collected", "Fruits that entered your backpack", IC.heart)
		local rDeath = T:Info("Deaths", "Times your character died", IC.shield)
		local seen = setmetatable({}, { __mode = "k" })
		local function watchBag(bp)
			bp.ChildAdded:Connect(function(t)
				if t:IsA("Tool") and not seen[t] and string.find(t.Name, "Fruit", 1, true) then
					seen[t] = true
					if os.clock() - SS.start > 8 then SS.fruits = SS.fruits + 1 end
				end
			end)
		end
		pcall(function() watchBag(LP:WaitForChild("Backpack", 10)) end)
		LP.CharacterAdded:Connect(function(c)
			pcall(function() watchBag(LP:WaitForChild("Backpack", 10)) end)
			local h = c:WaitForChild("Humanoid", 10)
			if h then h.Died:Connect(function() SS.deaths = SS.deaths + 1 end) end
		end)
		pcall(function()
			local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
			if h then h.Died:Connect(function() SS.deaths = SS.deaths + 1 end) end
		end)
		local function summary()
			local el = os.clock() - SS.start
			local lv, be, fr = dv("Level"), dv("Beli"), dv("Fragments")
			return table.concat({
				"Moon Hub session: " .. hms(el),
				"Levels: " .. signed(lv and SS.lv and lv - SS.lv),
				"Beli: " .. signed(be and SS.beli and be - SS.beli),
				"Fragments: " .. signed(fr and SS.frag and fr - SS.frag),
				"Fruits: " .. SS.fruits .. "  Deaths: " .. SS.deaths,
			}, "\n")
		end
		T:Section("Actions")
		T:Button("Copy Session Summary", "Copies a short text with this session's numbers", function()
			local cp = setclipboard or toclipboard
			if cp then pcall(cp, summary()) Lib.Notify("Status", "Summary copied", 3) else Lib.Notify("Status", "Could not copy", 3) end
		end, IC.copy)
		T:Button("Reset Session Counters", "Starts the counters again from now", function()
			SS.start, SS.lv, SS.beli, SS.frag, SS.fruits, SS.deaths = os.clock(), dv("Level"), dv("Beli"), dv("Fragments"), 0, 0
			Lib.Notify("Status", "Counters reset", 3)
		end, IC.refresh)
		task.spawn(function()
			task.wait(5)
			SS.lv, SS.beli, SS.frag = dv("Level"), dv("Beli"), dv("Fragments")
			while Lib.Gui and Lib.Gui.Parent do
				pcall(function()
					local el = os.clock() - SS.start
					local hrs = math.max(el / 3600, 1 / 3600)
					local lv = dv("Level")
					local cur = Engine.Current and Engine.Current()
					rMode.Set(cur and (SS.names[cur] or cur) or (Flags.PauseAll and "Paused" or "Idle"))
					local dl = lv and SS.lv and lv - SS.lv
					if dl and dl > 0 and lv and lv < 2550 then rEta.Set(hms((2550 - lv) / (dl / hrs) * 3600)) else rEta.Set(lv and lv >= 2550 and "Max level reached" or "Not enough data yet") end
					rFruit.Set(tostring(SS.fruits))
					rDeath.Set(tostring(SS.deaths))
				end)
				task.wait(1)
			end
		end)
	end

	-- ------------------------------------------------------------ SERVER: automatic hops
	do
		local t = NT.Server
		t:Section("Auto Hop")
		t:Toggle("AutoHopTimer", "Hop Every X Minutes", "Changes server by itself after the time chosen below", false, nil, IC.refresh)
		t:Slider("AutoHopMin", "Minutes In Server", "Time before the automatic hop", 5, 180, 30, 5)
		t:Toggle("AutoHopLow", "Hop If Server Is Empty", "Changes server when too few players are left", false, nil, IC.users)
		t:Slider("AutoHopPlayers", "Minimum Players", "Hop when the server has fewer players than this", 2, 12, 4, 1)
		local joined = os.clock()
		local busy = false
		local function hopNow(order, why)
			if busy then return end
			busy = true
			note4(why .. ". Changing server in 5 seconds", 5)
			task.delay(5, function()
				if genv.MoonHop then
					pcall(genv.MoonHop, why)   -- Quantum API first (same place, not full), public list as the fallback
					task.wait(40)
					busy = false
					return
				end
				local ok, body = pcall(function()
					return game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=" .. order .. "&limit=100")
				end)
				local okj, d = false, nil
				if ok then okj, d = pcall(function() return HttpService:JSONDecode(body) end) end
				if okj and type(d) == "table" and type(d.data) == "table" then
					for _, s in ipairs(d.data) do
						if s.id ~= game.JobId and (s.playing or 0) < (s.maxPlayers or 12) - 1 then
							pcall(function() TSvc3:TeleportToPlaceInstance(game.PlaceId, s.id, LP) end)
							task.wait(8)
							break
						end
					end
				end
				busy = false
			end)
		end
		task.spawn(function()
			while alive4() do
				if Flags.AutoHopTimer == true and (os.clock() - joined) >= (Flags.AutoHopMin or 30) * 60 then
					joined = os.clock()
					hopNow("Asc", "Time in this server is over")
				elseif Flags.AutoHopLow == true and (os.clock() - joined) > 60 and #Players:GetPlayers() < (Flags.AutoHopPlayers or 4) then
					joined = os.clock()
					hopNow("Desc", "Server is almost empty")
				end
				task.wait(10)
			end
		end)
	end

	-- ------------------------------------------------------------ HOTKEYS
	do
		local keys = { "None", "F", "G", "H", "J", "K", "X", "Z", "V", "B", "N", "M", "F1", "F2", "F3", "F4", "F5" }
		tSettings:Section("Hotkeys")
		local map = {
			{ "KeyFly", "Fly Hotkey", "Turns Fly on and off", "FlyOn" },
			{ "KeyBlack", "Black Screen Hotkey", "Turns the black screen on and off", "BlackScreen" },
			{ "KeyHud", "Status Overlay Hotkey", "Shows and hides the status overlay", "StatusHud" },
			{ "KeyNoclip", "Noclip Hotkey", "Turns noclip on and off", "NoclipOn" },
		}
		for _, m in ipairs(map) do
			tSettings:Dropdown(m[1], m[2], m[3], keys, "None", nil, IC.finger)
		end
		UIS.InputBegan:Connect(function(i, gp)
			if gp or i.UserInputType ~= Enum.UserInputType.Keyboard then return end
			for _, m in ipairs(map) do
				local k = Flags[m[1]]
				if k and k ~= "None" and i.KeyCode.Name == k then
					local nv = not (Flags[m[4]] == true)
					ctlSet4(m[4], nv)
					note4((string.gsub(m[2], " Hotkey", "")) .. (nv and " on" or " off"), 2)
				end
			end
		end)
	end
end

-- ============================================================================
--  MEGA UPDATE 2.3: CONFIG FILES, TELEPORTS (WAYPOINTS + NPCS), PLAYER ALERTS, PANIC KEY
-- ============================================================================
do
	local CC = Lib.C
	local function alive5() return Lib.Gui ~= nil and Lib.Gui.Parent ~= nil end
	local function note5(m, t) pcall(Lib.Notify, "Moon Hub", m, t or 4) end
	local function root5() local c = LP.Character return c and c:FindFirstChild("HumanoidRootPart") end
	local function clean(s) return (string.gsub(tostring(s or ""), "[^%w%-_ ]", "")):sub(1, 32) end
	local function ensureDir(p)
		pcall(function() if makefolder and isfolder and not isfolder(p) then makefolder(p) end end)
	end
	local function copy5(t)
		if setclipboard then pcall(setclipboard, t) return true end
		if toclipboard then pcall(toclipboard, t) return true end
		return false
	end

	-- ------------------------------------------------------------ CONFIG FILES
	do
		local t = NT.Config
		local DIR = "MoonHub/configs"
		local SKIP = { DcUrl = true, DcPing = true, JoinJobId = true, TpPlayerName = true, WpName = true, NpcName = true, ConfigName = true, ConfigImport = true, AccountPick = true, KeyName = true, KeyNew = true, KeyPick = true, _AccName = true }
		local function snapshot()
			local out = {}
			for k, v in pairs(Lib.Flags) do
				local tv = type(v)
				if not SKIP[k] and string.sub(k, 1, 1) ~= "_" and (tv == "boolean" or tv == "number" or tv == "string" or tv == "table") then
					if pcall(function() return HttpService:JSONEncode(v) end) then out[k] = v end
				end
			end
			return out
		end
		local function apply(data)
			local n = 0
			for k, v in pairs(data) do
				local c = Lib.Controls[k]
				if c and c.set and not SKIP[k] then
					if pcall(c.set, v) then n = n + 1 end
					Lib.Flags[k] = v
				end
			end
			return n
		end
		local function listNames()
			local names = {}
			pcall(function()
				if listfiles and isfolder and isfolder(DIR) then
					for _, p in ipairs(listfiles(DIR)) do
						local n = string.match(p, "([^/\\]+)%.json$")
						if n then names[#names + 1] = n end
					end
				end
			end)
			table.sort(names)
			return names
		end
		t:Section("Save And Load")
		t:Input("ConfigName", "Config Name", "Name of the config you want to save, load or delete", "my config", "")
		local rCount = t:Info("Saved Configs", "How many configs are in your folder", IC.save)
		local function refresh()
			local n = listNames()
			rCount.Set(#n .. (#n == 1 and " file" or " files"))
			return n
		end
		refresh()
		t:Button("Save Config", "Saves every setting under the name above (webhook and ids are never saved)", function()
			local name = clean(Flags.ConfigName)
			if name == "" then note5("Type a config name first", 4) return end
			if not writefile then note5("Your executor cannot write files", 4) return end
			ensureDir("MoonHub")
			ensureDir(DIR)
			local ok = pcall(function() writefile(DIR .. "/" .. name .. ".json", HttpService:JSONEncode(snapshot())) end)
			note5(ok and ("Config saved: " .. name) or "Could not save the config", 4)
			refresh()
		end, IC.save)
		t:Button("Load Config", "Loads the config with the name above", function()
			local name = clean(Flags.ConfigName)
			if name == "" then note5("Type a config name first", 4) return end
			local ok, data = pcall(function() return HttpService:JSONDecode(readfile(DIR .. "/" .. name .. ".json")) end)
			if not ok or type(data) ~= "table" then note5("Config not found: " .. name, 4) return end
			Lib.Confirm("Load config?", "Your current settings will be replaced by \"" .. name .. "\".", function()
				note5("Loaded " .. apply(data) .. " settings", 4)
			end, "Load")
		end, IC.refresh)
		t:Button("Delete Config", "Deletes the config with the name above", function()
			local name = clean(Flags.ConfigName)
			if name == "" or not (isfile and isfile(DIR .. "/" .. name .. ".json")) then note5("Config not found", 4) return end
			Lib.Confirm("Delete config?", "\"" .. name .. "\" will be removed from your folder.", function()
				pcall(function() delfile(DIR .. "/" .. name .. ".json") end)
				refresh()
				note5("Config deleted", 3)
			end, "Delete")
		end, IC.power)
		t:Button("List Configs", "Shows the names of every saved config", function()
			local n = refresh()
			note5(#n > 0 and table.concat(n, ", ") or "No configs saved yet", 6)
		end, IC.layers)

		t:Section("Accounts")
		local accDD
		local function accLabels()
			local l = {}
			for _, a in ipairs(Lib.AccountFiles()) do l[#l + 1] = a.label end
			if #l == 0 then l[1] = "(no accounts saved yet)" end
			return l
		end
		local accInit = accLabels()
		accDD = t:Dropdown("AccountPick", "Account Config", "Every account saves its own settings by itself and loads them when it joins. Pick another account here to copy its settings to this one", accInit, accInit[1])
		t:Button("Load Selected Account Config", "Applies the settings that the selected account saved", function()
			local pick
			for _, a in ipairs(Lib.AccountFiles()) do if a.label == Flags.AccountPick then pick = a end end
			if not pick then note5("Pick an account first", 4) return end
			local ok, data = pcall(function() return HttpService:JSONDecode(readfile(pick.path)) end)
			if not ok or type(data) ~= "table" then note5("That account file is damaged", 4) return end
			Lib.Confirm("Load account config?", "Your current settings will be replaced by the ones saved by " .. pick.label .. ".", function()
				note5("Loaded " .. apply(data) .. " settings", 4)
			end, "Load")
		end, IC.user)
		t:Button("Refresh Accounts", "Looks for accounts again", function()
			local l = accLabels()
			if accDD and accDD.SetValues then accDD.SetValues(l) end
			note5(#l .. (#l == 1 and " account" or " accounts"), 3)
		end, IC.refresh)

		t:Section("Share")
		t:Button("Copy Config To Clipboard", "Copies all your settings as text so you can send them to a friend", function()
			note5(copy5(HttpService:JSONEncode(snapshot())) and "Config copied" or "Your executor cannot copy to the clipboard", 4)
		end, IC.copy)
		t:Input("ConfigImport", "Paste Config Text", "Paste a config copied from someone, then press the button below", "{...}", "")
		t:Button("Import Pasted Config", "Applies the text pasted above", function()
			local ok, data = pcall(function() return HttpService:JSONDecode(tostring(Flags.ConfigImport or "")) end)
			if not ok or type(data) ~= "table" then note5("That text is not a valid config", 4) return end
			Lib.Confirm("Import config?", "Your current settings will be replaced.", function()
				note5("Imported " .. apply(data) .. " settings", 4)
			end, "Import")
		end, IC.code)

		t:Section("Reset")
		t:Button("Reset All Settings", "Puts every toggle, slider and dropdown back to its default", function()
			Lib.Confirm("Reset everything?", "Every setting goes back to the default value. Webhook and ids stay.", function()
				local n = 0
				for id, c in pairs(Lib.Controls) do
					if c.def ~= nil and c.set and not SKIP[id] and (c.kind == "toggle" or c.kind == "slider" or c.kind == "dropdown") then
						if pcall(c.set, c.def) then n = n + 1 end
						Lib.Flags[id] = c.def
					end
				end
				note5(n .. " settings reset", 4)
			end, "Reset")
		end, IC.power)
	end

	-- ------------------------------------------------------------ TELEPORTS: waypoints + NPCs
	do
		local t = NT.Tele
		t:Section("NPCs")
		-- only the useful NPCs (no quest givers, no spawn point setters). Each one lists the names to look for, in order
		local NPCS = {
			{ "Blox Fruit Dealer", { "Blox Fruit Dealer", "Fruit Dealer" } },
			{ "Blox Fruit Gacha (Random Fruit)", { "Blox Fruit Gacha", "Fruit Gacha", "Gacha" } },
			{ "Boat Dealer", { "Luxury Boat Dealer", "Boat Dealer" } },
			{ "Sword Dealer", { "Sword Dealer" } },
			{ "Awakening Expert", { "Awakening Expert" } },
			{ "Enchantment Expert", { "Enchantment Expert", "Enchantment" } },
			{ "Reset Stats", { "Reset Stats", "Stat Reset", "Stats Reset", "Stat Refund", "Refund" } },
			{ "Ability Teacher", { "Ability Teacher", "Abilities Teacher" } },
			{ "Haki Teacher", { "Barista Cousin" } },
			{ "Death King (Bones)", { "Death King" } },
		}
		local npcLabels, npcTerms = {}, {}
		for _, n in ipairs(NPCS) do
			npcLabels[#npcLabels + 1] = n[1]
			npcTerms[n[1]] = n[2]
		end
		t:Dropdown("NpcPick", "NPC", "Important NPCs only", npcLabels, npcLabels[1])
		local function findNpc(terms)
			local r = root5()
			for _, term in ipairs(terms or {}) do
				local q = string.lower(term)
				for _, folder in ipairs({ WS:FindFirstChild("NPCs"), RS:FindFirstChild("NPCs") }) do
					if folder then
						local best, bd
						for _, n in ipairs(folder:GetChildren()) do
							if string.find(string.lower(n.Name), q, 1, true) then
								local ok, pos = pcall(function() return n:GetPivot().Position end)
								if ok and pos and pos.Magnitude > 5 then
									local d = r and (pos - r.Position).Magnitude or 0
									if not bd or d < bd then best, bd = pos, d end
								end
							end
						end
						if best then return best end
					end
				end
			end
		end
		local npcRun = 0
		t:Toggle("NpcGo", "Go To NPC", "Travels to the selected NPC (tween, or the Gravity TP when it is on) and turns itself off when you arrive. Turn it off to cancel", false, function(on)
			npcRun = npcRun + 1
			local tok = npcRun
			if not on then
				pcall(E.TweenCancel)
				return
			end
			local pos = findNpc(npcTerms[Flags.NpcPick or ""])
			if not pos then
				note5("NPC not found in this sea", 4)
				pcall(function() Lib.Controls.NpcGo.set(false) end)
				return
			end
			pcall(function() LP:RequestStreamAroundAsync(pos) end)
			task.spawn(function()
				local was = E.Force
				E.Force = true
				local t0 = os.clock()
				while alive5() and tok == npcRun and Flags.NpcGo == true and os.clock() - t0 < 600 do
					local r = root5()
					if r and (r.Position - pos).Magnitude < 15 then break end
					pcall(E.Tp, CFrame.new(pos + Vector3.new(0, 4, 0)), true)   -- true: a trip that surely goes to another place, so the Gravity TP is used like in the farms
					task.wait(0.25)
				end
				if tok == npcRun then
					E.Force = was
					Flags.NpcGo = false
					pcall(function() Lib.Controls.NpcGo.set(false) end)
					note5("Arrived at the NPC", 3)
				end
			end)
		end, IC.link)
	end

	-- ------------------------------------------------------------ SERVER LIST (own page, full width): every field the API reports for the servers of the selected type
	;(function()
		local page = NT.Servers and NT.Servers.Raw and NT.Servers:Raw()
		if not page then return end
		if not (Lib.IsPremium() or Lib.IsTester()) then
			Lib.LockTab(NT.Servers, "Buy premium key or tester key to open")
			return
		end
		local CA = Lib.C
		local FEEDS = {
			{ "Full Moon", "fullmoon" }, { "Near Full Moon", "nearfullmoon" }, { "Mirage Island", "mirage" }, { "Elite Hunter", "elites" },
			{ "Kitsune Island", "kitsune" }, { "Prehistoric Island", "prehistoric" }, { "Factory Raid", "factory" }, { "4 Hours Uptime", "fourhours" },
			{ "Castle / Pirate Raid", "pirate" }, { "Legendary Sword", "legendarysword" }, { "Fruit Spawned", "fruit" }, { "Darkbeard", "darkbeard" },
			{ "Soul Reaper", "soulreaper" }, { "Cursed Captain", "cursedcaptain" }, { "Rip Indra True Form", "ripindra" }, { "Greybeard", "greybeard" },
			{ "Cake Queen", "cakequeen" }, { "Dough King", "doughking" }, { "Tyrant Of The Skies", "tyrant" },
		}
		-- the sea where each event exists (no entry: every sea). The list starts with what exists in the sea you are in
		local WHERE = { factory = 2, darkbeard = 2, cursedcaptain = 2, greybeard = 1, mirage = 3, kitsune = 3, prehistoric = 3, pirate = 3, elites = 3,
			soulreaper = 3, ripindra = 3, cakequeen = 3, doughking = 3, tyrant = 3 }
		local ORDER = {
			[1] = { "greybeard", "legendarysword", "fruit", "fullmoon", "nearfullmoon", "fourhours" },
			[2] = { "factory", "darkbeard", "cursedcaptain", "legendarysword", "fruit", "fullmoon", "nearfullmoon", "fourhours" },
			[3] = { "mirage", "kitsune", "prehistoric", "pirate", "elites", "soulreaper", "ripindra", "cakequeen", "doughking", "tyrant", "legendarysword", "fruit", "fullmoon", "nearfullmoon", "fourhours" },
		}
		local SEA_NAME = { "First Sea", "Second Sea", "Third Sea" }
		local mySea = tonumber(E.Sea) or 3
		do
			local byKey, ordered, used = {}, {}, {}
			for _, f in ipairs(FEEDS) do byKey[f[2]] = f end
			for _, k in ipairs(ORDER[mySea] or ORDER[3]) do
				if byKey[k] and not used[k] then used[k] = true ordered[#ordered + 1] = byKey[k] end
			end
			for _, f in ipairs(FEEDS) do
				if not used[f[2]] then used[f[2]] = true ordered[#ordered + 1] = f end
			end
			FEEDS = ordered
		end
		local SEAOF = { ["2753915549"] = 1, ["85211729168715"] = 1, ["4442272183"] = 2, ["79091703265657"] = 2, ["7449423635"] = 3, ["100117331123089"] = 3 }
		local MAXCARDS = 30
		local cur = FEEDS[1]
		local HttpS = game:GetService("HttpService")
		local function ago(sec)
			if not sec then return "now" end
			sec = math.max(0, math.floor(sec))
			if sec < 60 then return sec .. "s ago" end
			if sec < 3600 then return math.floor(sec / 60) .. "m " .. (sec % 60) .. "s ago" end
			return math.floor(sec / 3600) .. "h " .. math.floor((sec % 3600) / 60) .. "m ago"
		end
		local function pretty(k)
			k = string.gsub(tostring(k), "(%l)(%u)", "%1 %2")
			k = string.gsub(k, "_", " ")
			return (string.gsub(k, "^%l", string.upper))
		end
		-- a button = a frame that carries the colour (the gradient would also tint the text if it sat on the button itself) with a transparent button over it
		local TextS = game:GetService("TextService")
		local function pill(parent, text, w, h, rad, bold)
			if not w then
				local okS, sz = pcall(function() return TextS:GetTextSize(text, 11, Enum.Font.GothamBold, Vector2.new(1000, h)) end)
				w = (okS and sz.X or (#text * 7)) + 26
			end
			local fr = Lib.New("Frame", { Size = UDim2.fromOffset(w, h), BackgroundColor3 = CA.white, BackgroundTransparency = 0.92, BorderSizePixel = 0 }, parent)
			Lib.Corner(fr, rad)
			local g = Lib.Grad(fr, CA.accent, CA.accent2, 0)
			g.Enabled = false
			local b = Lib.New("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = text, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = CA.text, AutoButtonColor = false }, fr)
			return fr, b, g
		end
		local function setOn(fr, g, on)
			fr.BackgroundTransparency = on and 0 or 0.92
			g.Enabled = on
		end
		-- header
		Lib.Text(page, "Server List", 4, 2, 300, 20, 15, CA.text, Enum.Font.GothamBold)
		local count = Lib.Text(page, "", 0, 4, 330, 16, 12, CA.dim, Enum.Font.GothamMedium, Enum.TextXAlignment.Right)
		count.Position = UDim2.new(1, -440, 0, 5)
		count.Size = UDim2.fromOffset(330, 16)
		local rfr, rbtn, rg = pill(page, "Refresh", 84, 26, 13)
		rfr.AnchorPoint, rfr.Position = Vector2.new(1, 0), UDim2.new(1, -8, 0, 0)
		setOn(rfr, rg, true)
		-- feed chips
		local chips = Lib.New("ScrollingFrame", { Position = UDim2.fromOffset(0, 32), Size = UDim2.new(1, -8, 0, 34), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
			CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.X, ScrollingDirection = Enum.ScrollingDirection.X, ScrollBarImageColor3 = CA.off }, page)
		Lib.New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }, chips)
		local chipRefs = {}
		local list = Lib.New("ScrollingFrame", { Position = UDim2.fromOffset(0, 72), Size = UDim2.new(1, 0, 1, -72), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
			CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarImageColor3 = CA.off }, page)
		Lib.New("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, list)
		Lib.New("UIPadding", { PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 10) }, list)
		local function clearList()
			for _, ch in ipairs(list:GetChildren()) do if ch:IsA("GuiObject") then ch:Destroy() end end
		end
		local function message(txt, col)
			clearList()
			local f = Lib.New("Frame", { Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = CA.white, BackgroundTransparency = 0.94, BorderSizePixel = 0 }, list)
			Lib.Corner(f, 10)
			local l = Lib.Text(f, txt, 14, 0, 400, 44, 12, col or CA.dim, Enum.Font.GothamMedium)
			l.Size = UDim2.new(1, -28, 0, 44)
		end
		local function button(parent, text, x, w, primary)
			local fr, b, g = pill(parent, text, w, 26, 13)
			fr.AnchorPoint, fr.Position = Vector2.new(1, 0), UDim2.new(1, x, 0, 8)
			setOn(fr, g, primary)
			return b
		end
		local function card(it, order)
			local e = it.raw or {}
			local rows = {}
			local players = it.players ~= "" and it.players or "?"
			rows[#rows + 1] = { "Players", players .. (it.full and "   (FULL)" or ""), it.full and CA.warn or nil }
			rows[#rows + 1] = { "Job ID", it.job }
			local sea = SEAOF[it.place]
			rows[#rows + 1] = { "Place ID", it.place .. (sea and ("   (Sea " .. sea .. ")") or "") }
			rows[#rows + 1] = { "Reported", ago(it.age) .. (e.timestamp and ("   -   " .. tostring(e.timestamp)) or "") }
			local used = { jobId = true, placeId = true, players = true, timestamp = true }
			local extra = {}
			for k in pairs(e) do if not used[k] then extra[#extra + 1] = k end end
			table.sort(extra)
			for _, k in ipairs(extra) do
				local v = e[k]
				if type(v) == "table" then
					local okj, js = pcall(function() return HttpS:JSONEncode(v) end)
					v = okj and js or tostring(v)
				end
				rows[#rows + 1] = { pretty(k), tostring(v) }
			end
			local h = 50 + #rows * 20 + 8
			local f = Lib.New("Frame", { Size = UDim2.new(1, 0, 0, h), BackgroundColor3 = CA.white, BackgroundTransparency = 0.94, BorderSizePixel = 0, LayoutOrder = order, ClipsDescendants = true }, list)
			Lib.Corner(f, 10)
			Lib.Stroke(f, CA.accent, 1, 0.78)
			local bar = Lib.New("Frame", { Position = UDim2.fromOffset(0, 10), Size = UDim2.fromOffset(3, 26), BackgroundColor3 = CA.accent, BorderSizePixel = 0 }, f)
			Lib.Corner(bar, 2)
			local tt = Lib.Text(f, cur[1], 14, 8, 300, 30, 13, CA.text, Enum.Font.GothamBold)
			tt.Size = UDim2.new(1, -230, 0, 30)
			local join = button(f, "Join", -10, 70, true)
			local copy = button(f, "Copy Job ID", -88, 96, false)
			join.MouseButton1Click:Connect(function()
				join.Text = "Joining..."
				note5("Joining the server...", 3)
				if genv.MoonQuantumMark then pcall(genv.MoonQuantumMark, it.job) end
				if genv.MoonJoinJob then genv.MoonJoinJob(it.job, it.place) end
				task.delay(6, function() if join.Parent then join.Text = "Join" end end)
			end)
			copy.MouseButton1Click:Connect(function()
				local okc = pcall(function() setclipboard(it.job) end)
				copy.Text = okc and "Copied" or "No clipboard"
				task.delay(1.5, function() if copy.Parent then copy.Text = "Copy Job ID" end end)
			end)
			local sep = Lib.New("Frame", { Position = UDim2.fromOffset(12, 44), Size = UDim2.new(1, -24, 0, 1), BackgroundColor3 = CA.accent, BackgroundTransparency = 0.82, BorderSizePixel = 0 }, f)
			for i, r in ipairs(rows) do
				local y = 50 + (i - 1) * 20
				local a = Lib.Text(f, r[1], 14, y, 90, 18, 11, CA.dim, Enum.Font.GothamMedium)
				a.Size = UDim2.fromOffset(92, 18)
				local v = Lib.Text(f, r[2], 108, y, 300, 18, 11, r[3] or CA.text, Enum.Font.GothamMedium)
				v.Size = UDim2.new(1, -122, 0, 18)
				v.TextTruncate = Enum.TextTruncate.AtEnd
			end
		end
		local busy, again = false, false
		local function refresh()
			if busy then again = true return end
			busy = true
			task.spawn(function()
				repeat
					again = false
					local label, key = cur[1], cur[2]
					count.Text = ""
					local home = WHERE[key]
					if home and home ~= mySea then
						message(label .. " doesn't spawn in Sea " .. mySea .. " (" .. SEA_NAME[mySea] .. "). It spawns in Sea " .. home .. " (" .. SEA_NAME[home] .. ").", CA.warn)
						count.Text = "0 servers"
						break
					end
					message("Loading " .. label .. " servers...")
					local ok, res = pcall(function() return genv.MoonFeedList(key) end)
					if not ok or type(res) ~= "table" then res = {} end
					local out = {}
					for _, it in ipairs(res) do
						if not it.here and #out < MAXCARDS then out[#out + 1] = it end
					end
					if again then continue end
					if #out == 0 then
						message("No server with " .. label .. " in Sea " .. mySea .. " right now. Try Refresh in a moment.", CA.warn)
						count.Text = "0 servers"
					else
						clearList()
						for i, it in ipairs(out) do pcall(card, it, i) end
						count.Text = #out .. " server(s) - " .. label .. " - updated " .. os.date("%H:%M:%S")
					end
				until not again
				busy = false
			end)
		end
		local function paintChips()
			for _, c in ipairs(chipRefs) do
				local on = c.feed == cur
				setOn(c.fr, c.g, on)
				c.b.TextColor3 = on and CA.text or CA.dim
			end
		end
		for i, f in ipairs(FEEDS) do
			local fr, b, g = pill(chips, f[1], nil, 26, 13)
			fr.LayoutOrder = i
			chipRefs[#chipRefs + 1] = { fr = fr, b = b, g = g, feed = f }
			b.MouseButton1Click:Connect(function() cur = f paintChips() refresh() end)
		end
		paintChips()
		rbtn.MouseButton1Click:Connect(function() refresh() end)
		local first = true
		NT.Servers.page:GetPropertyChangedSignal("Visible"):Connect(function()
			if NT.Servers.page.Visible and first then first = false refresh() end
		end)
	end)()

	-- ------------------------------------------------------------ panic key: hides the menu and pauses every farm
	do
		local keys = { "None", "Delete", "End", "Insert", "Home", "F9", "F10", "F11", "F12", "Backquote" }
		tSettings:Toggle("LowCpu", "Low CPU Mode", "Makes the script's own background checks run less often. Good for weak phones and PCs", false, nil, IC.cpu)
		tSettings:Dropdown("KeyPanic", "Panic Hotkey", "One key that hides the whole menu and pauses every farm. Press again to bring it back", keys, "None", nil, IC.finger)
		local hidden = false
		UIS.InputBegan:Connect(function(i, gp)
			if gp or i.UserInputType ~= Enum.UserInputType.Keyboard then return end
			local k = Flags.KeyPanic
			if not k or k == "None" or i.KeyCode.Name ~= k then return end
			hidden = not hidden
			pcall(function() Lib.Gui.Enabled = not hidden end)
			local c = Lib.Controls.PauseAll
			if c and c.set then pcall(c.set, hidden) end
			Flags.PauseAll = hidden
			if hidden then pcall(E.TweenCancel) pcall(E.StopFarmState) end
		end)
	end

	-- ------------------------------------------------------------ KEY MANAGER (Script Settings)
	do
		local t = tSettings
		local function note5(m, tm) pcall(Lib.Notify, "Moon Hub", m, tm or 4) end
		-- key manager: several keys saved on this computer, one of them in use. Switching runs the original loader, so the site still checks the HWID
		t:Section("Key Manager")
		local KEYF = "MoonHub/keys.json"
		local LOADER = "https://moonhubkey.squareweb.app/loader/MoonHub.v2"
		local mhk = type(genv.MoonHub) == "table" and genv.MoonHub or nil
		local keys = {}
		local function saveKeys()
			pcall(function()
				if makefolder and isfolder and not isfolder("MoonHub") then makefolder("MoonHub") end
				writefile(KEYF, HttpService:JSONEncode(keys))
			end)
		end
		pcall(function()
			if isfile and readfile and isfile(KEYF) then
				local d = HttpService:JSONDecode(readfile(KEYF))
				if type(d) == "table" then
					for _, e in ipairs(d) do
						if type(e) == "table" and type(e.key) == "string" and e.key ~= "" then keys[#keys + 1] = { label = tostring(e.label or "Key"), key = e.key } end
					end
				end
			end
		end)
		local function hasKey(k) for _, e in ipairs(keys) do if e.key == k then return true end end return false end
		if mhk and type(mhk.Key) == "string" and #mhk.Key >= 6 and not hasKey(mhk.Key) then
			keys[#keys + 1] = { label = "Key in use", key = mhk.Key }
			saveKeys()
		end
		local function mask(k) return #k > 10 and (string.sub(k, 1, 4) .. "..." .. string.sub(k, -4)) or (string.sub(k, 1, 2) .. "...") end
		local function labelOfKey(e) return e.label .. "  [" .. mask(e.key) .. "]" end
		local function keyLabels()
			local l = {}
			for i, e in ipairs(keys) do l[i] = labelOfKey(e) end
			if #l == 0 then l[1] = "(no keys saved yet)" end
			return l
		end
		local function pickedKey()
			for _, e in ipairs(keys) do if labelOfKey(e) == Flags.KeyPick then return e end end
		end
		local initL = keyLabels()
		local curInfo = t:Info("Key In Use", "The key of this session and its plan", IC.key)
		pcall(function()
			curInfo.Set((mhk and type(mhk.Key) == "string") and (mask(mhk.Key) .. " | " .. tostring(planName() or "no plan")) or "no key")
		end)
		local keyDD = t:Dropdown("KeyPick", "Saved Keys", "Pick the key you want to use or remove", initL, initL[1], nil, IC.key)
		local function refreshKeys(selectFirst)
			local l = keyLabels()
			if keyDD and keyDD.SetValues then keyDD.SetValues(l) end
			if selectFirst then
				Flags.KeyPick = l[1]
				pcall(function() Lib.Controls.KeyPick.set(l[1]) end)
			end
		end
		t:Input("KeyName", "Key Name", "Optional name to tell your keys apart", "e.g. main", "")
		t:Input("KeyNew", "New Key", "Paste a key here and press Add Key. It is cleared after saving", "paste the key", "")
		t:Button("Add Key", "Saves the pasted key in your list", function()
			local k = string.gsub(tostring(Flags.KeyNew or ""), "%s", "")
			if #k < 6 then note5("Paste a valid key first", 4) return end
			if hasKey(k) then note5("That key is already saved", 4) return end
			local nm = tostring(Flags.KeyName or "")
			if nm == "" then nm = "Key " .. (#keys + 1) end
			keys[#keys + 1] = { label = nm, key = k }
			saveKeys()
			Flags.KeyNew, Flags.KeyName = "", ""
			pcall(function() Lib.Controls.KeyNew.set("") end)
			pcall(function() Lib.Controls.KeyName.set("") end)
			refreshKeys(false)
			note5("Key saved", 3)
		end, IC.check)
		t:Button("Use Selected Key", "Restarts the hub with the selected key. The site checks it with your HWID, same as the loader", function()
			local e = pickedKey()
			if not e then note5("Pick a key first", 4) return end
			if mhk and mhk.Key == e.key then note5("That key is already in use", 4) return end
			Lib.Confirm("Switch key?", "The hub restarts with this key and the site checks it against your HWID.", function()
				task.spawn(function()
					note5("Checking the key...", 3)
					local hw = tostring((mhk and mhk.HWID) or (gethwid and gethwid()) or "")
					local body = httpBody("https://moonhubkey.squareweb.app/api/validate?key=" .. HttpService:UrlEncode(e.key) .. "&hwid=" .. HttpService:UrlEncode(hw) .. "&cat=" .. HttpService:UrlEncode(tostring((mhk and mhk.Category) or "")))
					if type(body) == "string" then
						local okj, d = pcall(function() return HttpService:JSONDecode(body) end)
						if okj and type(d) == "table" and (d.ok == false or d.valid == false) then
							note5("Key refused: " .. tostring(d.reason or d.error or d.message or "invalid"), 6)
							return
						end
					end
					pcall(function() if isfile and isfile("MoonHub/key.txt") then writefile("MoonHub/key.txt", e.key) end end)
					genv.Key = e.key
					note5("Restarting with the selected key...", 3)
					task.wait(0.4)
					loadstring(game:HttpGet(LOADER))()
				end)
			end, "Switch")
		end, IC.refresh)
		t:Button("Remove Selected Key", "Takes the selected key out of your list", function()
			local e = pickedKey()
			if not e then note5("Pick a key first", 4) return end
			Lib.Confirm("Remove key?", "Only the saved copy on this computer is removed.", function()
				for i, x in ipairs(keys) do if x == e then table.remove(keys, i) break end end
				saveKeys()
				refreshKeys(true)
				note5("Key removed", 3)
			end, "Remove")
		end, IC.power)
	end
end

-- ============================================================================
--  CREDITS: Discord invite card (live name, icon, members) + Owners / Founder / Resellers
-- ============================================================================
do
	local INVITE_CODE, INVITE_URL = "BmtKqtJyFB", "https://discord.gg/BmtKqtJyFB"
	local tCr = NT.Credits
	local clip = setclipboard or toclipboard or (Clipboard and Clipboard.set)
	local ROLES = {
		{ "Owners", "Lagaartixa and dog.manin", Color3.fromRGB(255, 196, 35), "crown" },
		{ "Founder", "lszzin", Color3.fromRGB(235, 64, 64), "crown" },
		{ "Resellers", "Komatsu, dog.manin and Lagaartixa", Color3.fromRGB(70, 200, 110), "shop" },
	}
	local function copyInvite()
		if clip then pcall(clip, INVITE_URL) pcall(Lib.Notify, "Moon Hub", "Invite copied: " .. INVITE_URL, 4)
		else pcall(Lib.Notify, "Moon Hub", "Invite: " .. INVITE_URL, 6) end
	end
	local SITE_URL = "https://moonhubkey.squareweb.app/"
	local function copySite()
		if clip then pcall(clip, SITE_URL) pcall(Lib.Notify, "Moon Hub", "Website link copied", 4)
		else pcall(Lib.Notify, "Moon Hub", "Website: " .. SITE_URL, 6) end
	end
	if not (tCr and tCr.scroll) then
		-- Old UI: plain rows
		if tCr and tCr.Section then
			tCr:Section("Discord")
			tCr:Button("Join Server (copy invite)", INVITE_URL, copyInvite)
			tCr:Button("Copy Website Link", SITE_URL, copySite)
			for _, r in ipairs(ROLES) do tCr:Info(r[1], r[2]) end
		end
	else
		local New, Corner, Stroke = Lib.New, Lib.Corner, Lib.Stroke
		local CC = Lib.C
		local page = tCr:Raw()
		local list = New("ScrollingFrame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y }, page)
		New("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, list)
		New("UIPadding", { PaddingLeft = UDim.new(0, 1), PaddingTop = UDim.new(0, 1), PaddingRight = UDim.new(0, 9), PaddingBottom = UDim.new(0, 6) }, list)
		local order = 0
		local function card(h, color)
			order = order + 1
			local f = New("Frame", { Size = UDim2.new(1, 0, 0, h), BackgroundColor3 = color or CC.white, BackgroundTransparency = 0.95, BorderSizePixel = 0, LayoutOrder = order }, list)
			Corner(f, 12)
			return f
		end
		local function label(parent, txt, x, y, w, size, color, font, align)
			return New("TextLabel", { Position = UDim2.fromOffset(x, y), Size = UDim2.new(0, w, 0, size + 4), BackgroundTransparency = 1, Font = font or Enum.Font.Gotham, TextSize = size, TextColor3 = color or CC.text, Text = txt, TextXAlignment = align or Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd }, parent)
		end

		-- ---- Discord invite card (banner, round icon, name, tag, online / members, since, description, buttons)
		local DARK = Color3.fromRGB(19, 20, 33)
		local inv = card(202, DARK)
		inv.BackgroundTransparency = 0.05
		inv.ClipsDescendants = true
		local invStroke = Stroke(inv, CC.accent, 1, 0.55)
		local banner = New("Frame", { Size = UDim2.new(1, 0, 0, 70), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, inv)
		Corner(banner, 12)
		local bg = Lib.Grad(banner, CC.accent, CC.accent2, 20)
		bg.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(1, 0.55) })
		Lib.bind(function() bg.Color = ColorSequence.new(Lib.C.accent, Lib.C.accent2) invStroke.Color = Lib.C.accent end)
		-- moon and stars on the banner
		local function dot(x, y, d, tr)
			local f = New("Frame", { Position = UDim2.new(1, x, 0, y), Size = UDim2.fromOffset(d, d), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = tr, BorderSizePixel = 0 }, banner)
			Corner(f, d)
			return f
		end
		dot(-86, 12, 44, 0.78)
		local bite = dot(-72, 6, 38, 0)
		Lib.bind(function() bite.BackgroundColor3 = Lib.C.accent2 end)
		bite.BackgroundTransparency = 0.25
		for _, st in ipairs({ { -130, 20, 3 }, { -154, 48, 2 }, { -108, 54, 3 }, { -34, 44, 2 }, { -20, 16, 3 }, { -196, 14, 2 }, { -238, 40, 3 } }) do dot(st[1], st[2], st[3], 0.2) end
		local ring = New("Frame", { Position = UDim2.fromOffset(16, 32), Size = UDim2.fromOffset(76, 76), BackgroundColor3 = DARK, BorderSizePixel = 0, ZIndex = 2 }, inv)
		Corner(ring, 38)
		local iconBox = New("Frame", { Position = UDim2.fromOffset(4, 4), Size = UDim2.fromOffset(68, 68), BackgroundColor3 = Color3.fromRGB(88, 101, 242), BorderSizePixel = 0, ZIndex = 3 }, ring)
		Corner(iconBox, 34)
		local iconLetter = label(iconBox, "M", 0, 18, 68, 28, Color3.new(1, 1, 1), Enum.Font.GothamBold, Enum.TextXAlignment.Center)
		iconLetter.ZIndex = 4
		local iconImg = New("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = "", Visible = false, ZIndex = 4 }, iconBox)
		Corner(iconImg, 34)
		local nameL = label(inv, "Moon Hub", 104, 76, 190, 18, CC.text, Enum.Font.GothamBold)
		nameL.TextTruncate = Enum.TextTruncate.None
		nameL.AutomaticSize = Enum.AutomaticSize.X
		local tagChip = New("Frame", { Position = UDim2.fromOffset(204, 78), Size = UDim2.fromOffset(56, 18), BackgroundColor3 = CC.accent, BackgroundTransparency = 0.72, BorderSizePixel = 0 }, inv)
		Corner(tagChip, 9)
		local tagL = label(tagChip, "MOON", 0, 1, 56, 11, CC.text, Enum.Font.GothamBold, Enum.TextXAlignment.Center)
		Lib.bind(function() tagChip.BackgroundColor3 = Lib.C.accent end)
		nameL:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() tagChip.Position = UDim2.fromOffset(104 + nameL.AbsoluteSize.X + 8, 78) end)
		local statL = New("Frame", { Position = UDim2.fromOffset(104, 101), Size = UDim2.fromOffset(250, 16), BackgroundTransparency = 1 }, inv)
		local dotOn = New("Frame", { Position = UDim2.fromOffset(0, 4), Size = UDim2.fromOffset(8, 8), BackgroundColor3 = Color3.fromRGB(70, 200, 110), BorderSizePixel = 0 }, statL)
		Corner(dotOn, 4)
		local onL = label(statL, "-- online", 14, 0, 96, 12, CC.dim, Enum.Font.GothamMedium)
		local dotMem = New("Frame", { Position = UDim2.fromOffset(112, 4), Size = UDim2.fromOffset(8, 8), BackgroundColor3 = Color3.fromRGB(170, 170, 182), BorderSizePixel = 0 }, statL)
		Corner(dotMem, 4)
		local memL = label(statL, "-- members", 126, 0, 120, 12, CC.dim, Enum.Font.GothamMedium)
		local sinceL = label(inv, "", 0, 101, 130, 12, CC.dim, Enum.Font.GothamMedium, Enum.TextXAlignment.Right)
		sinceL.AnchorPoint, sinceL.Position = Vector2.new(1, 0), UDim2.new(1, -16, 0, 101)
		local descL = label(inv, "A crazy server of friends building a script.", 18, 129, 460, 12, Color3.fromRGB(200, 204, 214), Enum.Font.Gotham)
		descL.Size = UDim2.new(1, -36, 0, 18)
		descL.TextTruncate = Enum.TextTruncate.AtEnd
		local function btn(txt, col, x, w, cb)
			local b = New("TextButton", { Position = UDim2.new(x, x == 0 and 16 or 4, 0, 154), Size = UDim2.new(w, -20, 0, 36), BackgroundColor3 = col, BorderSizePixel = 0, AutoButtonColor = false, Text = txt, Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = Color3.new(1, 1, 1) }, inv)
			Corner(b, 18)
			b.MouseEnter:Connect(function() Lib.tw(b, 0.15, { BackgroundTransparency = 0.12 }) end)
			b.MouseLeave:Connect(function() Lib.tw(b, 0.15, { BackgroundTransparency = 0 }) end)
			b.MouseButton1Click:Connect(cb)
			return b
		end
		local join = btn("Join Server", CC.accent, 0, 0.5, copyInvite)
		Lib.bind(function() join.BackgroundColor3 = Lib.C.accent2 end)
		local siteB = btn("Copy Website Link", Color3.fromRGB(45, 47, 70), 0.5, 0.5, copySite)
		Stroke(siteB, Color3.new(1, 1, 1), 1, 0.85)

		-- live data of the invite (name, icon, tag, members, description); the card keeps its fallback text when the request fails
		local lastIcon
		local MONTHS = { "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" }
		local function refresh()
			local body = httpBody("https://discord.com/api/v9/invites/" .. INVITE_CODE .. "?with_counts=true")
			if type(body) ~= "string" then return end
			local ok, data = pcall(function() return HttpService:JSONDecode(body) end)
			if not ok or type(data) ~= "table" then return end
			local g = data.guild or {}
			local prof = data.profile or {}
			if g.name then nameL.Text = tostring(g.name) iconLetter.Text = string.upper(string.sub(tostring(g.name), 1, 1)) end
			if prof.tag then
				tagL.Text = tostring(prof.tag)
				tagChip.Visible = true
				tagChip.Position = UDim2.fromOffset(104 + nameL.AbsoluteSize.X + 8, 78)
			else
				tagChip.Visible = false
			end
			if data.approximate_presence_count then onL.Text = tostring(data.approximate_presence_count) .. " online" end
			if data.approximate_member_count then memL.Text = tostring(data.approximate_member_count) .. " members" end
			if g.description and g.description ~= "" then descL.Text = tostring(g.description) end
			local idn = tonumber(g.id)
			if idn then
				local ts = math.floor(idn / 4194304) + 1420070400000
				local d = os.date("!*t", math.floor(ts / 1000))
				if d then sinceL.Text = "Since " .. MONTHS[d.month] .. " " .. d.year end
			end
			if g.id and g.icon and g.icon ~= lastIcon then
				lastIcon = g.icon
				local asset = assetFromUrl("https://cdn.discordapp.com/icons/" .. tostring(g.id) .. "/" .. tostring(g.icon) .. ".png?size=128", "dc_icon_" .. tostring(g.icon))
				if asset then
					iconImg.Image = asset iconImg.Visible = true iconLetter.Visible = false
					iconBox.BackgroundTransparency, ring.BackgroundTransparency = 1, 1   -- the picture alone, with nothing behind it
				end
			end
		end
		task.spawn(function()
			while running() do
				pcall(refresh)
				task.wait(120)
			end
		end)

		-- ---- role cards, side by side (colored top line, icon, title and names)
		local roleRow = card(150)
		roleRow.BackgroundTransparency = 1
		for i, r in ipairs(ROLES) do
			local c = New("Frame", { Position = UDim2.new((i - 1) / #ROLES, (i - 1) * 3, 0, 0), Size = UDim2.new(1 / #ROLES, -6, 1, 0), BackgroundColor3 = r[3], BackgroundTransparency = 0.92, BorderSizePixel = 0 }, roleRow)
			Corner(c, 12)
			local st = Stroke(c, r[3], 1, 0.65)
			local top = New("Frame", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 0), Size = UDim2.new(0.5, 0, 0, 3), BackgroundColor3 = r[3], BorderSizePixel = 0 }, c)
			Corner(top, 2)
			local ib = New("Frame", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 18), Size = UDim2.fromOffset(44, 44), BackgroundColor3 = r[3], BackgroundTransparency = 0.82, BorderSizePixel = 0 }, c)
			Corner(ib, 22)
			New("ImageLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 1, Image = r[4] == "crown" and Lib.Icons.crown or Lib.Icons.users, ImageColor3 = r[3] }, ib)
			local title = label(c, r[1], 0, 72, 0, 14, r[3], Enum.Font.GothamBold, Enum.TextXAlignment.Center)
			title.Size = UDim2.new(1, 0, 0, 18)
			local names = label(c, r[2], 8, 96, 0, 12, CC.text, Enum.Font.GothamMedium, Enum.TextXAlignment.Center)
			names.Size = UDim2.new(1, -16, 0, 42)
			names.TextWrapped, names.TextYAlignment = true, Enum.TextYAlignment.Top
			c.MouseEnter:Connect(function() Lib.tw(c, 0.18, { BackgroundTransparency = 0.85 }) Lib.tw(st, 0.18, { Transparency = 0.2 }) end)
			c.MouseLeave:Connect(function() Lib.tw(c, 0.18, { BackgroundTransparency = 0.92 }) Lib.tw(st, 0.18, { Transparency = 0.65 }) end)
		end
	end
end

-- ============================================================================
--  DISCORD REPORTS
-- ============================================================================
do
	local tDc = NT.Discord
	local reqf = (syn and syn.request) or (http and http.request) or http_request or request or (fluxus and fluxus.request)
	local startAt = os.clock()
	local lastStatus = "Idle"
	do
		local prev = E.OnStatus
		E.OnStatus = function(t)
			lastStatus = tostring(t)
			if prev then return prev(t) end
		end
	end
	local function dnote(m) pcall(Lib.Notify, "Discord", m, 4) end

	tDc:Section("Webhook")
	tDc:Input("DcUrl", "Webhook URL", "Paste the webhook of your Discord channel. It stays only on your computer", "https://discord.com/api/webhooks/...", "")
	tDc:Input("DcPing", "Ping User ID", "Optional. Your Discord ID, so the alerts mention you", "123456789012345678", "")
	tDc:Toggle("DcOn", "Send Reports", "Master switch for every report below", false)
	tDc:Toggle("DcHide", "Hide My Name", "Shows only a short code instead of your player name", false)
	tDc:Toggle("DcThumb", "Show Avatar", "Adds your Roblox avatar to the embed", true)

	tDc:Section("What To Send")
	tDc:Multi("DcEvents", "Alerts", "Which things send a message", { "Status Report", "Level Milestone", "Fruit Gained", "Death", "Island Spawn", "Script Started", "Stuck Alert" }, { ["Status Report"] = true, ["Fruit Gained"] = true, ["Island Spawn"] = true, ["Script Started"] = true, ["Stuck Alert"] = true })
	tDc:Slider("DcMinutes", "Report Every (minutes)", "Time between status reports", 1, 120, 15, 1)
	tDc:Slider("DcLevelStep", "Level Milestone Step", "Sends a message every time you gain this many levels", 5, 500, 50, 5)
	tDc:Multi("DcFields", "Report Fields", "Information shown in the status report", { "Level", "Beli", "Fragments", "Bounty", "Race", "Sea", "Fruit", "Current Task", "Uptime", "Server Id", "Players" }, { Level = true, Beli = true, Fragments = true, Bounty = true, Race = true, Fruit = true, ["Current Task"] = true, Uptime = true })

	local queue, busy = {}, false
	local gap, tries = 0.1, setmetatable({}, { __mode = "k" })
	local SITE_ICONS = "https://moonhubkey.squareweb.app/fruit_icon/"
	local FPRICE = { rocket = 5, spin = 7.5, blade = 30, spring = 60, bomb = 80, smoke = 100, spike = 180, flame = 250, ice = 350, sand = 420, dark = 500, eagle = 550, diamond = 600, light = 650, rubber = 750, ghost = 940, magma = 960, quake = 1000, buddha = 1200, love = 1300, creation = 1400, spider = 1500, sound = 1700, phoenix = 1800, portal = 1900, lightning = 2100, rumble = 2100, pain = 2300, blizzard = 2400, gravity = 2500, mammoth = 2700, ["t-rex"] = 2700, trex = 2700, dough = 2800, shadow = 2900, venom = 3000, gas = 3200, spirit = 3400, control = 9000, tiger = 5000, leopard = 5000, yeti = 5000, magnet = 6000, kitsune = 8000, dragon = 15000 }
	local function fruitInfo(name)
		local low = string.lower(tostring(name)):gsub("%s+", ""):gsub("fruit", "")
		local best, bp
		for k, p in pairs(FPRICE) do
			if string.find(low, k, 1, true) and (not bp or p > bp) then best, bp = k, p end
		end
		if not best then return nil end
		if best == "t-rex" then best = "trex" end
		if best == "rumble" then best = "lightning" end
		if best == "leopard" then best = "tiger" end
		local rar, col, steps = "Common", 0x9BA0AE, 1
		if bp >= 3000 then rar, col, steps = "Mythical", 0xFF4858, 5
		elseif bp >= 1000 then rar, col, steps = "Legendary", 0xB060FF, 4
		elseif bp >= 600 then rar, col, steps = "Rare", 0x509FFF, 3
		elseif bp >= 100 then rar, col, steps = "Uncommon", 0x5BD18A, 2 end
		return { key = best, beli = bp * 1000, rar = rar, color = col, bar = string.rep("\226\150\176", steps) .. string.rep("\226\150\177", 5 - steps), icon = SITE_ICONS .. best .. ".png" }
	end
	local function accentInt()
		local c = Lib.C.accent
		return math.floor(c.R * 255 + 0.5) * 65536 + math.floor(c.G * 255 + 0.5) * 256 + math.floor(c.B * 255 + 0.5)
	end
	local function pump()
		if busy then return end
		busy = true
		task.spawn(function()
			while #queue > 0 do
				local body = table.remove(queue, 1)
				local url = tostring(Lib.Flags.DcUrl or "")
				if reqf and string.find(url, "discord.com/api/webhooks/", 1, true) or reqf and string.find(url, "discordapp.com/api/webhooks/", 1, true) then
					local ok, res = pcall(reqf, { Url = url, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = body })
					gap = 0.1
					if ok and type(res) == "table" then
						local code = tonumber(res.StatusCode)
						if code == 429 then
							local wait = 2
							pcall(function() wait = (HttpService:JSONDecode(res.Body).retry_after or 2) + 0.2 end)
							table.insert(queue, 1, body)
							gap = wait
						elseif code and code >= 500 and (tries[body] or 0) < 2 then
							tries[body] = (tries[body] or 0) + 1
							table.insert(queue, 1, body)
							gap = 1.5
						else
							-- the headers say how long to wait when the bucket is empty
							pcall(function()
								local h = res.Headers or {}
								local rem = tonumber(h["x-ratelimit-remaining"] or h["X-RateLimit-Remaining"])
								local after = tonumber(h["x-ratelimit-reset-after"] or h["X-RateLimit-Reset-After"])
								if rem and rem <= 0 and after then gap = after + 0.05 end
							end)
						end
					end
				end
				task.wait(gap)
			end
			busy = false
		end)
	end
	local function userTag()
		if Lib.Flags.DcHide then return "Player " .. string.sub(tostring(LP.UserId), -3) end
		return LP.Name
	end
	local function val(path)
		local v
		pcall(function()
			local o = LP
			for _, n in ipairs(path) do o = o[n] end
			v = o.Value
		end)
		return v
	end
	local function fmt(n)
		n = tonumber(n)
		if not n then return "-" end
		local s = tostring(math.floor(n))
		local r = s:reverse():gsub("(%d%d%d)", "%1,"):reverse()
		return (r:gsub("^,", ""))
	end
	local SEA = { [2753915549] = "Sea 1", [4442272183] = "Sea 2", [7449423635] = "Sea 3" }
	local function send(title, desc, fields, ping, opt)
		if not Lib.Flags.DcOn then return end
		opt = opt or {}
		local avatar = (Lib.Flags.DcThumb ~= false and not Lib.Flags.DcHide) and ("https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(LP.UserId) .. "&width=150&height=150&format=png") or nil
		local embed = {
			author = { name = "Moon Hub  |  " .. tostring(opt.kind or "Live Report"), icon_url = avatar },
			title = title, description = desc, color = opt.color or accentInt(), fields = fields or {},
			footer = { text = "Moon Hub " .. tostring(Lib.Version) .. "  \226\128\162  " .. userTag() .. "  \226\128\162  " .. (SEA[game.PlaceId] or "?") },
			timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
		}
		if opt.icon then
			embed.thumbnail = { url = opt.icon }
			if avatar then embed.footer.icon_url = avatar end
		elseif avatar then
			embed.thumbnail = { url = avatar }
		end
		local content
		local id = tostring(Lib.Flags.DcPing or "")
		if ping and string.match(id, "^%d+$") then content = "<@" .. id .. ">" end
		local ok, body = pcall(function() return HttpService:JSONEncode({ username = "Moon Hub", content = content, embeds = { embed } }) end)
		if ok then
			if #queue > 20 then table.remove(queue, 1) end
			queue[#queue + 1] = body
			pump()
		end
	end
	local function field(n, v, inline) return { name = n, value = tostring(v), inline = inline ~= false } end
	E.DcSend, E.DcField = send, field
	local DC0 = {}
	local function report(title, why)
		local want = type(Lib.Flags.DcFields) == "table" and Lib.Flags.DcFields or {}
		local f = {}
		if want.Level then f[#f + 1] = field("Level", fmt(val({ "Data", "Level" }))) end
		if want.Beli then f[#f + 1] = field("Beli", fmt(val({ "Data", "Beli" }))) end
		if want.Fragments then f[#f + 1] = field("Fragments", fmt(val({ "Data", "Fragments" }))) end
		if want.Bounty then
			local b
			pcall(function() b = LP.leaderstats["Bounty/Honor"].Value end)
			f[#f + 1] = field("Bounty", fmt(b))
		end
		if want.Race then f[#f + 1] = field("Race", tostring(val({ "Data", "Race" }) or "-")) end
		if want.Sea then f[#f + 1] = field("Sea", SEA[game.PlaceId] or "-") end
		if want.Fruit then
			local fr = val({ "Data", "DevilFruit" })
			f[#f + 1] = field("Fruit", (fr and fr ~= "") and tostring(fr) or "None")
		end
		if want.Uptime then
			local s = math.floor(os.clock() - startAt)
			f[#f + 1] = field("Uptime", string.format("%dh %02dm", s // 3600, (s % 3600) // 60))
		end
		if want.Players then f[#f + 1] = field("Players", tostring(#Players:GetPlayers()) .. "/" .. tostring(Players.MaxPlayers)) end
		if want["Server Id"] then f[#f + 1] = field("Server", "`" .. string.sub(tostring(game.JobId), 1, 18) .. "`", false) end
		if want["Current Task"] then f[#f + 1] = field("Current Task", lastStatus, false) end
		-- progress since the script started
		do
			local lv, be, fr = tonumber(val({ "Data", "Level" })), tonumber(val({ "Data", "Beli" })), tonumber(val({ "Data", "Fragments" }))
			DC0.lv, DC0.be, DC0.fr = DC0.lv or lv, DC0.be or be, DC0.fr or fr
			local function d(now, was) if not now or not was then return "-" end local x = now - was return (x >= 0 and "+" or "") .. fmt(x) end
			f[#f + 1] = field("Session", "Levels " .. d(lv, DC0.lv) .. "\nBeli " .. d(be, DC0.be) .. "\nFragments " .. d(fr, DC0.fr))
		end
		send(title or "Status Report", why or "Everything is running.", f, nil, { kind = title or "Status Report", color = 0x57F287 })
	end
	local function ev(name)
		local e = Lib.Flags.DcEvents
		return type(e) == "table" and e[name] == true
	end

	tDc:Section("Actions")
	tDc:Button("Send Test Message", "Sends a small message to check that the webhook works", function()
		local url = tostring(Lib.Flags.DcUrl or "")
		if not string.find(url, "/api/webhooks/", 1, true) then dnote("Paste a valid webhook URL first") return end
		local was = Lib.Flags.DcOn
		Lib.Flags.DcOn = true
		send("Test Message", "The webhook is working.", { field("Player", userTag()) }, true)
		Lib.Flags.DcOn = was
		dnote("Test message sent")
	end)
	tDc:Button("Send Status Report Now", "Sends the status report right away", function()
		if not Lib.Flags.DcOn then dnote("Turn on Send Reports first") return end
		report("Status Report", "Manual report.")
		dnote("Report sent")
	end)

	-- periodic report
	task.spawn(function()
		local nextAt = os.clock() + 60
		while running() do
			task.wait(5)
			if Lib.Flags.DcOn and ev("Status Report") and os.clock() >= nextAt then
				nextAt = os.clock() + (tonumber(Lib.Flags.DcMinutes) or 15) * 60
				report()
			elseif not Lib.Flags.DcOn then
				nextAt = math.max(nextAt, os.clock() + 20)
			end
		end
	end)
	-- script started
	task.spawn(function()
		task.wait(3)
		if Lib.Flags.DcOn and ev("Script Started") then report("Script Started", "Moon Hub finished loading in this server.") end
	end)
	-- level milestones
	task.spawn(function()
		local last
		while running() do
			task.wait(10)
			local lv = tonumber(val({ "Data", "Level" }))
			if lv then
				local step = tonumber(Lib.Flags.DcLevelStep) or 50
				if last == nil then last = lv end
				if lv >= last + step then
					last = lv
					if Lib.Flags.DcOn and ev("Level Milestone") then report("Level Milestone", "You reached level " .. fmt(lv) .. ".") end
				end
			end
		end
	end)
	-- new fruit in the bag
	task.spawn(function()
		local seen, ready = {}, false
		while running() do
			for _, cont in ipairs({ LP.Backpack, LP.Character }) do
				if cont then
					for _, t in ipairs(cont:GetChildren()) do
						if t:IsA("Tool") and t.ToolTip == "Blox Fruit" and not seen[t.Name] then
							seen[t.Name] = true
							if ready and Lib.Flags.DcOn and ev("Fruit Gained") then
								local fi = fruitInfo(t.Name)
								if fi then
									send("Fruit Gained: " .. t.Name, "A new fruit is in your backpack.", {
										field("Fruit", "**" .. t.Name .. "**"), field("Value", "`" .. fmt(fi.beli) .. "` Beli"), field("Rarity", fi.rar .. "\n" .. fi.bar),
										field("Level", fmt(val({ "Data", "Level" }))), field("Beli", fmt(val({ "Data", "Beli" }))), field("Server", "`" .. string.sub(tostring(game.JobId), 1, 13) .. "`"),
									}, true, { kind = "Fruit Gained", color = fi.color, icon = fi.icon })
								else
									send("Fruit Gained", "A new fruit is in your backpack.", { field("Fruit", t.Name), field("Level", fmt(val({ "Data", "Level" }))) }, true, { kind = "Fruit Gained" })
								end
							end
						end
					end
				end
			end
			-- forget fruits that left the bag so they can be announced again
			for name in pairs(seen) do
				local has = (LP.Backpack and LP.Backpack:FindFirstChild(name)) or (LP.Character and LP.Character:FindFirstChild(name))
				if not has then seen[name] = nil end
			end
			ready = true
			task.wait(0.7)
		end
	end)
	-- deaths
	do
		local function hook(char)
			local h = char:WaitForChild("Humanoid", 10)
			if h then
				h.Died:Connect(function()
					if Lib.Flags.DcOn and ev("Death") then send("Death", "Your character died.", { field("Task", lastStatus, false) }) end
				end)
			end
		end
		if LP.Character then task.spawn(hook, LP.Character) end
		LP.CharacterAdded:Connect(hook)
	end
	-- islands
	task.spawn(function()
		local ISL = { MirageIsland = "Mirage Island", KitsuneIsland = "Kitsune Island", PrehistoricIsland = "Prehistoric Island", FrozenDimension = "Frozen Dimension" }
		local up = {}
		while running() do
			task.wait(1.2)
			local map = WS:FindFirstChild("Map")
			if map then
				for key, label in pairs(ISL) do
					local here = map:FindFirstChild(key) ~= nil
					if here and not up[key] then
						up[key] = true
						if Lib.Flags.DcOn and ev("Island Spawn") then
							local join = 'game:GetService("TeleportService"):TeleportToPlaceInstance(' .. tostring(game.PlaceId) .. ',"' .. tostring(game.JobId) .. '",game.Players.LocalPlayer)'
							send(label .. " spawned", "**" .. label .. "** is up in this server right now.", {
								field("World", "`" .. (SEA[game.PlaceId] or "?") .. "`"), field("Players", tostring(#Players:GetPlayers()) .. "/" .. tostring(Players.MaxPlayers)),
								field("Join", "[Open in Roblox](https://www.roblox.com/games/start?placeId=" .. tostring(game.PlaceId) .. "&gameInstanceId=" .. tostring(game.JobId) .. ")"),
								field("Server", "`" .. tostring(game.JobId) .. "`", false), field("Run to join", "```lua\n" .. join .. "\n```", false),
							}, true, { kind = "Island Spawn", color = 0x4FC3F7 })
						end
					elseif not here then
						up[key] = nil
					end
				end
			end
		end
	end)
end
-- ============================================================================
--  LEVIATHAN
-- ============================================================================
do
	local tLev = NT.Leviathan
	local CF = RS:WaitForChild("Remotes"):WaitForChild("CommF_")
	local VIM2 = game:GetService("VirtualInputManager")
	local LV = { tgt = nil, tgtAt = 0, oldHit = nil, harpAt = 0, gateAt = 0, spyAt = 0 }

	local function note(m) pcall(Lib.Notify, "Leviathan", m, 4) end
	local function locFD()
		local w = WS:FindFirstChild("_WorldOrigin")
		local l = w and w:FindFirstChild("Locations")
		return l and l:FindFirstChild("Frozen Dimension")
	end
	local function watcher()
		for _, r in ipairs({ WS:FindFirstChild("NPCs"), RS:FindFirstChild("NPCs") }) do
			local n = r and r:FindFirstChild("Frozen Watcher")
			if n and n:FindFirstChild("HumanoidRootPart") then return n end
		end
	end
	local function hpOf(m) local h = m:FindFirstChild("Health") return h and tonumber(h.Value) or 0 end
	local function levTarget()
		local f = WS:FindFirstChild("SeaBeasts")
		if not f then return end
		for _, m in ipairs(f:GetChildren()) do
			if m.Name == "Leviathan Tail" and m:GetAttribute("HealthEnabled") and hpOf(m) > 0 then return m end
		end
		for _, m in ipairs(f:GetChildren()) do
			if m.Name == "Leviathan" and not m:GetAttribute("Armored") and hpOf(m) > 0 then return m end
		end
		for _, m in ipairs(f:GetChildren()) do
			if m.Name == "Leviathan Segment" and hpOf(m) > 0 then return m end
		end
	end
	local function hitPart(m) return m:FindFirstChild("Hitbox11") or m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true) end

	-- combat hooks (chained on top of the other farms)
	do
		local prevWO, prevET, prevDS = E.WeaponOverride, E.ExtraTargets, E.SeaDS
		local function mine() return E.Owns("LevAttack") and LV.tgt ~= nil and os.clock() - LV.tgtAt < 1.5 end
		E.WeaponOverride = function()
			if mine() then
				local m = Flags.LevMode
				if m == "Dragonstorm" then return "@Dragonstorm" end
				if m == "Skull Guitar" then return "@Skull Guitar" end
				return "Fruit"
			end
			return prevWO and prevWO() or nil
		end
		E.ExtraTargets = function(root)
			if mine() and LV.part and LV.part.Parent then return { { LV.tgt, LV.part } } end
			return prevET and prevET(root) or nil
		end
		E.SeaDS = function()
			if mine() and Flags.LevMode == "Dragonstorm" then return true end
			return prevDS and prevDS() or false
		end
	end

	tLev:Section("Find and open")
	tLev:Toggle("LevSpy", "Auto Buy Spy", "Asks the spy for the Leviathan info now and then while the Frozen Dimension is not open", false, nil, IC.eye)
	tLev:Toggle("LevGate", "Auto Open Gate", "Goes to the Frozen Watcher and opens the Leviathan gate when the Frozen Dimension exists", false, nil, IC.power)
	tLev:Toggle("LevBoatTo", "Sail Boat To Frozen Dimension", "Sails your boat to the Frozen Dimension once it exists", false, nil, IC.rocket)
	tLev:Slider("LevSpeed", "Boat Speed", "Speed of the boat on this page", 50, 500, 200, 10, nil, IC.gauge)
	tLev:Info("Finding it", "Turn on Auto Sea Events to sail around until the Frozen Dimension appears")

	tLev:Section("Attack")
	tLev:Toggle("LevAttack", "Auto Attack Leviathan", "Kills the tail first, then the body, then the segments, from above", false, nil, IC.swords or IC.flame)
	tLev:Dropdown("LevMode", "Attack Mode", "What is used on the Leviathan", { "Fruit M1", "Dragonstorm", "Skull Guitar", "Skills" }, "Fruit M1")
	tLev:Slider("LevHeight", "Height Above It", "How far above the Leviathan you stay", 60, 220, 142, 2)
	tLev:Multi("LevKeys", "Skill Keys", "Keys pressed when the mode is Skills", { "Z", "X", "C", "V", "F" }, { Z = true, X = true, C = true, V = true })
	tLev:Dropdown("LevWeapon", "Skills Weapon", "Item equipped for the skills", { "Blox Fruit", "Melee", "Sword", "Gun" }, "Blox Fruit")

	tLev:Section("Heart")
	tLev:Toggle("LevHeart", "Shoot Frozen Heart", "Uses the harpoon of your Beast Hunter boat on the Frozen Heart", false, nil, IC.heart)

	tLev:Section("Status")
	local stRow = tLev:Info("Doing now", "What this page is doing")
	local fdRow = tLev:Info("Frozen Dimension", "Is it open in this server")
	local function setSt(t) stRow.Set(t) end

	E.HasWork.LevAttack = function() return levTarget() ~= nil end
	E.HasWork.LevHeart = function()
		local m = WS:FindFirstChild("Map")
		return m ~= nil and m:FindFirstChild("FrozenHeart") ~= nil
	end

	-- attack
	local skillAt = 0
	loop("LevAttack", function()
		local root, hum = myRoot()
		if not root or not hum or hum.Health <= 0 then return end
		local t = levTarget()
		if not t then LV.tgt = nil setSt("Waiting for the Leviathan") return end
		local part = hitPart(t)
		if not part then return end
		LV.tgt, LV.part, LV.tgtAt = t, part, os.clock()
		if LV.oldHit == nil then LV.oldHit = Flags.HitRange or false Flags.HitRange = math.max(Flags.HitRange or 90, 400) end
		if hum.Sit then hum.Sit = false end
		local stand = Vector3.new(part.Position.X, tonumber(Flags.LevHeight) or 142, part.Position.Z)
		if (root.Position - stand).Magnitude > 12 then
			E.Tp(CFrame.new(stand))
		else
			root.CFrame = CFrame.lookAt(stand, part.Position)
			root.AssemblyLinearVelocity = Vector3.zero
		end
		local mode = Flags.LevMode or "Fruit M1"
		if mode == "Fruit M1" then Flags.FruitClickOnly = true end
		if mode == "Skills" and os.clock() - skillAt > 1.2 then
			skillAt = os.clock()
			local w = Flags.LevWeapon or "Blox Fruit"
			local kind = w == "Blox Fruit" and "Fruit" or w
			pcall(E.Equip, kind)
			task.wait(0.2)
			local keys = type(Flags.LevKeys) == "table" and Flags.LevKeys or {}
			for _, k in ipairs({ "Z", "X", "C", "V", "F" }) do
				if keys[k] and t.Parent then
					if E.AimAt then E.AimAt(part, 0.5) end
					local kc = Enum.KeyCode[k]
					pcall(function() VIM2:SendKeyEvent(true, kc, false, game) end)
					task.wait(0.2)
					pcall(function() VIM2:SendKeyEvent(false, kc, false, game) end)
					task.wait(0.1)
				end
			end
		end
		setSt("Attacking " .. t.Name)
		say("Leviathan: " .. t.Name)
	end, 0.1)
	-- restores the hit range when the attack stops
	task.spawn(function()
		while running() do
			task.wait(1)
			if LV.oldHit ~= nil and not (E.Owns("LevAttack") and LV.tgt and os.clock() - LV.tgtAt < 3) then
				Flags.HitRange = LV.oldHit or nil
				LV.oldHit = nil
			end
		end
	end)

	-- heart
	loop("LevHeart", function()
		local map = WS:FindFirstChild("Map")
		local heart = map and map:FindFirstChild("FrozenHeart")
		if not heart then return end
		local ins = heart:FindFirstChild("Inside")
		if ins and ins:GetAttribute("Harpooned") then setSt("The heart is already harpooned") return end
		local cube = heart:FindFirstChild("Cube")
		local boat, seat = myBoat()
		if not (cube and boat and seat and boat:FindFirstChild("Harpoon")) then setSt("Heart: needs your Beast Hunter boat") return end
		local root, hum = myRoot()
		if not root then return end
		local spot = Vector3.new(cube.Position.X, seat.Position.Y, cube.Position.Z + 300)
		if (seat.Position - spot).Magnitude > 20 then
			if hum.SeatPart ~= seat then
				if not boardBoat() then setSt("Heart: getting on the boat") end
				return
			end
			Sail.wp = spot
			setSt("Heart: sailing to the heart")
			return
		end
		Sail.wp = nil
		pcall(function() boat:PivotTo(CFrame.lookAt(boat:GetPivot().Position, Vector3.new(cube.Position.X, boat:GetPivot().Position.Y, cube.Position.Z))) end)
		local hs = boat.Harpoon:FindFirstChild("Seat")
		if hs and hum.SeatPart ~= hs then
			E.Tp(hs.CFrame + Vector3.new(0, 2, 0))
			if (root.Position - hs.Position).Magnitude < 15 then root.CFrame = hs.CFrame + Vector3.new(0, 2, 0) end
			setSt("Heart: going to the harpoon")
			return
		end
		if os.clock() - LV.harpAt > 1.5 then
			LV.harpAt = os.clock()
			pcall(function() CF:InvokeServer("FireHarpoon", 0.7853981633974483, 0.00044342573293783646, boat.Harpoon, WS:GetServerTimeNow()) end)
		end
		setSt("Heart: firing the harpoon")
	end, 0.2)

	-- gate + boat + spy run in the background and do not own the character
	task.spawn(function()
		while running() do
			task.wait(1)
			local fd = locFD()
			Sail.speed = nil
			fdRow.Set(fd and "Open" or "Not found", fd and Lib.C.good or Lib.C.dim)
			if Flags.LevSpy and not fd and os.clock() - LV.spyAt > 25 then
				LV.spyAt = os.clock()
				task.spawn(function() pcall(function() CF:InvokeServer("InfoLeviathan", "1") CF:InvokeServer("InfoLeviathan", "2") end) end)
			end
			if fd and Flags.LevBoatTo and not E.Owns("LevAttack") then
				local boat, seat = myBoat()
				local root, hum = myRoot()
				if boat and seat and root and (seat.Position - fd.Position).Magnitude > 400 then
					if hum.SeatPart ~= seat then
						pcall(boardBoat)
					else
						Sail.wp = Vector3.new(fd.Position.X, seat.Position.Y, fd.Position.Z)
						Sail.speed = tonumber(Flags.LevSpeed) or 200
						setSt("Sailing to the Frozen Dimension")
					end
				end
			end
			if fd and Flags.LevGate then
				local w = watcher()
				local root = myRoot()
				if w and root then
					local p = w.HumanoidRootPart.Position
					E.Force = true
					if (root.Position - p).Magnitude >= 8 then
						E.Tp(w.HumanoidRootPart.CFrame)
						setSt("Going to the Frozen Watcher")
					elseif os.clock() - LV.gateAt > 3 then
						LV.gateAt = os.clock()
						pcall(function() CF:InvokeServer("OpenLeviathanGate") end)
						setSt("Opening the gate")
					end
					task.delay(1.2, function() E.Force = false end)
				end
			end
		end
	end)
end
-- ============================================================================
--  DUNGEONS
-- ============================================================================
do
local tDun = NT.Dungeons
local Alive = true
task.spawn(function() while running() do task.wait(1) end Alive = false end)
local Players = game:GetService("Players")
local Player = LP
local Connections = {}
local persist = function() end
local Diag = {}
local State = setmetatable({}, { __newindex = function(t, k, v) rawset(t, k, v) if k == "Text" then say(v) end end })
local AFL = { onUnload = function() end }
local CfgProxy = setmetatable({}, {
	__index = function(_, k)
		local v = Flags[k]
		if k == "DunCardBlock" then
			local list = {}
			if type(v) == "table" then
				for i, n in ipairs(v) do list[#list + 1] = n end
				for n, on in pairs(v) do if on == true and type(n) == "string" then list[#list + 1] = n end end
			end
			return list
		end
		return v
	end,
	__newindex = function(_, k, v) Flags[k] = v end,
})
local Config = CfgProxy
local FREEZE = setmetatable({}, { __mode = "k" })
local Core = {}
function Core.wtip(tool)
	if not tool then return nil end
	local ok, wt = pcall(function() return tool:GetAttribute("WeaponType") end)
	if ok and (wt == "Melee" or wt == "Sword" or wt == "Gun") then return wt end
	local tt = tool.ToolTip
	if tt and tt ~= "" then return tt end
	return nil
end
function Core.pullMob(m, r, h, cf)
	if not (m and r and h and cf) then return end
	if not FREEZE[m] then FREEZE[m] = { ws = (h.WalkSpeed > 0) and h.WalkSpeed or 16, jp = h.JumpPower, sz = r.Size, at = 0 } end
	pcall(function()
		r.Anchored = false
		local bp = r:FindFirstChild("MoonBring")
		if not bp then
			bp = Instance.new("BodyPosition")
			bp.Name = "MoonBring"
			bp.MaxForce = Vector3.new(1e9, 1e9, 1e9)
			bp.P = 20000
			bp.D = 1000
			bp.Parent = r
		end
		bp.Position = cf.Position
		local now = os.clock()
		if now - FREEZE[m].at >= 1.5 then
			FREEZE[m].at = now
			h.WalkSpeed = 0
			r.Size = Vector3.new(1, 1, 1)
			for _, part in ipairs(m:GetDescendants()) do
				if part:IsA("BasePart") then part.CanCollide = false end
			end
			r.AssemblyLinearVelocity = Vector3.zero
		end
	end)
end
function Core.freeMob(m)
	if not m then return end
	local st = FREEZE[m]
	FREEZE[m] = nil
	if not m.Parent then return end
	pcall(function()
		local h = m:FindFirstChildOfClass("Humanoid")
		local r = m:FindFirstChild("HumanoidRootPart")
		local bp = r and r:FindFirstChild("MoonBring")
		if bp then bp:Destroy() end
		if r and st and st.sz then r.Size = st.sz end
		for _, part in ipairs(m:GetDescendants()) do
			if part:IsA("BasePart") then part.CanCollide = true end
		end
		if h and h.Health > 0 and st then
			h.WalkSpeed = st.ws
			if st.jp then h.JumpPower = st.jp end
		end
	end)
end
Core.secureHit = function() end
local Tabs = { Dungeons = nil }
do
	local hold = { Section = function() end }
	local T = {}
	function T:AddSection(n) tDun:Section(n) end
	local function handle() local h = {} function h:OnChanged() return h end function h:SetValues() end return h end
	function T:AddToggle(id, o) tDun:Toggle(id, o.Title, o.Description or "", o.Default == true) return handle() end
	function T:AddSlider(id, o) tDun:Slider(id, o.Title, o.Description or "", o.Min, o.Max, o.Default, 1) return handle() end
	function T:AddDropdown(id, o)
		local vals = o.Values
		if o.Multi then
			local def = {}
			if type(o.Default) == "table" then
				for i, n in ipairs(o.Default) do def[n] = true end
				for n, on in pairs(o.Default) do if on == true and type(n) == "string" then def[n] = true end end
			end
			tDun:Multi(id, o.Title, o.Description or "", vals, def)
		else
			local d = o.Default
			if type(d) == "number" then d = vals[d] end
			tDun:Dropdown(id, o.Title, o.Description or "", vals, d or vals[1])
		end
		return handle()
	end
	function T:AddButton(o) tDun:Button(o.Title, o.Description or "", o.Callback or function() end) end
	function T:AddParagraph(o)
		local row = tDun:Info(o.Title or "Info", "")
		local h = {}
		function h:SetDesc(t) row.Set(tostring(t)) end
		return h
	end
	Tabs.Dungeons = T
end
(function()
    local T = Tabs.Dungeons
    local RS = game:GetService("ReplicatedStorage")
    local TweenSvc = game:GetService("TweenService")
    local PlayersSvc = game:GetService("Players")
    local RunSvc = game:GetService("RunService")
    local D = {}
    AFL.Dun = D
    local S = { stage = "Idle", floor = 0, maxFloor = 0, dead = 0, total = 0, left = 0, runs = 0, kills = 0, energy = 0, target = "-", buffs = {} }
    D.s = S
    local CFG = { hover = 60, kill = 20, bossKill = 24, speed = 200, arrive = 14, jump = 400, rescue = 6000, hit = 60,
        atkDelay = 0.07, buffDelay = 0.45, floorH = 90, door = 30, propHP = 5000, propR = 700, stall = 5 }
    local function cfgv(k, d) if Config[k] == nil then Config[k] = d end end
    cfgv("DunDiff", "Normal"); cfgv("DunMin", 1); cfgv("DunWeapon", "Melee"); cfgv("DunCost", 10); cfgv("DunBring", true); cfgv("DunBringN", 6)
    cfgv("DunCardBlock", {})
    local function char() local c = Player.Character; return (c and c.Parent and c:FindFirstChild("HumanoidRootPart")) and c or nil end
    local function hrpf() local c = char(); return c and c:FindFirstChild("HumanoidRootPart") end
    local function humf() local c = char(); return c and c:FindFirstChildOfClass("Humanoid") end
    local function inHub() return workspace:GetAttribute("IsDungeonHub") == true or D.padsFolder() ~= nil end
    local function inRun() return workspace:GetAttribute("IsDungeonInstance") == true or Player:GetAttribute("ExplorerGUID") ~= nil end
    function D.padsFolder()
        local map = workspace:FindFirstChild("Map")
        if not map then return nil end
        local hub = map:FindFirstChild("Simulation Hub")
        return (hub and hub:FindFirstChild("Pads")) or map:FindFirstChild("Pads")
    end
    local function stage(t) S.stage = t; State.Mode, State.Text = "Auto Dungeon", t; Diag.dungeon = t end
    local hubCache, hubAt = nil, 0
    function D.hubTarget()
        if hubCache and hubCache.Parent and os.clock() - hubAt < 8 then return hubCache end
        hubAt = os.clock(); hubCache = nil
        local map = workspace:FindFirstChild("Map")
        local m = map and map:FindFirstChild("Simulation Hub")
        if m then hubCache = m; return m end
        local best
        for _, o in ipairs(workspace:GetDescendants()) do
            if (o:IsA("Model") or o:IsA("BasePart")) and not (Player.Character and o:IsDescendantOf(Player.Character)) then
                local n = o.Name:lower()
                if (n:find("dungeon") and (n:find("hub") or n:find("entrance") or n:find("portal") or n:find("teleport")))
                    or n:find("simulation hub") then
                    if not (map and map:FindFirstChild("Dungeon") and o:IsDescendantOf(map.Dungeon)) then best = o; break end
                end
            end
        end
        hubCache = best
        return best
    end
    local function hubPos(o)
        if not o then return nil end
        local ok, cf = pcall(function() return o:IsA("Model") and o:GetPivot() or o.CFrame end)
        return ok and cf or nil
    end
    local target, tween, tgoal, hb, nc, lastPos, rescueUntil, hover = nil, nil, nil, nil, nil, nil, 0, false
    local function cancelTween() if tween then pcall(function() tween:Cancel() end); tween = nil end end
    local function velocity(on)
        local c = char(); if not c then return end
        local head = c:FindFirstChild("Head") or c:FindFirstChild("HumanoidRootPart")
        if not head then return end
        local bv = head:FindFirstChild("MHDunVel")
        if on and not bv then
            bv = Instance.new("BodyVelocity")
            bv.Name, bv.MaxForce, bv.Velocity, bv.P = "MHDunVel", Vector3.new(40000, 40000, 40000), Vector3.zero, 1500
            bv.Parent = head
        elseif not on and bv then bv:Destroy() end
    end
    local function noclip(on)
        if on and not nc then
            nc = RunSvc.Stepped:Connect(function()
                local c = char(); if not c then return end
                for _, p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end end
            end)
        elseif not on and nc then nc:Disconnect(); nc = nil end
    end
    local function stepTo(cf)
        local hrp, hum = hrpf(), humf()
        if not hrp or not hum or hum.Health <= 0 then cancelTween(); return false end
        if hum.Sit then hum.Sit = false end
        local dist = (cf.Position - hrp.Position).Magnitude
        if dist <= CFG.arrive then cancelTween(); return true end
        if tween and tgoal and (tgoal.Position - cf.Position).Magnitude < 6 and tween.PlaybackState == Enum.PlaybackState.Playing then return false end
        local sp = os.clock() < rescueUntil and CFG.rescue or (tonumber(Config.TweenSpeed) or CFG.speed)
        cancelTween()
        tgoal = cf
        tween = TweenSvc:Create(hrp, TweenInfo.new(math.max(dist / sp, 0.05), Enum.EasingStyle.Linear), { CFrame = cf })
        tween:Play()
        return false
    end
    local function heartbeat(on)
        if on and not hb then
            lastPos = nil
            hb = RunSvc.Heartbeat:Connect(function()
                if not target then return end
                local hrp, hum = hrpf(), humf()
                if not hrp or not hum or hum.Health <= 0 then lastPos = nil; return end
                local pos = hrp.Position
                if lastPos and (pos - lastPos).Magnitude > CFG.jump then
                    cancelTween()
                    target = CFrame.new(pos.X, pos.Y + CFG.hover, pos.Z)
                    lastPos = pos
                    return
                end
                lastPos = pos
                if hrp.AssemblyAngularVelocity.Magnitude > 0.05 then hrp.AssemblyAngularVelocity = Vector3.zero end
                if hum:GetState() ~= Enum.HumanoidStateType.Physics then hum:ChangeState(Enum.HumanoidStateType.Physics) end
                if hum.PlatformStand then hum.PlatformStand = false end
                velocity(true)
                stepTo(target)
            end)
        elseif not on and hb then hb:Disconnect(); hb = nil; cancelTween(); lastPos = nil end
    end
    local function goto_(cf)
        local hrp, hum = hrpf(), humf()
        if not hrp or not hum or hum.Health <= 0 then cancelTween(); return false end
        noclip(true); velocity(true); hover = false
        if not target or (target.Position - cf.Position).Magnitude > 1 then target = cf end
        heartbeat(true)
        return (cf.Position - hrp.Position).Magnitude <= CFG.arrive
    end
    local function hoverHigh(force)
        local hrp = hrpf(); if not hrp then return end
        if hover and target and hb and not force then noclip(true); velocity(true); return end
        cancelTween()
        local p = hrp.Position
        if p.Y < -100 then p = D.lastGood or p end
        target = CFrame.new(p.X, p.Y + CFG.hover, p.Z)
        noclip(true); velocity(true); heartbeat(true)
        hover = true
        stage("Hovering up high")
    end
    function D.halt()
        heartbeat(false); noclip(false); velocity(false)
        target, hover, D.active, D.atk = nil, false, false, false
    end
    local folders, foldersAt, deepAt = {}, 0, 0
    local function scanFolders()
        if os.clock() - foldersAt < 3 and #folders > 0 then return end
        foldersAt = os.clock()
        local list, seen = {}, {}
        local function add(f) if f and f.Parent and not seen[f] then seen[f] = true; list[#list + 1] = f end end
        add(workspace:FindFirstChild("Enemies"))
        for _, ch in ipairs(workspace:GetChildren()) do
            if ch:IsA("Folder") or ch:IsA("Model") then
                local n = ch.Name
                if n:find("Enem") or n:find("Mob") or n:find("Monster") then add(ch) end
            end
        end
        for _, f in ipairs(folders) do add(f) end
        if os.clock() - deepAt > 12 then
            deepAt = os.clock()
            local map = workspace:FindFirstChild("Map")
            local dg = map and map:FindFirstChild("Dungeon")
            if dg then
                for _, fl in ipairs(dg:GetChildren()) do
                    for _, d in ipairs(fl:GetDescendants()) do
                        if d:IsA("Humanoid") and d.Parent and d.Parent:IsA("Model") then add(d.Parent.Parent) end
                    end
                end
            end
        end
        folders = list
    end
    local function alive(m)
        if not m or not m.Parent or m:FindFirstChild("VehicleSeat") then return false end
        local h = m:FindFirstChild("Humanoid")
        return h and h.Health > 0 and m:FindFirstChild("HumanoidRootPart") ~= nil
    end
    local ALLYATTR = { "Ally", "IsAlly", "Friendly", "IsFriendly", "Summoned", "IsSummon", "IsSummoned", "PlayerOwned", "IsPlayerOwned", "Minion", "IsMinion", "IsShadow" }
    local OWNKEYS = { "Owner", "OwnerId", "OwnerUserId", "OwnerName", "Master", "Summoner", "SummonedBy" }
    local function isAllyModel(m, me)
        local n = string.lower(m.Name)
        if n == "shadow" or string.find(n, "^shadow ?ally") or string.find(n, "^shadow ?clone") or string.find(n, "shadowally", 1, true)
            or string.find(n, "%f[%a]ally%f[%A]") or string.find(n, "%f[%a]summon") then return true end
        for _, p in ipairs(PlayersSvc:GetPlayers()) do
            local ln = string.lower(p.Name)
            if n == ln or (#ln >= 5 and string.find(n, ln, 1, true)) then return true end
            local ldn = p.DisplayName ~= "" and string.lower(p.DisplayName) or nil
            if ldn and (#ldn >= 5 and string.find(n, ldn, 1, true)) then return true end
        end
        for _, a in ipairs(ALLYATTR) do if m:GetAttribute(a) == true then return true end end
        for _, a in ipairs(OWNKEYS) do
            local v = m:GetAttribute(a)
            if v ~= nil then
                for _, p in ipairs(PlayersSvc:GetPlayers()) do
                    if v == p.UserId or v == p.Name or v == p.DisplayName then return true end
                end
            end
            local o = m:FindFirstChild(a)
            if o and o:IsA("ObjectValue") then
                for _, p in ipairs(PlayersSvc:GetPlayers()) do
                    if o.Value == p or (p.Character ~= nil and o.Value == p.Character) then return true end
                end
            end
        end
        return false
    end
    local mobCache, mobAt = {}, 0
    local function mobs()
        if os.clock() - mobAt < 0.3 then return mobCache end
        mobAt = os.clock()
        scanFolders()
        local out, seen = {}, {}
        for _, f in ipairs(folders) do
            if f.Parent then
                for _, m in ipairs(f:GetChildren()) do
                    if m:IsA("Model") and not seen[m] and alive(m) and not PlayersSvc:GetPlayerFromCharacter(m) and not isAllyModel(m, Player) then seen[m] = true; out[#out + 1] = m end
                end
            end
        end
        mobCache = out
        return out
    end
    local function isBoss(m)
        if m:GetAttribute("IsBoss") or m:GetAttribute("Boss") or m.Name:find("Boss") or m.Name:find("Zero") then return true end
        local h = m:FindFirstChild("Humanoid")
        return h ~= nil and h.MaxHealth >= 250000
    end
    local function isProp(m)
        if m.Name == "PropHitboxPlaceholder" then return true end
        local hd, rt = m:FindFirstChild("Head"), m:FindFirstChild("HumanoidRootPart")
        if hd and rt and hd:IsA("BasePart") and rt:IsA("BasePart") and hd.Size.Y <= 0.5 and rt.Size.X >= 6 then
            local h = m:FindFirstChild("Humanoid")
            return h ~= nil and h.MaxHealth > 0 and h.MaxHealth <= CFG.propHP
        end
        return false
    end
    local stuckM, stuckHP, stuckAt = nil, 0, 0
    local function stalled(m)
        local h = m and m.Parent and m:FindFirstChild("Humanoid")
        if not h then stuckM = nil; return false end
        if m ~= stuckM then stuckM, stuckHP, stuckAt = m, h.Health, os.clock(); return false end
        if h.Health < stuckHP - 1 then stuckHP, stuckAt = h.Health, os.clock(); return false end
        return os.clock() - stuckAt > CFG.stall
    end
    local DGH = setmetatable({}, { __mode = "k" })
    local function pickTarget()
        local hrp = hrpf(); if not hrp then return end
        local list = mobs()
        local now = os.clock()
        local bp, bpd, bb, bbd, bn, bnd = nil, math.huge, nil, math.huge, nil, math.huge
        for _, m in ipairs(list) do
            if not (DGH[m] and DGH[m] > now) then
                local r = m.Parent and m:FindFirstChild("HumanoidRootPart")
                if r then
                    local d = (r.Position - hrp.Position).Magnitude
                    if isProp(m) then if d < bpd then bpd, bp = d, m end
                    elseif isBoss(m) then if d < bbd then bbd, bb = d, m end
                    elseif d < bnd then bnd, bn = d, m end
                end
            end
        end
        local isB = false
        if not (bn and bnd <= CFG.hit) and bb then isB = true; bn = bb end
        if bn and not isB and stalled(bn) then
            DGH[bn] = now + 8
            bn = nil
        end
        if bp and bpd <= CFG.propR and bn == nil then return bp, false, true end
        return bn, isB, false
    end
    local function toolByTip(tip)
        for _, c in ipairs({ Player.Backpack, char() }) do
            if c then for _, t in ipairs(c:GetChildren()) do if t:IsA("Tool") and t.ToolTip == tip then return t.Name end end end
        end
    end
    local function wantedTool()
        local n = toolByTip(Config.DunWeapon)
        if n then return n, Config.DunWeapon end
        for _, tip in ipairs({ "Melee", "Sword", "Blox Fruit", "Gun" }) do
            n = toolByTip(tip); if n then return n, tip end
        end
    end
    local function equip()
        local c, hum = char(), humf()
        if not c or not hum then return end
        local name = wantedTool(); if not name then return end
        local cur = c:FindFirstChildOfClass("Tool")
        if cur and cur.Name == name then return end
        local t = Player.Backpack:FindFirstChild(name)
        if t then hum:EquipTool(t) end
    end
    local busoAt = 0
    local function buso()
        local c = char()
        if not c or c:FindFirstChild("HasBuso") or os.clock() - busoAt < 4 then return end
        busoAt = os.clock()
        pcall(function() RS.Remotes.CommF_:InvokeServer("Buso") end)
    end
    local atkFlag, atkAt = false, 0
    local function attackOnce()
        local c = char(); if not c then return end
        local tool = c:FindFirstChildOfClass("Tool"); if not tool then return end
        local hrp = c:FindFirstChild("HumanoidRootPart"); if not hrp then return end
        local stun = c:FindFirstChild("Stun")
        if stun and stun.Value ~= 0 then return end
        local hits = {}
        for _, m in ipairs(mobs()) do
            local r = m.Parent and m:FindFirstChild("HumanoidRootPart")
            if r and (r.Position - hrp.Position).Magnitude <= CFG.hit then hits[#hits + 1] = { m, r } end
        end
        if #hits == 0 then return end
        local wt = (Core.wtip and Core.wtip(tool)) or tool.ToolTip
        if wt == "Blox Fruit" then
            local rem = tool:FindFirstChild("LeftClickRemote")
            if rem and rem:IsA("RemoteEvent") then
                rem:FireServer(Vector3.new(0, -500, 0), math.random(1, 4), true)
                task.wait(0.01)
                rem:FireServer(false)
            end
            return
        end
        if wt == "Melee" or wt == "Sword" then
            if Core.cfAttack and os.clock() - (D.cfAt or 0) > 0.2 then D.cfAt = os.clock(); pcall(Core.cfAttack) end
            local net = RS:FindFirstChild("Modules") and RS.Modules:FindFirstChild("Net")
            local ra, rh = net and net:FindFirstChild("RE/RegisterAttack"), net and net:FindFirstChild("RE/RegisterHit")
            if ra and rh then
                local list, head = {}, nil
                for i = 1, #hits do
                    local mm = hits[i][1]
                    local n0 = #list
                    for _, pt in ipairs(mm:GetChildren()) do
                        if pt:IsA("BasePart") then list[#list + 1] = { mm, pt } end
                    end
                    if #list == n0 then list[#list + 1] = { mm, hits[i][2] } end
                    head = head or mm:FindFirstChild("Head") or hits[i][2]
                    if #list >= 160 then break end
                end
                local hash = tostring(Player.UserId):sub(2, 4) .. tostring(coroutine.running()):sub(11, 15)
                ra:FireServer()
                rh:FireServer(head, list, {}, hash)
                pcall(function() Core.secureHit(head, list) end)
            end
        end
    end
    task.spawn(function()
        while Alive do
            if atkFlag and D.active then
                if os.clock() - atkAt > 1.2 then atkFlag = false; task.wait(0.25)
                else pcall(attackOnce); task.wait(CFG.atkDelay) end
            else task.wait(0.25) end
        end
    end)
    local hooked = setmetatable({}, { __mode = "k" })
    local function watchKill(m)
        if hooked[m] then return end
        hooked[m] = true
        local h = m:FindFirstChild("Humanoid")
        if h then local c; c = h.Died:Connect(function() S.kills += 1; c:Disconnect() end) end
    end
    local bringAt = 0
    local bringHeld = setmetatable({}, { __mode = "k" })
    local function bringClear()
        for m in pairs(bringHeld) do
            bringHeld[m] = nil
            if Core then pcall(Core.freeMob, m) end
        end
    end
    local function bringMobs(target)
        if not Config.DunBring then bringClear(); return end
        if os.clock() - bringAt < 0.25 then return end
        bringAt = os.clock()
        local tr = target.Parent and target:FindFirstChild("HumanoidRootPart"); if not tr then return end
        local center = tr.Position
        local lim = math.clamp(tonumber(Config.DunBringN) or 6, 2, 12)
        local now = os.clock()
        local list = {}
        for _, o in ipairs(mobs()) do
            if o ~= target and not isBoss(o) and not isProp(o) and not (DGH[o] and DGH[o] > now) then
                local r = o:FindFirstChild("HumanoidRootPart")
                local h = o:FindFirstChildOfClass("Humanoid")
                if r and h and h.Health > 0 then
                    local d = (r.Position - center).Magnitude
                    if d <= 120 then list[#list + 1] = { r, d, h, o } end
                end
            end
        end
        table.sort(list, function(a, b) return a[2] < b[2] end)
        local cf, keep = CFrame.new(center), {}
        for i = 1, math.min(lim, #list) do
            local r, h, o = list[i][1], list[i][3], list[i][4]
            keep[o] = true
            if Core then pcall(Core.pullMob, o, r, h, cf) else pcall(function() r.CFrame = cf; r.CanCollide = false end) end
        end
        for m in pairs(bringHeld) do
            if not keep[m] then bringHeld[m] = nil; if Core then pcall(Core.freeMob, m) end end
        end
        for m in pairs(keep) do bringHeld[m] = true end
        pcall(function() sethiddenproperty(Player, "SimulationRadius", math.huge) end)
    end
    local function fight(m, boss)
        if not alive(m) then return false end
        watchKill(m)
        local hum = humf(); if not hum then return false end
        if hum.Sit then hum.Sit = false end
        local h = boss and CFG.bossKill or CFG.kill
        local c = char()
        local tool = c and c:FindFirstChildOfClass("Tool")
        if tool and tool.ToolTip == "Blox Fruit" then h = 15 end
        if h > 30 then h = 20 end
        goto_(m.HumanoidRootPart.CFrame * CFrame.new(-3, h, 0))
        if not boss and not isProp(m) then
            bringMobs(m)
        end
        equip(); buso()
        atkFlag, atkAt = true, os.clock()
        return true
    end
    local BUFFS = { "AttackSpeedMultiplier", "Overflow", "Lifesteal", "AllCooldown", "Unbreakable", "Fortress", "Shadow", "FruitTAPCooldown", "Armor", "Defense", "Skyjumps", "RageGain", "RaceEnergy", "Sniper", "Size" }
    local WBUFF = { Melee = { "Melee", "MeleeCooldown", "MeleeZCooldown", "MeleeXCooldown", "MeleeCCooldown" }, Sword = { "Sword", "SwordCooldown", "SwordZCooldown", "SwordXCooldown" },
        ["Blox Fruit"] = { "Fruit", "FruitCooldown", "FruitZCooldown", "FruitXCooldown", "FruitVCooldown", "FruitCCooldown" }, Gun = { "Gun", "GunCooldown", "GunZCooldown", "GunXCooldown" } }
    local function rank(name)
        if type(Config.DunCardBlock) == "table" then
            for _, b in ipairs(Config.DunCardBlock) do if b == name then return 1000 end end
        end
        for i, b in ipairs(BUFFS) do if b == name then return i end end
        local _, tip = wantedTool()
        for i, b in ipairs(WBUFF[tip or Config.DunWeapon] or {}) do if b == name then return #BUFFS + i end end
        return 999
    end
    local cardAt = 0
    local function hookCards()
        if os.clock() - cardAt < 1 then return end
        cardAt = os.clock()
        local sh = RS:FindFirstChild("DungeonShared")
        local sel = sh and sh:FindFirstChild("BuffSelector")
        if sel and sel:IsA("RemoteFunction") then
            sel.OnClientInvoke = function(list)
                if not Config.DunCard or type(list) ~= "table" then return nil end
                local best, br = nil, math.huge
                for _, c in ipairs(list) do
                    local n = type(c) == "table" and c.buffName
                    if n then local r = rank(n); if r < br then br, best = r, n end end
                end
                best = best or (list[1] and list[1].buffName)
                if not best then return nil end
                task.wait(CFG.buffDelay)
                return best
            end
        end
        local rep = sh and sh:FindFirstChild("BuffReplicator")
        if rep and rep:IsA("RemoteEvent") and not D.repConn then
            D.repConn = rep.OnClientEvent:Connect(function(b) if type(b) == "table" then S.buffs = b end end)
        end
        for _, nm in ipairs({ "ResultsScreen", "ReturnToHub" }) do
            local ev = sh and sh:FindFirstChild(nm)
            if ev and ev:IsA("RemoteEvent") and not (D.endConn and D.endConn[nm]) then
                D.endConn = D.endConn or {}
                D.endConn[nm] = ev.OnClientEvent:Connect(function() D.finished = true; atkFlag = false end)
            end
        end
    end
    local function dungeonFolder() local m = workspace:FindFirstChild("Map"); return m and m:FindFirstChild("Dungeon") end
    local function floorModel(n) local d = dungeonFolder(); return d and n and d:FindFirstChild(tostring(n)) end
    local function floorCF(m)
        if not m then return nil end
        local at = m:GetAttribute("BoundingCF")
        local p = at and at.Position
        if not p then local ok, pv = pcall(function() return m:GetPivot().Position end); if not ok then return nil end; p = pv end
        return CFrame.new(p.X, p.Y + CFG.floorH, p.Z)
    end
    local function inside(m, pos)
        local cf, sz = m:GetAttribute("BoundingCF"), m:GetAttribute("BoundingSize")
        if not cf or not sz then return false end
        local o = cf:PointToObjectSpace(pos)
        return math.abs(o.X) <= sz.X * 0.5 and math.abs(o.Y) <= sz.Y * 0.5 and math.abs(o.Z) <= sz.Z * 0.5
    end
    local function currentFloor()
        local hrp, d = hrpf(), dungeonFolder()
        if not hrp or not d then return nil end
        local near, nd
        for _, f in ipairs(d:GetChildren()) do
            local n = tonumber(f.Name)
            if n then
                if inside(f, hrp.Position) then return n end
                local at = f:GetAttribute("BoundingCF")
                if at then local m = (at.Position - hrp.Position).Magnitude; if not nd or m < nd then nd, near = m, n end end
            end
        end
        return near
    end
    local function highestFloor()
        local d, hi = dungeonFolder(), nil
        if not d then return nil end
        for _, f in ipairs(d:GetChildren()) do local n = tonumber(f.Name); if n and (not hi or n > hi) then hi = n end end
        return hi
    end
    local function rootOf(fl, nm)
        local m = floorModel(fl); m = m and m:FindFirstChild(nm)
        return m and m:FindFirstChild("Root")
    end
    local lastTouch = 0
    local function touch(part)
        if os.clock() - lastTouch < 0.6 then return end
        lastTouch = os.clock()
        local hrp = hrpf()
        if hrp and part and type(firetouchinterest) == "function" then
            pcall(firetouchinterest, hrp, part, 0); task.wait(); pcall(firetouchinterest, hrp, part, 1)
        end
    end
    local runInfo, runAt = nil, 0
    local function findRun()
        if runInfo and runInfo.Parent and runInfo:GetAttribute("CurrentExploredLevel") ~= nil then return runInfo end
        runInfo = nil
        if not inRun() or os.clock() - runAt < 3 then return nil end
        runAt = os.clock()
        local function look(root, depth)
            for _, c in ipairs(root:GetChildren()) do if c:GetAttribute("CurrentExploredLevel") ~= nil then return c end end
            if depth <= 0 then return nil end
            for _, c in ipairs(root:GetChildren()) do
                if (c:IsA("Folder") or c:IsA("Configuration")) and not ({ Map = 1, Camera = 1, Terrain = 1, Enemies = 1, Characters = 1, Debris = 1, Effect = 1, Sounds = 1 })[c.Name] then
                    local r = look(c, depth - 1); if r then return r end
                end
            end
        end
        runInfo = look(workspace, 2) or look(RS, 2)
        return runInfo
    end
    local function runStep()
        local info = findRun()
        hookCards()
        if info then
            S.floor = info:GetAttribute("CurrentExploredLevel") or 0
            S.dead, S.total, S.left = info:GetAttribute("DeadEnemies") or 0, info:GetAttribute("TotalEnemies") or 0, info:GetAttribute("TimeLeft") or 0
            local fl = info:FindFirstChild("Floors")
            if fl then local hi = 0; for _, c in ipairs(fl:GetChildren()) do local n = tonumber(c.Name); if n and n > hi then hi = n end end; S.maxFloor = hi end
        end
        if D.finished then stage("Finished: waiting to return to the hub"); hoverHigh(); return end
        local hum = humf()
        if not hum or hum.Health <= 0 then stage("Waiting to respawn"); return end
        local m, boss, prop = pickTarget()
        if m then
            local hrp, rt = hrpf(), m:FindFirstChild("HumanoidRootPart")
            S.target = (prop and "PROP " or boss and "BOSS " or "") .. m.Name
            stage((prop and "Breaking blocking prop: " or boss and "Fighting boss " or "Fighting ") .. m.Name)
            if fight(m, boss) then return end
        end
        atkFlag, S.target = false, "-"
        local here = currentFloor()
        if here then
            local ex = rootOf(here, "ExitTeleporter")
            if ex and ex.Parent and ex:FindFirstChild("TouchInterest") then
                local hrp = hrpf()
                local d = hrp and (ex.Position - hrp.Position).Magnitude or 9999
                stage("Going through the door of floor " .. here .. " -> " .. (here + 1))
                if d <= CFG.door then touch(ex) end
                goto_(ex.CFrame)
                return
            end
            if S.floor > here then
                local en = rootOf(here + 1, "EntranceTeleporter")
                if en then stage("Following the door to floor " .. (here + 1)); goto_(en.CFrame * CFrame.new(0, 10, 0)); return end
            end
        end
        local fm = floorModel(here) or floorModel(S.floor) or floorModel(highestFloor())
        local cf = floorCF(fm)
        if cf then stage("Scanning floor " .. tostring(here or S.floor)); goto_(cf); return end
        stage("Waiting for the new floor to load")
        hoverHigh()
    end
    local function pads()
        local f = D.padsFolder(); local out = {}
        if f then for _, c in ipairs(f:GetChildren()) do if c:FindFirstChild("DungeonSettingsChanged") and c:FindFirstChild("Pad") then out[#out + 1] = c end end end
        table.sort(out, function(a, b) return a.Name < b.Name end)
        return out
    end
    local function energy()
        local ok, r = pcall(function() return require(RS.DungeonClient.ReplicatedPlayerData).get() end)
        if ok and type(r) == "table" and tonumber(r.CurrentEnergy) then return math.floor(tonumber(r.CurrentEnergy)) end
        return nil
    end
    local chosen, setAt, startAt = nil, 0, 0
    local function pickPad()
        local list = pads(); if #list == 0 then return nil end
        local best, bs
        for _, p in ipairs(list) do
            local n, mx, who = p:GetAttribute("NumPlayersOnPad") or 0, p:GetAttribute("MaxPlayers") or 4, p:GetAttribute("Initiator")
            if n < mx then
                local sc = n * 4 + ((who == Player.UserId) and 2 or (who == nil and 1 or 0))
                if not bs or sc > bs then bs, best = sc, p end
            end
        end
        if chosen and chosen.Parent then
            local n, mx = chosen:GetAttribute("NumPlayersOnPad") or 0, chosen:GetAttribute("MaxPlayers") or 4
            if n < mx then return chosen end
        end
        chosen = best or list[1]
        return chosen
    end
    local animedWith, animedAt
    local function lobbyStep()
        S.energy = energy() or S.energy or 0
        local hrp = hrpf(); if not hrp then return end
        local follow = Config.DunFollow
        local followName = followPlayerName()
        if follow ~= animedAt then animedWith, animedAt = nil, follow end
        if not Config.DunStart and follow and follow ~= "" and follow ~= "None" then
            local pl = PlayersSvc:FindFirstChild(followName)
            local tr = pl and pl.Character and pl.Character:FindFirstChild("HumanoidRootPart")
            if tr then
                stage("Joining " .. followName)
                pcall(function()
                    local MS = getgenv().MoonHubSync
                    if MS and MS.playAnim and MS.synced and MS.synced[pl.UserId] and animedWith ~= pl.UserId then
                        animedWith = pl.UserId
                        MS.playAnim(pl.UserId, pl.Name)
                    end
                end)
                goto_(tr.CFrame * CFrame.new(0, 3, 0)); return
            end
            stage("Waiting for " .. followName .. " to appear"); hoverHigh(); return
        end
        local padM = pickPad()
        if not padM then stage("No pad found"); hoverHigh(); return end
        local pad = padM:FindFirstChild("Pad")
        if not Player:FindFirstChild("TeleporterPadObjectReference") then
            stage("Going to pad " .. padM.Name .. " (" .. (padM:GetAttribute("NumPlayersOnPad") or 0) .. "/" .. (padM:GetAttribute("MaxPlayers") or 4) .. ")")
            goto_(pad.CFrame * CFrame.new(0, 4, 0))
            return
        end
        goto_(pad.CFrame * CFrame.new(0, 4, 0))
        if Player:GetAttribute("IsTeleporting") or padM:GetAttribute("PreparingToTeleport") then stage("Entering the dungeon..."); return end
        if not Config.DunStart then stage("On the pad: waiting for the other account to start"); return end
        local dsc = padM:FindFirstChild("DungeonSettingsChanged")
        local who = padM:GetAttribute("Initiator")
        if (who == Player.UserId or who == nil) and padM:GetAttribute("Difficulty") ~= Config.DunDiff then
            if os.clock() - setAt > 2 then setAt = os.clock(); dsc:FireServer("Difficulty", Config.DunDiff) end
            if who == Player.UserId then return end
        end
        local n = math.max(padM:GetAttribute("NumPlayersOnPad") or 0, 1)
        local need = math.max(Config.DunMin or 1, padM:GetAttribute("MinPlayers") or 1)
        if n < need then stage(string.format("Waiting for players %d/%d", n, need)); return end
        pcall(function()
            local MS = getgenv().MoonHubSync
            local pl = followName ~= "" and followName ~= "None" and PlayersSvc:FindFirstChild(followName)
            if MS and MS.playAnim and pl and MS.synced and MS.synced[pl.UserId] and animedWith ~= pl.UserId then
                animedWith = pl.UserId
                MS.playAnim(pl.UserId, pl.Name)
            end
        end)
        local cost = tonumber(Config.DunCost) or 0
        local en = energy()
        if cost > 0 and en and en < cost then stage("No energy " .. en .. "/" .. cost); return end
        if who ~= nil and who ~= Player.UserId then stage("Another player is the starter of this pad"); return end
        if os.clock() - startAt > 3 then startAt = os.clock(); stage("Starting the dungeon"); dsc:FireServer("Start") end
    end
    local wasRun = false
    function D.step()
        if not (Config.DunFarm or Config.DunJoin) then
            if D.active then D.halt() end
            return false
        end
        local hrp = hrpf()
        if hrp and hrp.Position.Y > -100 then D.lastGood = hrp.Position end
        if inRun() then
            if not Config.DunFarm then return false end
            D.active = true
            if not wasRun then wasRun, D.finished = true, false; S.runs += 1; S.dead = 0; cardAt = 0 end
            pcall(runStep)
            return true
        end
        if wasRun then
            wasRun, D.finished, S.buffs = false, false, {}
            atkFlag = false
            bringClear()
        end
        if inHub() and Config.DunJoin then
            D.active = true
            pcall(lobbyStep)
            return true
        end
        if Config.DunJoin and hrp then
            local hub = D.hubTarget()
            local cf = hubPos(hub)
            if cf then
                D.active = true
                local dist = (cf.Position - hrp.Position).Magnitude
                stage("Flying to the Dungeon Hub (" .. math.floor(dist) .. " studs)")
                if goto_(cf * CFrame.new(0, 60, 0)) or dist < 120 then
                    pcall(function()
                        for _, d in ipairs(hub:GetDescendants()) do
                            if d:IsA("ProximityPrompt") and fireproximityprompt then fireproximityprompt(d) end
                        end
                    end)
                end
                return true
            end
            if D.active then D.halt() end
            Diag.dungeon = "Dungeon Hub not found in this sea/place. Go to the Dungeon Hub once (Auto Join then takes over)"
            return false
        end
        if D.active then D.halt() end
        Diag.dungeon = "Not in the Dungeon Hub or a dungeon (go to the Dungeon Hub to start)"
        return false
    end
    table.insert(Connections, Player.CharacterAdded:Connect(function() atkFlag = false; cancelTween(); lastPos = nil end))
    local function tg(id, title, desc)
        T:AddToggle(id, { Title = title, Description = desc, Default = Config[id] and true or false }):OnChanged(function(v) Config[id] = v; persist() end)
    end
    T:AddSection("Join Dungeon")
    local DIFFS = { "Normal", "Hard", "Challenge" }
    local di = 1
    for i, n in ipairs(DIFFS) do if n == Config.DunDiff then di = i end end
    T:AddDropdown("DunDiff", { Title = "Select Difficulty", Description = "Difficulty set on the pad (Hard/Challenge must be unlocked)", Values = DIFFS, Default = di })
        :OnChanged(function(v) Config.DunDiff = v; persist() end)
    T:AddSlider("DunMin", { Title = "Min Player Join Dungeon", Description = "The starter waits until the pad has this many players", Min = 1, Max = 4, Default = tonumber(Config.DunMin) or 1, Rounding = 0 })
        :OnChanged(function(v) Config.DunMin = math.floor(v); persist() end)
    tg("DunStart", "Account Start Dungeon", "This account sets the difficulty and presses Start. Leave off on the accounts that only join")
    local function names()
        local MS = getgenv().MoonHubSync
        local synced, other = {}, {}
        for _, p in ipairs(PlayersSvc:GetPlayers()) do
            if p ~= Player then
                if MS and MS.synced and MS.synced[p.UserId] then synced[#synced + 1] = p.Name .. " (Synced)"
                else other[#other + 1] = p.Name end
            end
        end
        local o = { "None" }
        for _, n in ipairs(synced) do o[#o + 1] = n end
        for _, n in ipairs(other) do o[#o + 1] = n end
        return o
    end
    local function followPlayerName() return (tostring(Config.DunFollow or "")):gsub(" %(Synced%)$", "") end
    local fd = T:AddDropdown("DunFollow", { Title = "Select Account Join", Description = "Account that does not start: walks to this player's pad. Accounts synced via Multi Account show up marked (Synced) and play the Moon Sync animation when they meet on the pad", Values = names(), Default = 1 })
    fd:OnChanged(function(v) Config.DunFollow = v; persist() end)
    T:AddButton({ Title = "Refresh Player", Description = "Reloads the player list", Callback = function() pcall(function() fd:SetValues(names()) end) end })
    tg("DunJoin", "Auto Join Dungeon", "Flies to the Dungeon Hub, goes to a pad, sets the difficulty and starts (needs the energy cost)")
    T:AddSection("Dungeon")
    local WV = { "Melee", "Sword", "Blox Fruit", "Gun" }
    local wi = 1
    for i, n in ipairs(WV) do if n == Config.DunWeapon then wi = i end end
    T:AddDropdown("DunWeapon", { Title = "Select Weapon Dungeon", Description = "Weapon type used inside the dungeon (falls back to any weapon you have)", Values = WV, Default = wi })
        :OnChanged(function(v) Config.DunWeapon = v; persist() end)
    tg("DunFarm", "Auto Attack Dungeon", "Inside a dungeon: hovers high, kills every enemy, breaks blocking props, fights bosses and goes through the doors floor by floor")
    tg("DunBring", "Bring Mob Dungeons", "Pulls the nearby enemies onto the one you are hitting (never bosses, props or your Shadow ally) so you kill them together")
    T:AddSlider("DunBringN", { Title = "Bring Mob Dungeons (Select Number)", Description = "How many enemies are pulled together", Min = 2, Max = 12, Default = tonumber(Config.DunBringN) or 6, Rounding = 0 })
        :OnChanged(function(v) Config.DunBringN = math.floor(v); persist() end)
    tg("DunCard", "Auto Pick Card Dungeon", "Picks the card (buff) automatically: attack speed, lifesteal, cooldowns and your weapon's buffs first")
    T:AddDropdown("DunCardBlock", { Title = "Never Pick These Cards", Description = "Cards checked here are the LAST choice for Auto Pick Card (only picked if nothing else is on screen)", Values = BUFFS, Multi = true, Default = Config.DunCardBlock })
        :OnChanged(function(v)
            local list = {}
            for _, n in ipairs(BUFFS) do if type(v) == "table" and v[n] then list[#list + 1] = n end end
            Config.DunCardBlock = list; persist()
        end)
    T:AddSection("Dungeon Status")
    local info = T:AddParagraph({ Title = "Dungeon", Content = "Checking..." })
    task.spawn(function()
        while Alive do
            pcall(function()
                local nb = 0
                for _ in pairs(S.buffs) do nb += 1 end
                info:SetDesc(table.concat({
                    "Where: " .. (inRun() and "inside a dungeon" or (inHub() and "Dungeon Hub" or "other area")),
                    "Stage: " .. S.stage,
                    string.format("Floor %d/%d | enemies %d/%d | time left %ds", S.floor, S.maxFloor, S.dead, S.total, math.floor(S.left)),
                    "Target: " .. S.target .. " | kills: " .. S.kills .. " | runs: " .. S.runs,
                    "Energy: " .. tostring(energy() or "?") .. " (cost " .. (Config.DunCost or 10) .. ") | cards picked: " .. nb,
                    "Diag: " .. tostring(Diag.dungeon or "idle"),
                }, "\n"))
            end)
            task.wait(1)
        end
    end)
end)()
do
local Fluent = { Notify = function(_, o) pcall(Lib.Notify, o.Title or "Dungeon", o.Content or "", o.Duration or 4) end }
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RS = ReplicatedStorage
local X = { status = "Idle", uids = {}, uidsAt = -1e9, at = {}, buys = 0, fuses = 0, refines = 0, scraps = 0 }
AFL.Dun2 = X
local DUNGEON_PLACE = 73902483975735
local function d(k, v) if Config[k] == nil then Config[k] = v end end
d("TrinketBuy", false); d("TrinketFuse", false); d("TrinketRefine", false); d("TrinketScrap", false); d("DunUnlock", false)
local function notify(txt, secs)
    pcall(function() Fluent:Notify({ Title = "Moon Hub - Dungeon", Content = txt, Duration = secs or 4 }) end)
end
local function net(name)
    local m = RS:FindFirstChild("Modules")
    local n = m and m:FindFirstChild("Net")
    return n and n:FindFirstChild(name)
end
local function call(rf, ...)
    if not rf then return false, "remote not found" end
    local args = table.pack(...)
    local done, ok, res = false, false, nil
    task.spawn(function()
        ok, res = pcall(function() return rf:InvokeServer(table.unpack(args, 1, args.n)) end)
        done = true
    end)
    local t0 = os.clock()
    while not done and os.clock() - t0 < 6 do task.wait(0.05) end
    if not done then return false, "no response (6s)" end
    return ok, res
end
local function accessory()
    local r = RS:FindFirstChild("Remotes")
    return r and r:FindFirstChild("AccessoryInteract")
end
local function inRun()
    local map = workspace:FindFirstChild("Map")
    return map ~= nil and map:FindFirstChild("Dungeon") ~= nil
end
local function trinkets(force)
    if not force and os.clock() - X.uidsAt < 1.5 then return X.uids end
    X.uidsAt = os.clock()
    local ok, res = call(net("RF/GetAllItemValues"))
    if ok and type(res) == "table" then
        local list, seen = {}, {}
        for _, e in pairs(res) do
            if type(e) == "table" and (e.Key == "AccessoryType" or e.Key == "Type") and e.Value == "Trinket" and e.NetworkedUID and not seen[e.NetworkedUID] then
                seen[e.NetworkedUID] = true
                list[#list + 1] = e.NetworkedUID
            end
        end
        X.uids = list
    end
    return X.uids
end
function X.buy()
    local ok, r = call(accessory(), "d")
    if ok and r ~= false then X.buys += 1 end
    return ok and r ~= false, r
end
function X.fuse()
    local u = trinkets(true)
    if #u < 3 then return false, "need 3 trinkets (you have " .. #u .. ")" end
    local ok, r = call(accessory(), "a", u[1], u[2], u[3])
    if ok and r ~= false then X.fuses += 1; X.uidsAt = -1e9 end
    return ok and r ~= false, r
end
function X.refine()
    local u = trinkets(true)
    if #u < 1 then return false, "no trinket to refine" end
    local ok, r = call(accessory(), "c", u[1])
    if ok and r ~= false then X.refines += 1; X.uidsAt = -1e9 end
    return ok and r ~= false, r
end
function X.scrap()
    local u = trinkets(true)
    if #u <= 3 then return false, "nothing extra to scrap (keeps the first 3)" end
    local extra = {}
    for i = 4, math.min(#u, 10) do extra[#extra + 1] = u[i] end
    local ok, r = call(accessory(), "b", extra)
    if ok and r ~= false then X.scraps += #extra; X.uidsAt = -1e9 end
    return ok and r ~= false, r
end
function X.unlock()
    local shared = RS:FindFirstChild("DungeonShared")
    local data = shared and shared:FindFirstChild("DataRemote")
    if data then
        call(data, "TryUnlockDifficulty", "Simulation", "Hard")
        call(data, "TryUnlockDifficulty", "Simulation", "Challenge")
    end
    local rf = net("RF/DungeonNPCNetworkFunction")
    if rf then
        for _, a in ipairs({ "UnlockDifficulty", "UnlockNext", "Unlock" }) do call(rf, a) end
    end
end
local PLAN = {
    { "TrinketBuy", 1.5, "buy" }, { "TrinketFuse", 2, "fuse" }, { "TrinketRefine", 2, "refine" }, { "TrinketScrap", 3, "scrap" },
}
task.spawn(function()
    while Alive do
        task.wait(0.5)
        pcall(function()
            local now = os.clock()
            for _, p in ipairs(PLAN) do
                local key, every, fn = p[1], p[2], p[3]
                if Config[key] and now - (X.at[key] or 0) >= every then
                    X.at[key] = now
                    task.spawn(function()
                        local ok = X[fn]()
                        if not ok then X.at[key] = os.clock() + 4 end
                    end)
                end
            end
            if Config.DunUnlock and game.PlaceId == DUNGEON_PLACE and not inRun() and now - (X.at.unlock or 0) >= 5 then
                X.at.unlock = now
                task.spawn(X.unlock)
            end
        end)
    end
end)
do
    local T = Tabs.Dungeons
    local function tog(id, title, desc, key)
        T:AddToggle(id, { Title = title, Description = desc, Default = Config[key] and true or false })
            :OnChanged(function(v) Config[key] = v and true or false; persist() end)
    end
    local function shot(title, desc, fn, okText)
        T:AddButton({ Title = title, Description = desc, Callback = function()
            task.spawn(function()
                local ok, r = fn()
                if ok then notify((okText or title) .. ": done", 3)
                else notify(title .. ": " .. (type(r) == "string" and r or "the server refused"), 4) end
            end)
        end })
    end
    T:AddSection("Dungeon Hub")
    T:AddButton({ Title = "Teleport To Dungeon Hub", Description = "Goes to the dungeon hub from any sea", Callback = function()
        task.spawn(function() call(net("RF/DungeonNPCNetworkFunction"), "TeleportToDungeonHub", false) end)
    end })
    T:AddButton({ Title = "Return To Previous Sea", Description = "Leaves the dungeon hub and goes back to the sea you came from", Callback = function()
        task.spawn(function() call(net("RF/DungeonNPCNetworkFunction"), "TeleportBack") end)
    end })
    T:AddSection("Difficulty")
    tog("DunUnlock", "Auto Unlock Difficulties", "Unlocks Hard and Challenge with your Simulation Data (only works inside the dungeon hub, between runs)", "DunUnlock")
    shot("Unlock Next Difficulty", "Tries to unlock the next difficulty once (dungeon hub)", function() X.unlock(); return true end, "Unlock attempt")
    T:AddSection("Trinkets")
    tog("TrinketBuy", "Auto Buy Trinkets", "Buys trinkets over and over", "TrinketBuy")
    tog("TrinketFuse", "Auto Fuse Trinkets", "Fuses 3 trinkets at a time", "TrinketFuse")
    tog("TrinketRefine", "Auto Refine Trinkets", "Refines your trinkets", "TrinketRefine")
    tog("TrinketScrap", "Auto Scrap Trinkets", "Scraps the extra trinkets and keeps the first 3", "TrinketScrap")
    shot("Buy Trinket", "Buys one trinket", X.buy)
    shot("Fuse 3 Trinkets", "Fuses 3 of your trinkets", X.fuse)
    shot("Refine Trinket", "Refines one trinket", X.refine)
    shot("Scrap Extra Trinkets", "Scraps the trinkets after the first 3", X.scrap)
    local function open(label, gui, arg)
        T:AddButton({ Title = "Open " .. label, Description = "Opens the game's " .. label .. " window", Callback = function()
            local ok = pcall(function()
                local g = Player.PlayerGui:WaitForChild(gui, 3)
                if arg == nil then g.Open:Fire() else g.Open:Fire(arg) end
            end)
            if not ok then notify(label .. " could not be opened here", 3) end
        end })
    end
    open("Trinket Merge", "AccessoryMerge", false)
    open("Trinket Refine", "AccessoryMerge", true)
    open("Trinket Scrap", "AccessoryTrasher", nil)
    T:AddSection("Trinket Info")
    local info = T:AddParagraph({ Title = "Trinkets", Content = "Idle" })
    task.spawn(function()
        while Alive do
            task.wait(2)
            pcall(function()
                info:SetDesc(string.format("Bought %d | Fused %d | Refined %d | Scrapped %d", X.buys, X.fuses, X.refines, X.scraps))
            end)
        end
    end)
end
	-- tab lock: only testers (and the owner) can use it while it is being reworked
	if not Lib.IsTester() then
		Lib.LockTab(tDun, "IN UPDATE", "This tab is being reworked. It is available to testers only.")
		-- nothing of this tab may run for everybody else, even from a saved config
		task.spawn(function()
			while Alive do
				for _, id in ipairs({ "DunJoin", "DunStart", "DunFarm", "DunBring", "DunCard" }) do
					if Flags[id] == true then
						Flags[id] = false
						pcall(function() Lib.Controls[id].set(false) end)
					end
				end
				task.wait(1)
			end
		end)
	end
end

end
-- ============================================================================
--  DRACO RACE + DRAGON DOJO BELTS
-- ============================================================================
do
	local tDr = NT.Sea3
	local DR = { flowers = 0, talons = 0, trials = 0, stage = 1, trialAt = -1e9, seenAt = -1e9, talonAt = -1e9, modelAt = -1e9, submitAt = -1e9, v2s = 0, v3s = 0, status = "Idle", tgt = nil, tgtPart = nil, tgtAt = 0 }
	local SEQ = { "Relic1", "EndRelic1", "Relic2", "EndRelic2", "Relic3", "EndRelic3" }
	local WIZARD = Vector3.new(5773, 1210, 807)
	local TALON = Vector3.new(5661.89, 1211.32, 864.84)
	local TRAINER = Vector3.new(5867, 1208, 870)
	local HUNTER = Vector3.new(5864, 1209, 808)

	local function dnote(m) pcall(Lib.Notify, "Draco", m, 4) end
	local function net(name)
		local m = RS:FindFirstChild("Modules")
		local n = m and m:FindFirstChild("Net")
		return n and n:FindFirstChild(name)
	end
	local function call(rf, ...)
		if not rf then return false, "remote not found" end
		local args = table.pack(...)
		local done, ok, res = false, false, nil
		task.spawn(function()
			ok, res = pcall(function() return rf:InvokeServer(table.unpack(args, 1, args.n)) end)
			done = true
		end)
		local t0 = os.clock()
		while not done and os.clock() - t0 < 6 do task.wait(0.05) end
		if not done then return false, "no response (6s)" end
		return ok, res
	end
	local function myRace()
		local ok, v = pcall(function() return LP.Data.Race.Value end)
		return ok and tostring(v) or "?"
	end
	local function timerOn()
		local ok, v = pcall(function() return LP.PlayerGui.Main.TopHUDList.RaidTimer.Visible end)
		return ok and v == true
	end
	local cachedModel
	local function trialModel()
		if cachedModel and cachedModel.Parent then return cachedModel end
		local map = WS:FindFirstChild("Map")
		local m = map and map:FindFirstChild("DracoTrial")
		if not m and os.clock() - DR.modelAt > 3 then
			DR.modelAt = os.clock()
			m = WS:FindFirstChild("DracoTrial", true)
		end
		cachedModel = m
		return m
	end
	local function partOf(o)
		if not o then return nil end
		if o:IsA("BasePart") then return o end
		return o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true)
	end
	local function itemPrompt(o)
		return o and (o:FindFirstChildOfClass("ProximityPrompt") or o:FindFirstChildWhichIsA("ProximityPrompt", true))
	end
	local function goNear(pos, r)
		local root = myRoot()
		if not root then return false end
		if (root.Position - pos).Magnitude <= (r or 6) then return true end
		E.Tp(CFrame.new(pos))
		return false
	end
	local function setSt(t) DR.status = t say(t) end

	-- hooks so the engine hits the Terrorshark / enemies this page picked
	do
		local prevWO, prevET = E.WeaponOverride, E.ExtraTargets
		E.ExtraTargets = function(root)
			if DR.tgt and DR.tgtPart and DR.tgtPart.Parent and os.clock() - DR.tgtAt < 1.5 then return { { DR.tgt, DR.tgtPart } } end
			return prevET and prevET(root) or nil
		end
	end

	local function trialStep()
		if not timerOn() then
			DR.stage = 1
			if os.clock() - DR.trialAt >= 2.5 then
				DR.trialAt = os.clock()
				task.spawn(function()
					local r = RS:FindFirstChild("Remotes")
					local rf = r and r:FindFirstChild("DracoTrial")
					if rf then
						local ok = call(rf)
						if ok then DR.trials = DR.trials + 1 end
					end
				end)
			end
			setSt("Trial: asking the server to start")
			return os.clock() - DR.seenAt < 2
		end
		local trial = trialModel()
		if not trial then return false end
		DR.seenAt = os.clock()
		local root = myRoot()
		if not root then return false end
		for i = DR.stage, #SEQ do
			local obj = trial:FindFirstChild(SEQ[i], true)
			local pp = itemPrompt(obj)
			if pp and pp.Enabled then
				DR.stage = i
				local part = pp.Parent:IsA("BasePart") and pp.Parent or partOf(obj)
				if part then
					E.Tp(part.CFrame)
					if (part.Position - root.Position).Magnitude <= 20 then
						if fireproximityprompt then pcall(fireproximityprompt, pp, math.huge) end
						task.wait(0.3)
						if not pp.Enabled then DR.stage = i + 1 end
					end
				end
				setSt("Trial: " .. SEQ[i])
				return true
			end
		end
		local door = trial:FindFirstChild("TrialDoor", true)
		local touch = door and (door:FindFirstChild("DoorTouch", true) or door:FindFirstChildWhichIsA("BasePart", true))
		if touch then
			E.Tp(touch.CFrame)
			setSt("Trial: going to the door")
			return true
		end
		setSt("Trial: waiting")
		return true
	end

	local function forestPirate(root)
		local en = WS:FindFirstChild("Enemies")
		if not en then return end
		local best, bd
		for _, m in ipairs(en:GetChildren()) do
			if m.Name == "Forest Pirate" then
				local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
				if h and r and h.Health > 0 then
					local d = (r.Position - root.Position).Magnitude
					if not bd or d < bd then best, bd = m, d end
				end
			end
		end
		return best
	end
	local function flowerStep()
		local root = myRoot()
		if not root then return false end
		local folder = WS:FindFirstChild("FireFlowers")
		if folder then
			for _, f in ipairs(folder:GetChildren()) do
				local part = f:IsA("Model") and (f.PrimaryPart or f:FindFirstChildOfClass("MeshPart") or f:FindFirstChildWhichIsA("BasePart", true))
				if part then
					setSt("Fire Flowers: collecting")
					if (part.Position - root.Position).Magnitude > 6 then
						E.Tp(part.CFrame)
					else
						local pp = itemPrompt(f)
						if pp and fireproximityprompt then pcall(fireproximityprompt, pp, math.huge) end
						DR.flowers = DR.flowers + 1
						task.wait(0.5)
					end
					return true
				end
			end
		end
		local e = forestPirate(root)
		if e then
			setSt("Fire Flowers: Forest Pirates")
			E.Kill(e)
			return true
		end
		setSt("Fire Flowers: no flowers and no Forest Pirates here")
		return false
	end

	local function talonStep()
		if not goNear(TALON, 5) then setSt("Dragon Talon: going to Uzoth") return true end
		setSt("Dragon Talon: upgrading")
		if os.clock() - DR.talonAt >= 0.5 then
			DR.talonAt = os.clock()
			task.spawn(function()
				local ok, r = call(net("RF/InteractDragonQuest"), { NPC = "Uzoth", Command = "Upgrade" })
				if ok and r ~= false then DR.talons = DR.talons + 1 end
			end)
		end
		return true
	end

	local function submit()
		if os.clock() - DR.submitAt < 3 then return end
		DR.submitAt = os.clock()
		task.spawn(function() call(net("RF/InteractDragonQuest"), { NPC = "Dragon Wizard", Command = "DragonRace" }) end)
	end
	local function v1Step()
		if myRace() == "Draco" then return false end
		if not goNear(WIZARD, 6) then setSt("Fully Draco V1: going to the Dragon Wizard") return true end
		setSt("Fully Draco V1: asking for the Draco race")
		submit()
		return true
	end
	local function v2Step()
		if DR.flowers < 5 then
			local busy = flowerStep()
			return busy
		end
		if DR.v2s >= 6 then return false end
		if not goNear(WIZARD, 6) then setSt("Fully Draco V2: going to the Dragon Wizard") return true end
		setSt("Fully Draco V2: asking the Dragon Wizard (" .. (DR.v2s + 1) .. "/6)")
		if os.clock() - DR.submitAt >= 3 then DR.v2s = DR.v2s + 1 end
		submit()
		return true
	end
	local function terrorshark()
		for _, fname in ipairs({ "SeaBeasts", "Enemies" }) do
			local f = WS:FindFirstChild(fname)
			if f then
				for _, m in ipairs(f:GetChildren()) do
					if string.find(string.lower(m.Name), "terror", 1, true) then
						local p = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
						local h = m:FindFirstChild("Health")
						local hum = m:FindFirstChildOfClass("Humanoid")
						if p and ((h and tonumber(h.Value) and tonumber(h.Value) > 0) or (hum and hum.Health > 0)) then return m, p end
					end
				end
			end
		end
	end
	local function v3Step()
		local root = myRoot()
		local m, p = terrorshark()
		if m and root then
			DR.tgt, DR.tgtPart, DR.tgtAt = m, p, os.clock()
			local stand = p.Position + Vector3.new(0, 60, 0)
			if (root.Position - stand).Magnitude > 10 then E.Tp(CFrame.new(stand))
			else
				root.CFrame = CFrame.lookAt(stand, p.Position)
				root.AssemblyLinearVelocity = Vector3.zero
			end
			setSt("Fully Draco V3: fighting the Terrorshark")
			return true
		end
		if DR.v3s >= 6 then return false end
		if not goNear(WIZARD, 6) then setSt("Fully Draco V3: no Terrorshark, trying the Dragon Wizard") return true end
		setSt("Fully Draco V3: asking the Dragon Wizard (" .. (DR.v3s + 1) .. "/6)")
		if os.clock() - DR.submitAt >= 3 then DR.v3s = DR.v3s + 1 end
		submit()
		return true
	end

	tDr:Section("Draco race")
	local info = tDr:Info("Draco", "Race, trial, flowers and talon upgrades")
	tDr:Button("Change To Draco Race", "Goes to the Dragon Wizard and asks for the Draco race", function()
		if myRace() == "Draco" then dnote("You are already Draco") return end
		task.spawn(function()
			E.Force = true
			local t0 = os.clock()
			while os.clock() - t0 < 25 and not goNear(WIZARD, 5) do task.wait(0.15) end
			E.Force = false
			local ok, r = call(net("RF/InteractDragonQuest"), { NPC = "Dragon Wizard", Command = "DragonRace" })
			task.wait(1.5)
			if myRace() == "Draco" then dnote("Your race is now Draco")
			elseif not ok then dnote("Change race failed: " .. tostring(r))
			else dnote("Request sent, but the race did not change (the server may want something first)") end
		end)
	end, IC.refresh)
	tDr:Toggle("DracoTrial", "Auto Draco Trial", "Inside the trial it takes the relics in order and goes to the door. Outside it asks the server to start the trial", false, nil, IC.flame)
	tDr:Button("Teleport To Draco Trial", "Goes to the trial entrance on the Prehistoric Island (the island must be spawned)", function()
		local map = WS:FindFirstChild("Map")
		local isl = map and map:FindFirstChild("PrehistoricIsland")
		local tp = isl and isl:FindFirstChild("TrialTeleport")
		local root = myRoot()
		if tp and root then
			local ok, cf = pcall(function() return tp:GetPivot() end)
			if ok then root.CFrame = cf + Vector3.new(0, 3, 0) end
		else dnote("The Prehistoric Island is not in this server") end
	end, IC.link)
	tDr:Toggle("DracoFlowers", "Auto Draco V2 (Fire Flowers)", "Collects the Fire Flowers; with none on the map it fights Forest Pirates", false, nil, IC.sun)
	tDr:Section("Fully Draco")
	tDr:Toggle("FullDraco", "Fully Draco (V1 to V3)", "Changes to Draco, collects 5 Fire Flowers for V2, then the Terrorshark for V3. V4 has to be done by hand", false, nil, IC.crown)
	tDr:Section("Dragon Talon")
	tDr:Toggle("DracoTalon", "Auto Upgrade Dragon Talon", "Stays next to Uzoth and keeps asking for the upgrade", false, nil, IC.power)
	tDr:Button("Upgrade Dragon Talon Once", "Goes to Uzoth and asks for one upgrade", function()
		task.spawn(function()
			E.Force = true
			local t0 = os.clock()
			while os.clock() - t0 < 25 and not goNear(TALON, 5) do task.wait(0.15) end
			E.Force = false
			local ok, r = call(net("RF/InteractDragonQuest"), { NPC = "Uzoth", Command = "Upgrade" })
			if ok and r ~= false then DR.talons = DR.talons + 1 dnote("Upgrade requested") else dnote("Talon: " .. tostring(ok and "the server refused (materials missing?)" or r)) end
		end)
	end, IC.refresh)
	tDr:Section("Dragon Dojo places")
	for _, e in ipairs({ { "Dojo Trainer", TRAINER }, { "Dragon Hunter", HUNTER }, { "Dragon Wizard", WIZARD }, { "Uzoth", TALON } }) do
		tDr:Button("Go To " .. e[1], "Travels there with the farm movement, loads the area first and stays until you arrive", function()
			if DR.goBusy then return end
			DR.goBusy = true
			task.spawn(function()
				local pos = e[2]
				dnote("Going to " .. e[1])
				E.Force = true
				local t0, held = os.clock(), nil
				while os.clock() - t0 < 40 do
					local root = myRoot()
					if not root then break end
					pcall(function() LP:RequestStreamAroundAsync(pos) end)
					if (root.Position - pos).Magnitude <= 10 then
						held = held or os.clock()
						root.AssemblyLinearVelocity = Vector3.zero
						if os.clock() - held >= 2 then break end
					else
						held = nil
						E.Tp(CFrame.new(pos + Vector3.new(0, 3, 0)))
					end
					task.wait(0.15)
				end
				E.Force = false
				DR.goBusy = false
				if held then dnote("Arrived at " .. e[1]) else dnote("Could not stay at " .. e[1] .. " (the game moved you away)") end
			end)
		end, IC.link)
	end

	task.spawn(function()
		while running() do
			pcall(function()
				info.Set(string.format("%s | Flowers %d | Talon %d | %s", myRace(), DR.flowers, DR.talons, DR.status))
			end)
			task.wait(1.5)
		end
	end)

	E.HasWork.DracoTrial = function() return true end
	E.HasWork.DracoFlowers = function() return forestPirate(myRoot() or { Position = Vector3.zero }) ~= nil or WS:FindFirstChild("FireFlowers") ~= nil end
	E.HasWork.DracoTalon = function() return true end
	E.HasWork.FullDraco = function() return true end
	loop("DracoTrial", function() if not trialStep() then task.wait(0.5) end end, 0.1)
	loop("DracoFlowers", function() if not flowerStep() then task.wait(1) end end, 0.1)
	loop("DracoTalon", function() talonStep() end, 0.2)
	loop("FullDraco", function()
		if v1Step() then return end
		if v2Step() then return end
		if v3Step() then return end
		setSt("Fully Draco: V3 steps finished, do V4 by hand")
		task.wait(2)
	end, 0.1)

	-- ====================================================== DOJO BELTS
	tDr:Section("Dojo belts (White to Black)")
	local beltRow = tDr:Info("Belt task", "What the Dojo Trainer asked for")
	local beltAns = tDr:Info("Trainer answer", "Last answer from the Dojo Trainer remote")
	tDr:Toggle("DojoBelts", "Auto Dojo Belts", "Asks the Dojo Trainer for the next belt quest and turns on the farm that fits it (kills, sea creatures, Elite Pirates, sea events, volcano). Trade and fruit return quests need another player", false, nil, IC.star)
	tDr:Toggle("DojoSeaToo", "Allow Sea Farms For Belts", "Lets the belt helper turn on Auto Sea Events for the sea creature and sea event belts", true)
	tDr:Info("By hand", "Orange (trade with a player), Green (sail 5 min in danger 4+) and Blue (return a fruit to a player) cannot be done alone")
	local BELT = { guard = false, cur = nil, askAt = 0, flag = nil, flagWas = nil, since = 0 }
	local function dojoRemote()
		local m = RS:FindFirstChild("Modules")
		local n = m and m:FindFirstChild("Net")
		if not n then return nil end
		for _, c in ipairs(n:GetChildren()) do
			local l = string.lower(c.Name)
			if string.find(l, "dojo", 1, true) and c:IsA("RemoteFunction") then return c end
		end
		for _, c in ipairs(n:GetChildren()) do
			local l = string.lower(c.Name)
			if (string.find(l, "belt", 1, true) or string.find(l, "trainer", 1, true)) and c:IsA("RemoteFunction") then return c end
		end
	end
	local function classify(t)
		local l = string.lower(t)
		if string.find(l, "admittance", 1, true) or string.find(l, "20 npc", 1, true) or string.find(l, "defeat 20", 1, true) then return "kill", "FarmLevel" end
		if string.find(l, "water warrior", 1, true) or string.find(l, "sea creature", 1, true) then return "sea", "SeaOn" end
		if string.find(l, "hunt", 1, true) or string.find(l, "elite", 1, true) then return "elite", "Elite" end
		if string.find(l, "teitoku", 1, true) or string.find(l, "terrorshark", 1, true) or string.find(l, "rumbling", 1, true) then return "sea", "SeaOn" end
		if string.find(l, "ryu", 1, true) or string.find(l, "ittai", 1, true) or string.find(l, "volcano", 1, true) then return "volcano", "VulcFull" end
		if string.find(l, "diplomacy", 1, true) or string.find(l, "trade", 1, true) then return "manual", nil end
		if string.find(l, "horizon", 1, true) or string.find(l, "danger", 1, true) then return "manual", nil end
		if string.find(l, "saikeirei", 1, true) or string.find(l, "bow", 1, true) then return "manual", nil end
		return "unknown", nil
	end
	local function setFlag(flag)
		if BELT.flag == flag then return end
		if BELT.flag and BELT.flagWas == false then
			local c = Lib.Controls[BELT.flag]
			if c and c.Set then pcall(c.Set, false) else Flags[BELT.flag] = false end
		end
		BELT.flag, BELT.flagWas = nil, nil
		if flag then
			BELT.flagWas = Flags[flag] == true
			if not BELT.flagWas then
				local c = Lib.Controls[flag]
				if c and c.Set then pcall(c.Set, true) else Flags[flag] = true end
			end
			BELT.flag = flag
		end
	end
	task.spawn(function()
		while running() do
			task.wait(1)
			if not Flags.DojoBelts then
				if BELT.flag then setFlag(nil) end
			elseif os.clock() - BELT.askAt >= 20 then
				BELT.askAt = os.clock()
				local root = myRoot()
				local rf = dojoRemote()
				if not rf then
					beltAns.Set("No Dojo remote found in this game version", Lib.C.warn)
				else
					local text
					for _, ctx in ipairs({ "Check", "RequestQuest" }) do
						local ok, r = call(rf, { Context = ctx })
						if ok and type(r) == "table" and (r.Text or r.Message) then text = tostring(r.Text or r.Message) break end
						if ok and type(r) == "string" and r ~= "" then text = r break end
						beltAns.Set(rf.Name .. ": " .. tostring(ok) .. " / " .. tostring(r), Lib.C.dim)
					end
					if text then
						BELT.cur = text
						beltRow.Set(string.sub(text, 1, 80))
						local kind, flag = classify(text)
						if kind == "sea" and Flags.DojoSeaToo == false then flag = nil end
						if kind == "manual" then beltAns.Set("This belt needs another player: do it by hand", Lib.C.warn) end
						setFlag(flag)
					end
				end
				if root and (root.Position - TRAINER).Magnitude > 60 and not BELT.flag then
					E.Force = true
					E.Tp(CFrame.new(TRAINER + Vector3.new(0, 3, 0)))
					task.delay(4, function() E.Force = false end)
				end
			end
		end
	end)
end
-- ============================================================================
--  PIRATE RAID (Stack Farm)
-- ============================================================================
do
	local PR = { lastSeen = 0, hintAt = nil, backoff = 0, arrivedAt = nil, kills = 0 }
	local AREA = Vector3.new(-5543, 313, -2964)
	local CASTLE = CFrame.new(-5496, 313.8, -2841.5)
	local NAMES = {}
	for _, n in ipairs({ "Galley Pirate", "Galley Captain", "Raider", "Mercenary", "Vampire", "Zombie", "Snow Trooper", "Winter Warrior", "Lab Subordinate", "Horned Warrior", "Magma Ninja", "Lava Pirate", "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer", "Arctic Warrior", "Snow Lurker", "Sea Soldier", "Water Fighter" }) do NAMES[n] = true end
	local bad = setmetatable({}, { __mode = "k" })
	local track

	tStack:Section("Pirate Raid")
	tStack:Toggle("PirateRaid", "Auto Pirate Raid", "Third Sea: flies to the Castle on the Sea when the Pirate Raid starts and kills every raid enemy", false, nil, IC.swords)
	tStack:Toggle("PirateTank", "Kill Tank First", "The Tank enemy drops a fruit, so it is hit before the others", true, nil, IC.fruit)
	tStack:Slider("PirateWait", "Wait At The Castle (seconds)", "How long to wait for the raid enemies to load before giving up for 10 minutes", 60, 900, 300, 30)
	local prRow = tStack:Info("Pirate Raid", "What the raid farm is doing")

	local function generic(m)
		if not (m and m:IsA("Model")) then return false end
		local n = m.Name
		if n == "Oni2" or n == "rip_indra True Form" or string.find(n, "Boss", 1, true) or string.find(n, "Friend", 1, true) or string.find(n, "Wraith", 1, true) then return false end
		local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
		if not (h and r) or h.Health <= 0 then return false end
		return (r.Position - AREA).Magnitude < 1000
	end
	task.spawn(function()
		local pg = LP:WaitForChild("PlayerGui", 30)
		if not pg then return end
		local function hint(o)
			if o:IsA("TextLabel") then
				local ok, t = pcall(function() return string.lower(o.Text or "") end)
				if ok and t ~= "" and string.find(t, "pirate", 1, true) and (string.find(t, "raid", 1, true) or string.find(t, "attack", 1, true) or string.find(t, "castle", 1, true)) then
					PR.hintAt = os.clock()
				end
			end
		end
		pg.DescendantAdded:Connect(function(o)
			hint(o)
			if o:IsA("TextLabel") then o:GetPropertyChangedSignal("Text"):Connect(function() hint(o) end) end
		end)
	end)
	local function signal()
		if PR.hintAt and os.clock() - PR.hintAt < 180 then return true end
		for _, c in ipairs(RS:GetChildren()) do
			if generic(c) or NAMES[c.Name] then return true end
		end
		local en = WS:FindFirstChild("Enemies")
		if en then
			for _, c in ipairs(en:GetChildren()) do
				if NAMES[c.Name] then
					local r = c:FindFirstChild("HumanoidRootPart")
					if r and (r.Position - CASTLE.Position).Magnitude <= 2000 then return true end
				end
			end
		end
		return false
	end
	local function best(root)
		local en = WS:FindFirstChild("Enemies")
		if not en then return end
		local tankOn = Flags.PirateTank ~= false
		local b, bd, bt
		for _, m in ipairs(en:GetChildren()) do
			local tank = tankOn and string.find(string.lower(m.Name), "tank", 1, true) ~= nil
			if (tank or NAMES[m.Name] or generic(m)) and (bad[m] or 0) <= os.clock() then
				local h, r = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
				if h and r and h.Health > 0 then
					local d = (r.Position - root.Position).Magnitude
					if tank and not bt then b, bd, bt = m, d, true
					elseif tank == (bt or false) and (not bd or d < bd) then b, bd = m, d end
				end
			end
		end
		return b
	end
	E.HasWork.PirateRaid = function()
		if E.Sea ~= 3 then return false end
		if os.clock() < PR.backoff then return false end
		local root = myRoot()
		if root and best(root) then return true end
		return signal() or os.clock() - PR.lastSeen < 25
	end
	loop("PirateRaid", function()
		local root = myRoot()
		if not root then return end
		local m = best(root)
		if m then
			PR.lastSeen = os.clock()
			local hum, hrp = m:FindFirstChildOfClass("Humanoid"), m:FindFirstChild("HumanoidRootPart")
			if not track or track.m ~= m then track = { m = m, hp = hum.Health, since = os.clock() } end
			if hum.Health < track.hp - 0.01 then track.hp, track.since = hum.Health, os.clock() end
			if os.clock() - track.since > 15 then bad[m] = os.clock() + 45 track = nil return end
			prRow.Set("Killing " .. m.Name, Lib.C.warn)
			say("Pirate Raid: " .. m.Name)
			local p = hrp.Position
			E.BringAt(p)
			E.Kill(m, CFrame.lookAt(p + Vector3.new(0, Flags.Height or 15, 0), p))
			if hum.Health <= 0 then PR.kills = PR.kills + 1 end
			return
		end
		if os.clock() >= PR.backoff and signal() then
			if (root.Position - CASTLE.Position).Magnitude > 300 then
				PR.lastSeen = os.clock()
				PR.arrivedAt = nil
				prRow.Set("Flying to the Castle on the Sea", Lib.C.warn)
				say("Pirate Raid: flying to the castle")
				pcall(function() LP:RequestStreamAroundAsync(CASTLE.Position, 2) end)
				E.Tp(CASTLE * CFrame.new(0, 40, 0))
				return
			end
			PR.arrivedAt = PR.arrivedAt or os.clock()
			if os.clock() - PR.arrivedAt > (tonumber(Flags.PirateWait) or 300) then
				PR.backoff, PR.arrivedAt = os.clock() + 600, nil
			else
				PR.lastSeen = os.clock()
				prRow.Set("At the castle: waiting for enemies", Lib.C.dim)
				say("Pirate Raid: waiting for the enemies")
				return
			end
		end
		prRow.Set("Waiting for the next wave | kills " .. PR.kills, Lib.C.dim)
	end, 0.1)
end
-- ---- loading animation of the main UI -------------------------------------------
applyInterface()
applyLayout()
applyProfile()
Lib.SetTheme(Flags.Theme or "Moon")
Lib.SetFont(Flags.Font or "Gotham")
Lib.SetTextAdd(Flags.TextSize or 0)
Lib.SetUIScale(Flags.UIScale or 100)

local who = LP.DisplayName
pcall(function()
	local m = genv.MoonHub
	if type(m) == "table" and m.Name and m.Name ~= "" then who = m.Name end
end)

local loading = Lib.Loading("Moon Hub")
loading.step("Loading combat engine...", 0.25, 0.55)
Engine.StartCombat()
loading.step("Loading farm system...", 0.5, 0.55)
Engine.StartFarm()
loading.step("Building interface...", 0.75, 0.55)
Lib.Restyle(Lib.Gui)
loading.step("Applying your settings...", 0.92, 0.5)
loading.step("Welcome, " .. tostring(who) .. "!", 1, 0.55)
loading.finish()
Engine.Ready = true
do
	local runs = 0
	pcall(function()
		local f = "MoonHub_V2_runs.txt"
		if isfile and readfile and isfile(f) then runs = tonumber(readfile(f)) or 0 end
		runs = runs + 1
		if writefile then writefile(f, tostring(runs)) end
	end)
	if runs > 0 then
		task.delay(1.5, function() Lib.Notify("Moon Hub", "Executed " .. runs .. " time" .. (runs == 1 and "" or "s") .. " on this device", 5) end)
	end
end
Lib.Notify("Moon Hub " .. Lib.Version, "Loaded. Press " .. tostring(Lib.MenuKey) .. " to hide or show the menu.", 5)
