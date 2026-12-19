--[[ Made by Stizzyyy · https://rscripts.net/@Stizzyyy
     My scripts are ALWAYS free and keyless.
     If you find my features or code behind a key system, it's a stolen re-upload, not mine. ]]
local CHANGELOG = {
	{"2026-12-09", "Extras: automatic reconnect after connection loss or timeout, with saved settings and five delayed retries."}, -- newest first; add a line for every change, it shows in the menu under Extras > Changelog
	{"2026-12-08", "Reloading after a teleport now always picks up the newest version (it could reuse an older cached copy)."},
	{"2026-12-06", "Released."},
}
local function set3d(on) -- 3D off: Roblox shows white behind the menu, so lay a black screen under it
	local RunS3 = game:GetService("RunService") pcall(RunS3.Set3dRenderingEnabled, RunS3, on)
	local G = getgenv and getgenv() or _G
	if on then if G.StizzyyyBlack then pcall(G.StizzyyyBlack.Destroy, G.StizzyyyBlack) G.StizzyyyBlack = nil end return end
	if G.StizzyyyBlack and G.StizzyyyBlack.Parent then return end
	pcall(function()
		local ok, root = pcall(function() return gethui and gethui() end)
		local sg = Instance.new("ScreenGui") sg.Name = "StizzyyyBlack" sg.IgnoreGuiInset = true sg.ResetOnSpawn = false sg.DisplayOrder = -1
		local f = Instance.new("Frame") f.Size = UDim2.fromScale(1, 1) f.BackgroundColor3 = Color3.new(0, 0, 0) f.BorderSizePixel = 0 f.Parent = sg
		sg.Parent = ok and root or game:GetService("CoreGui") G.StizzyyyBlack = sg
	end)
end
-- Stizzyyy Discord card: the hub loads once the player picks Copy invite / No thanks / X (never breaks the hub)
do
	local done = true
	pcall(function()
		local G = getgenv and getgenv() or _G
		if G.StizzyyyPromoShown then return end
		G.StizzyyyPromoShown = true
		local FILE = "StizzyyyDiscord.txt" -- asked recently? skip, so server hops and auto-reloads don't stop on it
		local okr, last = pcall(function() return isfile(FILE) and tonumber(readfile(FILE)) end)
		if okr and last and os.time() - last < 6 * 3600 then return end
		local INVITE = "https://discord.gg/X79eN3ekY8"
		local TS = game:GetService("TweenService")
		local ok, root = pcall(function() return gethui and gethui() end)
		if not (ok and root) then root = game:GetService("CoreGui") end
		local function new(c, p, par) local i = Instance.new(c) for k, v in pairs(p) do i[k] = v end i.Parent = par return i end
		local function tw(o, t, p, s) local x = TS:Create(o, TweenInfo.new(t, s or Enum.EasingStyle.Quint, Enum.EasingDirection.Out), p) x:Play() return x end
		local BLURPLE = Color3.fromRGB(88, 101, 242)
		local sg = new("ScreenGui", {Name = "StizzyyyDiscord", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1e4, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, root)
		local card = new("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(380, 122), BackgroundColor3 = Color3.fromRGB(18, 18, 24), BackgroundTransparency = 0.12, ClipsDescendants = true}, sg)
		new("UICorner", {CornerRadius = UDim.new(0, 14)}, card)
		local scale = new("UIScale", {Scale = 0}, card)
		local stroke = new("UIStroke", {Thickness = 1.5, Color = Color3.new(1, 1, 1), Transparency = 0.2}, card)
		local sgrad = new("UIGradient", {Color = ColorSequence.new({ColorSequenceKeypoint.new(0, BLURPLE), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(235, 69, 158)), ColorSequenceKeypoint.new(1, BLURPLE)})}, stroke)
		local shine = new("Frame", {Size = UDim2.new(0, 60, 2, 0), Position = UDim2.new(0, -80, -0.5, 0), Rotation = 20, BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.88, BorderSizePixel = 0, ZIndex = 5}, card)
		local icon = new("Frame", {Position = UDim2.fromOffset(16, 18), Size = UDim2.fromOffset(52, 52), BackgroundColor3 = BLURPLE}, card)
		new("UICorner", {CornerRadius = UDim.new(0, 14)}, icon)
		new("TextLabel", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "💬", TextSize = 26, Font = Enum.Font.GothamBold, TextColor3 = Color3.new(1, 1, 1)}, icon)
		new("TextLabel", {Position = UDim2.fromOffset(82, 14), Size = UDim2.new(1, -120, 0, 22), BackgroundTransparency = 1, Text = "Join Stizzyyy's Discord", TextXAlignment = Enum.TextXAlignment.Left, Font = Enum.Font.GothamBold, TextSize = 17, TextColor3 = Color3.new(1, 1, 1)}, card)
		new("TextLabel", {Position = UDim2.fromOffset(82, 36), Size = UDim2.new(1, -96, 0, 18), BackgroundTransparency = 1, Text = "Quicker and early access to my scripts", TextXAlignment = Enum.TextXAlignment.Left, Font = Enum.Font.Gotham, TextSize = 13, TextColor3 = Color3.fromRGB(190, 190, 205)}, card)
		new("TextLabel", {Position = UDim2.fromOffset(82, 54), Size = UDim2.new(1, -96, 0, 16), BackgroundTransparency = 1, Text = "discord.gg/X79eN3ekY8", TextXAlignment = Enum.TextXAlignment.Left, Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = Color3.fromRGB(150, 150, 170)}, card)
		local yes = new("TextButton", {Position = UDim2.fromOffset(82, 82), Size = UDim2.fromOffset(130, 28), BackgroundColor3 = BLURPLE, Text = "Copy invite", Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = Color3.new(1, 1, 1)}, card)
		new("UICorner", {CornerRadius = UDim.new(1, 0)}, yes)
		local no = new("TextButton", {Position = UDim2.fromOffset(222, 82), Size = UDim2.fromOffset(100, 28), BackgroundColor3 = Color3.fromRGB(45, 45, 56), Text = "No thanks", Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = Color3.fromRGB(200, 200, 212)}, card)
		new("UICorner", {CornerRadius = UDim.new(1, 0)}, no)
		local close = new("TextButton", {Position = UDim2.new(1, -30, 0, 8), Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 1, Text = "✕", Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = Color3.fromRGB(160, 160, 175)}, card)
		local alive = true
		local function finish()
			if not alive then return end alive = false
			pcall(writefile, FILE, tostring(os.time()))
			tw(scale, 0.35, {Scale = 0}, Enum.EasingStyle.Back).Completed:Wait()
			sg:Destroy() done = true
		end
		yes.MouseButton1Click:Connect(function()
			if not alive then return end
			local copied = pcall(function() (setclipboard or toclipboard)(INVITE) end)
			yes.Text = copied and "Copied! ✓" or "Link above ↑"
			tw(yes, 0.15, {Size = UDim2.fromOffset(138, 30)}) task.wait(0.15) tw(yes, 0.2, {Size = UDim2.fromOffset(130, 28)})
			task.wait(0.9) finish()
		end)
		no.MouseButton1Click:Connect(function() task.spawn(finish) end)
		close.MouseButton1Click:Connect(function() task.spawn(finish) end)
		done = false -- only now (everything is built and wired), so a broken card can never hold the hub
		tw(scale, 0.6, {Scale = 1}, Enum.EasingStyle.Back) -- pop in, centre of the screen
		task.spawn(function() -- moving gradient border, shine sweep, breathing button
			local t0 = os.clock()
			while alive and sg.Parent do
				local t = os.clock() - t0
				sgrad.Rotation = (t * 90) % 360
				shine.Position = UDim2.new(0, -80 + ((t * 260) % 620), -0.5, 0)
				icon.Rotation = math.sin(t * 3) * 6
				yes.BackgroundColor3 = BLURPLE:Lerp(Color3.fromRGB(120, 132, 255), (math.sin(t * 4) + 1) / 2)
				task.wait()
			end
		end)
	end)
	while not done do task.wait(0.1) end
end
--[[ Anime Pixel Legends Hub — PC + mobile
     RightShift = show/hide menu · F6 = pause everything
     Mode queue (story, raid, boss rush, elemental rush, world boss, guild boss, secret boss, arena, dungeon),
     auto summon with gem protection, best team, levels, awakening, gear, crests, pets, ramen, guild, tavern, rewards, Extras. ]]

if game.GameId ~= 10774764208 then return end -- Anime Pixel Legends only
if not game:IsLoaded() then game.Loaded:Wait() end
local G = getgenv()
if G.HAPL and G.HAPL.Unload then pcall(G.HAPL.Unload) end
local H = {conns = {}, insts = {}, alive = true, paused = false, queued = false}
G.HAPL = H
print("[Anime Pixel Legends Hub] by Stizzyyy · always free & keyless · rscripts.net/@Stizzyyy | Release stz-6e7dae4d513f095d | Author stz-auth-v1")
function H.Unload() H.alive = false for _, c in ipairs(H.conns) do pcall(c.Disconnect, c) end for _, i in ipairs(H.insts) do pcall(i.Destroy, i) end end -- replaced once fully loaded

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local Http = game:GetService("HttpService")
local RS = game:GetService("ReplicatedStorage")
local RunS = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
while not Players.LocalPlayer do task.wait() end
local LP = Players.LocalPlayer
local okHui, HUI = pcall(function() return gethui and gethui() end)
if not (okHui and HUI) then HUI = game:GetService("CoreGui") end

local function conn(sig, f) local c = sig:Connect(function(...) pcall(f, ...) end) H.conns[#H.conns + 1] = c return c end
local function inst(cls, p, parent) local i = Instance.new(cls) for k, v in pairs(p or {}) do i[k] = v end if parent then i.Parent = parent end return i end
local function loop(dt, f) task.spawn(function() while H.alive do if not H.paused then pcall(f) end task.wait(type(dt) == "function" and dt() or dt) end end) end

----------------------------------------------------------------- settings (auto-saved)
local S = {
	-- play
	AutoSpecials = false, SpeedPick = "Fastest unlocked", WaveReset = 0, LowFx = false, GearAb = false,
	Queue = false, Order = "WorldBoss,GuildBoss,BossRush,Raid,ElemRush,Arena,Dungeon,Story",
	Story = "Off", StoryDiff = "Auto", StoryStage = 1, PowerGate = 80,
	Retry = true, RestAfter = 3, RestMins = 10,
	Revive = false, ReviveKeep = 0, ReviveMax = 5,
	-- bosses
	Raid = false, RaidBoss = "First unlocked", RaidDiff = "NORMAL",
	Rush = false, RushPick = "First", RushBank = 0,
	Elem = false, ElemBoss = "Any",
	WB = false, GBoss = false, SecretFight = false, SecretPower = true,
	Arena = false, ArenaMax = 110,
	Dungeon = false, DungeonDiff = 1,
	-- summon
	Summon = false, Banner = "Standard", Tier = "Normal", Batch = 10, GemReserve = 5000, SummonMax = 0, StopMythic = true, Want = "",
	FreeSummon = false, SkipAnim = false, GemCap = 0,
	-- heroes
	BestTeam = false, TeamMode = "Meta (2 front, healer, damage)", SwapLevel = 0,
	AutoLevel = false, LevelWho = "Team", TargetLevel = 0, LevelOrder = "Lowest first",
	Awaken = false, Dupes = false, Medals = false, Bond = false, Skill = false, SkillPath = "Branch 1 first",
	ScrollKeep = 0,
	-- gear
	EquipGear = false, UpgradeGear = false, UpgradeMin = 1, Reforge = false, ReforgeTier = 3, Salvage = false, SalvageMax = 1, OreKeep = 0,
	Crests = false, CrestRarity = 3, CrestKeep = 0,
	-- pets
	Hatch = false, EggKeep = 0, HatchBatch = 1, Beast = false, EquipPet = false, Fuse = false, SellPets = false, KeepPets = 2, KeepShiny = true,
	-- ramen
	Cook = false, Meal = "", MealKeep = 1, Eat = false,
	-- guild + tavern
	GuildDaily = false, Donate = 0, GuildClaims = false, GuildShop = false, GuildShopItems = "ekey,scroll,ore,crest,egg", TokenKeep = 0,
	JoinGuild = false, GuildId = "", Tavern = false, TavernMax = 24, ProtectTeam = true,
	-- rewards
	Claims = false, LootBags = false, Codes = "", ArenaShop = false, ArenaShopItems = "gems,scroll,crest,egg,mtoken", Gifts = false, Tutorial = false,
	-- extras
	Panel = true, Notify = true, AntiAFK = true, ReloadTP = true, No3D = false,
}
local CFG = "AnimePixelLegendsHub.json"
pcall(function() local t = Http:JSONDecode(readfile(CFG)) for k, v in pairs(t) do if S[k] ~= nil and type(v) == type(S[k]) then S[k] = v end end end)
H.S = S
local function save() pcall(function() writefile(CFG, Http:JSONEncode(S)) end) end
local function side(fn, ...) -- game module calls run in a throwaway thread: they can strip executor capabilities from the caller
	local res
	task.spawn(function(...) res = table.pack(pcall(fn, ...)) end, ...)
	local t0 = os.clock()
	while not res do if os.clock() - t0 > 10 then return nil end task.wait() end
	if not res[1] then return nil end
	return table.unpack(res, 2, res.n)
end

----------------------------------------------------------------- UI library (glass) · themes are shared by every Stizzyyy hub
-- dark glassmorphism window + soft glass cards + liquid glass pills
-- C keeps the same keys the hubs already use (clay = primary accent); C.accent2 = secondary accent
local C = {}
local PRESETS = {
	{name = "Claude Glass",   bg = "141311", side = "1E1C1A", card = "2A2724", stroke = "4A453F", text = "F2EEE6", muted = "9A948A", primary = "D97757", secondary = "F2B880"},
	{name = "ChatGPT / Codex", bg = "0D0D0D", side = "171717", card = "212121", stroke = "3A3A3A", text = "ECECEC", muted = "8E8EA0", primary = "10A37F", secondary = "74AA9C"},
	{name = "Solara",         bg = "0E0B16", side = "161224", card = "201A33", stroke = "3B3157", text = "F1EEFA", muted = "A39BBF", primary = "9D5CFF", secondary = "5B8CFF"},
	{name = "Discord",        bg = "1E1F22", side = "2B2D31", card = "313338", stroke = "45474E", text = "F2F3F5", muted = "B5BAC1", primary = "5865F2", secondary = "EB459E"},
	{name = "Netflix",        bg = "0B0B0B", side = "141414", card = "1F1F1F", stroke = "363636", text = "FFFFFF", muted = "B3B3B3", primary = "E50914", secondary = "B81D24"},
	{name = "Grok",           bg = "000000", side = "0A0A0A", card = "151515", stroke = "2F2F2F", text = "FFFFFF", muted = "8B8B8B", primary = "E7E9EA", secondary = "6E6E6E"},
}
local THEME_FILE = "StizzyyyUI.json"
local TH = {preset = "Claude Glass", glass = 20}
pcall(function() local t = Http:JSONDecode(readfile(THEME_FILE)) for k, v in pairs(t) do TH[k] = v end end)
TH.glass = math.clamp(tonumber(TH.glass) or 20, 20, 45) -- below 20% the glass loses its depth
local function presetOf(n) for _, p in ipairs(PRESETS) do if p.name == n then return p end end return PRESETS[1] end
local function hex(h) local ok, c = pcall(Color3.fromHex, tostring(h or "")) return ok and c or nil end
local function loadTheme()
	local p = presetOf(TH.preset)
	for _, k in ipairs({"bg", "side", "card", "stroke", "text", "muted"}) do C[k] = hex(p[k]) end
	C.clay = hex(TH.primary) or hex(p.primary)
	C.accent2 = hex(TH.secondary) or hex(p.secondary)
	C.primary, C.secondary = C.clay, C.accent2
end
loadTheme()
local WHITE = Color3.new(1, 1, 1)
local function face(w) return Font.new("rbxasset://fonts/families/Montserrat.json", w or Enum.FontWeight.Regular) end
local MED, SEMI, BOLD = Enum.FontWeight.Medium, Enum.FontWeight.SemiBold, Enum.FontWeight.Bold

-- every themed property is registered, so switching theme recolours the whole menu live
local themed, painters = {}, {}
local function th(i, prop, role) themed[#themed + 1] = {i, prop, role} i[prop] = C[role] return i end
local function painter(f) painters[#painters + 1] = f f() return f end
local grads = {}
local function accentGrad(parent, rot)
	local g = inst("UIGradient", {Rotation = rot or 0, Color = ColorSequence.new(C.clay, C.accent2)}, parent)
	grads[#grads + 1] = g
	return g
end
local glassParts = {} -- {instance, extra transparency}
local function glassy(i, extra) glassParts[#glassParts + 1] = {i, extra or 0} i.BackgroundTransparency = math.clamp(TH.glass / 100 + (extra or 0), 0, 0.95) return i end

local Gui = inst("ScreenGui", {Name = "HPUI" .. math.random(1e5, 1e6), ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 50}, HUI)
H.insts[#H.insts + 1] = Gui
local function corner(p, r) inst("UICorner", {CornerRadius = r == "pill" and UDim.new(1, 0) or UDim.new(0, r or 8)}, p) end
local function stroke(p, c)
	local s = inst("UIStroke", {Color = c or C.stroke, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0.25}, p)
	if not c then themed[#themed + 1] = {s, "Color", "stroke"} end
	return s
end
-- dark glass edge: one thin, even, light outline
local function rim(p, t)
	return inst("UIStroke", {Color = WHITE, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = t or 0.8}, p)
end
-- liquid glass: clear pill, light gathering at both rounded ends, and a crisp highlight line along the inside top edge
local function liquid(p, strong)
	p.BackgroundColor3 = WHITE
	glassy(p, strong and 0.74 or 0.82)
	local s = inst("UIStroke", {Color = WHITE, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0}, p)
	inst("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(0.2, 0.72), NumberSequenceKeypoint.new(0.5, 0.86),
		NumberSequenceKeypoint.new(0.8, 0.72), NumberSequenceKeypoint.new(1, 0.3)})}, s)
	-- a soft vertical sheen: the top of the glass catches more light than the bottom
	local sheen = inst("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0.45)})}, p)
	local shine = inst("Frame", {BackgroundColor3 = WHITE, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 1), Size = UDim2.new(1, -18, 0, 1), BackgroundTransparency = 0.45, ZIndex = p.ZIndex}, p)
	inst("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.3), NumberSequenceKeypoint.new(0.7, 0.3), NumberSequenceKeypoint.new(1, 1)})}, shine)
	return s, shine, sheen
end
-- motion helpers
local function tween(i, t, props, style, dir) local tw = TS:Create(i, TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props) tw:Play() return tw end
local function pressable(b)
	local sc = inst("UIScale", {}, b)
	b.MouseButton1Down:Connect(function() tween(sc, 0.08, {Scale = 0.96}) end)
	b.MouseButton1Up:Connect(function() tween(sc, 0.25, {Scale = 1}, Enum.EasingStyle.Back) end)
	b.MouseLeave:Connect(function() tween(sc, 0.2, {Scale = 1}) end)
end
-- thin line that fades out at both ends (the dividers in the dark glass panel)
local function divider(parent, pos, size, vertical)
	local d = inst("Frame", {BackgroundColor3 = WHITE, BorderSizePixel = 0, Position = pos, Size = size, BackgroundTransparency = 0.55}, parent)
	inst("UIGradient", {Rotation = vertical and 90 or 0, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.35), NumberSequenceKeypoint.new(1, 1)})}, d)
	return d
end
local function dragify(handle, frame)
	local drag, start, pos
	handle.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag, start, pos = true, i.Position, frame.Position end
	end)
	conn(UIS.InputChanged, function(i)
		if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - start
			frame.Position = UDim2.new(pos.X.Scale, pos.X.Offset + d.X, pos.Y.Scale, pos.Y.Offset + d.Y)
		end
	end)
	conn(UIS.InputEnded, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end end)
end

----------------------------------------------------------------- window (dark glassmorphism)
local Win = inst("Frame", {Size = UDim2.fromOffset(620, 430), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BorderSizePixel = 0, Active = true, BackgroundColor3 = WHITE}, Gui)
glassy(Win)
corner(Win, 12) rim(Win, 0.72)
-- smoked glass: a lighter grey at the top fading to near black at the bottom
local winGrad = inst("UIGradient", {Rotation = 90}, Win)
painter(function() winGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, C.bg:Lerp(WHITE, 0.2)), ColorSequenceKeypoint.new(0.45, C.bg:Lerp(WHITE, 0.07)), ColorSequenceKeypoint.new(1, C.bg)}) end)
-- soft drop shadow so the panel floats (a sibling behind the window that follows it)
local Shadow = inst("ImageLabel", {Image = "rbxassetid://6015897843", ImageColor3 = Color3.new(0, 0, 0), ImageTransparency = 0.78, BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Slice,
	SliceCenter = Rect.new(49, 49, 450, 450), ZIndex = 0}, Gui)
do
local function syncShadow()
	Shadow.Visible = Win.Visible
	Shadow.Position = UDim2.fromOffset(Win.AbsolutePosition.X - 22, Win.A
