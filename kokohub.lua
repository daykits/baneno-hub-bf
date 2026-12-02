local function geniter(f, s, c)
	if type(f) ~= "function" then
		local mt = getmetatable(f)

		if type(mt) == "table" and mt.__iter then
			f, s, c = mt.__iter(f)
		elseif type(f) == "table" then
			f, s, c = next, f, nil
		end
	end

	return function()
		local r = table.pack(f(s, c))

		if r[1] == nil then
			return false
		end

		c = r[1]

		return true, table.unpack(r, 1, r.n)
	end
end

loadstring(game:HttpGet("https://raw.githubusercontent.com/daykits/baneno-hub-bf/refs/heads/main/lib%20koko"))()

local lib = loadstring(game:HttpGet("https://raw.githubusercontent.com/daykits/daykits-website/refs/heads/main/kokoui.luau"))()
local v5 = lib:CreateWindow({
	Title = "ai hoi Hub",
	Subtitle = "by DEOBT",
	Image = "rbxassetid://98702882919451"
})
local t1 = {
	Info = v5:AddTab("Info And Status"),
	Main = v5:AddTab("Farming"),
	Settings = v5:AddTab("Setting"),
	Fish = v5:AddTab("Fishing"),
	Quests = v5:AddTab("Quest And Item"),
	SeaEvent = v5:AddTab("Sea Event"),
	Race = v5:AddTab("Mirage And Race"),
	Prehistoric = v5:AddTab("Volcano Event"),
	Esp = v5:AddTab("Stats And Esp"),
	Raids = v5:AddTab("Fruit And Raid"),
	Combat = v5:AddTab("Local Player"),
	Travel = v5:AddTab("Teleport"),
	Shop = v5:AddTab("Shopping"),
	Misc = v5:AddTab("Miscellaneous")
}

lib.ToggleUI()

local Info = t1.Info
local v8 = Info:AddLeftGroupbox("Time Zone"):AddLabel("")

UpdateOS = function()
	local v9 = os.date("*t")
	local v10 = v9.hour % 24
	local v11 = string.format("%02i:%02i:%02i %s", (v10 - 1) % 12 + 1, v9.min, v9.sec, v10 < 12 and "AM" or "PM")
	local v12 = string.format("%02d/%02d/%04d", v9.day, v9.month, v9.year)
	local LocalizationService = game:GetService("LocalizationService")
	local LocalPlayer = game:GetService("Players").LocalPlayer
	local countryRegionCode

	if getgenv().countryRegionCode then
		countryRegionCode = getgenv().countryRegionCode
	else
		local ok

		ok, countryRegionCode = pcall(function()
			return LocalizationService:GetCountryRegionForPlayerAsync(LocalPlayer)
		end)

		if ok then
			getgenv().countryRegionCode = countryRegionCode
		else
			getgenv().countryRegionCode = "Unknown"
		end
	end

	v8:SetText(v12 .. " - " .. v11 .. " [ " .. countryRegionCode .. " ]")
end
spawn(function()
	while true do
		UpdateOS()
		wait(1)
	end
end)

local v17 = t1.Info:AddLeftGroupbox("Game Time"):AddLabel("")

UpdateGameTime = function()
	local v18 = math.floor(workspace.DistributedGameTime + 0.5)

	v17:SetText(math.floor(v18 / 3600) % 24 .. " Hour (h) " .. math.floor(v18 / 60) % 60 .. " Minute (m) " .. math.floor(v18 / 1) % 60 .. " Second (s)")
end
spawn(function()
	while true do
		UpdateGameTime()
		wait(1)
	end
end)

do
	local v19 = t1.Info:AddLeftGroupbox("Mirage Island"):AddLabel("Status: ")
	local s1 = ""

	spawn(function()
		pcall(function()
			while true do
				wait(1)

				local status = game.Workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") ~= nil and "✅" or "❌"

				if status ~= s1 then
					v19:SetText("Status: " .. status)
					s1 = status
				end
			end
		end)
	end)
end

do
	local v22 = t1.Info:AddLeftGroupbox("Kitsune Island"):AddLabel("Status: ")
	local s2 = ""

	spawn(function()
		while task.wait(1) do
			local status = game:GetService("Workspace").Map:FindFirstChild("KitsuneIsland") and "✅" or "❌"

			if status ~= s2 then
				v22:SetText("Status: " .. status)
				s2 = status
			end
		end
	end)
end

do
	local v25 = t1.Info:AddLeftGroupbox("Prehistoric Island"):AddLabel("Status: ")
	local s3 = ""

	task.spawn(function()
		while task.wait(1) do
			local status = game.Workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island") and "✅" or "❌"

			if status ~= s3 then
				v25:SetText("Status: " .. status)
				s3 = status
			end
		end
	end)
end

do
	local v28 = t1.Info:AddLeftGroupbox("Frozen Dimension"):AddLabel("Status: ")
	local s4 = ""

	spawn(function()
		while wait(1) do
			local status = game.Workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") and "✅" or "❌"

			if status ~= s4 then
				v28:SetText("Status: " .. status)
				s4 = status
			end
		end
	end)
end

do
	local v31 = t1.Info:AddLeftGroupbox("Cake Prince Status"):AddLabel("")

	spawn(function()
		while wait(1) do
			local ok, result = pcall(function()
				return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CakePrinceSpawner")
			end)
			local s5 = "Cake Prince: ✅"

			if ok then
				if type(result) == "string" and string.len(result) >= 86 then
					s5 = "Killed: " .. string.sub(result, 39, 41)
				end
			end

			v31:SetText(s5)
		end
	end)
end

do
	local v35 = t1.Info:AddLeftGroupbox("Rip Indra"):AddLabel("Status: ")
	local s6 = ""

	spawn(function()
		while wait(1) do
			local status = (game:GetService("ReplicatedStorage"):FindFirstChild("rip_indra True Form") or game:GetService("Workspace").Enemies:FindFirstChild("rip_indra")) and "✅" or "❌"

			if status ~= s6 then
				v35:SetText("Status: " .. status)
				s6 = status
			end
		end
	end)
end

do
	local v38 = t1.Info:AddLeftGroupbox("Dough King"):AddLabel("Status: ")
	local s7 = ""

	spawn(function()
		while wait(1) do
			local status = (game:GetService("ReplicatedStorage"):FindFirstChild("Dough King") or game:GetService("Workspace").Enemies:FindFirstChild("Dough King")) and "✅" or "❌"

			if status ~= s7 then
				v38:SetText("Status: " .. status)
				s7 = status
			end
		end
	end)
end

local v41 = t1.Info:AddLeftGroupbox("Full Moon"):AddLabel("")

task.spawn(function()
	while task.wait(1) do
		local Sky = game:GetService("Lighting"):FindFirstChildOfClass("Sky") or game:GetService("Lighting"):FindFirstChild("Sky")
		local MoonTextureId = Sky and Sky.MoonTextureId or ""
		local s8 = "Moon: 0/5"

		if MoonTextureId == "http://www.roblox.com/asset/?id=9709149431" then
			s8 = "Moon: 5/5 (Full Moon) ✅"
		elseif MoonTextureId == "http://www.roblox.com/asset/?id=9709149052" then
			s8 = "Moon: 4/5"
		elseif MoonTextureId == "http://www.roblox.com/asset/?id=9709143733" then
			s8 = "Moon: 3/5"
		elseif MoonTextureId == "http://www.roblox.com/asset/?id=9709150401" then
			s8 = "Moon: 2/5"
		elseif MoonTextureId == "http://www.roblox.com/asset/?id=9709149680" then
			s8 = "Moon: 1/5"
		end

		v41:SetText(s8)
	end
end)

do
	local v45 = t1.Info:AddLeftGroupbox("Legendary Sword"):AddLabel("Status: ")

	spawn(function()
		while wait(5) do
			pcall(function()
				local t2 = {}

				for _, v in ipairs({
					"Shizu",
					"Saishi",
					"Oroshi"
				}) do
					if GetWP(v) then
						table.insert(t2, v .. " ✅")
					end
				end

				local v49 = v45
				local SetText = v45.SetText
				local v51 = #t2 > 0 and table.concat(t2, ", ")

				SetText(v49, v51 or "Not Found")
			end)
		end
	end)
end

local v52 = t1.Info:AddLeftGroupbox("Bone"):AddLabel("")

spawn(function()
	while wait(1) do
		pcall(function()
			local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")

			v52:SetText("You Have: " .. tostring(response) .. " Bones")
		end)
	end
end)
GRP_Main_Select_Weapon = t1.Main:AddLeftGroupbox("Select Weapon")
WeaponDropdown = GRP_Main_Select_Weapon:AddDropdown("Select_Weapon", {
	Text = "Select Weapon",
	Values = {
		"Melee",
		"Sword",
		"Blox Fruit",
		"Gun"
	},
	Default = "Melee",
	Callback = function(p1)
		_G.ChooseWP = p1
	end
})
GRP_Main_Farming = t1.Main:AddLeftGroupbox("Farming")

do
	FarmLevel = GRP_Main_Farming:AddToggle("Auto_Farm_Level", {
		Text = "Auto Farm Level",
		Default = false,
		Callback = function(p2)
			_G.Level = p2

			if not p2 then
			end
		end
	})
end

ClosetMons = GRP_Main_Farming:AddToggle("Auto_Farm_Nearest", {
	Text = "Auto Farm Nearest",
	Default = false,
	Callback = function(p3)
		_G.AutoFarmNear = p3
	end
})

do
	FactoryRaids = GRP_Main_Farming:AddToggle("Auto_Factory_Raid", {
		Text = "Auto Factory Raid",
		Default = false,
		Callback = function(p4)
			_G.AutoFactory = p4
		end
	})
end

CastleRaids = GRP_Main_Farming:AddToggle("Auto_Pirate_Raid", {
	Text = "Auto Pirate Raid",
	Default = false,
	Callback = function(p5)
		_G.AutoRaidCastle = p5
	end
})
Ecto = GRP_Main_Farming:AddToggle("Auto_Farm_Ectoplasm", {
	Text = "Auto Farm Ectoplasm",
	Default = false,
	Callback = function(p6)
		_G.AutoEctoplasm = p6
	end
})
GRP_Main_Chest = t1.Main:AddLeftGroupbox("Chest")
ChestTW = GRP_Main_Chest:AddToggle("Auto_Farm_Chest", {
	Text = "Auto Farm Chest",
	Default = false,
	Callback = function(p7)
		_G.AutoFarmChest = p7
	end
})
ChestBP = GRP_Main_Chest:AddToggle("Auto_Chest_Bypass", {
	Text = "Auto Chest Bypass",
	Default = false,
	Callback = function(p8)
		_G.AutoChestBP = p8

		if p8 then
			local LocalPlayer = game:GetService("Players").LocalPlayer
			local u55 = false
			local t3 = {}
			local u57 = true

			local function v58()
				if not LocalPlayer.Character then
					LocalPlayer.CharacterAdded:Wait()
				end

				LocalPlayer.Character:WaitForChild("HumanoidRootPart")

				return LocalPlayer.Character
			end
			local function v59()
				if u57 then
					u57 = false

					for _, descendant in pairs(game:GetDescendants()) do
						if descendant.Name:find("Chest") and descendant.ClassName == "Part" then
							table.insert(t3, descendant)
						end
					end
				end

				local t4 = {}

				for _, v in pairs(t3) do
					if v:FindFirstChild("TouchInterest") then
						table.insert(t4, v)
					end
				end

				local LowerTorso = v58().LowerTorso

				table.sort(t4, function(p9, p10)
					return (LowerTorso.Position - p9.Position).Magnitude < (LowerTorso.Position - p10.Position).Magnitude
				end)

				return t4
			end
			local function v66()
				if u55 then
					return
				end

				u55 = true
				task.spawn(function()
					while _G.AutoChestBP and LocalPlayer.Character and LocalPlayer.Character.Parent do
						local v67 = v59()

						if #v67 > 0 then
							v58().HumanoidRootPart.CFrame = v67[1].CFrame
						end

						task.wait(0.1)
					end

					u55 = false
				end)
			end

			LocalPlayer.CharacterAdded:Connect(function()
				v58()
				task.wait(0.5)

				if _G.AutoChestBP then
					v66()
				end
			end)
			v66()
		end
	end
})

do
	StopI = GRP_Main_Chest:AddToggle("Stop_Items", {
		Text = "Stop Items",
		Default = true,
		Callback = function(p11)
			_G.StopWhenChalice = p11
		end
	})
end

GRP_Main_Collect_Berry = t1.Main:AddLeftGroupbox("Collect Berry")
Berry = GRP_Main_Collect_Berry:AddToggle("Auto_Farm_Berry", {
	Text = "Auto Farm Berry",
	Default = false,
	Callback = function(p12)
		_G.AutoBerry = p12
	end
})

do
	BerryH = GRP_Main_Collect_Berry:AddToggle("Auto_Farm_Berry_+_Hop", {
		Text = "Auto Farm Berry + Hop",
		Default = false,
		Callback = function(p13)
			_G.AutoBerryH = p13
		end
	})
end

GRP_Main_Farm_Mob = t1.Main:AddLeftGroupbox("Farm Mob")

do
	local function v68()
		if Core and Core.GetMobs then
			return Core.GetMobs()
		end

		if getgenv().GetMobs then
			return getgenv().GetMobs()
		end

		local t5 = {}
		local IslandData_ = getgenv().IslandData or IslandData or Core and Core.Island

		if not IslandData_ then
			IslandData_ = World1 and (getgenv().Sea1_Islands or Sea1_Islands) or World2 and (getgenv().Sea2_Islands or Sea2_Islands) or World3 and (getgenv().Sea3_Islands or Sea3_Islands)
		end

		if IslandData_ then
			for _, v in pairs(IslandData_) do
				if v.Mobs then
					for _, mob in ipairs(v.Mobs) do
						if not table.find(t5, mob) then
							table.insert(t5, mob)
						end
					end
				end
			end

			table.sort(t5)
		end

		return t5
	end

	local v75 = v68()

	if #v75 == 0 then
		v75 = { "Bandit" }
	end

	GRP_Main_Farm_Mob:AddDropdown("Select_Mob", {
		Text = "Select Mob",
		Values = v75,
		Default = 1,
		Callback = function(p14)
			getgenv().SelectMob = p14
		end
	})
end

GRP_Main_Farm_Mob:AddToggle("Auto_Kill_Mob", {
	Text = "Auto Kill Mob",
	Default = false,
	Callback = function(p15)
		_G.AutoKillMob = p15
	end
})
GRP_Main_Farm_All_Island = t1.Main:AddLeftGroupbox("Farm All Island")

do
	local function v76()
		local t6 = {}
		local IslandData_ = getgenv().IslandData or IslandData or Core and Core.Island

		if not IslandData_ then
			IslandData_ = World1 and (getgenv().Sea1_Islands or Sea1_Islands) or World2 and (getgenv().Sea2_Islands or Sea2_Islands) or World3 and (getgenv().Sea3_Islands or Sea3_Islands)
		end

		if IslandData_ then
			for k in pairs(IslandData_) do
				table.insert(t6, k)
			end

			table.sort(t6)
		end

		return t6
	end

	local v80 = v76()

	if #v80 == 0 then
		v80 = { "Pirates" }
	end

	GRP_Main_Farm_All_Island:AddDropdown("Select_Island", {
		Text = "Select Island",
		Values = v80,
		Default = 1,
		Callback = function(p16)
			_G.SelectIsland = p16
		end
	})
end

GRP_Main_Farm_All_Island:AddToggle("Auto_Farm_All_Island", {
	Text = "Auto Farm All Island",
	Default = false,
	Callback = function(p17)
		_G.AutoFarmIsland = p17
	end
})
GRP_Main_Farm_Elite_Hunter = t1.Main:AddLeftGroupbox("Farm Elite Hunter")

local v81 = GRP_Main_Farm_Elite_Hunter:AddLabel("Elite Progress : 0")

spawn(function()
	while wait(Sec or 1) do
		pcall(function()
			local response = replicated.Remotes.CommF_:InvokeServer("EliteHunter", "Progress")

			v81:SetText("Elite Progress : " .. tostring(response or 0))
		end)
	end
end)

do
	local v83 = GRP_Main_Farm_Elite_Hunter:AddLabel("Elite Spawn: Status: ")

	spawn(function()
		local s9 = ""

		while wait(1) do
			local v85 = (game:GetService("ReplicatedStorage"):FindFirstChild("Diablo") or game:GetService("ReplicatedStorage"):FindFirstChild("Deandre") or game:GetService("ReplicatedStorage"):FindFirstChild("Urban") or game:GetService("Workspace").Enemies:FindFirstChild("Diablo") or game:GetService("Workspace").Enemies:FindFirstChild("Deandre") or game:GetService("Workspace").Enemies:FindFirstChild("Urban")) and "✅"

			v85 = v85 or "❌"

			local ok, result = pcall(function()
				return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
			end)

			if not ok or not result then
				result = 0
			end

			if v85 ~= s9 then
				v83:SetText("Elite Spawn: Status: " .. v85 .. " (" .. result .. ")")
				s9 = v85
			end
		end
	end)
end

EliteQ = GRP_Main_Farm_Elite_Hunter:AddToggle("Auto_Farm_Elite", {
	Text = "Auto Farm Elite",
	Default = false,
	Callback = function(p18)
		_G.FarmEliteHunt = p18
	end
})

do
	EliteH = GRP_Main_Farm_Elite_Hunter:AddToggle("Auto_Farm_Elite_+_Hop", {
		Text = "Auto Farm Elite + Hop",
		Default = false,
		Callback = function(p19)
			_G.FarmEliteHuntH = p19
		end
	})
end

GRP_Main_Farm_Rip_Indra = t1.Main:AddLeftGroupbox("Farm Rip Indra")
GRP_Main_Farm_Rip_Indra:AddToggle("Auto_Attack_Rip_Indra", {
	Text = "Auto Attack Rip Indra",
	Default = false,
	Callback = function(p20)
		_G.AttackRipIndra = p20
	end
})

do
	GRP_Main_Farm_Rip_Indra:AddToggle("Auto_Unlocked_Haki", {
		Text = "Auto Unlocked Haki",
		Default = false,
		Callback = function(p21)
			_G.AutoUnHaki = p21
		end
	})
end

GRP_Main_Farming_Cake = t1.Main:AddLeftGroupbox("Farming Cake")

do
	local v88 = GRP_Main_Farming_Cake:AddLabel("")

	spawn(function()
		while wait(0.2) do
			pcall(function()
				local v89 = string.match(replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner"), "%d+")

				if v89 then
					v88:SetText("Killed : " .. (500 - tonumber(v89) or 0))
				end
			end)
		end
	end)
end

Cake = GRP_Main_Farming_Cake:AddToggle("Auto_Farm_Cake_Prince", {
	Text = "Auto Farm Cake Prince",
	Default = false,
	Callback = function(p22)
		_G.Auto_Cake_Prince = p22
	end
})
CakeQ = GRP_Main_Farming_Cake:AddToggle("Accept_Quests", {
	Text = "Accept Quests",
	Default = false,
	Callback = function(p23)
		_G.AcceptQuestBoss = p23
	end
})
CakeSM = GRP_Main_Farming_Cake:AddToggle("Auto_Summon_Cake_Prince", {
	Text = "Auto Summon Cake Prince",
	Default = false,
	Callback = function(p24)
		_G.AutoSpawnCP = p24
	end
})
GRP_Main_Farming_Cake:AddToggle("Auto_Dough_King_[Fully]", {
	Text = "Auto Dough King [Fully]",
	Default = false,
	Callback = function(p25)
		_G.AutoDoughKing = p25
	end
})
GRP_Main_Farming_Cake:AddToggle("Auto_Farm_Dough_King", {
	Text = "Auto Farm Dough King",
	Default = false,
	Callback = function(p26)
		_G.AutoAttackDoughKing = p26
	end
})
GRP_Main_Farming_Cake:AddToggle("Auto_Farm_Dough_King_+_Hop", {
	Text = "Auto Farm Dough King + Hop",
	Default = false,
	Callback = function(p27)
		_G.AutoHop_Dough = p27
	end
})
GRP_Main_Farming_Bone = t1.Main:AddLeftGroupbox("Farming Bone")

do
	local v90 = GRP_Main_Farming_Bone:AddLabel("")

	spawn(function()
		while wait(1) do
			local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check") or 0

			v90:SetText("You Have: " .. tostring(response) .. " Bones")
			v52:SetText("You Have: " .. tostring(response) .. " Bones")
		end
	end)
end

do
	GRP_Main_Farming_Bone:AddToggle("Auto_Farm_Bone", {
		Text = "Auto Farm Bone",
		Default = false,
		Callback = function(p28)
			_G.AutoFarm_Bone = p28
		end
	})
end

BoneQ = GRP_Main_Farming_Bone:AddToggle("Accept_Quests", {
	Text = "Accept Quests",
	Default = false,
	Callback = function(p29)
		_G.Auto_Quest_Bone = p29
	end
})
GRP_Main_Farming_Bone:AddToggle("Auto_Soul_Reaper", {
	Text = "Auto Soul Reaper",
	Default = false,
	Callback = function(p30)
		_G.SoulReaper = p30
	end
})
RanBone = GRP_Main_Farming_Bone:AddToggle("Auto_Random_Bones", {
	Text = "Auto Random Bones",
	Default = false,
	Callback = function(p31)
		_G.RandomBone = p31
	end
})

do
	Lucky = GRP_Main_Farming_Bone:AddToggle("Auto_Try_Luck_Gravestone", {
		Text = "Auto Try Luck Gravestone",
		Default = false,
		Callback = function(p32)
			_G.LuckBone = p32
		end
	})
end

do
	Pray = GRP_Main_Farming_Bone:AddToggle("Auto_Pray_Gravestone", {
		Text = "Auto Pray Gravestone",
		Default = false,
		Callback = function(p33)
			_G.AutoPrayBone = p33
		end
	})
end

GRP_Main_Tyrant_of_the_Skies = t1.Main:AddLeftGroupbox("Tyrant of the Skies")

do
	local v92 = GRP_Main_Tyrant_of_the_Skies:AddLabel("Status : ")
	local s10 = ""

	spawn(function()
		while wait(1) do
			local status = (game:GetService("ReplicatedStorage"):FindFirstChild("Tyrant of the Skies") or game:GetService("Workspace").Enemies:FindFirstChild("Tyrant of the Skies")) and "✅" or "❌"

			if status ~= s10 then
				v92:SetText("Status : " .. status)
				s10 = status
			end
		end
	end)
end

do
	local v95 = GRP_Main_Tyrant_of_the_Skies:AddLabel("Destroyed Cannons : 0/3")

	spawn(function()
		while wait(1) do
			pcall(function()
				local n1 = 0

				if Brazier1 then
					n1 += 1
				end

				if Brazier2 then
					n1 += 1
				end

				if Brazier3 then
					n1 += 1
				end

				v95:SetText("Destroyed Cannons : " .. n1 .. "/3")
			end)
		end
	end)
end

FarmTyrant = GRP_Main_Tyrant_of_the_Skies:AddToggle("Auto_Farm_Boss_TOTS", {
	Text = "Auto Farm Boss TOTS",
	Default = false,
	Callback = function(p34)
		_G.BossTots = p34
	end
})

do
	FarmPhaBinh = GRP_Main_Tyrant_of_the_Skies:AddToggle("Auto_Summon_Boss", {
		Text = "Auto Summon Boss",
		Default = false,
		Callback = function(p35)
			_G.PhaBinh = p35
		end
	})
end

GRP_Main_Farm_Material = t1.Main:AddLeftGroupbox("Farm Material")
SelectMaterialDropdown = GRP_Main_Farm_Material:AddDropdown("Select_Material", {
	Text = "Select Material",
	Values = MaterialList,
	Default = 1,
	Callback = function(p36)
		SelectMaterial = p36

		if MaterialMon then
			MaterialMon()
		end
	end
})
Toggle = GRP_Main_Farm_Material:AddToggle("Auto_Farm_Materials", {
	Text = "Auto Farm Materials",
	Default = false,
	Callback = function(p37)
		_G.AutoMaterial = p37
	end
})
GRP_Main_Farm_Boss = t1.Main:AddLeftGroupbox("Farm Boss")
SelectBossDropdown = GRP_Main_Farm_Boss:AddDropdown("Select_Boss", {
	Text = "Select Boss",
	Values = BossList,
	Default = 1,
	Callback = function(p38)
		_G.FindBoss = p38
	end
})
FarmBoss = GRP_Main_Farm_Boss:AddToggle("Auto_Farm_Boss", {
	Text = "Auto Farm Boss",
	Default = false,
	Callback = function(p39)
		_G.AutoFarmBoss = p39
	end
})

do
	BossQ = GRP_Main_Farm_Boss:AddToggle("Accept_Quests", {
		Text = "Accept Quests",
		Default = true,
		Callback = function(p40)
			_G.AcceptQuestBoss = p40
		end
	})
end

FarmAllBoss = GRP_Main_Farm_Boss:AddToggle("Auto_Farm_All_Boss", {
	Text = "Auto Farm All Boss",
	Default = false,
	Callback = function(p41)
		_G.AutoFarmBossAll = p41
	end
})

local v97 = t1.Main:AddLeftGroupbox("Farming Mastery")

_G.SelectIslandMastery = "Cake"
getgenv().SelectIslandMastery = "Cake"

do
	v97:AddDropdown("Choose_Location_Mastery", {
		Text = "Choose Location",
		Values = {
			"Cake",
			"Bone"
		},
		Default = 1,
		Callback = function(p42)
			_G.SelectIslandMastery = p42
			getgenv().SelectIslandMastery = p42
		end
	})
end

MasterySlider = v97:AddSlider({
	Text = "Health Percentage",
	Min = 10,
	Max = 100,
	Default = 70,
	Rounding = 0,
	Callback = function(p43)
		_G.MasteryHealthPct = p43
		HealthM = p43
	end
})
_G.SelectedMasterySkills = _G.SelectedMasterySkills or {
	Z = true,
	X = true,
	C = true,
	V = true,
	F = true
}
v97:AddDropdown("Select_Skill_Mastery", {
	Text = "Select Skill Mastery",
	Values = {
		"Z",
		"X",
		"C",
		"V",
		"F"
	},
	Multi = true,
	Callback = function(p44, p45)
		if type(p44) == "string" and type(p45) == "boolean" then
			if type(_G.SelectedMasterySkills) ~= "table" then
				_G.SelectedMasterySkills = {
					Z = true,
					X = true,
					C = true,
					V = true,
					F = true
				}
			end

			_G.SelectedMasterySkills[p44] = p45
		elseif type(p44) == "table" then
			_G.SelectedMasterySkills = p44
		end
	end
})

do
	v97:AddToggle("Auto_Mastery_Fruits", {
		Text = "Auto Mastery Fruits",
		Default = false,
		Callback = function(p46)
			_G.FarmMastery_Dev = p46
			_G.Auto_Fruit_Mastery = p46
		end
	})
end

do
	v97:AddToggle("Auto_Mastery_Gun", {
		Text = "Auto Mastery Gun",
		Default = false,
		Callback = function(p47)
			_G.FarmMastery_G = p47
			_G.Auto_Gun_Mastery = p47
		end
	})
end

do
	v97:AddToggle("Auto_Mastery_All_Sword", {
		Text = "Auto Mastery All Sword",
		Default = false,
		Callback = function(p48)
			_G.FarmMastery_S = p48
			_G.Auto_Mastery_All_Sword = p48
		end
	})
end

GRP_Main_Update_30_Magnet_Token = t1.Main:AddLeftGroupbox("Update 30 / Magnet Token")
GRP_Main_Update_30_Magnet_Token:AddToggle("Auto_Farm_Magnet_Token", {
	Text = "Auto Farm Magnet Token",
	Default = false,
	Callback = function(p49)
		_G.AutoFarmMagnetToken = p49
	end
})
GRP_Settings_Settings_Configure = t1.Settings:AddLeftGroupbox("Settings / Configure")
Initialize = GRP_Settings_Settings_Configure:AddToggle("Fast_Attack", {
	Text = "Fast Attack",
	Default = true,
	Callback = function(p50)
		_G.Seriality = p50
	end
})
Bringmob = GRP_Settings_Settings_Configure:AddToggle("Bring_Mobs", {
	Text = "Bring Mobs",
	Default = true,
	Callback = function(p51)
		_B = p51
	end
})
GRP_Settings_Settings_Configure:AddToggle("Auto_Hop_Server_with_time", {
	Text = "Auto Hop Server with time",
	Default = false,
	Callback = function(p52)
		_G.AutoHopServer = p52

		if not p52 then
			_G.HopTimer = nil
		end
	end
})
GRP_Settings_Settings_Configure:AddSlider({
	Text = "Hop Delay (Minutes)",
	Min = 5,
	Max = 120,
	Default = 30,
	Rounding = 0,
	Callback = function(p53)
		_G.HopDelay = p53 * 60
	end
})
GRP_Settings_Settings_Configure:AddToggle("Auto_Set_Spawn_Point", {
	Text = "Auto Set Spawn Point",
	Default = false,
	Callback = function(p54)
		getgenv().Set = p54

		if p54 then
			pcall(function()
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetSpawnPoint")
			end)
		end
	end
})
BusuAura = GRP_Settings_Settings_Configure:AddToggle("Auto_Turn_on_Buso", {
	Text = "Auto Turn on Buso",
	Default = true,
	Callback = function(p55)
		Boud = p55
	end
})
GRP_Settings_Settings_Configure:AddToggle("Auto_Haki_Observation", {
	Text = "Auto Haki Observation",
	Default = false,
	Callback = function(p56)
		getgenv().Observation = p56
	end
})
RaceV3Aura = GRP_Settings_Settings_Configure:AddToggle("AutoTurnonRaceV3", {
	Text = "Auto Turn on Race V3",
	Default = false,
	Callback = function(p57)
		_G.RaceClickAutov3 = p57
	end
})
RaceV4Aura = GRP_Settings_Settings_Configure:AddToggle("Auto_Turn_on_Race_V4", {
	Text = "Auto Turn on Race V4",
	Default = false,
	Callback = function(p58)
		_G.RaceClickAutov4 = p58
	end
})

do
	RandomAround = GRP_Settings_Settings_Configure:AddToggle("Auto_Turn_on_Spin__xyz", {
		Text = "Auto Turn on Spin  xyz",
		Default = false,
		Callback = function(p59)
			RandomCFrame = p59
		end
	})
end

SafeModes = GRP_Settings_Settings_Configure:AddToggle("Safe_Mode", {
	Text = "Safe Mode",
	Default = false,
	Callback = function(p60)
		_G.Safemode = p60
	end
})
DisableHitVFX = GRP_Settings_Settings_Configure:AddToggle("Remove_Hit_VFX", {
	Text = "Remove Hit VFX",
	Default = false,
	Callback = function(p61)
		_G.DestroyHit = p61
	end
})
RmvVFX = GRP_Settings_Settings_Configure:AddToggle("Remove_Death_&_Respawned_VFX", {
	Text = "Remove Death & Respawned VFX",
	Default = false,
	Callback = function(p62)
		RDeath = p62
	end
})
DisblesNotify = GRP_Settings_Settings_Configure:AddToggle("Disable_Notify", {
	Text = "Disable Notify",
	Default = false,
	Callback = function(p63)
		RemoveDamage = p63
	end
})
GRP_Settings_Settings_Configure:AddToggle("Anti_AFK", {
	Text = "Anti AFK",
	Default = true,
	Callback = function(p64)
		if p64 then
			local VirtualUser = game:GetService("VirtualUser")

			repeat
				wait()
			until game:IsLoaded()

			game:GetService("Players").LocalPlayer.Idled:Connect(function()
				VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
				wait(1)
				VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
			end)
		end
	end
})
GRP_Settings_Settings_Configure:AddToggle("Auto_Anti_-_Admin_Join_Server", {
	Text = "Auto Anti - Admin Join Server",
	Default = true,
	Callback = function(p65)
		getgenv().HopServerAdmin = p65
	end
})
GRP_Settings_Settings_Configure:AddToggle("No_Clip", {
	Text = "No Clip",
	Default = false,
	Callback = function(p66)
		getgenv().NoClip = p66
	end
})
GRP_Esp_Stats_Upgrade = t1.Esp:AddLeftGroupbox("Stats Upgrade")
StatusSelect = GRP_Esp_Stats_Upgrade:AddSlider({
	Text = "Stats Value",
	Min = 0,
	Max = 1000,
	Default = 10,
	Rounding = 0,
	Callback = function(p67)
		pSats = p67
	end
})
StatsUpg = GRP_Esp_Stats_Upgrade:AddToggle("Auto_Melee", {
	Text = "Auto Melee",
	Default = false,
	Callback = function(p68)
		_G.Auto_Melee = p68
	end
})

do
	StatsUpg = GRP_Esp_Stats_Upgrade:AddToggle("Auto_Swords", {
		Text = "Auto Swords",
		Default = false,
		Callback = function(p69)
			_G.Auto_Sword = p69
		end
	})
end

StatsUpg = GRP_Esp_Stats_Upgrade:AddToggle("Auto_Gun", {
	Text = "Auto Gun",
	Default = false,
	Callback = function(p70)
		_G.Auto_Gun = p70
	end
})

do
	StatsUpg = GRP_Esp_Stats_Upgrade:AddToggle("Auto_Blox_Fruit", {
		Text = "Auto Blox Fruit",
		Default = false,
		Callback = function(p71)
			_G.Auto_DevilFruit = p71
		end
	})
end

StatsUpg = GRP_Esp_Stats_Upgrade:AddToggle("Auto_Defense", {
	Text = "Auto Defense",
	Default = false,
	Callback = function(p72)
		_G.Auto_Defense = p72
	end
})
GRP_Fish_Fishing = t1.Fish:AddLeftGroupbox("Fishing")

do
	GRP_Fish_Fishing:AddDropdown("Select_Fishing_Rod", {
		Text = "Select Fishing Rod",
		Values = {
			"Fishing Rod",
			"Gold Rod",
			"Shark Rod",
			"Shell Rod",
			"Treasure Rod"
		},
		Default = "Fishing Rod",
		Callback = function(p73)
			_G.SelectedRod = p73
		end
	})
end

BaitDropdown = GRP_Fish_Fishing:AddDropdown("Select_Bait", {
	Text = "Select Bait",
	Values = {
		"Basic Bait",
		"Kelp Bait",
		"Good Bait",
		"Abyssal Bait",
		"Frozen Bait",
		"Epic Bait",
		"Carnivore Bait"
	},
	Default = "Basic Bait",
	Callback = function(p74)
		_G.SelectedBait = p74

		if _G.AutoBuyBait then
			pcall(function()
				Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
			end)
		end
	end
})

do
	BuyBaitToggle = GRP_Fish_Fishing:AddToggle("Auto_Buy_Bait", {
		Text = "Auto Buy Bait",
		Default = false,
		Callback = function(p75)
			_G.AutoBuyBait = p75

			if p75 then
				pcall(function()
					Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
				end)
			end
		end
	})
end

FishingToggle = GRP_Fish_Fishing:AddToggle("Auto_Fishing", {
	Text = "Auto Fishing",
	Default = false,
	Callback = function(p76)
		_G.AutoFishing = p76
	end
})
FishingQ = GRP_Fish_Fishing:AddToggle("Auto_Quest_Fishing", {
	Text = "Auto Quest Fishing",
	Default = false,
	Callback = function(p77)
		_G.AutoFishingQuest = p77
	end
})
QuestToggle = GRP_Fish_Fishing:AddToggle("Auto_Complete_Quest", {
	Text = "Auto Complete Quest",
	Default = false,
	Callback = function(p78)
		_G.AutoQuestComplete = p78

		if p78 then
			pcall(function()
				Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "FinishQuest")
			end)
		end
	end
})
SellFishToggle = GRP_Fish_Fishing:AddToggle("Auto_Sell_Fish", {
	Text = "Auto Sell Fish",
	Default = false,
	Callback = function(p79)
		_G.AutoSellFish = p79

		if p79 then
			pcall(function()
				Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "SellFish")
			end)
		end
	end
})
SpamSkillZ = GRP_Fish_Fishing:AddToggle("Auto_Spam_Skill_Z", {
	Text = "Auto Spam Skill Z",
	Default = false,
	Callback = function(p80)
		_G.AutoSkillZ = p80
	end
})
GRP_Quests_Auto_Quest_Sea_2 = t1.Quests:AddLeftGroupbox("Auto Quest Sea 2")
TravelDress = GRP_Quests_Auto_Quest_Sea_2:AddToggle("Auto_Quest_Sea_2", {
	Text = "Auto Quest Sea 2",
	Default = false,
	Callback = function(p81)
		_G.TravelDres = p81
	end
})

do
	Zou = GRP_Quests_Auto_Quest_Sea_2:AddToggle("Auto_Quest_Sea_3", {
		Text = "Auto Quest Sea 3",
		Default = false,
		Callback = function(p82)
			_G.AutoZou = p82
		end
	})
end

GRP_Quests_Tushita_Yama = t1.Quests:AddLeftGroupbox("Tushita + Yama")
Q = GRP_Quests_Tushita_Yama:AddToggle("Auto_Tushita_Sword", {
	Text = "Auto Tushita Sword",
	Default = false,
	Callback = function(p83)
		_G.Auto_Tushita = p83
	end
})
Q = GRP_Quests_Tushita_Yama:AddToggle("Auto_Yama_Sword", {
	Text = "Auto Yama Sword",
	Default = false,
	Callback = function(p84)
		_G.Auto_Yama = p84
	end
})
GRP_Quests_Skull_Guitars_Misc = t1.Quests:AddLeftGroupbox("Skull Guitars / Misc")

local v99 = GRP_Quests_Skull_Guitars_Misc:AddLabel("Skull Guitar Quests")

spawn(function()
	while wait(0.2) do
		pcall(function()
			if Quest1 == true then
				v99:SetText("Quest Number : Quest1")
			elseif Quest2 == true then
				v99:SetText("Quest Number : Quest2")
			elseif Quest3 == true then
				v99:SetText("Quest Number : Quest3")
			elseif Quest4 == true then
				v99:SetText("Quest Number : Quest4")
			elseif GetWP and GetWP("Skull Guitar") then
				v99:SetText("Quest Number : Collect!!")
			else
				v99:SetText("Quest Number : No Quest!!")
			end
		end)
	end
end)
GRP_Quests_Skull_Guitars_Misc:AddToggle("Auto_Skull_Guitar", {
	Text = "Auto Skull Guitar",
	Default = false,
	Callback = function(p85)
		_G.Auto_Soul_Guitar = p85
	end
})
GRP_Quests_Skull_Guitars_Misc:AddToggle("Auto_Farm_Material_Skull_Guitar", {
	Text = "Auto Farm Material Skull Guitar",
	Default = false,
	Callback = function(p86)
		_G.AutoMatSoul = p86
	end
})
GRP_Quests_Cursed_Dual_Katana = t1.Quests:AddLeftGroupbox("Cursed Dual Katana")

local v100 = GRP_Quests_Cursed_Dual_Katana:AddLabel("Number Cursed dual katana quests")

spawn(function()
	while wait(0.2) do
		if QuestYama_1 == true then
			v100:SetText("Quest Numbers : yama quest 1")
		elseif QuestYama_2 == true then
			v100:SetText("Quest Numbers : yama quest 2")
		elseif QuestYama_3 == true then
			v100:SetText("Quest Numbers : yama quest 3")
		elseif QuestTushita_1 == true then
			v100:SetText("Quest Numbers : tushita quest 1")
		elseif QuestTushita_2 == true then
			v100:SetText("Quest Numbers : tushita quest 2")
		elseif GetWP and GetWP("Cursed Dual Katana") then
			v100:SetText("Quest Numbers : CDK done!!")
		end
	end
end)
Q = GRP_Quests_Cursed_Dual_Katana:AddToggle("Auto_Get_CDK_[_Last_Quest_]", {
	Text = "Auto Get CDK [ Last Quest ]",
	Default = false,
	Callback = function(p87)
		_G.CDK = p87
	end
})
Q = GRP_Quests_Cursed_Dual_Katana:AddToggle("Auto_Yama_CDK", {
	Text = "Auto Yama CDK",
	Default = false,
	Callback = function(p88)
		_G.CDK_YM = p88
	end
})

do
	Q = GRP_Quests_Cursed_Dual_Katana:AddToggle("Auto_Tushita_CDK", {
		Text = "Auto Tushita CDK",
		Default = false,
		Callback = function(p89)
			_G.CDK_TS = p89
		end
	})
end

GRP_Quests_True_Triple_Katana_Sword = t1.Quests:AddLeftGroupbox("True Triple Katana Sword")
GRP_Quests_True_Triple_Katana_Sword:AddButton({
	Text = "Buy Legendary Sword",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1")
		replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "2")
		replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "3")
	end
})

do
	GRP_Quests_True_Triple_Katana_Sword:AddButton({
		Text = "Buy True Triple Katana Sword",
		Func = function()
			replicated.Remotes.CommF_:InvokeServer("MysteriousMan", "2")
		end
	})
end

GRP_Quests_Pole_God_Enal_s = t1.Quests:AddLeftGroupbox("Pole / God Enal's")
Q = GRP_Quests_Pole_God_Enal_s:AddToggle("Auto_Pole_V1", {
	Text = "Auto Pole V1",
	Default = false,
	Callback = function(p90)
		_G.AutoPole = p90
	end
})
Q = GRP_Quests_Pole_God_Enal_s:AddToggle("Auto_Pole_V2_[Beta]", {
	Text = "Auto Pole V2 [Beta]",
	Default = false,
	Callback = function(p91)
		_G.AutoPoleV2 = p91
	end
})

do
	GRP_Quests_Pole_God_Enal_s:AddToggle("Auto_Saw_Sword", {
		Text = "Auto Saw Sword",
		Default = false,
		Callback = function(p92)
			_G.AutoSaw = p92
		end
	})
end

Q = GRP_Quests_Pole_God_Enal_s:AddToggle("Auto_Saber_Sword", {
	Text = "Auto Saber Sword",
	Default = false,
	Callback = function(p93)
		_G.AutoSaber = p93
	end
})
GRP_Quests_Rengoku_Sword = t1.Quests:AddLeftGroupbox("Rengoku Sword")
Q = GRP_Quests_Rengoku_Sword:AddToggle("Auto_Rengoku_Sword", {
	Text = "Auto Rengoku Sword",
	Default = false,
	Callback = function(p94)
		_G.IceBossRen = p94
	end
})
Q = GRP_Quests_Rengoku_Sword:AddToggle("Auto_Key_Rengoku", {
	Text = "Auto Key Rengoku",
	Default = false,
	Callback = function(p95)
		_G.KeysRen = p95
	end
})
GRP_Quests_Cavender_Twin_Hooks_Bigmom = t1.Quests:AddLeftGroupbox("Cavender + Twin Hooks + Bigmom")
Q = GRP_Quests_Cavender_Twin_Hooks_Bigmom:AddToggle("Auto_Bigmom", {
	Text = "Auto Bigmom",
	Default = false,
	Callback = function(p96)
		_G.AutoBigmom = p96
	end
})

do
	Q = GRP_Quests_Cavender_Twin_Hooks_Bigmom:AddToggle("Auto_Canvendish_Sword", {
		Text = "Auto Canvendish Sword",
		Default = false,
		Callback = function(p97)
			_G.Auto_Cavender = p97
		end
	})
end

Q = GRP_Quests_Cavender_Twin_Hooks_Bigmom:AddToggle("Auto_Twin_Hooks", {
	Text = "Auto Twin Hooks",
	Default = false,
	Callback = function(p98)
		_G.TwinHook = p98
	end
})
Q = GRP_Quests_Cavender_Twin_Hooks_Bigmom:AddToggle("Auto_Serpent_Bow", {
	Text = "Auto Serpent Bow",
	Default = false,
	Callback = function(p99)
		_G.AutoSerpentBow = p99
	end
})
Q = GRP_Quests_Cavender_Twin_Hooks_Bigmom:AddToggle("Auto_Lei_Accessory", {
	Text = "Auto Lei Accessory",
	Default = false,
	Callback = function(p100)
		_G.AutoKilo = p100
	end
})
GRP_Quests_Buso_Aura_Colours = t1.Quests:AddLeftGroupbox("Buso/Aura Colours")
Q = GRP_Quests_Buso_Aura_Colours:AddToggle("Auto_Teleport_Barista_Cousin", {
	Text = "Auto Teleport Barista Cousin",
	Default = false,
	Callback = function(p101)
		_G.Tp_MasterA = p101
	end
})
GRP_Quests_Buso_Aura_Colours:AddButton({
	Text = "Buy Buso Colors",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("ColorsDealer", "2")
	end
})
Q = GRP_Quests_Buso_Aura_Colours:AddToggle("Auto_Rainbow_Colors", {
	Text = "Auto Rainbow Colors",
	Default = false,
	Callback = function(p102)
		_G.Auto_Rainbow_Haki = p102
	end
})
Q = GRP_Quests_Buso_Aura_Colours:AddToggle("Accept_Rainbow_Quest_Faster", {
	Text = "Accept Rainbow Quest Faster",
	Default = false,
	Callback = function(p103)
		_G.GetQFast = p103
	end
})
GRP_Quests_Instinct_Observation = t1.Quests:AddLeftGroupbox("Instinct / Observation")
Q = GRP_Quests_Instinct_Observation:AddToggle("Auto_Farm_Observation", {
	Text = "Auto Farm Observation",
	Default = false,
	Callback = function(p104)
		_G.obsFarm = p104
	end
})
GRP_Quests_Fighting_Melee_Styles = t1.Quests:AddLeftGroupbox("Fighting Melee Styles")
SuperHuman = GRP_Quests_Fighting_Melee_Styles:AddToggle("Auto_Superhuman", {
	Text = "Auto Superhuman",
	Default = false,
	Callback = function(p105)
		_G.Auto_SuperHuman = p105
	end
})

do
	DeathStep = GRP_Quests_Fighting_Melee_Styles:AddToggle("Auto_DeathStep", {
		Text = "Auto DeathStep",
		Default = false,
		Callback = function(p106)
			_G.AutoDeathStep = p106
		end
	})
end

do
	SharkManV2 = GRP_Quests_Fighting_Melee_Styles:AddToggle("Auto_Sharkman_Karate", {
		Text = "Auto Sharkman Karate",
		Default = false,
		Callback = function(p107)
			_G.SharkmanV2 = p107
		end
	})
end

ElectricClaw = GRP_Quests_Fighting_Melee_Styles:AddToggle("Auto_ElectricClaw", {
	Text = "Auto ElectricClaw",
	Default = false,
	Callback = function(p108)
		_G.ElectricClaw = p108
	end
})
DragonTalon = GRP_Quests_Fighting_Melee_Styles:AddToggle("Auto_DragonTalon", {
	Text = "Auto DragonTalon",
	Default = false,
	Callback = function(p109)
		_G.DragonTalon = p109
	end
})
Godhuman = GRP_Quests_Fighting_Melee_Styles:AddToggle("Auto_Godhuman", {
	Text = "Auto Godhuman",
	Default = false,
	Callback = function(p110)
		_G.Godhuman = p110
	end
})
SanguineArt = GRP_Quests_Fighting_Melee_Styles:AddToggle("Auto_SanguineArt", {
	Text = "Auto SanguineArt",
	Default = false,
	Callback = function(p111)
		_G.SanguineArt = p111
	end
})
GRP_Race_Mystic_Island_Full_Moon = t1.Race:AddLeftGroupbox("Mystic Island / Full Moon")

do
	local v101 = GRP_Race_Mystic_Island_Full_Moon:AddLabel("")
	local v102 = GRP_Race_Mystic_Island_Full_Moon:AddLabel("")

	task.spawn(function()
		while task.wait(1) do
			local Sky = game:GetService("Lighting"):FindFirstChildOfClass("Sky") or game:GetService("Lighting"):FindFirstChild("Sky")
			local MoonTextureId = Sky and Sky.MoonTextureId or ""
			local s11 = "Moon: 0/5"

			if MoonTextureId == "http://www.roblox.com/asset/?id=9709149431" then
				s11 = "Moon: 5/5 (Full Moon) ✅"
			elseif MoonTextureId == "http://www.roblox.com/asset/?id=9709149052" then
				s11 = "Moon: 4/5"
			elseif MoonTextureId == "http://www.roblox.com/asset/?id=9709143733" then
				s11 = "Moon: 3/5"
			elseif MoonTextureId == "http://www.roblox.com/asset/?id=9709150401" then
				s11 = "Moon: 2/5"
			elseif MoonTextureId == "http://www.roblox.com/asset/?id=9709149680" then
				s11 = "Moon: 1/5"
			end

			v101:SetText(s11)
		end
	end)
	spawn(function()
		while task.wait(1) do
			if game.Workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") then
				v102:SetText("Mirage Island : ✅")
			else
				v102:SetText("Mirage Island : ❌")
			end
		end
	end)
end

GRP_Race_Mystic_Island_Full_Moon:AddToggle("Auto_Find_Mirage_Island", {
	Text = "Auto Find Mirage Island",
	Default = false,
	Callback = function(p112)
		_G.AutoFindMirage = p112
	end
})
GRP_Race_Mystic_Island_Full_Moon:AddToggle("Esp_Mirage_Island", {
	Text = "Esp Mirage Island",
	Default = false,
	Callback = function(p113)
		_G.EspMirage = p113

		if not p113 then
			local Part_Mirage = game.Workspace:FindFirstChild("Part_Mirage")

			if Part_Mirage then
				Part_Mirage:Destroy()
			end
		end
	end
})

do
	GRP_Race_Mystic_Island_Full_Moon:AddToggle("Auto_Tween_To_Mirage_Island", {
		Text = "Auto Tween To Mirage Island",
		Default = false,
		Callback = function(p114)
			_G.TweenMirage = p114
		end
	})
end

GRP_Race_Mystic_Island_Full_Moon:AddToggle("Auto_Tween_To_Highest_Point", {
	Text = "Auto Tween To Highest Point",
	Default = false,
	Callback = function(p115)
		_G.TweenHighest = p115
	end
})

do
	GRP_Race_Mystic_Island_Full_Moon:AddToggle("Auto_Collect_Gear", {
		Text = "Auto Collect Gear",
		Default = false,
		Callback = function(p116)
			_G.AutoGear = p116
		end
	})
end

GRP_Race_Mystic_Island_Full_Moon:AddToggle("Change_Transparency_can_see", {
	Text = "Change Transparency can see",
	Default = false,
	Callback = function(p117)
		_G.CanSee = p117

		if not p117 then
			local Lighting_ = game:GetService("Lighting")

			Lighting_.FogEnd = 1000

			if Lighting_:FindFirstChild("Sky") then
				Lighting_.Sky.Parent = nil
			end
		end
	end
})
GRP_Race_Mystic_Island_Full_Moon:AddToggle("Auto_Tween_Advanced_Fruit_Dealer", {
	Text = "Auto Tween Advanced Fruit Dealer",
	Default = false,
	Callback = function(p118)
		_G.TweenAdvDealer = p118
	end
})
GRP_Race_Mystic_Island_Full_Moon:AddToggle("Auto_Collect_Mirage_Chest", {
	Text = "Auto Collect Mirage Chest",
	Default = false,
	Callback = function(p119)
		_G.AutoMirageChest = p119
	end
})
GRP_Race_Mystic_Island_Full_Moon:AddButton({
	Text = "Talk With Stone",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("MysticIslandTeleport")
	end
})
GRP_Race_Mystic_Island_Full_Moon:AddToggle("Auto_Look_At_Moon", {
	Text = "Auto Look At Moon",
	Default = false,
	Callback = function(p120)
		_G.Auto_Mink = p120
	end
})

do
	GRP_Race_Mystic_Island_Full_Moon:AddToggle("Look_Moon_+_Auto_V3", {
		Text = "Look Moon + Auto V3",
		Default = false,
		Callback = function(p121)
			_G.LookMoonV3 = p121
		end
	})
end

GRP_Race_Upgrade_Races_V2_And_V3 = t1.Race:AddLeftGroupbox("Upgrade Races V2 And V3")
RaceMink = GRP_Race_Upgrade_Races_V2_And_V3:AddToggle("Auto_Upgrade_Mink", {
	Text = "Auto Upgrade Mink",
	Default = false,
	Callback = function(p122)
		_G.UpMink = p122
	end
})
RaceHuman = GRP_Race_Upgrade_Races_V2_And_V3:AddToggle("Auto_Upgrade_Human", {
	Text = "Auto Upgrade Human",
	Default = false,
	Callback = function(p123)
		_G.UpHuman = p123
	end
})
RaceSky = GRP_Race_Upgrade_Races_V2_And_V3:AddToggle("Auto_Upgrade_Angel", {
	Text = "Auto Upgrade Angel",
	Default = false,
	Callback = function(p124)
		_G.UpAngel = p124
	end
})
RaceFish = GRP_Race_Upgrade_Races_V2_And_V3:AddToggle("Auto_Upgrade_FishMan", {
	Text = "Auto Upgrade FishMan",
	Default = false,
	Callback = function(p125)
		_G.UpFish = p125
	end
})
GRP_Race_Trials_Quest_V4 = t1.Race:AddLeftGroupbox("Trials Quest V4")

local v108 = GRP_Race_Trials_Quest_V4:AddLabel("")

spawn(function()
	while task.wait(1) do
		local response = replicated.Remotes.CommF_:InvokeServer("UpgradeRace", "Check")

		if response then
			v108:SetText("Current Tier: " .. tostring(response))
		else
			v108:SetText("Current Tier: None")
		end
	end
end)
PullLv = GRP_Race_Trials_Quest_V4:AddToggle("Auto_Pull_Lever", {
	Text = "Auto Pull Lever",
	Default = false,
	Callback = function(p126)
		_G.PullLever = p126
	end
})
Train = GRP_Race_Trials_Quest_V4:AddToggle("Auto_Train_V4", {
	Text = "Auto Train V4",
	Default = false,
	Callback = function(p127)
		_G.TrainV4 = p127
	end
})
GRP_Race_Trials_Quest_V4:AddButton({
	Text = "Teleport to Temple of Time",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("TempleOfTimeTeleport")
	end
})

do
	GRP_Race_Trials_Quest_V4:AddButton({
		Text = "Teleport to Ancient One",
		Func = function()
			_tp(CFrame.new(28282, 14890, 105))
		end
	})
end

GRP_Race_Trials_Quest_V4:AddButton({
	Text = "Teleport to Ancient Clock",
	Func = function()
		_tp(CFrame.new(28500, 14890, 105))
	end
})

do
	Doors = GRP_Race_Trials_Quest_V4:AddToggle("Auto_Teleport_to_Race_Doors", {
		Text = "Auto Teleport to Race Doors",
		Default = false,
		Callback = function(p128)
			_G.TPDoor = p128
		end
	})
end

Trials = GRP_Race_Trials_Quest_V4:AddToggle("Auto_Complete_Trial_Race", {
	Text = "Auto Complete Trial Race",
	Default = false,
	Callback = function(p129)
		_G.CompleteTrial = p129
	end
})
AutoKill = GRP_Race_Trials_Quest_V4:AddToggle("Auto_Kill_Player_After_Trial", {
	Text = "Auto Kill Player After Trial",
	Default = false,
	Callback = function(p130)
		_G.KillAfterTrial = p130
	end
})
GRP_Prehistoric_Dojo_Quest = t1.Prehistoric:AddLeftGroupbox("Dojo Quest")
GRP_Prehistoric_Dojo_Quest:AddButton({
	Text = "Dojo Quest",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("DojoTrainer", "Talk")
	end
})
DojoQ = GRP_Prehistoric_Dojo_Quest:AddToggle("Auto_Dojo_Trainer", {
	Text = "Auto Dojo Trainer",
	Default = false,
	Callback = function(p131)
		_G.DojoTrainer = p131
	end
})
BlazeEM = GRP_Prehistoric_Dojo_Quest:AddToggle("Auto_Dragon_Hunter", {
	Text = "Auto Dragon Hunter",
	Default = false,
	Callback = function(p132)
		_G.DragonHunter = p132
	end
})
GRP_Prehistoric_Drago_Trial = t1.Prehistoric:AddLeftGroupbox("Drago Trial")

do
	Toggle = GRP_Prehistoric_Drago_Trial:AddToggle("Tween_To_Upgrade_Droco_Trial", {
		Text = "Tween To Upgrade Droco Trial",
		Default = false,
		Callback = function(p133)
			_G.TweenDrago = p133
		end
	})
end

do
	Toggle = GRP_Prehistoric_Drago_Trial:AddToggle("Auto_Drago_(V1)", {
		Text = "Auto Drago (V1)",
		Default = false,
		Callback = function(p134)
			_G.DragoV1 = p134
		end
	})
end

fireflower = GRP_Prehistoric_Drago_Trial:AddToggle("Auto_Drago_(V2)", {
	Text = "Auto Drago (V2)",
	Default = false,
	Callback = function(p135)
		_G.DragoV2 = p135
	end
})
Toggle = GRP_Prehistoric_Drago_Trial:AddToggle("Auto_Drago_(V3)", {
	Text = "Auto Drago (V3)",
	Default = false,
	Callback = function(p136)
		_G.DragoV3 = p136
	end
})

do
	Toggle = GRP_Prehistoric_Drago_Trial:AddToggle("Auto_Relic_Drago_Trial_[Beta]", {
		Text = "Auto Relic Drago Trial [Beta]",
		Default = false,
		Callback = function(p137)
			_G.RelicDrago = p137
		end
	})
end

do
	Toggle = GRP_Prehistoric_Drago_Trial:AddToggle("Auto_Train_Drago_v4", {
		Text = "Auto Train Drago v4",
		Default = false,
		Callback = function(p138)
			_G.TrainDrago = p138
		end
	})
end

dragoTpVolcano = GRP_Prehistoric_Drago_Trial:AddToggle("Tween_to_Drago_Trials", {
	Text = "Tween to Drago Trials",
	Default = false,
	Callback = function(p139)
		_G.TweenVolcanoDrago = p139
	end
})
bdrago = GRP_Prehistoric_Drago_Trial:AddToggle("Swap_Drago_Race", {
	Text = "Swap Drago Race",
	Default = false,
	Callback = function(p140)
		_G.SwapDrago = p140
	end
})
UpTalon = GRP_Prehistoric_Drago_Trial:AddToggle("Upgrade_Dragon_Talon_With_Uzoth", {
	Text = "Upgrade Dragon Talon With Uzoth",
	Default = false,
	Callback = function(p141)
		_G.UzothTalon = p141
	end
})
GRP_Prehistoric_Volcanic_Crafting = t1.Prehistoric:AddLeftGroupbox("Volcanic Crafting")
GRP_Prehistoric_Volcanic_Crafting:AddButton({
	Text = "Craft Dragonheart",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "Dragonheart")
	end
})

do
	GRP_Prehistoric_Volcanic_Crafting:AddButton({
		Text = "Craft Dragonstorm",
		Func = function()
			replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "Dragonstorm")
		end
	})
end

GRP_Prehistoric_Volcanic_Crafting:AddButton({
	Text = "Craft Dino Hood",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "DinoHood")
	end
})
GRP_Prehistoric_Volcanic_Crafting:AddButton({
	Text = "Craft T-Rex Skull",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "TRexSkull")
	end
})
GRP_Prehistoric_Prehistoric_Island = t1.Prehistoric:AddLeftGroupbox("Prehistoric Island")

do
	local v110 = GRP_Prehistoric_Prehistoric_Island:AddLabel("")

	spawn(function()
		while task.wait(1) do
			if game.Workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island") then
				v110:SetText("Prehistoric Island : ✅")
			else
				v110:SetText("Prehistoric Island : ❌")
			end
		end
	end)
end

do
	GRP_Prehistoric_Prehistoric_Island:AddButton({
		Text = "Craft Volcanic Magnet",
		Func = function()
			replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "VolcanicMagnet")
		end
	})
end

GRP_Prehistoric_Prehistoric_Island:AddToggle("Craft_Volcanic_Magnet", {
	Text = "Craft Volcanic Magnet",
	Default = false,
	Callback = function(p142)
		_G.Prehis_Find = p142
	end
})

do
	GRP_Prehistoric_Prehistoric_Island:AddToggle("Auto_Find_Prehistoric_Island", {
		Text = "Auto Find Prehistoric Island",
		Default = false,
		Callback = function(p143)
			_G.AutoFindPrehistoric = p143
		end
	})
end

GRP_Prehistoric_Prehistoric_Island:AddToggle("Auto_Start_Prehistoric_Event", {
	Text = "Auto Start Prehistoric Event",
	Default = false,
	Callback = function(p144)
		_G.AutoStartPrehistoric = p144
	end
})
GRP_Prehistoric_Prehistoric_Island:AddToggle("Auto_Patch_Prehistoric_Event", {
	Text = "Auto Patch Prehistoric Event",
	Default = false,
	Callback = function(p145)
		_G.AutoPatchPrehistoric = p145
	end
})
Kaura = GRP_Prehistoric_Prehistoric_Island:AddToggle("Kill_Aura", {
	Text = "Kill Aura",
	Default = false,
	Callback = function(p146)
		_G.KillAuraPrehistoric = p146
	end
})
Vocan = GRP_Prehistoric_Prehistoric_Island:AddToggle("Auto_Collect_Dino_Bones", {
	Text = "Auto Collect Dino Bones",
	Default = false,
	Callback = function(p147)
		_G.AutoDinoBones = p147
	end
})
Vocan = GRP_Prehistoric_Prehistoric_Island:AddToggle("Auto_Collect_Dragon_Eggs", {
	Text = "Auto Collect Dragon Eggs",
	Default = false,
	Callback = function(p148)
		_G.AutoDragonEggs = p148
	end
})
Toggle = GRP_Prehistoric_Prehistoric_Island:AddToggle("Auto_Reset_When_Complete_Volcano", {
	Text = "Auto Reset When Complete Volcano",
	Default = false,
	Callback = function(p149)
		_G.ResetCompleteVolcano = p149
	end
})
GRP_SeaEvent_Sea_Event_Setting_Sail = t1.SeaEvent:AddLeftGroupbox("Sea Event / Setting Sail")
GRP_SeaEvent_Sea_Event_Setting_Sail:AddButton({
	Text = "Remove Lighting Effect",
	Func = function()
		if game.Lighting:FindFirstChild("SeaTerrorCC") then
			game.Lighting.SeaTerrorCC:Destroy()
		end
	end
})
GRP_SeaEvent_Sea_Event_Setting_Sail:AddToggle("Ship_Speed_Modifier", {
	Text = "Ship Speed Modifier",
	Default = false,
	Callback = function(p150)
		_G.BoatSpeedMod = p150
	end
})

do
	GRP_SeaEvent_Sea_Event_Setting_Sail:AddSlider({
		Text = "Ship Speed",
		Min = 0,
		Max = 1000,
		Default = 300,
		Rounding = 0,
		Callback = function(p151)
			_G.BoatSpeed = p151
		end
	})
end

GRP_SeaEvent_Sea_Event_Setting_Sail:AddToggle("Auto_Press_W", {
	Text = "Auto Press W",
	Default = false,
	Callback = function(p152)
		_G.AutoPressW = p152
	end
})

do
	GRP_SeaEvent_Sea_Event_Setting_Sail:AddToggle("No_Clip_Ship", {
		Text = "No Clip Ship",
		Default = false,
		Callback = function(p153)
			_G.NoClipBoat = p153
		end
	})
end

GRP_SeaEvent_Crafting_Items = t1.SeaEvent:AddLeftGroupbox("Crafting Items")
GRP_SeaEvent_Crafting_Items:AddButton({
	Text = "Craft SharkTooth",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "SharkTooth")
	end
})

do
	GRP_SeaEvent_Crafting_Items:AddButton({
		Text = "Craft TerrorJaw",
		Func = function()
			replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "TerrorJaw")
		end
	})
end

GRP_SeaEvent_Crafting_Items:AddButton({
	Text = "Craft SharkAnchor",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "SharkAnchor")
	end
})
GRP_SeaEvent_Crafting_Items:AddButton({
	Text = "Craft LeviathanCrown",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "LeviathanCrown")
	end
})
GRP_SeaEvent_Crafting_Items:AddButton({
	Text = "Craft LeviathanShield",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "LeviathanShield")
	end
})
GRP_SeaEvent_Crafting_Items:AddButton({
	Text = "Craft LeviathanBoat",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "LeviathanBoat")
	end
})
GRP_SeaEvent_Crafting_Items:AddButton({
	Text = "Craft LegendaryScroll",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "LegendaryScroll")
	end
})
GRP_SeaEvent_Crafting_Items:AddButton({
	Text = "Craft MythicalScroll",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "MythicalScroll")
	end
})
GRP_SeaEvent_Choose_Sea_Event = t1.SeaEvent:AddLeftGroupbox("Choose Sea Event")
_G.SelectedBoat = _G.SelectedBoat or ListSeaBoat and ListSeaBoat[1] or "Guardian"
_G.DangerSc = _G.DangerSc or ListSeaZone and ListSeaZone[1] or "Lv 1"

do
	Q = GRP_SeaEvent_Choose_Sea_Event:AddDropdown("Select_Boats", {
		Text = "Select Boats",
		Values = ListSeaBoat or {
			"Guardian",
			"PirateGrandBrigade",
			"MarineGrandBrigade",
			"PirateBrigade",
			"MarineBrigade",
			"PirateSloop",
			"MarineSloop",
			"Beast Hunter"
		},
		Default = 1,
		Callback = function(p154)
			_G.SelectedBoat = p154
		end
	})
end

do
	GRP_SeaEvent_Choose_Sea_Event:AddButton({
		Text = "Buy Boats",
		Func = function()
			local SelectedBoat = _G.SelectedBoat or ListSeaBoat and ListSeaBoat[1]

			replicated.Remotes.CommF_:InvokeServer("BuyBoat", SelectedBoat or "Guardian")
		end
	})
end

Q = GRP_SeaEvent_Choose_Sea_Event:AddDropdown("Select_Sea_Level", {
	Text = "Select Sea Level",
	Values = ListSeaZone or {
		"Lv 1",
		"Lv 2",
		"Lv 3",
		"Lv 4",
		"Lv 5",
		"Lv 6",
		"Lv Infinite"
	},
	Default = 1,
	Callback = function(p155)
		_G.DangerSc = p155
	end
})
Q = GRP_SeaEvent_Choose_Sea_Event:AddToggle("Auto_Sail_Boat", {
	Text = "Auto Sail Boat",
	Default = false,
	Callback = function(p156)
		_G.SailBoats = p156
		_G.AutoSailBoat = p156
	end
})
GRP_SeaEvent_Entity_Sea_Event = t1.SeaEvent:AddLeftGroupbox("Entity Sea Event")
GRP_SeaEvent_Entity_Sea_Event:AddToggle("Auto_Shark", {
	Text = "Auto Shark",
	Default = false,
	Callback = function(p157)
		_G.Shark = p157
		_G.AutoShark = p157
	end
})

do
	GRP_SeaEvent_Entity_Sea_Event:AddToggle("Auto_Piranha", {
		Text = "Auto Piranha",
		Default = false,
		Callback = function(p158)
			_G.Piranha = p158
			_G.AutoPiranha = p158
		end
	})
end

do
	GRP_SeaEvent_Entity_Sea_Event:AddToggle("Auto_Terror_Shark", {
		Text = "Auto Terror Shark",
		Default = false,
		Callback = function(p159)
			_G.TerrorShark = p159
			_G.AutoTerrorShark = p159
		end
	})
end

GRP_SeaEvent_Entity_Sea_Event:AddToggle("Auto_Fish_Crew_Member", {
	Text = "Auto Fish Crew Member",
	Default = false,
	Callback = function(p160)
		_G.MobCrew = p160
		_G.AutoFishCrew = p160
	end
})
GRP_SeaEvent_Entity_Sea_Event:AddToggle("Auto_Haunted_Crew_Member", {
	Text = "Auto Haunted Crew Member",
	Default = false,
	Callback = function(p161)
		_G.HCM = p161
		_G.AutoHauntedCrew = p161
	end
})
GRP_SeaEvent_Entity_Sea_Event:AddToggle("Auto_Attack_PirateGrandBrigade", {
	Text = "Auto Attack PirateGrandBrigade",
	Default = false,
	Callback = function(p162)
		_G.PGB = p162
		_G.AutoPirateBrigade = p162
	end
})
GRP_SeaEvent_Entity_Sea_Event:AddToggle("Auto_Attack_Fish_Boat", {
	Text = "Auto Attack Fish Boat",
	Default = false,
	Callback = function(p163)
		_G.FishBoat = p163
		_G.AutoFishBoat = p163
	end
})

do
	GRP_SeaEvent_Entity_Sea_Event:AddToggle("Auto_Attack_Sea_Beast", {
		Text = "Auto Attack Sea Beast",
		Default = false,
		Callback = function(p164)
			_G.SeaBeast1 = p164
			_G.AutoSeaBeast = p164
		end
	})
end

GRP_SeaEvent_Kitsune_Island_Event = t1.SeaEvent:AddLeftGroupbox("Kitsune Island / Event")

local v112 = GRP_SeaEvent_Kitsune_Island_Event:AddLabel("")

spawn(function()
	while task.wait(1) do
		if game:GetService("Workspace").Map:FindFirstChild("KitsuneIsland") then
			v112:SetText("Kitsune Island : ✅")
		else
			v112:SetText("Kitsune Island : ❌")
		end
	end
end)
GRP_SeaEvent_Kitsune_Island_Event:AddToggle("Auto_Find_Kitsune_Island", {
	Text = "Auto Find Kitsune Island",
	Default = false,
	Callback = function(p165)
		_G.AutoFindKitsune = p165
	end
})
GRP_SeaEvent_Kitsune_Island_Event:AddToggle("Auto_Teleport_to_Shrine_Actived", {
	Text = "Auto Teleport to Shrine Actived",
	Default = false,
	Callback = function(p166)
		_G.TeleportShrine = p166
	end
})
GRP_SeaEvent_Kitsune_Island_Event:AddToggle("Auto_Collect_Azure_Ember", {
	Text = "Auto Collect Azure Ember",
	Default = false,
	Callback = function(p167)
		_G.CollectAzure = p167
	end
})
GRP_SeaEvent_Kitsune_Island_Event:AddToggle("Auto_Trade_Azure_Ember", {
	Text = "Auto Trade Azure Ember",
	Default = false,
	Callback = function(p168)
		_G.TradeAzure = p168
	end
})
GRP_SeaEvent_Kitsune_Island_Event:AddButton({
	Text = "Trade Items Azure",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("KitsuneStatue", "Trade")
	end
})
GRP_SeaEvent_Kitsune_Island_Event:AddButton({
	Text = "Talk with kitsune statue",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("KitsuneStatue", "Talk")
	end
})
GRP_SeaEvent_Frozen_Dimension_Event = t1.SeaEvent:AddLeftGroupbox("Frozen Dimension Event")

do
	local v113 = GRP_SeaEvent_Frozen_Dimension_Event:AddLabel("")
	local v114 = GRP_SeaEvent_Frozen_Dimension_Event:AddLabel("")

	spawn(function()
		while task.wait(1) do
			if game.Workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
				v113:SetText("Frozen Dimension : ✅")
			else
				v113:SetText("Frozen Dimension : ❌")
			end
		end
	end)
	spawn(function()
		if task.wait(1) then
			repeat
				pcall(function()
					v114:SetText("Spy Progress: " .. tostring(replicated.Remotes.CommF_:InvokeServer("LeviathanProgress") or "None"))
				end)
			until not task.wait(1)
		end
	end)
end

GRP_SeaEvent_Frozen_Dimension_Event:AddButton({
	Text = "Buy Spy",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuySpy")
	end
})
GRP_SeaEvent_Frozen_Dimension_Event:AddToggle("Auto_Teleport_Frozen_Dimension", {
	Text = "Auto Teleport Frozen Dimension",
	Default = false,
	Callback = function(p169)
		_G.FrozenTP = p169
	end
})
GRP_SeaEvent_Frozen_Dimension_Event:AddToggle("Auto_Drive_To_Hydra_Island", {
	Text = "Auto Drive To Hydra Island",
	Default = false,
	Callback = function(p170)
		_G.DriveHydra = p170
	end
})
GRP_SeaEvent_Frozen_Dimension_Event:AddToggle("Auto_Attack_Leviathan", {
	Text = "Auto Attack Leviathan",
	Default = false,
	Callback = function(p171)
		_G.AttackLeviathan = p171
	end
})
GRP_Esp_Esp = t1.Esp:AddLeftGroupbox("Esp")
Number = Number or math.random(1, 1000000)
GRP_Esp_Esp:AddToggle("Esp_Berry", {
	Text = "Esp Berry",
	Default = false,
	Callback = function(p172)
		BerryEsp = p172

		if p172 then
			task.spawn(function()
				while BerryEsp do
					if berriesEsp then
						berriesEsp()
					end

					task.wait()
				end
			end)
		else
			for _, child in ipairs(workspace:GetChildren()) do
				if child:IsA("Part") then
					if child.Name:match("BerryEspPart_.*") then
						child:Destroy()
					end
				end
			end
		end
	end
})
GRP_Esp_Esp:AddToggle("Esp_Player", {
	Text = "Esp Player",
	Default = false,
	Callback = function(p173)
		PlayerEsp = p173

		if p173 then
			task.spawn(function()
				while PlayerEsp do
					if EspPly then
						EspPly()
					end

					task.wait()
				end
			end)
		else
			local next_ = next
			local children, v119 = game.Players:GetChildren()

			for _, v in next_, children, v119 do
				pcall(function()
					if v.Character then
						if v.Character:FindFirstChild("Head") then
							if v.Character.Head:FindFirstChild("NameEsp" .. Number) then
								v.Character.Head:FindFirstChild("NameEsp" .. Number):Destroy()
							end
						end
					end
				end)
			end
		end
	end
})
GRP_Esp_Esp:AddToggle("Esp_Chest", {
	Text = "Esp Chest",
	Default = false,
	Callback = function(p174)
		ChestESP = p174

		if p174 then
			task.spawn(function()
				while ChestESP do
					if ChestEsp then
						ChestEsp()
					end

					task.wait()
				end
			end)
		else
			for _, v in ipairs(game:GetService("CollectionService"):GetTagged("_ChestTagged")) do
				local ChestEspAttachment = v:FindFirstChild("ChestEspAttachment")

				if ChestEspAttachment then
					ChestEspAttachment:Destroy()
				end
			end
		end
	end
})
GRP_Esp_Esp:AddToggle("Esp_Fruit", {
	Text = "Esp Fruit",
	Default = false,
	Callback = function(p175)
		DevilFruitESP = p175

		if p175 then
			task.spawn(function()
				while DevilFruitESP do
					if DevEsp then
						DevEsp()
					end

					task.wait()
				end
			end)
		else
			local next_ = next
			local children, v127 = workspace:GetChildren()

			for _, v in next_, children, v127 do
				pcall(function()
					if v:FindFirstChild("Handle") then
						if v.Handle:FindFirstChild("NameEsp" .. Number) then
							v.Handle:FindFirstChild("NameEsp" .. Number):Destroy()
						end
					end
				end)
			end
		end
	end
})
GRP_Esp_Esp:AddToggle("Esp_Island", {
	Text = "Esp Island",
	Default = false,
	Callback = function(p176)
		IslandESP = p176

		if p176 then
			task.spawn(function()
				while IslandESP do
					if LocationEsp then
						LocationEsp()
					end

					task.wait()
				end
			end)
		else
			local next_ = next
			local children, v132 = workspace._WorldOrigin.Locations:GetChildren()

			for _, v in next_, children, v132 do
				pcall(function()
					if v:FindFirstChild("NameEsp") then
						v:FindFirstChild("NameEsp"):Destroy()
					end
				end)
			end
		end
	end
})
GRP_Esp_Esp:AddToggle("Esp_Flower", {
	Text = "Esp Flower",
	Default = false,
	Callback = function(p177)
		FlowerESP = p177

		if p177 then
			task.spawn(function()
				if FlowerESP then
					repeat
						if flowerEsp then
							flowerEsp()
						end

						task.wait()
					until not FlowerESP
				end
			end)
		else
			for _, child in pairs(workspace:GetChildren()) do
				pcall(function()
					if child.Name == "Flower2" or child.Name == "Flower1" then
						if child:FindFirstChild("NameEsp" .. Number) then
							child:FindFirstChild("NameEsp" .. Number):Destroy()
						end
					end
				end)
			end
		end
	end
})
GRP_Esp_Esp:AddToggle("Esp_Legendary_Sword", {
	Text = "Esp Legendary Sword",
	Default = false,
	Callback = function(p178)
		LegenS = p178

		if p178 then
			task.spawn(function()
				while LegenS do
					if LegenSword then
						LegenSword()
					end

					task.wait()
				end
			end)
		elseif workspace:FindFirstChild("Lgd") then
			workspace:FindFirstChild("Lgd"):Destroy()
		end
	end
})
GRP_Esp_Esp:AddToggle("Esp_Haki_Color", {
	Text = "Esp Haki Color",
	Default = false,
	Callback = function(p179)
		ColorEsp = p179

		if p179 then
			task.spawn(function()
				while ColorEsp do
					if HakiClorEsp then
						HakiClorEsp()
					end

					task.wait()
				end
			end)
		elseif workspace:FindFirstChild("Gay") then
			workspace:FindFirstChild("Gay"):Destroy()
		end
	end
})
GRP_Esp_Esp:AddToggle("Esp_Gear", {
	Text = "Esp Gear",
	Default = false,
	Callback = function(p180)
		ESPGear = p180

		if p180 then
			task.spawn(function()
				while ESPGear do
					if gearEsp then
						gearEsp()
					end

					task.wait()
				end
			end)
		else
			local MysticIsland = workspace.Map:FindFirstChild("MysticIsland")
			local pairs_ = pairs
			local descendants = MysticIsland and MysticIsland:GetDescendants() or {}

			for _, descendant in pairs_(descendants) do
				pcall(function()
					if descendant:FindFirstChild("NameEsp") then
						descendant:FindFirstChild("NameEsp"):Destroy()
					end
				end)
			end
		end
	end
})

do
	GRP_Esp_Esp:AddToggle("Esp_SeaEvent_Island", {
		Text = "Esp SeaEvent Island",
		Default = false,
		Callback = function(p181)
			EspEventIsland = p181

			if p181 then
				task.spawn(function()
					while EspEventIsland do
						if EventIslandEsp then
							EventIslandEsp()
						end

						task.wait()
					end
				end)
			else
				for _, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
					pcall(function()
						if child:FindFirstChild("NameEsp") then
							child:FindFirstChild("NameEsp"):Destroy()
						end
					end)
				end
			end
		end
	})
end

GRP_Esp_Esp:AddToggle("Esp_Advanced_Dealer", {
	Text = "Esp Advanced Dealer",
	Default = false,
	Callback = function(p182)
		advanEsp = p182

		if p182 then
			task.spawn(function()
				while advanEsp do
					if AdvanFruitEsp then
						AdvanFruitEsp()
					end

					task.wait()
				end
			end)
		elseif workspace:FindFirstChild("Adv") then
			workspace:FindFirstChild("Adv"):Destroy()
		end
	end
})
GRP_Raids_Fruits_Options = t1.Raids:AddLeftGroupbox("Fruits Options")

do
	local function v144(p183)
		local v145 = tostring(p183)
		local v146

		repeat
			local v147

			v147, v146 = v145:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
			v145 = v147
		until v146 == 0

		return v145
	end
	local function v148()
		local s12 = "Advance Fruit Stock\n"
		local ok, result = pcall(function()
			return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits", true)
		end)

		if ok and result then
			local v152 = false

			for _, v in pairs(result) do
				if v.OnSale then
					v152 = true
					s12 ..= v.Name .. " - $" .. v144(v.Price) .. "\n"
				end
			end

			if not v152 then
				s12 ..= "- No fruit.\n"
			end
		else
			s12 ..= "- Error while retrieving data.\n"
		end

		local v155 = s12 .. "\nNormal Fruit Stock\n"
		local ok2, result2 = pcall(function()
			return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits")
		end)

		if ok2 and result2 then
			local v158 = false

			for _, v in pairs(result2) do
				if v.OnSale then
					v158 = true
					v155 ..= v.Name .. " - $" .. v144(v.Price) .. "\n"
				end
			end

			if not v158 then
				v155 ..= "- No fruit.\n"
			end
		else
			v155 ..= "- Error while retrieving data.\n"
		end

		return v155
	end

	local v161 = GRP_Raids_Fruits_Options:AddLabel("Loading...")

	task.spawn(function()
		while task.wait(60) do
			pcall(function()
				v161:SetText(v148())
			end)
		end
	end)
	pcall(function()
		v161:SetText(v148())
	end)
end

do
	RandomFF = GRP_Raids_Fruits_Options:AddToggle("Auto_Random_Fruit", {
		Text = "Auto Random Fruit",
		Default = false,
		Callback = function(p184)
			_G.Random_Auto = p184
		end
	})
end

do
	DropF = GRP_Raids_Fruits_Options:AddToggle("Auto_Drop_Fruit", {
		Text = "Auto Drop Fruit",
		Default = false,
		Callback = function(p185)
			_G.DropFruit = p185
		end
	})
end

StoredF = GRP_Raids_Fruits_Options:AddToggle("Auto_Store_Fruit", {
	Text = "Auto Store Fruit",
	Default = false,
	Callback = function(p186)
		_G.StoreF = p186
	end
})

do
	TwF = GRP_Raids_Fruits_Options:AddToggle("Auto_Tween_to_Fruit", {
		Text = "Auto Tween to Fruit",
		Default = false,
		Callback = function(p187)
			_G.TwFruits = p187
		end
	})
end

BringF = GRP_Raids_Fruits_Options:AddToggle("Auto_Collect_Fruit", {
	Text = "Auto Collect Fruit",
	Default = false,
	Callback = function(p188)
		_G.InstanceF = p188
	end
})
GRP_Raids_Fruits_Options:AddDropdown("Select_Fruit_Shop", {
	Text = "Select Fruit Shop",
	Values = {
		"Rocket-Rocket",
		"Spin-Spin",
		"Blade-Blade",
		"Spring-Spring",
		"Bomb-Bomb",
		"Smoke-Smoke",
		"Spike-Spike",
		"Flame-Flame",
		"Ice-Ice",
		"Sand-Sand",
		"Dark-Dark",
		"Eagle-Eagle",
		"Diamond-Diamond",
		"Light-Light",
		"Rubber-Rubber",
		"Ghost-Ghost",
		"Magma-Magma",
		"Quake-Quake",
		"Buddha-Buddha",
		"Love-Love",
		"Creation-Creation",
		"Spider-Spider",
		"Sound-Sound",
		"Phoenix-Phoenix",
		"Portal-Portal",
		"Lightning-Lightning",
		"Pain-Pain",
		"Blizzard-Blizzard",
		"Gravity-Gravity",
		"T-Rex-T-Rex",
		"Mammoth-Mammoth",
		"Dough-Dough",
		"Shadow-Shadow",
		"Venom-Venom",
		"Gas-Gas",
		"Control-Control",
		"Spirit-Spirit",
		"Leopard-Leopard",
		"Yeti-Yeti",
		"Kitsune-Kitsune",
		"Dragon-Dragon"
	},
	Default = 1,
	Callback = function(p189)
		getgenv().SelectFruit = p189
	end
})
GRP_Raids_Fruits_Options:AddToggle("Auto_Buy_Fruit_Shop", {
	Text = "Auto Buy Fruit Shop",
	Default = false,
	Callback = function(p190)
		getgenv().AutoBuyFruitSniper = p190
	end
})
GRP_Raids_Dungeon_Event_Raiding = t1.Raids:AddLeftGroupbox("Dungeon Event / Raiding")
DungeonTables = {
	"Flame",
	"Ice",
	"Quake",
	"Light",
	"Dark",
	"String",
	"Rumble",
	"Magma",
	"Human: Buddha",
	"Sand",
	"Bird: Phoenix",
	"Dough"
}
Q = GRP_Raids_Dungeon_Event_Raiding:AddDropdown("Select_Chip", {
	Text = "Select Chip",
	Values = DungeonTables,
	Default = 1,
	Callback = function(p191)
		_G.SelectChip = p191
	end
})
Q = GRP_Raids_Dungeon_Event_Raiding:AddToggle("Auto_Select_Dungeon_Chip", {
	Text = "Auto Select Dungeon Chip",
	Default = false,
	Callback = function(p192)
		_G.AutoSelectDungeon = p192
	end
})

do
	GRP_Raids_Dungeon_Event_Raiding:AddToggle("Get_Fruit_In_Inventory_Below_1M", {
		Text = "Get Fruit In Inventory Below 1M",
		Default = false,
		Callback = function(p193)
			getgenv().AutoGetFruit = p193
		end
	})
end

GRP_Raids_Dungeon_Event_Raiding:AddButton({
	Text = "Buy Dungeon Chips [Beli]",
	Func = function()
		if not GetBP("Special Microchip") then
			replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)
		end
	end
})
GRP_Raids_Dungeon_Event_Raiding:AddButton({
	Text = "Buy Dungeon Chips [Devil Fruit]",
	Func = function()
		if GetBP("Special Microchip") then
			return
		end

		local t7 = {}
		local response, v164 = replicated:WaitForChild("Remotes").CommF_:InvokeServer("GetFruits")

		for _, v in next, response, v164 do
			if v.Price <= 490000 then
				table.insert(t7, v.Name)
			end
		end

		for _, v in pairs(t7) do
			for _ in pairs(DungeonTables) do
				if not GetBP("Special Microchip") then
					replicated.Remotes.CommF_:InvokeServer("LoadFruit", tostring(v))
					replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)
				end
			end
		end
	end
})

do
	AutoChipBeli = GRP_Raids_Dungeon_Event_Raiding:AddToggle("Auto_Buy_Chip_[Beli]", {
		Text = "Auto Buy Chip [Beli]",
		Default = false,
		Callback = function(p194)
			_G.AutoChipBeli = p194
		end
	})
end

AutoChipFruit = GRP_Raids_Dungeon_Event_Raiding:AddToggle("Auto_Buy_Chip_[Devil_Fruit]", {
	Text = "Auto Buy Chip [Devil Fruit]",
	Default = false,
	Callback = function(p195)
		_G.AutoChipFruit = p195
	end
})
StartR = GRP_Raids_Dungeon_Event_Raiding:AddToggle("Auto_Start_Raid", {
	Text = "Auto Start Raid",
	Default = false,
	Callback = function(p196)
		_G.Auto_StartRaid = p196
	end
})

do
	Raiding = GRP_Raids_Dungeon_Event_Raiding:AddToggle("Auto_Raid_+_Next_Island", {
		Text = "Auto Raid + Next Island",
		Default = false,
		Callback = function(p197)
			_G.Raiding = p197
		end
	})
end

KillAuraRaid = GRP_Raids_Dungeon_Event_Raiding:AddToggle("Kill_Aura_(Island_4_&_5)", {
	Text = "Kill Aura (Island 4 & 5)",
	Default = false,
	Callback = function(p198)
		_G.KillAuraRaid = p198
	end
})
GRP_Raids_Dungeon_Event_Raiding:AddToggle("Auto_Awakening", {
	Text = "Auto Awakening",
	Default = false,
	Callback = function(p199)
		_G.Auto_Awakener = p199
	end
})
GRP_Raids_Dungeon_Event_Raiding:AddToggle("Auto_Teleport_To_Lab", {
	Text = "Auto Teleport To Lab",
	Default = false,
	Callback = function(p200)
		_G.TpLab = p200

		local exitTo

		while _G.TpLab do
			task.wait()

			if _G.TpLab then
				if World2 and _G.TpLab then
					exitTo = 1

					break
				elseif World3 and _G.TpLab then
					exitTo = 2

					break
				end
			end
		end

		local exitTo2

		if exitTo == 1 then
			repeat
				_tp(CFrame.new(-6438.73535, 250.645355, -4501.50684))
				exitTo2 = nil

				while _G.TpLab do
					task.wait()

					if _G.TpLab then
						if World2 and _G.TpLab then
							exitTo2 = 1

							break
						elseif World3 and _G.TpLab then
							_tp(CFrame.lookAt(Vector3.new(-5046, 314, -2960), Vector3.new(-5055, 314, -2957)))
						end
					end
				end
			until exitTo2 ~= 1
		elseif exitTo == 2 then
			local exitTo4

			while true do
				_tp(CFrame.lookAt(Vector3.new(-5046, 314, -2960), Vector3.new(-5055, 314, -2957)))

				local exitTo3

				while _G.TpLab do
					task.wait()

					if _G.TpLab then
						if World2 and _G.TpLab then
							exitTo3 = 1

							break
						elseif World3 and _G.TpLab then
							exitTo3 = 2

							break
						end
					end
				end

				if exitTo3 == 1 then
					exitTo4 = 1

					break
				elseif exitTo3 == 2 then
					continue
				end

				break
			end

			if exitTo4 == 1 then
				repeat
					_tp(CFrame.new(-6438.73535, 250.645355, -4501.50684))
					exitTo2 = nil

					while _G.TpLab do
						task.wait()

						if _G.TpLab then
							if World2 and _G.TpLab then
								exitTo2 = 1

								break
							elseif World3 and _G.TpLab then
								_tp(CFrame.lookAt(Vector3.new(-5046, 314, -2960), Vector3.new(-5055, 314, -2957)))
							end
						end
					end
				until exitTo2 ~= 1
			end
		end
	end
})
GRP_Raids_Items_Law_Order_Sword = t1.Raids:AddLeftGroupbox("Items Law/Order Sword")
GRP_Raids_Items_Law_Order_Sword:AddButton({
	Text = "Buy Microchip Law",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Microchip", "2")
	end
})
GRP_Raids_Items_Law_Order_Sword:AddButton({
	Text = "Start Law Raids",
	Func = function()
		fireclickdetector(workspace.Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
	end
})
GRP_Raids_Items_Law_Order_Sword:AddToggle("Auto_Buy_Microchip_Law", {
	Text = "Auto Buy Microchip Law",
	Default = false,
	Callback = function(p201)
		getgenv().AutoBuyMicrochipLaw = p201
	end
})
GRP_Raids_Items_Law_Order_Sword:AddToggle("Auto_Start_Law_Raids", {
	Text = "Auto Start Law Raids",
	Default = false,
	Callback = function(p202)
		getgenv().AutoStartLawRaids = p202
	end
})

do
	GRP_Raids_Items_Law_Order_Sword:AddToggle("Auto_Kill_Law", {
		Text = "Auto Kill Law",
		Default = false,
		Callback = function(p203)
			_G.AutoLawKak = p203
		end
	})
end

GRP_Raids_Raids_Dungeons = t1.Raids:AddLeftGroupbox("Raids Dungeons")
GRP_Raids_Raids_Dungeons:AddToggle("Auto_Farm_Dungeon", {
	Text = "Auto Farm Dungeon",
	Default = false,
	Callback = function(p204)
		_G.AutoFarmDungeon = p204
	end
})
GRP_Raids_Raids_Dungeons:AddToggle("TP_Exit_(1)", {
	Text = "TP Exit (1)",
	Default = false,
	Callback = function(p205)
		_G.TPFloor1 = p205
	end
})

do
	GRP_Raids_Raids_Dungeons:AddToggle("TP_Exit_(2)", {
		Text = "TP Exit (2)",
		Default = false,
		Callback = function(p206)
			_G.TPFloor2 = p206
		end
	})
end

do
	GRP_Raids_Raids_Dungeons:AddToggle("TP_Exit_(3)", {
		Text = "TP Exit (3)",
		Default = false,
		Callback = function(p207)
			_G.TPFloor3 = p207
		end
	})
end

do
	GRP_Raids_Raids_Dungeons:AddToggle("TP_Exit_(4)", {
		Text = "TP Exit (4)",
		Default = false,
		Callback = function(p208)
			_G.TPFloor4 = p208
		end
	})
end

GRP_Combat_Combat_AimBot = t1.Combat:AddLeftGroupbox("Combat / AimBot")

local v174 = GRP_Combat_Combat_AimBot:AddLabel("")

spawn(function()
	while wait(Sec or 0.1) do
		pcall(function()
			local v175 = #game:GetService("Players"):GetPlayers()

			if v175 == 12 then
				v174:SetText("All Players : " .. v175 .. " / 12 [Max]")
			else
				v174:SetText("All Players : " .. v175 .. " / 12")
			end
		end)
	end
end)

local v176 = GRP_Combat_Combat_AimBot:AddLabel("")

Checking_AimStatus = function()
	if _G.AimCam then
		return "Aimbot Camera"
	end

	if _G.AimbotGun then
		return "Aimbot Guns"
	end

	return ""
end
spawn(function()
	while wait(0.2) do
		pcall(function()
			if _G.AimMethod then
				if _G.AimCam or _G.AimbotGun then
					v176:SetText("Aimbot - " .. Checking_AimStatus() .. " : True")
				else
					v176:SetText("Aimbot - Skills : True")
				end
			else
				v176:SetText("Aimbot - Skills : False")
			end
		end)
	end
end)

do
	local t8 = {}
	local Players = game:GetService("Players")

	for _, child in pairs(Players:GetChildren()) do
		table.insert(t8, child.Name)
	end

	GRP_Combat_Combat_AimBot:AddDropdown("Select_Players", {
		Text = "Select Players",
		Values = t8,
		Default = 1,
		Callback = function(p209)
			_G.PlayersList = p209
		end
	})
end

GRP_Combat_Combat_AimBot:AddToggle("Teleport_To_Select_Players", {
	Text = "Teleport To Select Players",
	Default = false,
	Callback = function(p210)
		_G.TpPly = p210
		spawn(function()
			pcall(function()
				if _G.TpPly then
					repeat
						task.wait()

						local _GPlayersList = game:GetService("Players"):FindFirstChild(_G.PlayersList)

						if _GPlayersList and _GPlayersList.Character then
							if _GPlayersList.Character:FindFirstChild("HumanoidRootPart") then
								_tp(_GPlayersList.Character.HumanoidRootPart.CFrame)
							end
						end
					until not _G.TpPly
				end
			end)
		end)
	end
})
GRP_Combat_Combat_AimBot:AddToggle("Spectate_Select_Players", {
	Text = "Spectate Select Players",
	Default = false,
	Callback = function(p211)
		SpectatePlys = p211
		spawn(function()
			repeat
				task.wait(0.1)

				if _G.PlayersList then
					if game:GetService("Players"):FindFirstChild(_G.PlayersList) then
						workspace.Camera.CameraSubject = game:GetService("Players"):FindFirstChild(_G.PlayersList).Character:FindFirstChild("Humanoid")
					end
				end
			until not SpectatePlys

			if plr and plr.Character then
				if plr.Character:FindFirstChild("Humanoid") then
					workspace.Camera.CameraSubject = plr.Character.Humanoid
				end
			end
		end)
	end
})

do
	GRP_Combat_Combat_AimBot:AddDropdown("Select_Aim_Method", {
		Text = "Select Aim Method",
		Values = {
			"Aim Player",
			"Nearest Aim"
		},
		Default = 1,
		Callback = function(p212)
			ABmethod = p212
		end
	})
end

GRP_Combat_Combat_AimBot:AddToggle("Aimbot_Method_Skills", {
	Text = "Aimbot Method Skills",
	Default = false,
	Callback = function(p213)
		_G.AimMethod = p213
	end
})
GRP_Combat_Combat_AimBot:AddToggle("Aimbot_Camera_Closet_Players", {
	Text = "Aimbot Camera Closet Players",
	Default = false,
	Callback = function(p214)
		_G.AimCam = p214
	end
})
GRP_Combat_Quests_Players = t1.Combat:AddLeftGroupbox("Quests Players")

do
	GRP_Combat_Quests_Players:AddButton({
		Text = "Get player quests",
		Func = function()
			pcall(function()
				replicated.Remotes.CommF_:InvokeServer("PlayerHunter")
			end)
		end
	})
end

do
	GRP_Combat_Quests_Players:AddToggle("Auto_Get_PlayerQuest", {
		Text = "Auto Get PlayerQuest",
		Default = false,
		Callback = function(p215)
			_G.AutoReceivePlayerQuest = p215
		end
	})
end

GRP_Combat_Quests_Players:AddToggle("Auto_Kill_Player_Quest", {
	Text = "Auto Kill Player Quest",
	Default = false,
	Callback = function(p216)
		_G.AutoPlayerHunter = p216

		if not p216 then
			Useskill = false
		end
	end
})
GRP_Combat_Quests_Players:AddToggle("Auto_Enable_PvP", {
	Text = "Auto Enable PvP",
	Default = false,
	Callback = function(p217)
		_G.AutoPvP = p217
	end
})

do
	GRP_Combat_Quests_Players:AddToggle("Auto_Safe_Mode", {
		Text = "Auto Safe Mode",
		Default = false,
		Callback = function(p218)
			_G.SafeMode = p218
		end
	})
end

GRP_Combat_LocalPlayer_Settings = t1.Combat:AddLeftGroupbox("LocalPlayer Settings")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local u185 = false
local n2 = 50
local connection
local t9 = {
	f = 0,
	b = 0,
	l = 0,
	r = 0
}
local BodyGyro
local BodyVelocity

local function v191()
	local function v192()
		local Character = LocalPlayer.Character

		if not Character then
			return
		end

		local Humanoid = Character:FindFirstChildOfClass("Humanoid")

		if not Humanoid then
			return
		end

		local MoveDirection = Humanoid.MoveDirection

		t9.f = 0
		t9.b = 0
		t9.l = 0
		t9.r = 0

		if MoveDirection.Z < -0.1 then
			t9.f = 1
		elseif MoveDirection.Z > 0.1 then
			t9.b = 1
		end

		if MoveDirection.X < -0.1 then
			t9.l = 1
		elseif MoveDirection.X > 0.1 then
			t9.r = 1
		end
	end

	local connection2

	connection2 = RunService.Heartbeat:Connect(function()
		if u185 then
			v192()
		elseif connection2 then
			connection2:Disconnect()
		end
	end)
end
local function v197(p219)
	u185 = p219

	if u185 then
		if not LocalPlayer.Character then
			return
		end

		local Humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
		local Torso

		if LocalPlayer.Character:FindFirstChild("Torso") then
			Torso = LocalPlayer.Character.Torso
		else
			Torso = LocalPlayer.Character.UpperTorso
		end

		if not Humanoid or not Torso then
			return
		end

		for _, descendant in ipairs(LocalPlayer.Character:GetDescendants()) do
			if descendant:IsA("BasePart") then
				descendant.CanCollide = false
				descendant.Massless = true
			end
		end

		BodyGyro = Instance.new("BodyGyro", Torso)
		BodyGyro.P = 90000
		BodyGyro.maxTorque = Vector3.new(9e9, 9e9, 9e9)
		BodyGyro.cframe = Torso.CFrame
		BodyVelocity = Instance.new("BodyVelocity", Torso)
		BodyVelocity.velocity = Vector3.new(0, 0, 0)
		BodyVelocity.maxForce = Vector3.new(9e9, 9e9, 9e9)
		Humanoid.PlatformStand = true
		v191()

		local function v202()
			if u185 then
				if LocalPlayer.Character then
					for _, descendant in ipairs(LocalPlayer.Character:GetDescendants()) do
						if descendant:IsA("BasePart") and descendant.CanCollide then
							descendant.CanCollide = false
						end
					end

					if t9.l + t9.r == 0 and t9.f + t9.b == 0 then
						BodyVelocity.velocity = Vector3.new(0, 0, 0)
					else
						BodyVelocity.velocity = (workspace.CurrentCamera.CoordinateFrame.lookVector * (t9.f + t9.b) + (workspace.CurrentCamera.CoordinateFrame * CFrame.new(t9.l + t9.r, (t9.f + t9.b) * 0.2, 0).p - workspace.CurrentCamera.CoordinateFrame.p)) * n2
					end

					BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame

					return
				end
			end
		end

		connection = RunService.Heartbeat:Connect(v202)
	else
		if connection then
			connection:Disconnect()
			connection = nil
		end

		if LocalPlayer.Character then
			local Humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

			if Humanoid then
				Humanoid.PlatformStand = false
			end

			for _, descendant in ipairs(LocalPlayer.Character:GetDescendants()) do
				if descendant:IsA("BasePart") then
					descendant.CanCollide = true
					descendant.Massless = false
				end
			end

			if BodyGyro then
				BodyGyro:Destroy()
			end

			if BodyVelocity then
				BodyVelocity:Destroy()
			end
		end

		t9 = {
			f = 0,
			b = 0,
			l = 0,
			r = 0
		}
	end
end
local function v208(p220)
	n2 = p220
end

GRP_Combat_LocalPlayer_Settings:AddToggle("Enable_Fly", {
	Text = "Enable Fly",
	Default = false,
	Callback = function(p221)
		v197(p221)
	end
})
GRP_Combat_LocalPlayer_Settings:AddSlider({
	Text = "Speed Fly Mode",
	Min = 10,
	Max = 200,
	Default = 50,
	Rounding = 0,
	Callback = function(p222)
		v208(p222)
	end
})
GRP_Combat_LocalPlayer_Settings:AddToggle("Dash_No_Cooldown", {
	Text = "Dash No Cooldown",
	Default = false,
	Callback = function(p223)
		getgenv().DodgeNoCD = p223
	end
})
GRP_Combat_LocalPlayer_Settings:AddToggle("Instance_Mink_V3_[_INF_]", {
	Text = "Instance Mink V3 [ INF ]",
	Default = false,
	Callback = function(p224)
		InfAblities = p224
	end
})
GRP_Combat_LocalPlayer_Settings:AddToggle("Instance_Energy_[_INF_]", {
	Text = "Instance Energy [ INF ]",
	Default = false,
	Callback = function(p225)
		infEnergy = p225

		if p225 and getInfinity_Ability then
			getInfinity_Ability("Energy", infEnergy)
		end
	end
})

do
	GRP_Combat_LocalPlayer_Settings:AddToggle("Instance_Soru_[_INF_]", {
		Text = "Instance Soru [ INF ]",
		Default = false,
		Callback = function(p226)
			_G.InfSoru = p226

			if p226 and getInfinity_Ability then
				getInfinity_Ability("Soru", _G.InfSoru)
			end
		end
	})
end

GRP_Combat_LocalPlayer_Settings:AddToggle("Instance_Observation_Range_[_INF_]", {
	Text = "Instance Observation Range [ INF ]",
	Default = false,
	Callback = function(p227)
		_G.InfiniteObRange = p227

		if p227 and getInfinity_Ability then
			getInfinity_Ability("Observation", _G.InfiniteObRange)
		end
	end
})
GRP_Combat_LocalPlayer_Settings:AddToggle("Ignore_Same_Teams", {
	Text = "Ignore Same Teams",
	Default = false,
	Callback = function(p228)
		_G.NoAimTeam = p228
	end
})

do
	GRP_Combat_LocalPlayer_Settings:AddToggle("Accept_Allies", {
		Text = "Accept Allies",
		Default = false,
		Callback = function(p229)
			_G.AcceptAlly = p229
		end
	})
end

GRP_Travel_Travel_Worlds = t1.Travel:AddLeftGroupbox("Travel - Worlds")
GRP_Travel_Travel_Worlds:AddButton({
	Text = "Travel East Blue (World 1)",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("TravelMain")
	end
})
GRP_Travel_Travel_Worlds:AddButton({
	Text = "Travel Dressrosa (World 2)",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
	end
})
GRP_Travel_Travel_Worlds:AddButton({
	Text = "Travel Zou (World 3)",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("TravelZou")
	end
})
GRP_Travel_Travel_Island = t1.Travel:AddLeftGroupbox("Travel - Island")
Location = {}

for _, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
	table.insert(Location, child.Name)
end

GRP_Travel_Travel_Island:AddDropdown("Select_Travelling", {
	Text = "Select Travelling",
	Values = Location,
	Default = 1,
	Callback = function(p230)
		_G.Island = p230
	end
})
GRP_Travel_Travel_Island:AddToggle("Auto_Travel", {
	Text = "Auto Travel",
	Default = false,
	Callback = function(p231)
		_G.Teleport = p231

		if p231 then
			for _, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
				if child.Name == _G.Island then
					while true do
						wait()
						_tp(child.CFrame * CFrame.new(0, 30, 0))

						if _G.Teleport then
							if Root and Root.CFrame == child.CFrame then
								break
							end
						else
							break
						end
					end
				end
			end
		end
	end
})
GRP_Travel_Travel_Portal = t1.Travel:AddLeftGroupbox("Travel - Portal")

if World1 then
	Location_Portal = {
		"Sky",
		"UnderWater"
	}
elseif World2 then
	Location_Portal = {
		"SwanRoom",
		"Cursed Ship"
	}
elseif World3 then
	Location_Portal = {
		"Castle On The Sea",
		"Mansion Cafe",
		"Hydra Teleport",
		"Canvendish Room",
		"Temple of Time"
	}
end

GRP_Travel_Travel_Portal:AddDropdown("Select_Portal", {
	Text = "Select Portal",
	Values = Location_Portal or {},
	Default = 1,
	Callback = function(p232)
		_G.Island_PT = p232
	end
})
GRP_Travel_Travel_Portal:AddButton({
	Text = "requestEntrance",
	Func = function()
		if _G.Island_PT then
			pcall(function()
				replicated.Remotes.CommF_:InvokeServer("requestEntrance", _G.Island_PT)
			end)
		end
	end
})
GRP_Travel_Travel_NPCs = t1.Travel:AddLeftGroupbox("Travel - NPCs")

for _, child in pairs(replicated.NPCs:GetChildren()) do
	table.insert(NPCList, child.Name)
end

do
	GRP_Travel_Travel_NPCs:AddDropdown("Select_NPCs", {
		Text = "Select NPCs",
		Values = NPCList,
		Default = 1,
		Callback = function(p233)
			_G.SelectNPC = p233
			NPClist = p233
		end
	})
end

GRP_Travel_Travel_NPCs:AddToggle("Auto_Tween_to_NPC", {
	Text = "Auto Tween to NPC",
	Default = false,
	Callback = function(p234)
		_G.TPNpc = p234
		_G.TPNpc_Toggle = p234

		if p234 then
			spawn(function()
				if _G.TPNpc_Toggle then
					local wait_ = wait
					local Sec_ = Sec or 0.1

					while true do
						wait_(Sec_)
						pcall(function()
							local v217, v218, v219 = pairs(replicated.NPCs:GetChildren())
							local v220 = geniter(v217, v218, v219)
							local v221 = table.pack(v220())

							if v221[1] then
								local v222 = v221[3]

								while true do
									if v222.Name ~= (_G.SelectNPC or NPClist) then
										local v223 = table.pack(v220())

										if not v223[1] then
											break
										end

										v222 = v223[3]

										continue
									end

									while v222:FindFirstChild("HumanoidRootPart") do
										_tp(v222.HumanoidRootPart.CFrame)

										while true do
											local v224 = table.pack(v220())

											if v224[1] then
												v222 = v224[3]

												if v222.Name == (_G.SelectNPC or NPClist) then
													break
												end
											else
												return
											end
										end
									end

									local v225 = table.pack(v220())

									if v225[1] then
										v222 = v225[3]

										continue
									end

									break
								end
							end
						end)

						if _G.TPNpc_Toggle then
							wait_ = wait
							Sec_ = Sec or 0.1
						else
							break
						end
					end
				end
			end)
		end
	end
})
GRP_Shop_Shop_Options = t1.Shop:AddLeftGroupbox("Shop Options")
GRP_Shop_Shop_Options:AddButton({
	Text = "Buy Buso",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Buso")
	end
})
GRP_Shop_Shop_Options:AddButton({
	Text = "Buy Geppo",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Geppo")
	end
})
GRP_Shop_Shop_Options:AddButton({
	Text = "Buy Soru",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Soru")
	end
})
GRP_Shop_Shop_Options:AddButton({
	Text = "Buy Ken",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("KenTalk", "Buy")
	end
})
GRP_Shop_Fighting_Style = t1.Shop:AddLeftGroupbox("Fighting - Style")

do
	GRP_Shop_Fighting_Style:AddButton({
		Text = "Buy Black Leg",
		Func = function()
			replicated.Remotes.CommF_:InvokeServer("BuyBlackLeg")
		end
	})
end

do
	GRP_Shop_Fighting_Style:AddButton({
		Text = "Buy Electro",
		Func = function()
			replicated.Remotes.CommF_:InvokeServer("BuyElectro")
		end
	})
end

GRP_Shop_Fighting_Style:AddButton({
	Text = "Buy Fishman Karate",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
	end
})
GRP_Shop_Fighting_Style:AddButton({
	Text = "Buy DragonClaw",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
	end
})

do
	GRP_Shop_Fighting_Style:AddButton({
		Text = "Buy Superhuman",
		Func = function()
			replicated.Remotes.CommF_:InvokeServer("BuySuperhuman")
		end
	})
end

GRP_Shop_Fighting_Style:AddButton({
	Text = "Buy Death Step",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyDeathStep")
	end
})

do
	GRP_Shop_Fighting_Style:AddButton({
		Text = "Buy Sharkman Karate",
		Func = function()
			replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
		end
	})
end

GRP_Shop_Fighting_Style:AddButton({
	Text = "Buy ElectricClaw",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyElectricClaw")
	end
})
GRP_Shop_Fighting_Style:AddButton({
	Text = "Buy DragonTalon",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyDragonTalon")
	end
})
GRP_Shop_Fighting_Style:AddButton({
	Text = "Buy Godhuman",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyGodhuman")
	end
})
GRP_Shop_Fighting_Style:AddButton({
	Text = "Buy SanguineArt",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuySanguineArt")
	end
})
GRP_Shop_Accessory = t1.Shop:AddLeftGroupbox("Accessory")

do
	GRP_Shop_Accessory:AddButton({
		Text = "Buy Tomoe Ring",
		Func = function()
			replicated.Remotes.CommF_:InvokeServer("BuyItem", "Tomoe Ring")
		end
	})
end

GRP_Shop_Accessory:AddButton({
	Text = "Buy Black Cape",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Black Cape")
	end
})
GRP_Shop_Accessory:AddButton({
	Text = "Buy Swordsman Hat",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Swordsman Hat")
	end
})
GRP_Shop_Accessory:AddButton({
	Text = "Buy Bizarre Rifle",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 1)
	end
})
GRP_Shop_Accessory:AddButton({
	Text = "Buy Ghoul Mask",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 2)
	end
})
GRP_Shop_Weapon_World1 = t1.Shop:AddLeftGroupbox("Weapon World1")

do
	GRP_Shop_Weapon_World1:AddButton({
		Text = "Buy Cutlass",
		Func = function()
			replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cutlass")
		end
	})
end

do
	GRP_Shop_Weapon_World1:AddButton({
		Text = "Buy Katana",
		Func = function()
			replicated.Remotes.CommF_:InvokeServer("BuyItem", "Katana")
		end
	})
end

GRP_Shop_Weapon_World1:AddButton({
	Text = "Buy Iron Mace",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Iron Mace")
	end
})
GRP_Shop_Weapon_World1:AddButton({
	Text = "Buy Duel Katana",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Duel Katana")
	end
})
GRP_Shop_Weapon_World1:AddButton({
	Text = "Buy Triple Katana",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Triple Katana")
	end
})
GRP_Shop_Weapon_World1:AddButton({
	Text = "Buy Pipe",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Pipe")
	end
})
GRP_Shop_Weapon_World1:AddButton({
	Text = "Buy Dual-Headed Blade",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual-Headed Blade")
	end
})
GRP_Shop_Weapon_World1:AddButton({
	Text = "Buy Bisento",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Bisento")
	end
})
GRP_Shop_Weapon_World1:AddButton({
	Text = "Buy Soul Cane",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Soul Cane")
	end
})
GRP_Shop_Weapon_World1:AddButton({
	Text = "Buy Slingshot",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Slingshot")
	end
})
GRP_Shop_Weapon_World1:AddButton({
	Text = "Buy Musket",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Musket")
	end
})

do
	GRP_Shop_Weapon_World1:AddButton({
		Text = "Buy Dual Flintlock",
		Func = function()
			replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual Flintlock")
		end
	})
end

GRP_Shop_Weapon_World1:AddButton({
	Text = "Buy Flintlock",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Flintlock")
	end
})
GRP_Shop_Weapon_World1:AddButton({
	Text = "Buy Refined Flintlock",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Refined Flintlock")
	end
})
GRP_Shop_Weapon_World1:AddButton({
	Text = "Buy Cannon",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cannon")
	end
})
GRP_Shop_Weapon_World1:AddButton({
	Text = "Buy Kabucha",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Slingshot", "2")
	end
})
GRP_Shop_Fragments_shop = t1.Shop:AddLeftGroupbox("Fragments shop")
GRP_Shop_Fragments_shop:AddButton({
	Text = "Buy Refund Stats",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
	end
})
GRP_Shop_Fragments_shop:AddButton({
	Text = "Buy Reroll Race",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
	end
})
GRP_Shop_Fragments_shop:AddButton({
	Text = "Buy Ghoul Race",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("Ectoplasm", " Change", 4)
	end
})
GRP_Shop_Fragments_shop:AddButton({
	Text = "Buy Cyborg Race (2.5k)",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("CyborgTrainer", " Buy")
	end
})
GRP_Shop_Fragments_shop:AddButton({
	Text = "Buy Draco Race",
	Func = function()
		task.spawn(function()
			_tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.57855224609375))

			local vector3 = Vector3.new(5814.42724609375, 1208.3267822265625, 884.57855224609375)

			while true do
				task.wait()

				if not plr.Character then
					continue
				end

				if plr.Character.HumanoidRootPart and (plr.Character.HumanoidRootPart.Position - vector3).Magnitude < 1 then
					break
				end
			end

			replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack({ {
				NPC = "Dragon Wizard",
				Command = "DragonRace"
			} }))
		end)
	end
})
GRP_Misc_Server_Function = t1.Misc:AddLeftGroupbox("Server - Function")
GRP_Misc_Server_Function:AddButton({
	Text = "Redeem All Codes",
	Func = function()
		local t10 = {
			"LIGHTNINGABUSE",
			"1LOSTADMIN",
			"ADMINFIGHT",
			"GIFTING_HOURS",
			"NOMOREHACK",
			"BANEXPLOIT",
			"WildDares",
			"BossBuild",
			"GetPranked",
			"EARN_FRUITS",
			"SUB2GAMERROBOT_RESET1",
			"KITT_RESET",
			"Bignews",
			"CHANDLER",
			"Fudd10",
			"fudd10_v2",
			"Sub2UncleKizaru",
			"FIGHT4FRUIT",
			"kittgaming",
			"TRIPLEABUSE",
			"Sub2CaptainMaui",
			"Sub2Fer999",
			"Enyu_is_Pro",
			"Magicbus",
			"JCWK",
			"Starcodeheo",
			"Bluxxy",
			"SUB2GAMERROBOT_EXP1",
			"Sub2NoobMaster123",
			"Sub2Daigrock",
			"Axiore",
			"TantaiGaming",
			"StrawHatMaine",
			"Sub2OfficialNoobie",
			"TheGreatAce",
			"JULYUPDATE_RESET",
			"ADMINHACKED",
			"SEATROLLING",
			"24NOADMIN",
			"ADMIN_TROLL",
			"NEWTROLL",
			"SECRET_ADMIN",
			"staffbattle",
			"NOEXPLOIT",
			"NOOB2ADMIN",
			"CODESLIDE",
			"fruitconcepts",
			"krazydares"
		}
		local Redeem = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):FindFirstChild("Redeem")

		if Redeem then
			for _, v in ipairs(t10) do
				task.wait(0)
				pcall(function()
					if Redeem.InvokeServer then
						Redeem:InvokeServer(v)
					else
						Redeem:FireServer(v)
					end
				end)
			end

			return
		end
	end
})
GRP_Misc_Server_Function:AddButton({
	Text = "Rejoin Server",
	Func = function()
		game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
	end
})

do
	GRP_Misc_Server_Function:AddButton({
		Text = "Hop Server",
		Func = function()
			task.spawn(function()
				local HttpService = game:GetService("HttpService")
				local TeleportService = game:GetService("TeleportService")
				local Players2 = game:GetService("Players")
				local ok, result = pcall(function()
					local response = game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")

					return HttpService:JSONDecode(response).data
				end)

				if ok and result then
					local id

					for _, v in pairs(result) do
						if v.playing < v.maxPlayers then
							id = v.id
						end
					end

					if id then
						pcall(function()
							TeleportService:TeleportToPlaceInstance(game.PlaceId, id, Players2.LocalPlayer)
						end)
					end
				end
			end)
		end
	})
end

do
	GRP_Misc_Server_Function:AddButton({
		Text = "Hop to Lowest Players",
		Func = function()
			local HttpService = game:GetService("HttpService")
			local TeleportService = game:GetService("TeleportService")
			local v242 = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"

			local function v243(p235)
				local v244 = v242
				local v245 = p235 and "&cursor=" .. p235
				local response = game:HttpGet(v244 .. (v245 or ""))

				return HttpService:JSONDecode(response)
			end

			local nextPageCursor
			local v248

			repeat
				local v249 = v243(nextPageCursor)

				v248 = v249.data[1]
				nextPageCursor = v249.nextPageCursor
			until v248

			TeleportService:TeleportToPlaceInstance(game.PlaceId, v248.id, plr)
		end
	})
end

GRP_Misc_Server_Function:AddButton({
	Text = "Hop to Lowest Pings Server",
	Func = function()
		local HttpService = game:GetService("HttpService")
		local TeleportService = game:GetService("TeleportService")
		local Stats = game:GetService("Stats")

		local function v253(p236, p237)
			local v254 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?limit=%d", p236, p237)
			local ok, result = pcall(function()
				return HttpService:JSONDecode(game:HttpGet(v254))
			end)

			if ok and result and result.data then
				return result.data
			end

			return nil
		end

		local v257 = v253(game.PlaceId, 100)

		if not v257 then
			return
		end

		local v258 = v257[1]

		for _, v in pairs(v257) do
			if v.ping < v258.ping and v.playing < v.maxPlayers then
				v258 = v
			end
		end

		if tonumber(Stats.Network.ServerStatsItem["Data Ping"]:GetValueString():match("(%d+)")) >= 100 then
			TeleportService:TeleportToPlaceInstance(game.PlaceId, v258.id)
		end
	end
})

do
	GRP_Misc_Server_Function:AddInput("Input_Job_Id", {
		Text = "Input Job Id",
		Default = "",
		Placeholder = "Job ID",
		Callback = function(p238)
			_G.Rechat = p238
		end
	})
end

GRP_Misc_Server_Function:AddButton({
	Text = "Teleport [Job ID]",
	Func = function()
		if _G.Rechat and _G.Rechat ~= "" then
			game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, _G.Rechat, plr)
		end
	end
})
GRP_Misc_Server_Function:AddButton({
	Text = "Copy JobID",
	Func = function()
		setclipboard(tostring(game.JobId))
	end
})
GRP_Misc_Player_Gui_Others = t1.Misc:AddLeftGroupbox("Player Gui / Others")
GRP_Misc_Player_Gui_Others:AddButton({
	Text = "Open Awakenings Expert",
	Func = function()
		if plr and plr.PlayerGui and plr.PlayerGui.Main then
			if plr.PlayerGui.Main:FindFirstChild("AwakeningToggler") then
				plr.PlayerGui.Main.AwakeningToggler.Visible = true
			end
		end
	end
})
GRP_Misc_Player_Gui_Others:AddButton({
	Text = "Open Title Selection",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("getTitles", true)

		if plr and plr.PlayerGui and plr.PlayerGui.Main then
			if plr.PlayerGui.Main:FindFirstChild("Titles") then
				plr.PlayerGui.Main.Titles.Visible = true
			end
		end
	end
})
DisbleChat = GRP_Misc_Player_Gui_Others:AddToggle("Disable_Chat_GUI", {
	Text = "Disable Chat GUI",
	Default = false,
	Callback = function(p239)
		_G.Rechat = p239

		local StarterGui = game:GetService("StarterGui")

		if _G.Rechat == true then
			StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
		else
			StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
		end
	end
})

do
	DisbleLeaderB = GRP_Misc_Player_Gui_Others:AddToggle("Disable_Leader_Board_GUI", {
		Text = "Disable Leader Board GUI",
		Default = false,
		Callback = function(p240)
			ReLeader = p240

			local StarterGui = game:GetService("StarterGui")

			if ReLeader == true then
				StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
			else
				StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
			end
		end
	})
end

GRP_Misc_Player_Gui_Others:AddButton({
	Text = "Set Pirate Team",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("SetTeam", "Pirates")
	end
})
GRP_Misc_Player_Gui_Others:AddButton({
	Text = "Set Marine Team",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("SetTeam", "Marines")
	end
})

do
	UnPortal = GRP_Misc_Player_Gui_Others:AddToggle("Unlock_All_Portals", {
		Text = "Unlock All Portals",
		Default = false,
		Callback = function(p241)
			_G.PortalUnLock = p241
		end
	})
end

GRP_Misc_Graphics_Haki_Stats = t1.Misc:AddLeftGroupbox("Graphics / Haki Stats")
HakiSt = {
	"State 0",
	"State 1",
	"State 2",
	"State 3",
	"State 4",
	"State 5"
}
HakiStat = GRP_Misc_Graphics_Haki_Stats:AddDropdown("Select_Haki_States", {
	Text = "Select Haki States",
	Values = HakiSt,
	Default = 1,
	Callback = function(p242)
		_G.SelectStateHaki = p242
	end
})
GRP_Misc_Graphics_Haki_Stats:AddButton({
	Text = "ChangeBusoStage",
	Func = function()
		replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", ({
			["State 0"] = 0,
			["State 1"] = 1,
			["State 2"] = 2,
			["State 3"] = 3,
			["State 4"] = 4,
			["State 5"] = 5
		})[_G.SelectStateHaki] or 0)
	end
})
rtxM = GRP_Misc_Graphics_Haki_Stats:AddToggle("Turn_on_RTX_Mode", {
	Text = "Turn on RTX Mode",
	Default = false,
	Callback = function(p243)
		_G.RTXMode = p243

		for _, child in pairs(game.Lighting:GetChildren()) do
			if child.Name == "RTXColorCorrection" or child.Name == "RTXTint" then
				child:Destroy()
			end
		end

		if _G.RTXMode then
			local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect", game.Lighting)

			ColorCorrectionEffect.Name = "RTXColorCorrection"

			local ColorCorrectionEffect2 = Instance.new("ColorCorrectionEffect", game.Lighting)

			ColorCorrectionEffect2.Name = "RTXTint"
			OldAmbient = game.Lighting.Ambient
			OldBrightness = game.Lighting.Brightness
			OldColorShift_Top = game.Lighting.ColorShift_Top
			ColorCorrectionEffect.Brightness = 0.176
			ColorCorrectionEffect.Contrast = 0.39
			ColorCorrectionEffect.TintColor = Color3.fromRGB(217, 145, 57)
			ColorCorrectionEffect2.TintColor = Color3.fromRGB(217, 145, 57)
			game.Lighting.FogEnd = 999
			spawn(function()
				while _G.RTXMode do
					wait()
					game.Lighting.Ambient = Color3.fromRGB(33, 33, 33)
					game.Lighting.Brightness = 0.3

					if not _G.RTXMode then
						break
					end

					if not plr.Character then
						continue
					end

					local exitTo

					repeat
						if plr.Character:FindFirstChild("HumanoidRootPart") then
							if not plr.Character.HumanoidRootPart:FindFirstChild("RTXPointLight") then
								local PointLight = Instance.new("PointLight")

								PointLight.Name = "RTXPointLight"
								PointLight.Parent = plr.Character.HumanoidRootPart
								PointLight.Range = 15
								PointLight.Color = Color3.fromRGB(217, 145, 57)
							end
						end

						exitTo = nil

						while _G.RTXMode do
							wait()
							game.Lighting.Ambient = Color3.fromRGB(33, 33, 33)
							game.Lighting.Brightness = 0.3

							if not _G.RTXMode then
								break
							end

							if plr.Character then
								exitTo = 1

								break
							end
						end
					until exitTo ~= 1

					return
				end
			end)
		else
			pcall(function()
				if OldAmbient then
					game.Lighting.Ambient = OldAmbient
				end

				if OldBrightness then
					game.Lighting.Brightness = OldBrightness
				end

				if OldColorShift_Top then
					game.Lighting.ColorShift_Top = OldColorShift_Top
				end

				game.Lighting.FogEnd = 2500
			end)

			for _, child in pairs(game.Lighting:GetChildren()) do
				if child.Name == "RTXColorCorrection" or child.Name == "RTXTint" then
					child:Destroy()
				end
			end

			if plr.Character then
				if plr.Character:FindFirstChild("HumanoidRootPart") then
					local RTXPointLight = plr.Character.HumanoidRootPart:FindFirstChild("RTXPointLight")

					if RTXPointLight then
						RTXPointLight:Destroy()
					end
				end
			end
		end
	end
})
GRP_Misc_Graphics_Haki_Stats:AddButton({
	Text = "Turn on Fast Mode",
	Func = function()
		local descendants, v273 = workspace:GetDescendants()

		for _, v in next, descendants, v273 do
			if table.find(Past, v.ClassName) then
				v.Material = "Plastic"
			end
		end
	end
})
GRP_Misc_Graphics_Haki_Stats:AddButton({
	Text = "Turn on Low CPU",
	Func = function()
		if LowCpu then
			LowCpu()
		end
	end
})
GRP_Misc_Graphics_Haki_Stats:AddButton({
	Text = "Turn on increase Boats",
	Func = function()
		for _, child in pairs(workspace.Boats:GetChildren()) do
			if tostring(child.Owner.Value) == tostring(plr.Name) then
				for _, descendant in pairs(child:GetDescendants()) do
					if descendant:IsA("VehicleSeat") then
						descendant.MaxSpeed = 350
						descendant.Torque = 0.2
						descendant.TurnSpeed = 5
						descendant.HeadsUpDisplay = true
					end
				end
			end
		end
	end
})
GRP_Misc_Graphics_Haki_Stats:AddButton({
	Text = "Remove Sky Fog",
	Func = function()
		for _, child in pairs(game.Lighting:GetChildren()) do
			if child.Name == "Sky" or child.Name == "LightingLayers" or child.Name == "SeaTerrorCC" or child.Name == "FantasySky" then
				child:Destroy()
			end
		end
	end
})
GRP_Misc_Configure_God = t1.Misc:AddLeftGroupbox("Configure - God")
GRP_Misc_Configure_God:AddButton({
	Text = "Rain Fruits (Client)",
	Func = function()
		if replicated:FindFirstChild("Assets") then
			if replicated.Assets:FindFirstChild("Models") then
				local children = replicated.Assets.Models:GetChildren()

				for _, child in pairs(children) do
					if child:IsA("Model") and child.Name ~= "IceSpikes4" then
						local clone = child:Clone()

						clone.Parent = workspace

						if clone:FindFirstChild("Float") then
							clone.Float:Destroy()
						end

						if plr.Character then
							if plr.Character:FindFirstChild("HumanoidRootPart") then
								clone:SetPrimaryPartCFrame(CFrame.new(plr.Character.HumanoidRootPart.Position + Vector3.new(math.random(-50, 50), 100, math.random(-50, 50))))
							end
						end
					end
				end
			end
		end
	end
})

do
	briggt1 = GRP_Misc_Configure_God:AddToggle("Turn_on_Full_Bright", {
		Text = "Turn on Full Bright",
		Default = false,
		Callback = function(p244)
			_G.SelectDN = p244

			if p244 then
				Lighting.Ambient = Color3.new(1, 1, 1)
				Lighting.ColorShift_Bottom = Color3.new(1, 1, 1)
				Lighting.ColorShift_Top = Color3.new(1, 1, 1)
			else
				Lighting.Ambient = Color3.new(0, 0, 0)
				Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
				Lighting.ColorShift_Top = Color3.new(0, 0, 0)
			end
		end
	})
end

do
	DayN = GRP_Misc_Configure_God:AddDropdown("Select_Time", {
		Text = "Select Time",
		Values = {
			"Day",
			"Night"
		},
		Default = 1,
		Callback = function(p245)
			_G.SelectDN = p245
		end
	})
end

dayornight = GRP_Misc_Configure_God:AddToggle("Turn_on_Time", {
	Text = "Turn on Time",
	Default = false,
	Callback = function(p246)
		_G.daylightN = p246
	end
})

do
	walkWater = GRP_Misc_Configure_God:AddToggle("Turn_on_Walk_on_Water", {
		Text = "Turn on Walk on Water",
		Default = false,
		Callback = function(p247)
			_G.WalkWater_Part = p247
			pcall(function()
				if _G.WalkWater_Part then
					game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 112, 1000)
				else
					game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 80, 1000)
				end
			end)
		end
	})
end

do
	iceWalk = GRP_Misc_Configure_God:AddToggle("Turn_on_Ice_Walk", {
		Text = "Turn on Ice Walk",
		Default = false,
		Callback = function(p248)
			_G.WalkWater = p248
		end
	})
end

lib:Notify({
	Title = "Koko Hub",
	Description = "Koko Hub comeback",
	Icon = "rbxassetid://98702882919451",
	Duration = 5
})
