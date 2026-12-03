local localPlayer, TweenService, ReplicatedStorage, localPlayer2

do
	local v75

	do
		v75 = debug
		print("[SkiTaKi DEBUG] Script bat dau chay...")
		ply = game.Players
		getfenv().plr = ply.LocalPlayer
		getfenv().Root = plr.Character.HumanoidRootPart
		getfenv().replicated = game:GetService("ReplicatedStorage")
		local str = "SoulGuitar"
		getfenv().Lv = game.Players.LocalPlayer.Data.Level.Value
		getfenv().TeleportService = game:GetService("TeleportService")
		getfenv().TW = game:GetService("TweenService")
		getfenv().Lighting = game:GetService("Lighting")
		getfenv().Enemies = workspace.Enemies
		getfenv().vim1 = game:GetService("VirtualInputManager")
		getfenv().vim2 = game:GetService("VirtualUser")
		getfenv().TeamSelf = plr.Team
		getfenv().RunSer = game:GetService("RunService")
		getfenv().Stats = game:GetService("Stats")
		getfenv().Energy = plr.Character.Energy.Value
		getfenv().BringConnections = {}
		getfenv().BossList = {}
		getfenv().MaterialList = {}
		getfenv().NPCList = {}
		shouldTween = false
		getfenv()[str] = false
		getfenv().KenTest = true
		getfenv().debug = false
		Brazier1 = false
		Brazier2 = false
		Brazier3 = false
		Sec = 0.1
		ClickState = 0
		Num_self = 25
		QUEST_ACCEPT_GRACE = 1.5
		alreadyTeleported = false
		teleporting = false
		farmRunning = false
		lastQuestAccept = 0
		print("[SkiTaKi DEBUG] Cho game load...")

		repeat
			if plr.PlayerGui:WaitForChild("Main"):WaitForChild("Loading") then
				game:IsLoaded()
			end

			wait()
		until nil

		print("[SkiTaKi DEBUG] Game loaded xong")
		World1 = game.PlaceId == 2753915549 or game.PlaceId == 85211729168715
		World2 = game.PlaceId == 4442272183 or game.PlaceId == 79091703265657
		local flag15 = game.PlaceId == 7449423635 or game.PlaceId == 100117331123089
		getfenv().World3 = flag15
		Sea = World1 or World2 or World3

		Marines = function()
			replicated.Remotes.CommF_:InvokeServer("SetTeam", "Marines")
		end

		Pirates = function()
			replicated.Remotes.CommF_:InvokeServer("SetTeam", "Pirates")
		end

		do
			local tbl4 = { [1] = "TravelMain", [2] = "TravelDressrosa", [3] = "TravelZou" }

			getfenv().TravelToWorld = function(arg)
				local v78 = tbl4[arg]
				if not v78 then
					return false
				end

				return (pcall(function()
					replicated.Remotes.CommF_:InvokeServer(v78)
				end))
			end
		end

		if World1 then
			BossList = {
				"The Gorilla King",
				"Bobby",
				"The Saw",
				"Yeti",
				"Mob Leader",
				"Vice Admiral",
				"Saber Expert",
				"Warden",
				"Chief Warden",
				"Swan",
				"Magma Admiral",
				"Fishman Lord",
				"Wysper",
				"Thunder God",
				"Cyborg",
				"Ice Admiral",
				"Greybeard",
			}
		elseif World2 then
			BossList = {
				"Diamond",
				"Jeremy",
				"Orbitus",
				"Don Swan",
				"Smoke Admiral",
				"Awakened Ice Admiral",
				"Tide Keeper",
				"Darkbeard",
				"Cursed Captain",
				"Order",
			}
		elseif World3 then
			BossList = {
				"Stone",
				"Hydra Leader",
				"Kilo Admiral",
				"Captain Elephant",
				"Beautiful Pirate",
				"Cake Queen",
				"Dough King",
				"Longma",
				"Soul Reaper",
				"Tyrant of the Skies",
			}
		end

		if World1 then
			MaterialList = { "Leather + Scrap Metal", "Angel Wings", "Magma Ore", "Fish Tail" }
		elseif World2 then
			MaterialList = {
				"Leather + Scrap Metal",
				"Radioactive Material",
				"Ectoplasm",
				"Mystic Droplet",
				"Magma Ore",
				"Vampire Fang",
			}
		elseif World3 then
			MaterialList = {
				"Scrap Metal",
				"Demonic Wisp",
				"Conjured Cocoa",
				"Dragon Scale",
				"Gunpowder",
				"Fish Tail",
				"Mini Tusk",
			}
		end

		Remotes = {
			RFSubmarineWorkerSpeak = replicated.Modules.Net["RF/SubmarineWorkerSpeak"],
			RFJobsRemoteFunction = replicated.Modules.Net["RF/JobsRemoteFunction"],
			RFCraft = replicated:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/Craft"),
		}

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
			"Dough",
		}

		getfenv().RenMon = { "Snow Lurker", "Arctic Warrior", "Hidden Key", "Awakened Ice Admiral" }

		getfenv().CursedTables = {
			Mob = "Mythological Pirate",
			Mob2 = "Cursed Skeleton",
			"Hell's Messenger",
			Mob3 = "Cursed Skeleton",
			"Heaven's Guardian",
		}

		getfenv().Past = { "Part", "SpawnLocation", "Terrain", "WedgePart", "MeshPart" }
		getfenv().BartMon = { "Swan Pirate", "Jeremy" }
		getfenv().CitizenTable = { "Forest Pirate", "Captain Elephant" }
		getfenv().Human_v3_Mob = { "Fajita", "Jeremy", "Diamond" }

		getfenv().AllBoats = {
			"Beast Hunter",
			"Lantern",
			"Guardian",
			"Grand Brigade",
			"Dinghy",
			"Sloop",
			"The Sentinel",
		}

		getfenv().mastery1 = { "Cookie Crafter" }
		getfenv().mastery2 = { "Reborn Skeleton" }

		do
			local function fn15()
				local ok2, result = pcall(function()
					return require(game:GetService("ReplicatedStorage").Effect.Container.Death)
				end)

				if ok2 and type(result) == "function" then
					hookfunction(result, function()
					end)
				end
			end

			getfenv().PosMsList = {
				["Pirate Millionaire"] = CFrame.new(-712.82727050781, 98.577049255371, 5711.9541015625),
				["Pistol Billionaire"] = CFrame.new(-723.43316650391, 147.42906188965, 5931.9931640625),
				["Dragon Crew Warrior"] = CFrame.new(7021.5043945313, 55.762702941895, -730.12908935547),
				["Dragon Crew Archer"] = CFrame.new(6625, 378, 244),
				["Female Islander"] = CFrame.new(4692.7939453125, 797.97668457031, 858.84802246094),
				["Venomous Assailant"] = CFrame.new(4902, 670, 39),
				["Marine Commodore"] = CFrame.new(2401, 123, -7589),
				["Marine Rear Admiral"] = CFrame.new(3588, 229, -7085),
				["Fishman Raider"] = CFrame.new(-10941, 332, -8760),
				["Fishman Captain"] = CFrame.new(-11035, 332, -9087),
				["Forest Pirate"] = CFrame.new(-13446, 413, -7760),
				["Mythological Pirate"] = CFrame.new(-13510, 584, -6987),
				["Jungle Pirate"] = CFrame.new(-11778, 426, -10592),
				["Musketeer Pirate"] = CFrame.new(-13282, 496, -9565),
				["Reborn Skeleton"] = CFrame.new(-8764, 142, 5963),
				["Living Zombie"] = CFrame.new(-10227, 421, 6161),
				["Demonic Soul"] = CFrame.new(-9579, 6, 6194),
				["Posessed Mummy"] = CFrame.new(-9579, 6, 6194),
				["Peanut Scout"] = CFrame.new(-1993, 187, -10103),
				["Peanut President"] = CFrame.new(-2215, 159, -10474),
				["Ice Cream Chef"] = CFrame.new(-877, 118, -11032),
				["Ice Cream Commander"] = CFrame.new(-877, 118, -11032),
				["Cookie Crafter"] = CFrame.new(-2021, 38, -12028),
				["Cake Guard"] = CFrame.new(-2024, 38, -12026),
				["Baking Staff"] = CFrame.new(-1932, 38, -12848),
				["Head Baker"] = CFrame.new(-1932, 38, -12848),
				["Cocoa Warrior"] = CFrame.new(95, 73, -12309),
				["Chocolate Bar Battler"] = CFrame.new(647, 42, -12401),
				["Sweet Thief"] = CFrame.new(116, 36, -12478),
				["Candy Rebel"] = CFrame.new(47, 61, -12889),
				Ghost = CFrame.new(5251, 5, 1111),
			}

			getfenv().EquipWeapon = function(arg)
				if not arg then
					return
				end

				if plr.Backpack:FindFirstChild(arg) then
					local humanoid = plr.Character.Humanoid
					local equipTool = humanoid.EquipTool
					equipTool(humanoid, plr.Backpack:FindFirstChild(arg))
				end
			end

			getfenv().weaponSc = function(arg)
				local v78 = pairs

				for v81, v82 in v78(plr.Backpack:GetChildren()) do
					if v82:IsA("Tool") then
						if v82.ToolTip == arg then
							EquipWeapon(v82.Name)
						end
					end
				end
			end

			pcall(fn15)
		end

		pcall(function()
			local v78 = require
			local v79 = v78(game:GetService("ReplicatedStorage"):WaitForChild("GuideModule", 5))

			if v79 and type(v79.ChangeDisplayedNPC) == "function" then
				hookfunction(v79.ChangeDisplayedNPC, function()
				end)
			end
		end)

		do
			local function fn15()
				local playerGui = game.Players.LocalPlayer.PlayerGui
				local trackedQuestFrame = playerGui:FindFirstChild("TrackedQuestFrame")
				local frame = trackedQuestFrame and trackedQuestFrame:FindFirstChild("Frame")
				local header = frame and frame:FindFirstChild("header")
				local v79 = header and header:FindFirstChild("abandonQuestButton")
				return v79 and v79.Visible == true or false
			end

			getfenv().HasQuest = fn15
		end

		do
			local function fn15()
				local playerGui = game.Players.LocalPlayer.PlayerGui
				local trackedQuestFrame = playerGui:FindFirstChild("TrackedQuestFrame")
				local frame = trackedQuestFrame and trackedQuestFrame:FindFirstChild("Frame")
				local v79 = frame and frame:FindFirstChild("questTitle")
				return v79 and v79.Text or ""
			end

			GetQuestTitle = fn15
		end

		Rock = workspace:FindFirstChild("Rocks")

		if Rock then
			Rock:Destroy()
		end

		do
			local function fn15()
				local lightingLayers = game:GetService("Lighting"):FindFirstChild("LightingLayers")

				if lightingLayers then
					local darkFog = lightingLayers:FindFirstChild("DarkFog")

					if darkFog then
						darkFog:Destroy()
					end
				end
			end

			gay = fn15()
			getfenv().Attack = {}
		end

		Attack.__index = Attack

		Attack.Alive = function(arg)
			if not arg or not arg.Parent then
				return
			end
			local humanoid = arg:FindFirstChild("Humanoid")
			return humanoid and humanoid.Health > 0
		end

		local function pos(arg, arg2)
			return (Root.Position - arg.Position).Magnitude <= arg2
		end

		Attack.Pos = pos

		local function dist(arg, arg2)
			return (Root.Position - arg:FindFirstChild("HumanoidRootPart").Position).Magnitude <= arg2
		end

		Attack.Dist = dist

		Attack.DistH = function(arg, arg2)
			return (Root.Position - arg:FindFirstChild("HumanoidRootPart").Position).Magnitude > arg2
		end

		do
			local function fn15(arg, arg2)
				local skiTaKiImported = getgenv().SkiTaKiImported
				if skiTaKiImported then
					return skiTaKiImported.Kill(arg, arg2)
				end
			end

			local function kill(arg, arg2)
				fn15(arg, arg2)
			end

			Attack.Kill = kill

			Attack.Kill2 = function(arg, arg2)
				fn15(arg, arg2)
			end

			local function dungeon(arg, arg2)
				fn15(arg, arg2)
			end

			Attack.dungeon = dungeon

			local function sword(arg, arg2)
				fn15(arg, arg2)
				weaponSc("Sword")
			end

			Attack.Sword = sword
		end

		local function killSea(arg, arg2)
			local parent = arg
			local v78 = arg2

			if arg then
				parent = arg.Parent and v78
			end

			if parent then
				if not arg:GetAttribute("Locked") then
					arg:SetAttribute("Locked", arg.HumanoidRootPart.CFrame)
				end

				PosMon = arg:GetAttribute("Locked").Position
				EquipWeapon(_G.SelectWeapon)
				local tool = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
				if not tool then
					return
				end

				if tool.ToolTip == "Blox Fruit" then
					local cframe = CFrame.Angles
					_tp(arg.HumanoidRootPart.CFrame * CFrame.new(0, 10, 0) * cframe(0, math.rad(90), 0))
				else
					notween(arg.HumanoidRootPart.CFrame * CFrame.new(0, 50, 8))
					wait(0.85)
					notween(arg.HumanoidRootPart.CFrame * CFrame.new(0, 400, 0))
					wait(1)
				end
			end
		end

		Attack.KillSea = killSea
		local str2, str3, str4, str5, str6

		do
			local function fn15(arg, arg2)
				if arg == "Melee" then
					if plr.Data.Points.Value ~= 0 then
						replicated.Remotes.CommF_:InvokeServer("AddPoint", "Melee", arg2)
					end
				elseif arg == "Defense" then
					if plr.Data.Points.Value ~= 0 then
						replicated.Remotes.CommF_:InvokeServer("AddPoint", "Defense", arg2)
					end
				elseif arg == "Sword" then
					if plr.Data.Points.Value ~= 0 then
						replicated.Remotes.CommF_:InvokeServer("AddPoint", "Sword", arg2)
					end
				elseif arg == "Gun" then
					if plr.Data.Points.Value ~= 0 then
						replicated.Remotes.CommF_:InvokeServer("AddPoint", "Gun", arg2)
					end
				elseif arg == "Devil" then
					if plr.Data.Points.Value ~= 0 then
						replicated.Remotes.CommF_:InvokeServer("AddPoint", "Demon Fruit", arg2)
					end
				end
			end

			statsSetings = fn15
			local tbl4 = Settings or {}
			str2 = "getInfinity_Ability"
			str3 = "CheckHauntedCrew"
			str4 = "CheckTerrorShark"
			str5 = "CheckLeviathan"
			str6 = "CheckBoat"
			Settings = tbl4
		end

		local str7 = "CheckShark"
		Settings["Bring Mob"] = Settings["Bring Mob"] ~= false
		local str8 = "GetBP"
		Settings["Bring Mob Count"] = Settings["Bring Mob Count"] or 2

		do
			local function fn15(arg, arg2)
				if arg == "Melee" then
					weaponSc("Melee")

					if arg2 == "Z" then
						vim1:SendKeyEvent(true, "Z", false, game)
						vim1:SendKeyEvent(false, "Z", false, game)
					elseif arg2 == "X" then
						vim1:SendKeyEvent(true, "X", false, game)
						vim1:SendKeyEvent(false, "X", false, game)
					elseif arg2 == "C" then
						vim1:SendKeyEvent(true, "C", false, game)
						vim1:SendKeyEvent(false, "C", false, game)
					end
				elseif arg == "Sword" then
					weaponSc("Sword")

					if arg2 == "Z" then
						vim1:SendKeyEvent(true, "Z", false, game)
						vim1:SendKeyEvent(false, "Z", false, game)
					elseif arg2 == "X" then
						vim1:SendKeyEvent(true, "X", false, game)
						vim1:SendKeyEvent(false, "X", false, game)
					end
				elseif arg == "Blox Fruit" then
					weaponSc("Blox Fruit")

					if arg2 == "Z" then
						vim1:SendKeyEvent(true, "Z", false, game)
						vim1:SendKeyEvent(false, "Z", false, game)
					elseif arg2 == "X" then
						vim1:SendKeyEvent(true, "X", false, game)
						vim1:SendKeyEvent(false, "X", false, game)
					elseif arg2 == "C" then
						vim1:SendKeyEvent(true, "C", false, game)
						vim1:SendKeyEvent(false, "C", false, game)
					elseif arg2 == "V" then
						vim1:SendKeyEvent(true, "V", false, game)
						vim1:SendKeyEvent(false, "V", false, game)
					end
				elseif arg == "Gun" then
					weaponSc("Gun")

					if arg2 == "Z" then
						vim1:SendKeyEvent(true, "Z", false, game)
						vim1:SendKeyEvent(false, "Z", false, game)
					elseif arg2 == "X" then
						vim1:SendKeyEvent(true, "X", false, game)
						vim1:SendKeyEvent(false, "X", false, game)
					end
				end

				if arg == "nil" and arg2 == "Y" then
					vim1:SendKeyEvent(true, "Y", false, game)
					vim1:SendKeyEvent(false, "Y", false, game)
				end
			end

			Useskills = fn15
		end

		local str9 = "CheckPirateGrandBrigade"
		getgenv().AimSkill = false
		getgenv().AimRadius = 2500
		getgenv().AimPos = nil
		local str10 = "GetM"
		getgenv().AimTarget = nil
		local str11 = "GetWP"
		getgenv().SelectedPlayer = nil
		local str12, str13, str14, str15, str16

		do
			local Players = game:GetService("Players")
			str12 = "collectFruits"
			localPlayer = Players.LocalPlayer
			local mouse = localPlayer:GetMouse()
			str13 = "CheckFishCrew"

			local function fn15()
				local character = localPlayer.Character
				if not character or not character:FindFirstChild("HumanoidRootPart") then
					return nil
				end

				if getgenv().SelectedPlayer then
					local v79 = getgenv().SelectedPlayer

					if v79 and v79.Character and v79.Character:FindFirstChild("HumanoidRootPart") and v79.Character:FindFirstChild("Humanoid") then
						if v79.Character.Humanoid.Health > 0 then
							return v79.Character.HumanoidRootPart
						end
					end
				end

				local v79 = nil
				local aimRadius = getgenv().AimRadius
				local flag12 = pairs

				for v82, v83 in flag12(Players:GetPlayers()) do
					if v83 ~= localPlayer and v83.Character and v83.Character:FindFirstChild("HumanoidRootPart") and v83.Character:FindFirstChild("Humanoid") and v83.Character.Humanoid.Health > 0 and v83.Team ~= localPlayer.Team then
						local humanoidRootPart = v83.Character.HumanoidRootPart
						local magnitude = (character.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude
						flag12 = magnitude < aimRadius

						if flag12 then
							flag12 = humanoidRootPart
							v79 = flag12
							aimRadius = magnitude
						end
					end
				end

				return v79
			end

			str14 = "CheckPiranha"
			local n_8 = 0

			game:GetService("RunService").Heartbeat:Connect(function()
				if getgenv().AimSkill then
					local now = tick()
					if now - n_8 < 0.05 then
						return
					end
					n_8 = now
					local v79 = fn15()

					if v79 then
						getgenv().AimTarget = v79
						local position = v79.Position
						getgenv().AimPos = position
					else
						getgenv().AimTarget = nil
						getgenv().AimPos = nil
					end
				end
			end)

			local v79 = getrawmetatable(game)
			str15 = "DropFruits"
			local namecall = v79.__namecall
			local index = v79.__index
			setreadonly(v79, false)

			local function fn16(arg, arg2)
				if getgenv().AimSkill and getgenv().AimPos and getgenv().AimTarget then
					if arg == mouse then
						if arg2 == "Hit" or arg2 == "hit" then
							return CFrame.new(getgenv().AimPos)
						end

						if arg2 == "Target" or arg2 == "target" then
							return getgenv().AimTarget
						end
					end
				end

				return index(arg, arg2)
			end

			local v80 = newcclosure(fn16)

			local function fn17(...)
				local v81 = ...
				local v82 = getnamecallmethod()
				local v83 = table.pack(select(2, ...))
				local v84 = v83

				if getgenv().AimSkill and getgenv().AimPos then
					if v82 == "FireServer" or v82 == "InvokeServer" then
						for v87, v88 in pairs(v84) do
							local v89 = v87

							if typeof(v88) == "Vector3" then
								v84[v89] = getgenv().AimPos
							elseif typeof(v88) == "CFrame" then
								v84[v89] = CFrame.new(getgenv().AimPos)
							end
						end

						local v88 = namecall
						return v88(v81, unpack(v84))
					end
				end

				return namecall(v81, unpack(v83))
			end

			v79.__index = v80
			str16 = "UpdStFruit"
			v79.__namecall = newcclosure(fn17)
			setreadonly(v79, true)

			local function fn18(arg)
				local v81 = pairs

				for v84, v85 in v81(replicated:GetChildren()) do
					if v85:IsA("Model") and (typeof(arg) == "table" and table.find(arg, v85.Name) or v85.Name == arg) and v85:FindFirstChild("Humanoid") and v85.Humanoid.Health > 0 then
						return v85
					end
				end

				local v85 = next
				local children, v86 = game.Workspace.Enemies:GetChildren()
				local v87 = v85

				while true do
					local v88
					v86, v88 = v87(children, v86)

					if v86 then
						if v88:IsA("Model") and (typeof(arg) == "table" and table.find(arg, v88.Name) or v88.Name == arg) and v88:FindFirstChild("Humanoid") and v88.Humanoid.Health > 0 then
							return v88
						end
					else
						break
					end
				end
			end

			getfenv().GetConnectionEnemies = fn18

			LowCpu = function()
				local v81 = game
				local lighting = v81.Lighting
				local terrain = v81.Workspace.Terrain
				terrain.WaterWaveSize = 0
				terrain.WaterWaveSpeed = 0
				terrain.WaterReflectance = 0
				terrain.WaterTransparency = 0
				lighting.GlobalShadows = false
				lighting.FogEnd = 9e9
				lighting.Brightness = 0
				local getDescendants = v81.GetDescendants
				settings().Rendering.QualityLevel = "Level01"
				local str21 = pairs

				for v84, v85 in str21(getDescendants(v81)) do
					if v85:IsA("Part") or v85:IsA("Union") or v85:IsA("CornerWedgePart") or v85:IsA("TrussPart") then
						v85.Material = "Plastic"
						str21 = "Reflectance"
						v85[str21] = 0
					else
						if v85:IsA("Decal") or v85:IsA("Texture") and true then
							str21 = "Transparency"
							v85[str21] = 1
						elseif v85:IsA("ParticleEmitter") or v85:IsA("Trail") then
							str21 = "Lifetime"
							v85[str21] = NumberRange.new(0)
						else
							if v85:IsA("Explosion") then
								v85.BlastPressure = 1
								str21 = "BlastRadius"
								v85[str21] = 1
							else
								if v85:IsA("Fire") or v85:IsA("SpotLight") or v85:IsA("Smoke") or v85:IsA("Sparkles") then
									str21 = "Enabled"
									v85[str21] = false
								else
									str21 = v85:IsA("MeshPart")

									if str21 then
										v85.Material = "Plastic"
										v85.Reflectance = 0
										str21 = "TextureID"
										v85[str21] = 1.0385902758729e+16
									end
								end
							end
						end
					end
				end

				local str22 = pairs

				for v87, v88 in str22(lighting:GetChildren()) do
					if v88:IsA("BlurEffect") or v88:IsA("SunRaysEffect") or v88:IsA("ColorCorrectionEffect") or v88:IsA("BloomEffect") or v88:IsA("DepthOfFieldEffect") then
						str22 = "Enabled"
						v88[str22] = false
					end
				end
			end

			CheckF = function()
				if GetBP("Dragon-Dragon") or GetBP("Gas-Gas") or GetBP("Yeti-Yeti") or GetBP("Kitsune-Kitsune") or GetBP("T-Rex-T-Rex") then
					return true
				end
			end

			local function fn19()
				local v81 = pairs

				for v84, v85 in v81(workspace.Boats:GetChildren()) do
					if tostring(v85.Owner.Value) == tostring(plr.Name) then
						return v85
					end
				end

				return false
			end

			getfenv()[str6] = fn19

			getfenv().CheckEnemiesBoat = function()
				local v81 = pairs

				for v84, v85 in v81(workspace.Enemies:GetChildren()) do
					if v85.Name == "FishBoat" and v85:FindFirstChild("Health").Value > 0 then
						return true
					end
				end

				return false
			end

			getfenv()[str9] = function()
				local v81 = pairs

				for v84, v85 in v81(workspace.Enemies:GetChildren()) do
					if (v85.Name == "PirateGrandBrigade" or v85.Name == "PirateBrigade") and v85:FindFirstChild("Health").Value > 0 then
						return true
					end
				end

				return false
			end

			getfenv()[str7] = function()
				local v81 = pairs

				for v84, v85 in v81(workspace.Enemies:GetChildren()) do
					if v85.Name == "Shark" and Attack.Alive(v85) then
						return true
					end
				end

				return false
			end

			getfenv()[str4] = function()
				local v81 = pairs

				for v84, v85 in v81(workspace.Enemies:GetChildren()) do
					if v85.Name == "Terrorshark" and Attack.Alive(v85) then
						return true
					end
				end

				return false
			end

			getfenv()[str14] = function()
				local v81 = pairs

				for v84, v85 in v81(workspace.Enemies:GetChildren()) do
					if v85.Name == "Piranha" and Attack.Alive(v85) then
						return true
					end
				end

				return false
			end

			getfenv()[str13] = function()
				local v81 = pairs

				for v84, v85 in v81(workspace.Enemies:GetChildren()) do
					local flag12 = v85.Name == "Fish Crew Member" or v85.Name == "Haunted Crew Member"
					if flag12 and Attack.Alive(v85) then
						return true
					end
				end

				return false
			end

			getfenv()[str3] = function()
				local v81 = pairs

				for v84, v85 in v81(workspace.Enemies:GetChildren()) do
					if v85.Name == "Haunted Crew Member" and Attack.Alive(v85) then
						return true
					end
				end

				return false
			end

			getfenv().CheckSeaBeast = function()
				if workspace.SeaBeasts:FindFirstChild("SeaBeast1") then
					return true
				end
				return false
			end

			getfenv()[str5] = function()
				if workspace.SeaBeasts:FindFirstChild("Leviathan") then
					return true
				end
				return false
			end

			getfenv()[str16] = function()
				local v81 = next
				local children, v82 = plr.Backpack:GetChildren()
				local v83 = v81

				while true do
					local v84
					v82, v84 = v83(children, v82)

					if v82 then
						StoreFruit = v84:FindFirstChild("EatRemote", true)

						if StoreFruit then
							local commF = replicated.Remotes.CommF_
							local attribute = StoreFruit.Parent:GetAttribute("OriginalName")
							commF:InvokeServer("StoreFruit", attribute, plr.Backpack:FindFirstChild(v84.Name))
						end
					else
						break
					end
				end
			end

			getfenv()[str12] = function(arg)
				if arg then
					local character = plr.Character
					local v81 = pairs

					for v84, v85 in v81(workspace:GetChildren()) do
						if string.find(v85.Name, "Fruit") then
							v85.Handle.CFrame = character.HumanoidRootPart.CFrame
						end
					end
				end
			end

			getfenv().Getmoon = function()
				if World1 then
					return Lighting.FantasySky.MoonTextureId
				end

				if World2 then
					return Lighting.FantasySky.MoonTextureId
				end

				if World3 then
					return Lighting.Sky.MoonTextureId
				end
			end

			getfenv()[str15] = function()
				local v81 = next
				local children, v82 = plr.Backpack:GetChildren()
				local v83 = v81

				while true do
					local v84
					v82, v84 = v83(children, v82)

					if v82 then
						if string.find(v84.Name, "Fruit") then
							EquipWeapon(v84.Name)
							wait(0.1)

							if plr.PlayerGui.Main.Dialogue.Visible == true then
								plr.PlayerGui.Main.Dialogue.Visible = false
							end

							EquipWeapon(v84.Name)
							plr.Character:FindFirstChild(v84.Name).EatRemote:InvokeServer("Drop")
						end
					else
						break
					end
				end

				local v84 = pairs

				for v87, v88 in v84(plr.Character:GetChildren()) do
					if string.find(v88.Name, "Fruit") then
						EquipWeapon(v88.Name)
						wait(0.1)

						if plr.PlayerGui.Main.Dialogue.Visible == true then
							plr.PlayerGui.Main.Dialogue.Visible = false
						end

						EquipWeapon(v88.Name)
						plr.Character:FindFirstChild(v88.Name).EatRemote:InvokeServer("Drop")
					end
				end
			end

			getfenv()[str8] = function(arg)
				return plr.Backpack:FindFirstChild(arg) or plr.Character:FindFirstChild(arg)
			end

			getfenv().GetIn = function(arg)
				local v81 = pairs

				for v84, v85 in v81(replicated.Remotes.CommF_:InvokeServer("getInventory")) do
					if type(v85) == "table" then
						if v85.Name == arg or plr.Character:FindFirstChild(arg) or plr.Backpack:FindFirstChild(arg) then
							return true
						end
					end
				end

				return false
			end

			getfenv()[str10] = function(arg)
				local v81 = pairs
				local v82 = arg

				for v85, v86 in v81(replicated.Remotes.CommF_:InvokeServer("getInventory")) do
					if type(v86) == "table" then
						if v86.Type == "Material" then
							if v86.Name == v82 then
								return v86.Count
							end
						end
					end
				end

				return 0
			end

			getfenv()[str11] = function(arg)
				local v81 = pairs

				for v84, v85 in v81(replicated.Remotes.CommF_:InvokeServer("getInventory")) do
					if type(v85) == "table" then
						if v85.Type == "Sword" then
							if v85.Name == arg or plr.Character:FindFirstChild(arg) or plr.Backpack:FindFirstChild(arg) then
								return true
							end
						end
					end
				end

				return false
			end

			getfenv()[str2] = function(arg, arg2)
				if not Root then
					return
				end

				if arg == "Soru" and arg2 then
					local v81 = next
					local v82, v83 = getgc()
					local v84 = v81

					while true do
						local v85
						v83, v85 = v84(v82, v83)

						if v83 then
							if plr.Character.Soru then
								local flag13 = typeof(v85) == "function"
								local flag14 = flag13

								if flag13 then
									local soru = plr.Character.Soru
									flag14 = getfenv(v85).script == soru
								end

								if flag14 then
									local v87 = next
									local v88, v89 = getupvalues(v85)
									local v90 = v87

									while true do
										local v91
										v89, v91 = v90(v88, v89)

										if v89 then
											if typeof(v91) == "table" then
												repeat
													wait(Sec)
													v91.LastUse = 0
												until not arg2 or plr.Character.Humanoid.Health <= 0
											end
										else
											break
										end
									end
								end
							end
						else
							break
						end
					end
				else
					if arg == "Energy" and arg2 then
						plr.Character.Energy.Changed:connect(function()
							if arg2 then
								plr.Character.Energy.Value = Energy
							end
						end)
					else
						if arg == "Observation" and arg2 then
							plr.VisionRadius.Value = math.huge
						end
					end
				end
			end

			getfenv().Hop = function()
				pcall(function()
					local random4 = math.random
					local n_9 = random4(1, math.random(40, 75)) - 1
					local flag12 = 1 < 0

					while true do
						n_9 += 1

						if flag12 and n_9 >= 100 or not flag12 and n_9 <= 100 then
							local response = replicated.__ServerBrowser:InvokeServer(n_9)
							local v81 = nil
							local v82 = next

							while true do
								local v83
								v81, v83 = v82(response, v81)

								if v81 then
									local v84 = v81

									if tonumber(v83.Count) < 12 then
										TeleportService:TeleportToPlaceInstance(game.PlaceId, v84)
									end
								else
									break
								end
							end
						else
							break
						end
					end
				end)
			end
		end

		getfenv().block = Instance.new("Part", workspace)
		block.Size = Vector3.new(1, 1, 1)
		block.Name = "Rip_Indra"
		block.Anchored = true
		block.CanCollide = false
		block.CanTouch = false
		block.Transparency = 1
		blockfind = workspace:FindFirstChild(block.Name)

		if blockfind and blockfind ~= block then
			blockfind:Destroy()
		end

		local Players = game:GetService("Players")
		TweenService = game:GetService("TweenService")
		ReplicatedStorage = game:GetService("ReplicatedStorage")
		localPlayer2 = Players.LocalPlayer
	end

	string.upper(require(game.ReplicatedStorage.Util.Realm).safeGetCurrentSeaAsync() or "")
	local tween = nil
	local v77 = nil
	local flag12 = false
	local now = tick()
	local n_8 = 0

	if not game.PlaceId == 2753915549 then
	end

	if not game.PlaceId == 4442272183 then
	end

	if not game.PlaceId == 7449423635 then
	end

	if not LPH_JIT_MAX then
		local function fn15(arg)
			return arg
		end
	end

	local fn15

	fn15 = function(...)
		return ReplicatedStorage.Remotes.CommF_:InvokeServer(select(1, ...))
	end

	local v79

	do
		local function fn16(arg)
			local v80 = typeof
			local v82 = v80(arg)
			local flag13 = v82 == "Vector3" and CFrame.new(arg) or v82 == "CFrame" and arg
			return flag13
		end

		v79 = fn16
	end

	local flag13, v80, v81, v82, str, fn16, v83, v84, v85

	do
		local function fn17()
			if tween then
				tween:Cancel()
				tween = nil
			end

			flag12 = false
			v77 = nil
		end

		flag13 = nil
		v80 = fn17

		local function fn18()
			local function fn19(arg)
				local v86 = ipairs

				for v89, v90 in v86(arg:GetChildren()) do
					if v90:IsA("Tool") and v90.Name:lower():find("microchip") then
						return true
					end
				end
			end

			local v87 = fn19(localPlayer2.Backpack) or fn19(localPlayer2.Character)
			return v87
		end

		getfenv().StopTween = function()
			v80()
		end

		local function fn19()
			local v86 = localPlayer2.Character
			local v87 = v86 and v86:FindFirstChild("Humanoid") and v86:FindFirstChild("HumanoidRootPart") and v86.Humanoid.Health > 0
			return v87
		end

		local function fn20()
			return localPlayer2.PlayerGui.Main.TopHUDList.RaidTimer.Visible
		end

		local function fn21(arg, arg2)
			local humanoidRootPart = localPlayer2.Character and localPlayer2.Character:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart then
				return 9e9
			end
			local position = arg2 or humanoidRootPart.Position
			return (Vector3.new(arg.X, position.Y, arg.Z) - position).Magnitude
		end

		local function fn22(arg, arg2, arg3)
			local vector = Vector3.new
			local n_9 = arg3 and 0
			local x = arg.X
			local v86 = vector
			local y = n_9 or arg.Y
			local v87 = v86(x, y, arg.Z)
			local flag14 = not arg2

			if flag14 then
				repeat
					flag14 = task.wait
					flag14(0.5)
					local humanoidRootPart = localPlayer2.Character and localPlayer2.Character:FindFirstChild("HumanoidRootPart")

					if humanoidRootPart then
						flag14 = humanoidRootPart.Position
						arg2 = flag14
					end
				until arg2
			end

			local vector2 = Vector3.new
			return (v87 - vector2(arg2.X, arg3 and 0 or arg2.Y, arg2.Z)).Magnitude
		end

		v81 = fn19
		v82 = fn20

		local function fn23()
			local function fn24(arg)
				local v86 = ipairs

				for v89, v90 in v86(arg:GetChildren()) do
					if v90:IsA("Tool") and v90.Name:lower():find("fruit") then
						return true
					end
				end
			end

			local v87 = fn24(localPlayer2.Backpack) or fn24(localPlayer2.Character)
			return v87
		end

		str = "QuestNeta"

		fn16 = function()
			local v86 = loadstring
			redzlib = v86(game:HttpGet("https://pastefy.app/E6mn4Atl/raw"))()
		end

		v83 = fn18
		local tbl4 = nil
		v84 = fn23

		local function fn24(...)
			local v86 = table.pack(select(1, ...))

			for v89, v90 in pairs(v86) do
				if localPlayer2.Backpack:FindFirstChild(v90) or localPlayer2.Character:FindFirstChild(v90) then
					return true
				end
			end
		end

		v85 = fn24
		local v86 = nil

		local function fn25()
			for v89, v90 in pairs(tbl4) do
				local v91 = v89

				if v91.Parent then
					v91.CanCollide = v90
				end
			end

			flag13 = false
		end

		tbl4 = {}
		local tbl5 = {}
		flag13 = false
		local v87 = nil

		local function fn26(arg)
			if v86 == arg then
				return
			end

			for v90, v91 in ipairs(tbl5) do
				v91:Disconnect()
			end

			tbl5 = {}

			if flag13 then
				v87()
			end

			tbl4 = {}
			v86 = arg
			if not arg then
				return
			end

			local function fn27(descendant)
				if descendant:IsA("BasePart") and tbl4[descendant] == nil then
					tbl4[descendant] = descendant.CanCollide

					if _G.Level then
						descendant.CanCollide = false
						flag13 = true
					end
				end
			end

			local v91 = ipairs

			for v94, v95 in v91(arg:GetDescendants()) do
				fn27(v95)
			end

			local insert = table.insert
			local v95 = tbl5
			insert(v95, arg.DescendantAdded:Connect(fn27))

			local function fn28(descendant)
				local v96 = tbl4[descendant]

				if v96 ~= nil then
					if flag13 then
						descendant.CanCollide = v96
					end

					tbl4[descendant] = nil
				end
			end

			local insert2 = table.insert
			local v96 = tbl5
			insert2(v96, arg.DescendantRemoving:Connect(fn28))
		end

		v87 = fn25
		local v88 = fn26
		v88(localPlayer2.Character)
		localPlayer2.CharacterAdded:Connect(v88)

		game:GetService("RunService").Stepped:Connect(function()
			v88(localPlayer2.Character)
			if not v86 then
				return
			end

			if _G.Level then
				flag13 = true

				for v91 in pairs(tbl4) do
					local v93 = v91

					if v93.Parent and v93.CanCollide then
						v93.CanCollide = false
					end
				end
			else
				if flag13 and not shouldTween and not flag12 then
					v87()
				end
			end
		end)
	end

	do
		local function fn17(arg, canCollide)
			if not arg then
				return
			end

			if canCollide and _G.Level and arg == localPlayer2.Character then
				canCollide = false
			end

			local v86 = ipairs

			for v89, v90 in v86(arg:GetDescendants()) do
				if v90:IsA("BasePart") then
					v90.CanCollide = canCollide
				end
			end
		end

		localPlayer2.CharacterAdded:Connect(function()
			v80()
			task.wait(0.5)
		end)

		local function fn18(...)
			local v86 = table.pack(select(1, ...))
			local v87 = v79(unpack(v86))
			local v88 = type
			local value = select(2, unpack(v86))
			local flag14 = v88(value) == "table" and value.BuyMeleeSafe == true
			local flag15 = not v87
			local v89 = flag14
			if flag15 or not v81() then
				return
			end
			local v90 = localPlayer2.Character
			local humanoidRootPart = v90 and v90:FindFirstChild("HumanoidRootPart")
			local humanoid = v90 and v90:FindFirstChildOfClass("Humanoid")
			if not humanoidRootPart or not humanoid or humanoid.Health <= 0 then
				return
			end
			local now2 = tick()
			local flag18 = not v89
			local position = v87.Position
			local v91 = flag18
			local magnitude = (position - humanoidRootPart.Position).Magnitude
			local v92 = now2
			local v93 = v92
			now = v92

			if flag18 then
				v91 = magnitude >= 1500 and now2 - n_8 > 15 and not v82() and not v83() and not v84() and not v85("God's Chalice", "Red Key", "Fruit", "Apple", "Banana", "Pineapple", "Flower 1", "Flower 2", "Flower 3", "Fist of Darkness", "Sweet Chalice")
			end

			local v94 = v93

			if v91 then
				local v95 = v94
				local worldOrigin = workspace:FindFirstChild("_WorldOrigin") or workspace:FindFirstChild("WorldOrigin")
				local v96 = v95
				local v97 = worldOrigin
				local playerSpawns = v97
				local v98 = v96

				if v97 then
					playerSpawns = v97:FindFirstChild("PlayerSpawns") and v97.PlayerSpawns:FindFirstChild(localPlayer2.Team.Name)
				end

				v94 = v98
				local v99 = playerSpawns

				if v99 then
					local v100 = nil
					local v101 = nil
					local v102 = ipairs

					for v105, v106 in v102(v99:GetChildren()) do
						local flag19 = not v100
						local magnitude2 = (position - v106:GetPivot().Position).Magnitude

						if flag19 or magnitude2 < v100 then
							v101 = v106
							v100 = magnitude2
						end
					end

					if v101 and v100 < 2500 and v100 < magnitude - 1250 then
						local data = localPlayer2:FindFirstChild("Data")
						local v109 = localPlayer2:FindFirstChild("LastSpawnPoint") or data and data:FindFirstChild("LastSpawnPoint")

						if v109 then
							v80()

							task.spawn(function()
								for n_9 = 1, 5 do
									pcall(fn15, "SetLastSpawnPoint", v101.Name)

									if v109.Value == v101.Name then
										for n_10 = 1, 5 do
											local humanoid2 = localPlayer2.Character and localPlayer2.Character:FindFirstChildOfClass("Humanoid")

											if humanoid2 then
												humanoid2.Health = -999
												humanoid2:TakeDamage(999999)
												humanoid2:ChangeState(Enum.HumanoidStateType.Dead)
											end

											task.wait()
										end

										n_8 = tick()
										return
									else
										task.wait(0.2)
									end
								end
							end)

							if v109.Value == v101.Name then
								return
							end
						end
					end
				end
			end

			if flag12 and v77 and (position - v77.Position).Magnitude < 3 then
				if not v89 and not _G.Level then
					return
				end

				if tween and tween.PlaybackState == Enum.PlaybackState.Playing then
					return
				end
			end

			v80()

			if v89 then
				if magnitude < 1 then
					return
				end
			elseif magnitude < 15 then
				humanoidRootPart.CFrame = v87 + Vector3.new(0, 3, 0)
				return
			end

			flag12 = true
			v77 = v87
			fn17(v90, false)
			tween = TweenService:Create(humanoidRootPart, TweenInfo.new((humanoidRootPart.Position - v87.Position).Magnitude / 175, Enum.EasingStyle.Linear), { CFrame = v87 })
			tween:Play()
			local genv = getgenv()

			if not genv.TweenMonitor then
				genv.TweenMonitor = true

				task.spawn(function()
					while true do
						if genv.TweenMonitor then
							if tick() - now > 2 or not localPlayer2.Character or not humanoid or humanoid.Health <= 0 then
								v80()

								if localPlayer2.Character then
									fn17(localPlayer2.Character, true)
								end

								genv.TweenMonitor = false
								break
							else
								task.wait(0.3)
							end
						else
							break
						end
					end
				end)
			end
		end

		local v86 = fn18

		getfenv()._tp = function(...)
			local v87 = ...
			local v88 = table.pack(select(2, ...))
			local cframe = typeof(v87) == "CFrame" and v87 or CFrame.new(v87)
			local humanoidRootPart = localPlayer2.Character and localPlayer2.Character:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart then
				return
			end
			local magnitude = (cframe.Position - humanoidRootPart.Position).Magnitude
			local value = select(1, unpack(v88))
			if type(value) == "table" and value.BuyMeleeSafe == true then
				return v86(cframe, value)
			end

			if magnitude < 100 then
				v80()
				fn17(localPlayer2.Character, true)
				humanoidRootPart.CFrame = cframe + Vector3.new(0, 3, 0)
				return
			end

			return v86(cframe, unpack(v88))
		end
	end

	local flag14 = false

	task.spawn(function()
		while task.wait(0.15) do
			pcall(function()
				local character = localPlayer2.Character
				if not character then
					return
				end
				local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
				if not humanoidRootPart then
					return
				end
				local v86 = getgenv().SkiTaKiImported

				if v86 and v86.SecretQuestPhysicsPaused and v86.SecretQuestPhysicsPaused() then
					shouldTween = false
					local bodyClip = humanoidRootPart:FindFirstChild("BodyClip")

					if bodyClip then
						bodyClip:Destroy()
					end

					flag14 = false
					return
				end

				if _G.SailBoat_Hydra or _G.WardenBoss or _G.AutoFactory or _G.HighestMirage or _G.HCM or _G.PGB or _G.Leviathan1 or _G.UPGDrago or _G.Complete_Trials or _G.TpDrago_Prehis or _G.BuyDrago or _G.AutoFireFlowers or _G.DT_Uzoth or _G.AutoBerry or _G.Prehis_Find or _G.Prehis_Skills or _G.Prehis_DB or _G.Prehis_DE or _G.FarmBlazeEM or _G.Dojoo or _G.CollectPresent or _G.AutoLawKak or _G.TpLab or _G.AutoPhoenixF or _G.AutoFarmChest or _G.AutoHytHallow or _G.LongsWord or _G.BlackSpikey or _G.AutoHolyTorch or _G.TrainDrago or _G.AutoSaber or _G.CitizenQuest or _G.AutoEctoplasm or _G.KeysRen or _G.Auto_Rainbow_Haki or _G.obsFarm or _G.AutoBigmom or _G.Doughv2 or _G.AuraBoss or _G.Raiding or _G.Auto_Cavender or _G.TpPly or _G.Bartilo_Quest or _G.Level or _G.Dungeonh or _G.FarmEliteHunt or _G.AutoZou or _G.AutoFarm_Bone or getgenv().AutoMaterial or _G.CraftVM or _G.FrozenTP or _G.TPDoor or _G.AcientOne or _G.AutoFarmNear or _G.AutoRaidCastle or _G.DarkBladev3 or _G.AutoFarmRaid or _G.Auto_Cake_Prince or _G.Addealer or _G.TPNpc or _G.TwinHook or _G.FindMirage or _G.FarmChestM or _G.Shark or _G.TerrorShark or _G.Piranha or _G.MobCrew or _G.SeaBeast1 or _G.FishBoat or _G.AutoPole or _G.AutoPoleV2 or _G.Auto_SuperHuman or _G.AutoDeathStep or _G.Auto_SharkMan_Karate or _G.Auto_Electric_Claw or _G.AutoDragonTalon or _G.Auto_Def_DarkCoat or _G.Auto_God_Human or _G.Auto_Tushita or _G.AutoMatSoul or _G.AutoKenVTWO or _G.AutoSerpentBow or _G.AutoFMon or _G.Auto_Soul_Guitar or _G.TPGEAR or _G.AutoSaw or _G.AutoTridentW2 or _G.Auto_StartRaid or _G.AutoEvoRace or _G.AutoGetQuestBounty or _G.MarinesCoat or _G.TravelDres or _G.Defeating or _G.DummyMan or _G.Auto_Yama or _G.Auto_SwanGG or _G.SwanCoat or _G.AutoEcBoss or _G.Auto_Mink or _G.Auto_Human or _G.Auto_Skypiea or _G.Auto_Fish or _G.CDK_TS or _G.CDK_YM or _G.CDK or _G.AutoFarmGodChalice or _G.AutoFistDarkness or _G.AutoMiror or _G.Teleport or _G.AutoKilo or _G.AutoGetUsoap or _G.Praying or _G.TryLucky or _G.AutoColShad or _G.AutoUnHaki or _G.Auto_DonAcces or _G.AutoRipIngay or _G.DragoV3 or _G.DragoV1 or _G.SailBoats or NextIs or _G.FarmGodChalice or _G.IceBossRen or senth or senth2 or _G.Lvthan or _G.beasthunter or _G.DangerLV or _G.Relic123 or _G.tweenKitsune or _G.Collect_Ember or _G.AutofindKitIs or _G.snaguine or _G.TwFruits or _G.tweenKitShrine or _G.Tp_LgS or _G.Tp_MasterA or _G.tweenShrine or getgenv().AutoFarmBoss or getgenv().AutoFarmAllBoss or _G.AutoFishSlap or getgenv().FarmTyrant or getgenv().FarmPhaBinh or getgenv().UpgradeRaceV2 or _G.AutoSpawnCP or _G.AutoBerryH or _G.AutoChestBP or _G.FarmEliteHop or _G.AutoHop_Dough or _G.AutoDoughKing or _G.AutoChipFruit or _G.AutoChipBeli or _G.StartEvent or _G.AutoTrickOrTreat or _G.FarmUnboundWerewolf or getgenv().SkiTaKiImported and getgenv().SkiTaKiImported.ToggleNoclip() then
					local findFirstChild = humanoidRootPart.FindFirstChild
					shouldTween = true

					if not findFirstChild(humanoidRootPart, "BodyClip") then
						local bodyVelocity = Instance.new("BodyVelocity")
						bodyVelocity.Name = "BodyClip"
						bodyVelocity.Parent = humanoidRootPart
						bodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000)
						bodyVelocity.Velocity = Vector3.new(0, 0, 0)
					end

					if not character:FindFirstChild("highlight") then
						local highlight = Instance.new("Highlight")
						highlight.Name = "highlight"
						highlight.Enabled = true
						highlight.FillColor = Color3.fromRGB(0, 0, 0)
						highlight.OutlineColor = Color3.fromRGB(0, 0, 0)
						highlight.FillTransparency = 0.5
						highlight.OutlineTransparency = 0.2
						highlight.Parent = character
					end

					if not flag14 then
						local v89 = pairs

						for v92, v93 in v89(character:GetDescendants()) do
							if v93:IsA("BasePart") then
								v93.CanCollide = false
							end
						end

						flag14 = true
					end
				else
					shouldTween = false

					if flag14 then
						local bodyClip = humanoidRootPart:FindFirstChild("BodyClip")

						if bodyClip then
							bodyClip:Destroy()
						end

						local highlight = character:FindFirstChild("highlight")

						if highlight then
							highlight:Destroy()
						end

						flag14 = false
					end
				end
			end)
		end
	end)

	do
		local function fn17()
			if World1 then
				if _G.FindBoss == "The Gorilla King" then
					bMon = "The Gorilla King"
					Qname = "JungleQuest"
					Qdata = 3
					PosQBoss = CFrame.new(-1601.6553955078, 36.85213470459, 153.38809204102)
					PosB = CFrame.new(-1088.75977, 8.13463783, -488.559906, -0.707134247, 0, 0.707079291, 0, 1, 0, -0.707079291, 0, -0.707134247)
				elseif _G.FindBoss == "Bobby" then
					bMon = "Bobby"
					Qname = "BuggyQuest1"
					Qdata = 3
					PosQBoss = CFrame.new(-1140.1761474609, 4.752049446106, 3827.4057617188)
					PosB = CFrame.new(-1087.3760986328, 46.949409484863, 4040.1462402344)
				elseif _G.FindBoss == "The Saw" then
					bMon = "The Saw"
					PosB = CFrame.new(-784.89715576172, 72.427383422852, 1603.5822753906)
				elseif _G.FindBoss == "Yeti" then
					bMon = "Yeti"
					Qname = "SnowQuest"
					Qdata = 3
					PosQBoss = CFrame.new(1386.8073730469, 87.272789001465, -1298.3576660156)
					PosB = CFrame.new(1218.7956542969, 138.01184082031, -1488.0262451172)
				elseif _G.FindBoss == "Mob Leader" then
					bMon = "Mob Leader"
					PosB = CFrame.new(-2844.7307128906, 7.4180502891541, 5356.6723632813)
				elseif _G.FindBoss == "Vice Admiral" then
					bMon = "Vice Admiral"
					Qname = "MarineQuest2"
					Qdata = 2
					PosQBoss = CFrame.new(-5036.2465820313, 28.677835464478, 4324.56640625)
					PosB = CFrame.new(-5006.5454101563, 88.032081604004, 4353.162109375)
				elseif _G.FindBoss == "Saber Expert" then
					bMon = "Saber Expert"
					PosB = CFrame.new(-1458.89502, 29.8870335, -50.633564)
				elseif _G.FindBoss == "Warden" then
					bMon = "Warden"
					Qname = "ImpelQuest"
					Qdata = 1
					PosB = CFrame.new(5278.04932, 2.15167475, 944.101929, 0.220546961, -4.49946401e-06, 0.975376427, -1.95412576e-05, 1, 9.03162072e-06, -0.975376427, -2.10519756e-05, 0.220546961)
					PosQBoss = CFrame.new(5191.86133, 2.84020686, 686.438721, -0.731384635, 0, 0.681965172, 0, 1, 0, -0.681965172, 0, -0.731384635)
				elseif _G.FindBoss == "Chief Warden" then
					bMon = "Chief Warden"
					Qname = "ImpelQuest"
					Qdata = 2
					PosB = CFrame.new(5206.92578, 0.997753382, 814.976746, 0.342041343, -0.00062915677, 0.939684749, 0.00191645394, 0.999998152, -2.80422337e-05, -0.939682961, 0.00181045406, 0.342041939)
					PosQBoss = CFrame.new(5191.86133, 2.84020686, 686.438721, -0.731384635, 0, 0.681965172, 0, 1, 0, -0.681965172, 0, -0.731384635)
				elseif _G.FindBoss == "Swan" then
					bMon = "Swan"
					Qname = "ImpelQuest"
					Qdata = 3
					PosB = CFrame.new(5325.09619, 7.03906584, 719.570679, -0.309060812, 0, 0.951042235, 0, 1, 0, -0.951042235, 0, -0.309060812)
					PosQBoss = CFrame.new(5191.86133, 2.84020686, 686.438721, -0.731384635, 0, 0.681965172, 0, 1, 0, -0.681965172, 0, -0.731384635)
				elseif _G.FindBoss == "Magma Admiral" then
					bMon = "Magma Admiral"
					Qname = "MagmaQuest"
					Qdata = 3
					PosQBoss = CFrame.new(-5314.6220703125, 12.262420654297, 8517.279296875)
					PosB = CFrame.new(-5765.8969726563, 82.92064666748, 8718.3046875)
				elseif _G.FindBoss == "Fishman Lord" then
					bMon = "Fishman Lord"
					Qname = "FishmanQuest"
					Qdata = 3
					PosQBoss = CFrame.new(61122.65234375, 18.497442245483, 1569.3997802734)
					PosB = CFrame.new(61260.15234375, 30.950881958008, 1193.4329833984)
				elseif _G.FindBoss == "Wysper" then
					bMon = "Wysper"
					Qname = "SkyExp1Quest"
					Qdata = 3
					PosQBoss = CFrame.new(-7861.947265625, 5545.517578125, -379.85974121094)
					PosB = CFrame.new(-7866.1333007813, 5576.4311523438, -546.74816894531)
				elseif _G.FindBoss == "Thunder God" then
					bMon = "Thunder God"
					Qname = "SkyExp2Quest"
					Qdata = 3
					PosQBoss = CFrame.new(-7903.3828125, 5635.9897460938, -1410.923828125)
					PosB = CFrame.new(-7994.984375, 5761.025390625, -2088.6479492188)
				elseif _G.FindBoss == "Cyborg" then
					bMon = "Cyborg"
					Qname = "FountainQuest"
					Qdata = 3
					PosQBoss = CFrame.new(5258.2788085938, 38.526931762695, 4050.044921875)
					PosB = CFrame.new(6094.0249023438, 73.770050048828, 3825.7348632813)
				elseif _G.FindBoss == "Ice Admiral" then
					bMon = "Ice Admiral"
					Qdata = nil
					PosQBoss = CFrame.new(1266.08948, 26.1757946, -1399.57678, -0.573599219, 0, -0.81913656, 0, 1, 0, 0.81913656, 0, -0.573599219)
					PosB = CFrame.new(1266.08948, 26.1757946, -1399.57678, -0.573599219, 0, -0.81913656, 0, 1, 0, 0.81913656, 0, -0.573599219)
				elseif _G.FindBoss == "Greybeard" then
					bMon = "Greybeard"
					Qdata = nil
					PosQBoss = CFrame.new(-5081.3452148438, 85.221641540527, 4257.3588867188)
					PosB = CFrame.new(-5081.3452148438, 85.221641540527, 4257.3588867188)
				end
			end

			if World2 then
				if _G.FindBoss == "Diamond" then
					bMon = "Diamond"
					Qname = "Area1Quest"
					Qdata = 3
					PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
					PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
				elseif _G.FindBoss == "Jeremy" then
					bMon = "Jeremy"
					Qname = "Area2Quest"
					Qdata = 3
					PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
					PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
				elseif _G.FindBoss == "Fajita" then
					bMon = "Fajita"
					Qname = "MarineQuest3"
					Qdata = 3
					PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
					PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
				elseif _G.FindBoss == "Don Swan" then
					bMon = "Don Swan"
					PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
				elseif _G.FindBoss == "Smoke Admiral" then
					bMon = "Smoke Admiral"
					Qname = "IceSideQuest"
					Qdata = 3
					PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
					PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
				elseif _G.FindBoss == "Awakened Ice Admiral" then
					bMon = "Awakened Ice Admiral"
					Qname = "FrostQuest"
					Qdata = 3
					PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
					PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
				elseif _G.FindBoss == "Tide Keeper" then
					bMon = "Tide Keeper"
					Qname = "ForgottenQuest"
					Qdata = 3
					PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
					PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
				elseif _G.FindBoss == "Darkbeard" then
					bMon = "Darkbeard"
					Qdata = nil
					PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
					PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				elseif _G.FindBoss == "Cursed Captaim" then
					bMon = "Cursed Captain"
					Qdata = nil
					PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
					PosB = CFrame.new(916.928589, 181.092773, 33422)
				elseif _G.FindBoss == "Order" then
					bMon = "Order"
					Qdata = nil
					PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
					PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				end
			end

			if World3 then
				if _G.FindBoss == "Stone" then
					bMon = "Stone"
					Qname = "PiratePortQuest"
					Qdata = 3
					PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
					PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
				elseif _G.FindBoss == "Hydra Leader" then
					bMon = "Hydra Leader"
					Qname = "AmazonQuest2"
					Qdata = 3
					PosQBoss = CFrame.new(5821.8979492188, 1019.0950927734, -73.719230651855)
					PosB = CFrame.new(5821.8979492188, 1019.0950927734, -73.719230651855)
				elseif _G.FindBoss == "Kilo Admiral" then
					bMon = "Kilo Admiral"
					Qname = "MarineTreeIsland"
					Qdata = 3
					PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
					PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
				elseif _G.FindBoss == "Captain Elephant" then
					bMon = "Captain Elephant"
					Qname = "DeepForestIsland"
					Qdata = 3
					PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
					PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
				elseif _G.FindBoss == "Beautiful Pirate" then
					bMon = "Beautiful Pirate"
					Qname = "DeepForestIsland2"
					Qdata = 3
					PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
					PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
				elseif _G.FindBoss == "Cake Queen" then
					bMon = "Cake Queen"
					Qname = "IceCreamIslandQuest"
					Qdata = 3
					PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
					PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
				elseif _G.FindBoss == "Longma" then
					bMon = "Longma"
					Qdata = nil
					PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
					PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				elseif _G.FindBoss == "Soul Reaper" then
					bMon = "Soul Reaper"
					Qdata = nil
					PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
					PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				end
			end
		end

		getfenv().QuestB = fn17

		getfenv().QuestBeta = function()
			local v86 = _G
			QuestB()
			return { [0] = v86.FindBoss, [1] = bMon, [2] = Qdata, [3] = Qname, [4] = PosB }
		end
	end

	getfenv()[str] = function()
		QuestCheck()
		return { [1] = Mon, [2] = Qdata, [3] = Qname, [4] = PosM, [5] = Mon, [6] = PosQ }
	end

	do
		local function fn17()
			local v86 = GetQuestTitle()
			if v86 and v86 ~= "" then
				return true
			end
			local trackedQuestFrame = localPlayer2.PlayerGui:FindFirstChild("TrackedQuestFrame")
			local frame = trackedQuestFrame and trackedQuestFrame:FindFirstChild("Frame")

			if frame and frame.Visible then
				local header = frame:FindFirstChild("header")
				local abandonQuestButton = header and header:FindFirstChild("abandonQuestButton")
				if abandonQuestButton and abandonQuestButton.Visible then
					return true
				end
			end

			return false
		end

		HasActiveQuest = fn17
	end

	do
		local function fn17()
			local character = localPlayer2.Character
			if not character then
				return false
			end
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart then
				return false
			end
			local vector = Vector3.new(11520.801757813, 0, 9829.513671875)
			return (Vector3.new(humanoidRootPart.Position.X, 0, humanoidRootPart.Position.Z) - vector).Magnitude < 2000
		end

		IsInSubmergedIsland = fn17
	end

	do
		local tbl4 = { [7449423635] = true, [100117331123089] = true }

		getfenv().IsInThirdSea = function()
			return tbl4[game.PlaceId] == true
		end

		local function fn17()
			local value = game.Players.LocalPlayer.Data.Level.Value

			if World1 then
				if value == 1 or value <= 9 then
					if tostring(TeamSelf) == "Marines" then
						Mon = "Trainee"
						Qname = "MarineQuest"
						Qdata = 1
						NameMon = "Trainee"
						PosM = CFrame.new(-2709.67944, 24.5206585, 2104.24585, -0.744724929, -3.97967455e-08, -0.667371571, 4.32403588e-08, 1, -1.07884304e-07, 0.667371571, -1.09201515e-07, -0.744724929)
						PosQ = CFrame.new(-2709.67944, 24.5206585, 2104.24585, -0.744724929, -3.97967455e-08, -0.667371571, 4.32403588e-08, 1, -1.07884304e-07, 0.667371571, -1.09201515e-07, -0.744724929)
					elseif tostring(TeamSelf) == "Pirates" then
						Mon = "Bandit"
						Qdata = 1
						Qname = "BanditQuest1"
						NameMon = "Bandit"
						PosM = CFrame.new(1157.77869, 14.5176411, 1620.64441, -0.172469392, 1.1490804e-07, -0.985014856, -1.47148542e-08, 1, 1.1923261e-07, 0.985014856, 3.50583278e-08, -0.172469392)
						PosQ = CFrame.new(1051.8252, 14.6867418, 1557.70325, 0.870871961, 0.0243380871, -0.490907103, -0.000133603127, 0.9987849, 0.0492805541, 0.491510004, -0.0428514667, 0.869817078)
					end
				else
					if value == 10 or value <= 14 then
						Mon = "Monkey"
						Qdata = 1
						Qname = "JungleQuest"
						NameMon = "Monkey"
						PosQ = CFrame.new(-1679.78174, 49.4808693, 175.646805, -0.498070687, -0.0326710865, 0.86652106, -0.00357633457, 0.999358952, 0.0356239192, -0.867129385, 0.0146442614, -0.49786821)
						PosM = CFrame.new(-1679.78174, 49.4808693, 175.646805, -0.498070687, -0.0326710865, 0.86652106, -0.00357633457, 0.999358952, 0.0356239192, -0.867129385, 0.0146442614, -0.49786821)
					else
						if value == 15 or value <= 29 then
							Mon = "Gorilla"
							Qdata = 2
							Qname = "JungleQuest"
							NameMon = "Gorilla"
							PosQ = CFrame.new(-1679.78174, 49.4808693, 175.646805, -0.498070687, -0.0326710865, 0.86652106, -0.00357633457, 0.999358952, 0.0356239192, -0.867129385, 0.0146442614, -0.49786821)
							PosM = CFrame.new(-1280.68481, 31.6819477, -602.39209, -0.00150219188, -1.03062066e-08, -0.999998868, 7.84024863e-08, 1, -1.04239941e-08, 0.999998868, -7.84180614e-08, -0.00150219188)
						else
							if value == 30 or value <= 39 then
								Mon = "Pirate"
								Qdata = 1
								Qname = "BuggyQuest1"
								NameMon = "Pirate"
								PosQ = CFrame.new(-1151.61084, 16.7550564, 3863.14917, 0.987510443, -0.0295431595, -0.154759005, 0.0279002674, 0.999529004, -0.012777633, 0.155063599, 0.00830022525, 0.98786962)
								PosM = CFrame.new(-1220.39404, 17.297245, 3948.26733, 0.876044929, -6.28769072e-08, 0.482229441, 2.79531047e-08, 1, 7.96067638e-08, -0.482229441, -5.62592959e-08, 0.876044929)
							else
								if value == 40 or value <= 59 then
									Mon = "Brute"
									Qdata = 2
									Qname = "BuggyQuest1"
									NameMon = "Brute"
									PosQ = CFrame.new(-1151.61084, 16.7550564, 3863.14917, 0.987510443, -0.0295431595, -0.154759005, 0.0279002674, 0.999529004, -0.012777633, 0.155063599, 0.00830022525, 0.98786962)
									PosM = CFrame.new(-1228.25769, 34.0241013, 4339.63672, -0.429252714, -3.94927611e-08, 0.903184414, -7.50955831e-09, 1, 4.01570972e-08, -0.903184414, 1.04550262e-08, -0.429252714)
								else
									if value == 60 or value <= 74 then
										Mon = "Desert Bandit"
										Qdata = 1
										Qname = "DesertQuest"
										NameMon = "Desert Bandit"
										PosQ = CFrame.new(931.4198, 5.47978973, 4198.14062, -0.540923417, 0.0271689408, 0.840632975, -0.0492616296, 0.996738851, -0.0639126971, -0.839627981, -0.075982824, -0.537821054)
										PosM = CFrame.new(930.466492, 5.89968395, 4529.46484, 0.967431426, 2.3401082e-08, -0.253133297, -2.80805175e-08, 1, -1.48731587e-08, 0.253133297, 2.14968754e-08, 0.967431426)
									else
										if value == 75 or value <= 89 then
											Mon = "Desert Officer"
											Qdata = 2
											Qname = "DesertQuest"
											NameMon = "Desert Officer"
											PosQ = CFrame.new(931.4198, 5.47978973, 4198.14062, -0.540923417, 0.0271689408, 0.840632975, -0.0492616296, 0.996738851, -0.0639126971, -0.839627981, -0.075982824, -0.537821054)
											PosM = CFrame.new(1557.60254, 13.7294559, 4165.59424, 0.557273567, 1.04121902e-08, -0.830328941, -5.64714213e-08, 1, -2.53608423e-08, 0.830328941, 6.10227815e-08, 0.557273567)
										else
											if value == 90 or value <= 99 then
												Mon = "Snow Bandit"
												Qdata = 1
												Qname = "SnowQuest"
												NameMon = "Snow Bandit"
												PosQ = CFrame.new(1400.52905, 77.5146561, -1311.29553, 0.211963758, -0.0481912754, 0.976088643, -0.00336738746, 0.998741448, 0.0500409342, -0.977271795, -0.0138937356, 0.211534709)
												PosM = CFrame.new(1400.52905, 77.5146561, -1311.29553, 0.211963758, -0.0481912754, 0.976088643, -0.00336738746, 0.998741448, 0.0500409342, -0.977271795, -0.0138937356, 0.211534709)
											else
												if value == 100 or value <= 119 then
													Mon = "Snowman"
													Qdata = 2
													Qname = "SnowQuest"
													NameMon = "Snowman"
													PosQ = CFrame.new(1400.52905, 77.5146561, -1311.29553, 0.211963758, -0.0481912754, 0.976088643, -0.00336738746, 0.998741448, 0.0500409342, -0.977271795, -0.0138937356, 0.211534709)
													PosM = CFrame.new(1181.62842, 98.9034576, -1620.84888, 0.134611115, 1.40214356e-08, -0.99089849, -1.44740586e-09, 1, 1.39535974e-08, 0.99089849, -4.44076997e-10, 0.134611115)
												else
													if value == 120 or value <= 149 then
														Mon = "Chief Petty Officer"
														Qdata = 1
														Qname = "MarineQuest2"
														NameMon = "Chief Petty Officer"
														PosQ = CFrame.new(-4699.39258, 5.53108311, 4227.76709, 0.919525325, -0.00509880763, -0.392997622, 0.0676698014, 0.98703742, 0.145525992, 0.387161344, -0.160408899, 0.907950938)
														PosM = CFrame.new(-4952.57178, 140.878525, 4355.00195, -0.931918979, 5.45586509e-08, -0.362666517, 4.54655193e-08, 1, 3.36079253e-08, 0.362666517, 1.48310404e-08, -0.931918979)
													else
														if value == 150 or value <= 174 then
															Mon = "Sky Bandit"
															Qdata = 1
															Qname = "SkyQuest"
															NameMon = "Sky Bandit"
															PosQ = CFrame.new(-4750.21582, 966.840149, -748.229492, -0.481602907, -0.0412849262, 0.875416815, -0.0027771208, 0.99895668, 0.0455833003, -0.87638545, 0.0195219405, -0.481215179)
															PosM = CFrame.new(-5115.73389, 279.390106, -1014.263, -0.222313568, -5.28447188e-08, -0.974975228, 4.83246438e-08, 1, -6.5220064e-08, 0.974975228, -6.16146352e-08, -0.222313568)
														else
															if value == 175 or value <= 189 then
																Mon = "Dark Master"
																Qdata = 2
																Qname = "SkyQuest"
																NameMon = "Dark Master"
																PosQ = CFrame.new(-4750.21582, 966.840149, -748.229492, -0.481602907, -0.0412849262, 0.875416815, -0.0027771208, 0.99895668, 0.0455833003, -0.87638545, 0.0195219405, -0.481215179)
																PosM = CFrame.new(-5323.11475, 501.507477, -331.493958, -0.218146637, 2.33452155e-08, 0.975916028, 7.82790295e-08, 1, -6.42361409e-09, -0.975916028, 7.49924709e-08, -0.218146637)
															else
																if value == 190 or value <= 209 then
																	Mon = "Prisoner"
																	Qdata = 1
																	Qname = "PrisonerQuest"
																	NameMon = "Prisoner"
																	PosQ = CFrame.new(5208.30225, 18.9950352, 736.584045, -0.0162830632, -0.0512613133, 0.998552561, -0.0033080671, 0.998682261, 0.0512140319, -0.999862015, -0.00246934802, -0.0164311808)
																	PosM = CFrame.new(5288.78027, 10.3155127, 430.165924, 0.991920948, -2.82445338e-08, -0.126857385, 1.98069294e-08, 1, -6.77739393e-08, 0.126857385, 6.47137313e-08, 0.991920948)
																else
																	if value == 210 or value <= 249 then
																		Mon = "Dangerous Prisoner"
																		Qdata = 2
																		Qname = "PrisonerQuest"
																		NameMon = "Dangerous Prisoner"
																		PosQ = CFrame.new(5208.30225, 18.9950352, 736.584045, -0.0162830632, -0.0512613133, 0.998552561, -0.0033080671, 0.998682261, 0.0512140319, -0.999862015, -0.00246934802, -0.0164311808)
																		PosM = CFrame.new(5328.83105, 19.8666954, 736.649719, 0.910127699, -8.56515783e-08, 0.41432783, 5.28412585e-08, 1, 9.06511275e-08, -0.41432783, -6.06105033e-08, 0.910127699)
																	else
																		if value == 250 or value <= 274 then
																			Mon = "Toga Warrior"
																			Qdata = 1
																			Qname = "ColosseumQuest"
																			NameMon = "Toga Warrior"
																			PosQ = CFrame.new(-1342.2384, 11.9448805, -2928.53052, -0.944959879, 0.0232413579, -0.326360285, 0.00329286233, 0.998098969, 0.0615440719, 0.327170223, 0.0570820235, -0.943239987)
																			PosM = CFrame.new(-1741.68127, 12.2112865, -2704.28711, -0.244377747, -3.91044921e-08, 0.96968013, 1.17174759e-08, 1, 4.32802345e-08, -0.96968013, 2.19389289e-08, -0.244377747)
																		else
																			if value == 275 or value <= 299 then
																				Mon = "Gladiator"
																				Qdata = 2
																				Qname = "ColosseumQuest"
																				NameMon = "Gladiator"
																				PosQ = CFrame.new(-1342.2384, 11.9448805, -2928.53052, -0.944959879, 0.0232413579, -0.326360285, 0.00329286233, 0.998098969, 0.0615440719, 0.327170223, 0.0570820235, -0.943239987)
																				PosM = CFrame.new(-1162.27783, 12.211298, -3228.27295, -0.901457787, 5.51332091e-10, -0.43286702, 4.68913042e-09, 1, -8.491571e-09, 0.43286702, -9.68456337e-09, -0.901457787)
																			else
																				if value == 300 or value <= 324 then
																					Boubty = false
																					Mon = "Military Soldier"
																					Qdata = 1
																					Qname = "MagmaQuest"
																					NameMon = "Military Soldier"
																					PosQ = CFrame.new(-5308.90234, 17.8089485, 8482.7041, -0.260514617, -0.0485330895, 0.964249313, -0.00340255909, 0.998775661, 0.0493516065, -0.965463936, 0.00957587548, -0.260360777)
																					PosM = CFrame.new(-5308.90234, 17.8089485, 8482.7041, -0.260514617, -0.0485330895, 0.964249313, -0.00340255909, 0.998775661, 0.0493516065, -0.965463936, 0.00957587548, -0.260360777)
																				else
																					if value == 325 or value <= 374 then
																						Mon = "Military Spy"
																						Qdata = 2
																						Qname = "MagmaQuest"
																						NameMon = "Military Spy"
																						PosQ = CFrame.new(-5308.90234, 17.8089485, 8482.7041, -0.260514617, -0.0485330895, 0.964249313, -0.00340255909, 0.998775661, 0.0493516065, -0.965463936, 0.00957587548, -0.260360777)
																						PosM = CFrame.new(-5795.58057, 81.6954956, 8937.45605, -0.778680444, 1.53122266e-13, -0.627420723, -5.41564677e-13, 1, 9.16176423e-13, 0.627420723, 1.05319757e-12, -0.778680444)
																					else
																						if value == 375 or value <= 399 then
																							Mon = "Fishman Warrior"
																							Qdata = 1
																							Qname = "FishmanQuest"
																							NameMon = "Fishman Warrior"
																							PosQ = CFrame.new(61406.1836, 25.5901718, 1626.74915, 0.990746319, -0.0120518627, 0.135190457, 0.00357486843, 0.998021424, 0.0627724528, -0.135679543, -0.0617082827, 0.988829136)
																							PosM = CFrame.new(60848.4297, 24.9317493, 1415.245, 0.0792136118, -2.27377335e-08, 0.996857643, -4.69215315e-08, 1, 2.65379487e-08, -0.996857643, -4.88762559e-08, 0.0792136118)

																							if _G.Level and (PosQ.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 10000 then
																								local commF = replicated.Remotes.CommF_
																								local invokeServer = commF.InvokeServer
																								invokeServer(commF, "requestEntrance", Vector3.new(61163.8515625, 11.6796875, 1819.7841796875))
																							end
																						else
																							if value == 400 or value <= 449 then
																								Mon = "Fishman Commando"
																								Qdata = 2
																								Qname = "FishmanQuest"
																								NameMon = "Fishman Commando"
																								PosQ = CFrame.new(61406.1836, 25.5901718, 1626.74915, 0.990746319, -0.0120518627, 0.135190457, 0.00357486843, 0.998021424, 0.0627724528, -0.135679543, -0.0617082827, 0.988829136)
																								PosM = CFrame.new(61932.0039, 24.9336338, 1324.00281, 0.631670654, -8.30571611e-10, -0.775236845, -2.74444623e-09, 1, -3.30757977e-09, 0.775236845, 4.21689705e-09, 0.631670654)

																								if _G.Level and (PosQ.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 10000 then
																									local commF = replicated.Remotes.CommF_
																									commF:InvokeServer("requestEntrance", Vector3.new(61163.8515625, 11.6796875, 1819.7841796875))
																								end
																							else
																								if value == 450 or value <= 474 then
																									Mon = "God's Guard"
																									Qdata = 1
																									Qname = "SkyExp1Quest"
																									NameMon = "God's Guard"
																									PosQ = CFrame.new(-5949.08545, 5468.70752, 2086.51929, -0.429724097, -0.030545542, 0.902443707, -0.00419802172, 0.99948442, 0.0318311378, -0.902950764, 0.00989013817, -0.429630786)
																									PosM = CFrame.new(-4208.44629, 1173.97961, -371.588837, 0.296755821, -7.70406814e-08, -0.954953372, 1.13402557e-07, 1, -4.54344793e-08, 0.954953372, -9.4811206e-08, 0.296755821)

																									if _G.Level and (PosQ.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 10000 then
																										local commF = replicated.Remotes.CommF_
																										local invokeServer = commF.InvokeServer
																										invokeServer(commF, "requestEntrance", Vector3.new(-4607.82275, 872.54248, -1667.55688))
																									end
																								else
																									if value == 475 or value <= 524 then
																										Mon = "Shanda"
																										Qdata = 2
																										Qname = "SkyExp1Quest"
																										NameMon = "Shanda"
																										PosQ = CFrame.new(-5949.08545, 5468.70752, 2086.51929, -0.429724097, -0.030545542, 0.902443707, -0.00419802172, 0.99948442, 0.0318311378, -0.902950764, 0.00989013817, -0.429630786)
																										PosM = CFrame.new(-5942.69971, 5469.15625, 1854.82166, 0.976581216, -1.97229078e-08, 0.215149075, 6.57225829e-09, 1, 6.18388114e-08, -0.215149075, -5.89766103e-08, 0.976581216)

																										if _G.Level and (PosQ.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 10000 then
																											local commF = replicated.Remotes.CommF_
																											local invokeServer = commF.InvokeServer
																											invokeServer(commF, "requestEntrance", Vector3.new(-7894.6176757813, 5547.1416015625, -380.29119873047))
																										end
																									else
																										if value == 525 or value <= 549 then
																											Mon = "Royal Squad"
																											Qdata = 1
																											Qname = "SkyExp2Quest"
																											NameMon = "Royal Squad"
																											PosQ = CFrame.new(-7033.08301, 5591.33691, 1353.17407, 0.941253603, 0.0300678425, -0.33635956, -0.0499716736, 0.997464359, -0.0506731719, 0.333983034, 0.0645047724, 0.940369308)
																											PosM = CFrame.new(-6809.15527, 5647.33936, 1291.46277, -0.930276334, -2.53484682e-08, 0.366859525, -7.36718864e-09, 1, 5.0414247e-08, -0.366859525, 4.4196458e-08, -0.930276334)
																										else
																											if value == 550 or value <= 624 then
																												Mon = "Royal Soldier"
																												Qdata = 2
																												Qname = "SkyExp2Quest"
																												NameMon = "Royal Soldier"
																												PosQ = CFrame.new(-7033.08301, 5591.33691, 1353.17407, 0.941253603, 0.0300678425, -0.33635956, -0.0499716736, 0.997464359, -0.0506731719, 0.333983034, 0.0645047724, 0.940369308)
																												PosM = CFrame.new(-7060.44141, 5540.58447, 947.282227, 0.206036747, -8.09665934e-09, 0.978544235, -2.00066541e-08, 1, 1.24866766e-08, -0.978544235, -2.21501093e-08, 0.206036747)
																											else
																												if value == 625 or value <= 649 then
																													Mon = "Galley Pirate"
																													Qdata = 1
																													Qname = "FountainQuest"
																													NameMon = "Galley Pirate"
																													PosQ = CFrame.new(5263.60889, 75.7011566, 4087.7063, 0.552536666, -0.151449874, 0.819613397, 0.0694192052, 0.988298357, 0.135821372, -0.830592692, -0.0181493927, 0.556584597)
																													PosM = CFrame.new(5566.8584, 71.134346, 3993.3147, 0.183139592, 2.08783728e-08, 0.983086944, -5.04137221e-09, 1, -2.02984065e-08, -0.983086944, -1.23866539e-09, 0.183139592)
																												elseif value >= 650 then
																													Mon = "Galley Captain"
																													Qdata = 2
																													Qname = "FountainQuest"
																													NameMon = "Galley Captain"
																													PosQ = CFrame.new(5263.60889, 75.7011566, 4087.7063, 0.552536666, -0.151449874, 0.819613397, 0.0694192052, 0.988298357, 0.135821372, -0.830592692, -0.0181493927, 0.556584597)
																													PosM = CFrame.new(5659.74951, 71.1340561, 4833.10791, 0.662367344, -1.07982423e-07, -0.749179244, 6.31097734e-08, 1, -8.83374298e-08, 0.749179244, 1.12312959e-08, 0.662367344)
																												end
																											end
																										end
																									end
																								end
																							end
																						end
																					end
																				end
																			end
																		end
																	end
																end
															end
														end
													end
												end
											end
										end
									end
								end
							end
						end
					end
				end
			elseif World2 then
				if value == 700 or value <= 724 then
					Mon = "Raider"
					Qdata = 1
					Qname = "Area1Quest"
					NameMon = "Raider"
					PosQ = CFrame.new(-429.543518, 71.7699966, 1836.18188, -0.22495985, 0, -0.974368095, 0, 1, 0, 0.974368095, 0, -0.22495985)
					PosM = CFrame.new(-728.32672119141, 52.779319763184, 2345.7705078125)
				else
					if value == 725 or value <= 774 then
						Mon = "Mercenary"
						Qdata = 2
						Qname = "Area1Quest"
						NameMon = "Mercenary"
						PosQ = CFrame.new(-429.543518, 71.7699966, 1836.18188, -0.22495985, 0, -0.974368095, 0, 1, 0, 0.974368095, 0, -0.22495985)
						PosM = CFrame.new(-1004.3244018555, 80.158866882324, 1424.6193847656)
					else
						if value == 775 or value <= 799 then
							Mon = "Swan Pirate"
							Qdata = 1
							Qname = "Area2Quest"
							NameMon = "Swan Pirate"
							PosQ = CFrame.new(638.43811, 71.769989, 918.282898, 0.139203906, 0, 0.99026376, 0, 1, 0, -0.99026376, 0, 0.139203906)
							PosM = CFrame.new(1068.6643066406, 137.61428833008, 1322.1060791016)
						else
							if value == 800 or value <= 874 then
								Mon = "Factory Staff"
								Qname = "Area2Quest"
								Qdata = 2
								NameMon = "Factory Staff"
								PosQ = CFrame.new(632.698608, 73.1055908, 918.666321, -0.0319722369, 8.96074881e-10, -0.999488771, 1.36326533e-10, 1, 8.92172336e-10, 0.999488771, -1.07732087e-10, -0.0319722369)
								PosM = CFrame.new(73.078674316406, 81.863441467285, -27.470672607422)
							else
								if value == 875 or value <= 899 then
									Mon = "Marine Lieutenant"
									Qdata = 1
									Qname = "MarineQuest3"
									NameMon = "Marine Lieutenant"
									PosQ = CFrame.new(-2440.79639, 71.7140732, -3216.06812, 0.866007268, 0, 0.500031412, 0, 1, 0, -0.500031412, 0, 0.866007268)
									PosM = CFrame.new(-2821.3723144531, 75.897277832031, -3070.0891113281)
								else
									if value == 900 or value <= 949 then
										Mon = "Marine Captain"
										Qdata = 2
										Qname = "MarineQuest3"
										NameMon = "Marine Captain"
										PosQ = CFrame.new(-2440.79639, 71.7140732, -3216.06812, 0.866007268, 0, 0.500031412, 0, 1, 0, -0.500031412, 0, 0.866007268)
										PosM = CFrame.new(-1861.2310791016, 80.176582336426, -3254.6975097656)
									else
										if value == 950 or value <= 974 then
											Mon = "Zombie"
											Qdata = 1
											Qname = "ZombieQuest"
											NameMon = "Zombie"
											PosQ = CFrame.new(-5497.06152, 47.5923004, -795.237061, -0.29242146, 0, -0.95628953, 0, 1, 0, 0.95628953, 0, -0.29242146)
											PosM = CFrame.new(-5657.7768554688, 78.969734191895, -928.68701171875)
										else
											if value == 975 or value <= 999 then
												Mon = "Vampire"
												Qdata = 2
												Qname = "ZombieQuest"
												NameMon = "Vampire"
												PosQ = CFrame.new(-5497.06152, 47.5923004, -795.237061, -0.29242146, 0, -0.95628953, 0, 1, 0, 0.95628953, 0, -0.29242146)
												PosM = CFrame.new(-6037.66796875, 32.184638977051, -1340.6597900391)
											else
												if value == 1000 or value <= 1049 then
													Mon = "Snow Trooper"
													Qdata = 1
													Qname = "SnowMountainQuest"
													NameMon = "Snow Trooper"
													PosQ = CFrame.new(609.858826, 400.119904, -5372.25928, -0.374604106, 0, 0.92718488, 0, 1, 0, -0.92718488, 0, -0.374604106)
													PosM = CFrame.new(549.14733886719, 427.38705444336, -5563.6987304688)
												else
													if value == 1050 or value <= 1099 then
														Mon = "Winter Warrior"
														Qdata = 2
														Qname = "SnowMountainQuest"
														NameMon = "Winter Warrior"
														PosQ = CFrame.new(609.858826, 400.119904, -5372.25928, -0.374604106, 0, 0.92718488, 0, 1, 0, -0.92718488, 0, -0.374604106)
														PosM = CFrame.new(1142.7451171875, 475.63980102539, -5199.4165039063)
													else
														if value == 1100 or value <= 1124 then
															Mon = "Lab Subordinate"
															Qdata = 1
															Qname = "IceSideQuest"
															NameMon = "Lab Subordinate"
															PosQ = CFrame.new(-6231.35107, 81.8408813, -4851.28467, -0.122482866, -0.0635598302, -0.990433335, -0.0498294495, 0.997082472, -0.0578243136, 0.991218925, 0.0422702543, -0.125292674)
															PosM = CFrame.new(-5740.75732, 81.6692505, -4559.07031, -0.0175019503, 0, 0.999846935, 0, 1, 0, -0.999846935, 0, -0.0175019503)
														else
															if value == 1125 or value <= 1174 then
																Mon = "Horned Warrior"
																Qdata = 2
																Qname = "IceSideQuest"
																NameMon = "Horned Warrior"
																PosQ = CFrame.new(-6231.35107, 81.8408813, -4851.28467, -0.122482866, -0.0635598302, -0.990433335, -0.0498294495, 0.997082472, -0.0578243136, 0.991218925, 0.0422702543, -0.125292674)
																PosM = CFrame.new(-6386.88281, 30.7530518, -6010.58447, -0.157230496, 0, -0.987561941, 0, 1, 0, 0.987561941, 0, -0.157230496)
															else
																if value == 1175 or value <= 1199 then
																	Mon = "Magma Ninja"
																	Qdata = 1
																	Qname = "FireSideQuest"
																	NameMon = "Magma Ninja"
																	PosQ = CFrame.new(-5403.39697, 29.2007866, -5371.72559, 0.461517274, -0.0349898972, 0.886440992, -0.00442307768, 0.999118686, 0.0417403765, -0.887120366, -0.0231846906, 0.460955828)
																	PosM = CFrame.new(-5831.62646, 29.5153198, -5468.49951, -0.994518042, 0, 0.104565002, 0, 1, 0, -0.104565002, 0, -0.994518042)
																else
																	if value == 1200 or value <= 1249 then
																		Mon = "Lava Pirate"
																		Qdata = 2
																		Qname = "FireSideQuest"
																		NameMon = "Lava Pirate"
																		PosQ = CFrame.new(-5403.39697, 29.2007866, -5371.72559, 0.461517274, -0.0349898972, 0.886440992, -0.00442307768, 0.999118686, 0.0417403765, -0.887120366, -0.0231846906, 0.460955828)
																		PosM = CFrame.new(-5140.35254, 28.515564, -4892.47461, 0.669109941, 0, 0.743163466, 0, 1, 0, -0.743163466, 0, 0.669109941)
																	else
																		if value == 1250 or value <= 1274 then
																			Mon = "Ship Deckhand"
																			Qdata = 1
																			Qname = "ShipQuest1"
																			NameMon = "Ship Deckhand"
																			PosQ = CFrame.new(1037.80127, 125.092171, 32911.6016)
																			PosM = CFrame.new(1212.0111083984, 150.79205322266, 33059.24609375)

																			if _G.Level and (PosQ.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 500 then
																				local commF = replicated.Remotes.CommF_
																				commF:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
																			end
																		else
																			if value == 1275 or value <= 1299 then
																				Mon = "Ship Engineer"
																				Qdata = 2
																				Qname = "ShipQuest1"
																				NameMon = "Ship Engineer"
																				PosQ = CFrame.new(1037.80127, 125.092171, 32911.6016)
																				PosM = CFrame.new(919.47863769531, 43.544013977051, 32779.96875)

																				if _G.Level and (PosQ.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 500 then
																					local commF = replicated.Remotes.CommF_
																					commF:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
																				end
																			else
																				if value == 1300 or value <= 1324 then
																					Mon = "Ship Steward"
																					Qdata = 1
																					Qname = "ShipQuest2"
																					NameMon = "Ship Steward"
																					PosQ = CFrame.new(968.80957, 125.092171, 33244.125)
																					PosM = CFrame.new(919.43853759766, 129.55599975586, 33436.03515625)

																					if _G.Level and (PosQ.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 500 then
																						local commF = replicated.Remotes.CommF_
																						local invokeServer = commF.InvokeServer
																						invokeServer(commF, "requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
																					end
																				else
																					if value == 1325 or value <= 1349 then
																						Mon = "Ship Officer"
																						Qdata = 2
																						Qname = "ShipQuest2"
																						NameMon = "Ship Officer"
																						PosQ = CFrame.new(968.80957, 125.092171, 33244.125)
																						PosM = CFrame.new(1036.0179443359, 181.4390411377, 33315.7265625)

																						if _G.Level and (PosQ.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 500 then
																							local commF = replicated.Remotes.CommF_
																							commF:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
																						end
																					else
																						if value == 1350 or value <= 1374 then
																							Mon = "Arctic Warrior"
																							Qdata = 1
																							Qname = "FrostQuest"
																							NameMon = "Arctic Warrior"
																							PosQ = CFrame.new(5667.6582, 26.7997818, -6486.08984, -0.933587909, 0, -0.358349502, 0, 1, 0, 0.358349502, 0, -0.933587909)
																							PosM = CFrame.new(5966.24609375, 62.970020294189, -6179.3828125)

																							if _G.Level and (PosQ.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 1000 then
																								BTP(PosM)
																							end
																						else
																							if value == 1375 or value <= 1424 then
																								Mon = "Snow Lurker"
																								Qdata = 2
																								Qname = "FrostQuest"
																								NameMon = "Snow Lurker"
																								PosQ = CFrame.new(5667.6582, 26.7997818, -6486.08984, -0.933587909, 0, -0.358349502, 0, 1, 0, 0.358349502, 0, -0.933587909)
																								PosM = CFrame.new(5407.0737304688, 69.194374084473, -6880.8803710938)
																							else
																								if value == 1425 or value <= 1449 then
																									Mon = "Sea Soldier"
																									Qdata = 1
																									Qname = "ForgottenQuest"
																									NameMon = "Sea Soldier"
																									PosQ = CFrame.new(-3054.44458, 235.544281, -10142.8193, 0.990270376, 0, -0.13915664, 0, 1, 0, 0.13915664, 0, 0.990270376)
																									PosM = CFrame.new(-3028.2236328125, 64.674514770508, -9775.4267578125)
																								elseif value >= 1450 then
																									Mon = "Water Fighter"
																									Qdata = 2
																									Qname = "ForgottenQuest"
																									NameMon = "Water Fighter"
																									PosQ = CFrame.new(-3054, 240, -10146)
																									PosM = CFrame.new(-3291, 252, -10501)
																								end
																							end
																						end
																					end
																				end
																			end
																		end
																	end
																end
															end
														end
													end
												end
											end
										end
									end
								end
							end
						end
					end
				end
			elseif World3 then
				if value >= 1500 and value <= 1524 then
					Mon = "Pirate Millionaire"
					Qdata = 1
					Qname = "PiratePortQuest"
					NameMon = "Pirate Millionaire"
					PosQ = CFrame.new(-450.086029, 108.637024, 5950.70752, 0.892645478, 0.0184001364, -0.450383812, -0.00434371643, 0.999471188, 0.0322236419, 0.450738549, -0.0268079564, 0.892253399)
					PosM = CFrame.new(-131.175934, 50.9264908, 5763.71436, 0.258864343, 0, 0.965913713, 0, 1, 0, -0.965913713, 0, 0.258864343)
				else
					if value >= 1525 and value <= 1574 then
						Mon = "Pistol Billionaire"
						Qdata = 2
						Qname = "PiratePortQuest"
						NameMon = "Pistol Billionaire"
						PosQ = CFrame.new(-450.086029, 108.637024, 5950.70752, 0.892645478, 0.0184001364, -0.450383812, -0.00434371643, 0.999471188, 0.0322236419, 0.450738549, -0.0268079564, 0.892253399)
						PosM = CFrame.new(-638.581543, 50.9266357, 5627.74951, 0.258864343, 0, 0.965913713, 0, 1, 0, -0.965913713, 0, 0.258864343)
					else
						if value >= 1575 and value <= 1599 then
							Mon = "Dragon Crew Warrior"
							Qdata = 1
							Qname = "DragonCrewQuest"
							NameMon = "Dragon Crew Warrior"
							PosQ = CFrame.new(6738.9614257813, 127.81645965576, -713.51147460938)
							PosM = CFrame.new(6920.7143554688, 56.1559715271, -942.50445556641)
						else
							if value >= 1600 and value <= 1624 then
								Mon = "Dragon Crew Archer"
								Qname = "DragonCrewQuest"
								Qdata = 2
								NameMon = "Dragon Crew Archer"
								PosQ = CFrame.new(6738.9614257813, 127.81645965576, -713.51147460938)
								PosM = CFrame.new(6817.9125976563, 484.80444335938, 513.41412353516)
							else
								if value >= 1625 and value <= 1649 then
									Mon = "Hydra Enforcer"
									Qname = "VenomCrewQuest"
									Qdata = 1
									NameMon = "Hydra Enforcer"
									PosQ = CFrame.new(5213.8740234375, 1004.5042724609, 758.69445800781)
									PosM = CFrame.new(4584.6928710938, 1002.6435546875, 705.7958984375)
								else
									if value >= 1650 and value <= 1699 then
										Mon = "Venomous Assailant"
										Qname = "VenomCrewQuest"
										Qdata = 2
										NameMon = "Venomous Assailant"
										PosQ = CFrame.new(5213.8740234375, 1004.5042724609, 758.69445800781)
										PosM = CFrame.new(4638.7856445313, 1078.9409179688, 881.80023193359)
									else
										if value >= 1700 and value <= 1724 then
											Mon = "Marine Commodore"
											Qdata = 1
											Qname = "MarineTreeIsland"
											NameMon = "Marine Commodore"
											PosQ = CFrame.new(2180.54126, 27.8156815, -6741.5498, -0.965929747, 0, 0.258804798, 0, 1, 0, -0.258804798, 0, -0.965929747)
											PosM = CFrame.new(2286.0078125, 73.133918762207, -7159.8090820313)
										else
											if value >= 1725 and value <= 1774 then
												Mon = "Marine Rear Admiral"
												NameMon = "Marine Rear Admiral"
												Qname = "MarineTreeIsland"
												Qdata = 2
												PosQ = CFrame.new(2179.98828125, 28.731239318848, -6740.0551757813)
												PosM = CFrame.new(3656.7736816406, 160.52406311035, -7001.5986328125)
											else
												if value >= 1775 and value <= 1799 then
													Mon = "Fishman Raider"
													Qdata = 1
													Qname = "DeepForestIsland3"
													NameMon = "Fishman Raider"
													PosQ = CFrame.new(-10581.6563, 330.872955, -8761.18652, -0.882952213, 0, 0.469463557, 0, 1, 0, -0.469463557, 0, -0.882952213)
													PosM = CFrame.new(-10407.526367188, 331.76263427734, -8368.5166015625)
												else
													if value >= 1800 and value <= 1824 then
														Mon = "Fishman Captain"
														Qdata = 2
														Qname = "DeepForestIsland3"
														NameMon = "Fishman Captain"
														PosQ = CFrame.new(-10581.6563, 330.872955, -8761.18652, -0.882952213, 0, 0.469463557, 0, 1, 0, -0.469463557, 0, -0.882952213)
														PosM = CFrame.new(-10994.701171875, 352.38140869141, -9002.1103515625)
													else
														if value >= 1825 and value <= 1849 then
															Mon = "Forest Pirate"
															Qdata = 1
															Qname = "DeepForestIsland"
															NameMon = "Forest Pirate"
															PosQ = CFrame.new(-13234.04, 331.488495, -7625.40137, 0.707134247, 0, -0.707079291, 0, 1, 0, 0.707079291, 0, 0.707134247)
															PosM = CFrame.new(-13274.478515625, 332.37814331055, -7769.5805664063)
														else
															if value >= 1850 and value <= 1899 then
																Mon = "Mythological Pirate"
																Qdata = 2
																Qname = "DeepForestIsland"
																NameMon = "Mythological Pirate"
																PosQ = CFrame.new(-13234.04, 331.488495, -7625.40137, 0.707134247, 0, -0.707079291, 0, 1, 0, 0.707079291, 0, 0.707134247)
																PosM = CFrame.new(-13680.607421875, 501.08154296875, -6991.189453125)
															else
																if value >= 1900 and value <= 1924 then
																	Mon = "Jungle Pirate"
																	Qdata = 1
																	Qname = "DeepForestIsland2"
																	NameMon = "Jungle Pirate"
																	PosQ = CFrame.new(-12680.3818, 389.971039, -9902.01953, -0.0871315002, 0, 0.996196866, 0, 1, 0, -0.996196866, 0, -0.0871315002)
																	PosM = CFrame.new(-12256.16015625, 331.73828125, -10485.836914063)
																else
																	if value >= 1925 and value <= 1974 then
																		Mon = "Musketeer Pirate"
																		Qdata = 2
																		Qname = "DeepForestIsland2"
																		NameMon = "Musketeer Pirate"
																		PosQ = CFrame.new(-12680.3818, 389.971039, -9902.01953, -0.0871315002, 0, 0.996196866, 0, 1, 0, -0.996196866, 0, -0.0871315002)
																		PosM = CFrame.new(-13457.904296875, 391.54565429688, -9859.177734375)
																	else
																		if value >= 1975 and value <= 1999 then
																			Mon = "Reborn Skeleton"
																			Qdata = 1
																			Qname = "HauntedQuest1"
																			NameMon = "Reborn Skeleton"
																			PosQ = CFrame.new(-9479.2168, 141.215088, 5566.09277, 0, 0, 1, 0, 1, 0, -1, 0, 0)
																			PosM = CFrame.new(-8763.7236328125, 165.72299194336, 6159.8618164063)
																		else
																			if value >= 2000 and value <= 2024 then
																				Mon = "Living Zombie"
																				Qdata = 2
																				Qname = "HauntedQuest1"
																				NameMon = "Living Zombie"
																				PosQ = CFrame.new(-9479.2168, 141.215088, 5566.09277, 0, 0, 1, 0, 1, 0, -1, 0, 0)
																				PosM = CFrame.new(-10144.131835938, 138.6266784668, 5838.0888671875)
																			else
																				if value >= 2025 and value <= 2049 then
																					Mon = "Demonic Soul"
																					Qdata = 1
																					Qname = "HauntedQuest2"
																					NameMon = "Demonic Soul"
																					PosQ = CFrame.new(-9516.99316, 172.017181, 6078.46533, 0, 0, -1, 0, 1, 0, 1, 0, 0)
																					PosM = CFrame.new(-9505.8720703125, 172.10482788086, 6158.9931640625)
																				else
																					if value >= 2050 and value <= 2074 then
																						Mon = "Posessed Mummy"
																						Qdata = 2
																						Qname = "HauntedQuest2"
																						NameMon = "Posessed Mummy"
																						PosQ = CFrame.new(-9516.99316, 172.017181, 6078.46533, 0, 0, -1, 0, 1, 0, 1, 0, 0)
																						PosM = CFrame.new(-9582.0224609375, 6.2515273094177, 6205.478515625)
																					else
																						if value >= 2075 and value <= 2099 then
																							Mon = "Peanut Scout"
																							Qdata = 1
																							Qname = "NutsIslandQuest"
																							NameMon = "Peanut Scout"
																							PosQ = CFrame.new(-2104.3908691406, 38.104167938232, -10194.21875, 0, 0, -1, 0, 1, 0, 1, 0, 0)
																							PosM = CFrame.new(-2143.2419433594, 47.721984863281, -10029.995117188)
																						else
																							if value >= 2100 and value <= 2124 then
																								Mon = "Peanut President"
																								Qdata = 2
																								Qname = "NutsIslandQuest"
																								NameMon = "Peanut President"
																								PosQ = CFrame.new(-2104.3908691406, 38.104167938232, -10194.21875, 0, 0, -1, 0, 1, 0, 1, 0, 0)
																								PosM = CFrame.new(-1859.3540039063, 38.103168487549, -10422.4296875)
																							else
																								if value >= 2125 and value <= 2149 then
																									Mon = "Ice Cream Chef"
																									Qdata = 1
																									Qname = "IceCreamIslandQuest"
																									NameMon = "Ice Cream Chef"
																									PosQ = CFrame.new(-820.64825439453, 65.819526672363, -10965.795898438, 0, 0, -1, 0, 1, 0, 1, 0, 0)
																									PosM = CFrame.new(-872.24658203125, 65.81957244873, -10919.95703125)
																								else
																									if value >= 2150 and value <= 2199 then
																										Mon = "Ice Cream Commander"
																										Qdata = 2
																										Qname = "IceCreamIslandQuest"
																										NameMon = "Ice Cream Commander"
																										PosQ = CFrame.new(-820.64825439453, 65.819526672363, -10965.795898438, 0, 0, -1, 0, 1, 0, 1, 0, 0)
																										PosM = CFrame.new(-558.06103515625, 112.04895782471, -11290.774414063)
																									else
																										if value >= 2200 and value <= 2224 then
																											Mon = "Cookie Crafter"
																											Qdata = 1
																											Qname = "CakeQuest1"
																											NameMon = "Cookie Crafter"
																											PosQ = CFrame.new(-2021.32007, 37.7982254, -12028.7295, 0.957576931, -8.80302053e-08, 0.288177818, 6.9301187e-08, 1, 7.51931211e-08, -0.288177818, -5.2032135e-08, 0.957576931)
																											PosM = CFrame.new(-2374.13671875, 37.798263549805, -12125.30859375)
																										else
																											if value >= 2225 and value <= 2249 then
																												Mon = "Cake Guard"
																												Qdata = 2
																												Qname = "CakeQuest1"
																												NameMon = "Cake Guard"
																												PosQ = CFrame.new(-2021.32007, 37.7982254, -12028.7295, 0.957576931, -8.80302053e-08, 0.288177818, 6.9301187e-08, 1, 7.51931211e-08, -0.288177818, -5.2032135e-08, 0.957576931)
																												PosM = CFrame.new(-1598.3070068359, 43.773197174072, -12244.581054688)
																											else
																												if value >= 2250 and value <= 2274 then
																													Mon = "Baking Staff"
																													Qdata = 1
																													Qname = "CakeQuest2"
																													NameMon = "Baking Staff"
																													PosQ = CFrame.new(-1927.91602, 37.7981339, -12842.5391, -0.96804446, 4.22142143e-08, 0.250778586, 4.74911062e-08, 1, 1.49904711e-08, -0.250778586, 2.64211941e-08, -0.96804446)
																													PosM = CFrame.new(-1887.8099365234, 77.618507385254, -12998.350585938)
																												else
																													if value >= 2275 and value <= 2299 then
																														Mon = "Head Baker"
																														Qdata = 2
																														Qname = "CakeQuest2"
																														NameMon = "Head Baker"
																														PosQ = CFrame.new(-1927.91602, 37.7981339, -12842.5391, -0.96804446, 4.22142143e-08, 0.250778586, 4.74911062e-08, 1, 1.49904711e-08, -0.250778586, 2.64211941e-08, -0.96804446)
																														PosM = CFrame.new(-2216.1882324219, 82.884521484375, -12869.293945313)
																													else
																														if value >= 2300 and value <= 2324 then
																															Mon = "Cocoa Warrior"
																															Qdata = 1
																															Qname = "ChocQuest1"
																															NameMon = "Cocoa Warrior"
																															PosQ = CFrame.new(233.22836303711, 29.876001358032, -12201.233398438)
																															PosM = CFrame.new(-21.553283691406, 80.574996948242, -12352.387695313)
																														else
																															if value >= 2325 and value <= 2349 then
																																Mon = "Chocolate Bar Battler"
																																Qdata = 2
																																Qname = "ChocQuest1"
																																NameMon = "Chocolate Bar Battler"
																																PosQ = CFrame.new(233.22836303711, 29.876001358032, -12201.233398438)
																																PosM = CFrame.new(582.59057617188, 77.188095092773, -12463.162109375)
																															else
																																if value >= 2350 and value <= 2374 then
																																	Mon = "Sweet Thief"
																																	Qdata = 1
																																	Qname = "ChocQuest2"
																																	NameMon = "Sweet Thief"
																																	PosQ = CFrame.new(150.50663757324, 30.693693161011, -12774.502929688)
																																	PosM = CFrame.new(165.1884765625, 76.058853149414, -12600.836914063)
																																else
																																	if value >= 2375 and value <= 2399 then
																																		Mon = "Candy Rebel"
																																		Qdata = 2
																																		Qname = "ChocQuest2"
																																		NameMon = "Candy Rebel"
																																		PosQ = CFrame.new(150.50663757324, 30.693693161011, -12774.502929688)
																																		PosM = CFrame.new(134.86563110352, 77.247680664063, -12876.547851563)
																																	else
																																		if value >= 2400 and value <= 2449 then
																																			Mon = "Candy Pirate"
																																			Qdata = 1
																																			Qname = "CandyQuest1"
																																			NameMon = "Candy Pirate"
																																			PosQ = CFrame.new(-1150.0400390625, 20.378934860229, -14446.334960938)
																																			PosM = CFrame.new(-1310.5003662109, 26.016523361206, -14562.404296875)
																																		else
																																			if value >= 2450 and value <= 2474 then
																																				Mon = "Isle Outlaw"
																																				Qdata = 1
																																				Qname = "TikiQuest1"
																																				NameMon = "Isle Outlaw"
																																				PosQ = CFrame.new(-16547.748046875, 61.135334014893, -173.41360473633)
																																				PosM = CFrame.new(-16442.814453125, 116.13899993896, -264.46377563477)
																																			else
																																				if value >= 2475 and value <= 2499 then
																																					Mon = "Island Boy"
																																					Qdata = 2
																																					Qname = "TikiQuest1"
																																					NameMon = "Island Boy"
																																					PosQ = CFrame.new(-16547.748046875, 61.135334014893, -173.41360473633)
																																					PosM = CFrame.new(-16901.26171875, 84.067565917969, -192.88906860352)
																																				else
																																					if value >= 2500 and value <= 2524 then
																																						Mon = "Sun-kissed Warrior"
																																						Qdata = 1
																																						Qname = "TikiQuest2"
																																						NameMon = "Sun-kissed Warrior"
																																						PosQ = CFrame.new(-16538, 55, 1049)
																																						PosM = CFrame.new(-16347, 64, 984)
																																					else
																																						if value >= 2525 and value <= 2550 then
																																							Mon = "Isle Champion"
																																							Qdata = 2
																																							Qname = "TikiQuest2"
																																							NameMon = "Isle Champion"
																																							PosQ = CFrame.new(-16539.078125, 55.686328887939, 1051.5738525391)
																																							PosM = CFrame.new(-16641.6796875, 235.78254699707, 1031.2829589844)
																																						else
																																							if value >= 2551 and value <= 2574 then
																																								Mon = "Serpent Hunter"
																																								Qdata = 1
																																								Qname = "TikiQuest3"
																																								NameMon = "Serpent Hunter"
																																								PosQ = CFrame.new(-16665.1914, 104.596405, 1579.69434, 0.951068401, 0, -0.308980465, 0, 1, 0, 0.308980465, 0, 0.951068401)
																																								PosM = CFrame.new(-16521.0625, 106.09285, 1488.78467, 0.469467044, 0, 0.882950008, 0, 1, 0, -0.882950008, 0, 0.469467044)
																																							else
																																								if value >= 2575 and value <= 2599 then
																																									Mon = "Skull Slayer"
																																									Qdata = 2
																																									Qname = "TikiQuest3"
																																									NameMon = "Skull Slayer"
																																									PosQ = CFrame.new(-16665.1914, 104.596405, 1579.69434, 0.951068401, 0, -0.308980465, 0, 1, 0, 0.308980465, 0, 0.951068401)
																																									PosM = CFrame.new(-16887.7305, 113.074638, 1629.97778, -0.559032857, 1.2313353e-08, -0.829145491, 1.05618814e-09, 1, 1.41385428e-08, 0.829145491, 7.02817626e-09, -0.559032857)
																																								else
																																									if value >= 2600 and value <= 2624 then
																																										Mon = "Reef Bandits"
																																										Qdata = 1
																																										Qname = "SubmergedQuest1"
																																										NameMon = "Reef Bandits"
																																										PosQ = CFrame.new(10882.264, -2086.322, 10034.226)
																																										PosM = CFrame.new(10736.6191, -2087.8439, 9338.4882)
																																									else
																																										if value >= 2625 and value <= 2649 then
																																											Mon = "Coral Pirates"
																																											Qdata = 2
																																											Qname = "SubmergedQuest1"
																																											NameMon = "Coral Pirates"
																																											PosQ = CFrame.new(10882.264, -2086.322, 10034.226)
																																											PosM = CFrame.new(10965.1025, -2158.8842, 9177.2597)
																																										else
																																											if value >= 2650 and value <= 2674 then
																																												Mon = "Sea Chanters"
																																												Qdata = 1
																																												Qname = "SubmergedQuest2"
																																												NameMon = "Sea Chanters"
																																												PosQ = CFrame.new(10882.264, -2086.322, 10034.226)
																																												PosM = CFrame.new(10621.0342, -2087.844, 10102.0332)
																																											else
																																												if value >= 2675 and value <= 2699 then
																																													Mon = "Ocean Prophets"
																																													Qdata = 2
																																													Qname = "SubmergedQuest2"
																																													NameMon = "Ocean Prophets"
																																													PosQ = CFrame.new(10882.264, -2086.322, 10034.226)
																																													PosM = CFrame.new(11056.1445, -2001.6717, 10117.4493)
																																												else
																																													if value >= 2700 and value <= 2724 then
																																														Mon = "High Disciple"
																																														Qdata = 1
																																														Qname = "SubmergedQuest3"
																																														NameMon = "High Disciple"
																																														PosQ = CFrame.new(9640.08789, -1992.44507, 9613.65234, -0.957327187, 4.11991223e-08, 0.289006323, 1.5775445e-08, 1, -9.02985846e-08, -0.289006323, -8.18860855e-08, -0.957327187)
																																														PosM = CFrame.new(9750.41602, -1966.93884, 9753.36035, -0.749824047, 5.57797613e-08, -0.661637306, 2.03500754e-08, 1, 6.1243199e-08, 0.661637306, 3.24572511e-08, -0.749824047)
																																													else
																																														if value >= 2725 and value <= 2800 then
																																															Mon = "Grand Devotee"
																																															Qdata = 2
																																															Qname = "SubmergedQuest3"
																																															NameMon = "Grand Devotee"
																																															PosQ = CFrame.new(9640.08789, -1992.44507, 9613.65234, -0.957327187, 4.11991223e-08, 0.289006323, 1.5775445e-08, 1, -9.02985846e-08, -0.289006323, -8.18860855e-08, -0.957327187)
																																															PosM = CFrame.new(9611.70508, -1993.47119, 9882.68848, -0.591375351, 4.14332426e-08, -0.806396425, 4.73774868e-08, 1, 1.66361875e-08, 0.806396425, -2.83668058e-08, -0.591375351)
																																														end
																																													end
																																												end
																																											end
																																										end
																																									end
																																								end
																																							end
																																						end
																																					end
																																				end
																																			end
																																		end
																																	end
																																end
																															end
																														end
																													end
																												end
																											end
																										end
																									end
																								end
																							end
																						end
																					end
																				end
																			end
																		end
																	end
																end
															end
														end
													end
												end
											end
										end
									end
								end
							end
						end
					end
				end
			end
		end

		getfenv().QuestCheck = fn17

		getfenv().MaterialMon = function()
			local localPlayer3 = game.Players.LocalPlayer
			local humanoidRootPart = localPlayer3.Character and localPlayer3.Character:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart then
				return
			end

			local function fn18(arg, arg2)
				if (humanoidRootPart.Position - arg).Magnitude >= arg2 then
					replicated.Remotes.CommF_:InvokeServer("requestEntrance", arg)
				end
			end

			shouldRequestEntrance = fn18

			if World1 then
				if SelectMaterial == "Angel Wings" then
					MMon = { "Shanda", "Royal Squad", "Royal Soldier", "Wysper", "Thunder God" }
					MPos = CFrame.new(-4698, 845, -1912)
					SP = "Default"
					shouldRequestEntrance(Vector3.new(-4607.82275, 872.54248, -1667.55688), 10000)
				elseif SelectMaterial == "Leather + Scrap Metal" then
					MMon = { "Brute", "Pirate" }
					MPos = CFrame.new(-1145, 15, 4350)
					SP = "Default"
				elseif SelectMaterial == "Magma Ore" then
					MMon = { "Military Soldier", "Military Spy", "Magma Admiral" }
					MPos = CFrame.new(-5815, 84, 8820)
					SP = "Default"
				elseif SelectMaterial == "Fish Tail" then
					MMon = { "Fishman Warrior", "Fishman Commando", "Fishman Lord" }
					MPos = CFrame.new(61123, 19, 1569)
					SP = "Default"
					shouldRequestEntrance(Vector3.new(61163.8515625, 5.342342376709, 1819.7841796875), 17000)
				end
			elseif World2 then
				if SelectMaterial == "Leather + Scrap Metal" then
					MMon = { "Marine Captain" }
					MPos = CFrame.new(-2010.5059814453, 73.001159667969, -3326.6208496094)
					SP = "Default"
				elseif SelectMaterial == "Magma Ore" then
					MMon = { "Magma Ninja", "Lava Pirate" }
					MPos = CFrame.new(-5428, 78, -5959)
					SP = "Default"
				elseif SelectMaterial == "Ectoplasm" then
					MMon = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer" }
					MPos = CFrame.new(911.35827636719, 125.95812988281, 33159.5390625)
					SP = "Default"
					shouldRequestEntrance(Vector3.new(61163.8515625, 5.342342376709, 1819.7841796875), 18000)
				elseif SelectMaterial == "Mystic Droplet" then
					MMon = { "Water Fighter" }
					MPos = CFrame.new(-3385, 239, -10542)
					SP = "Default"
				elseif SelectMaterial == "Radioactive Material" then
					MMon = { "Factory Staff" }
					MPos = CFrame.new(295, 73, -56)
					SP = "Default"
				elseif SelectMaterial == "Vampire Fang" then
					MMon = { "Vampire" }
					MPos = CFrame.new(-6033, 7, -1317)
					SP = "Default"
				end
			elseif World3 then
				if SelectMaterial == "Scrap Metal" then
					MMon = { "Jungle Pirate", "Forest Pirate" }
					MPos = CFrame.new(-11975.78515625, 331.77340698242, -10620.030273438)
					SP = "Default"
				elseif SelectMaterial == "Fish Tail" then
					MMon = { "Fishman Raider", "Fishman Captain" }
					MPos = CFrame.new(-10993, 332, -8940)
					SP = "Default"
				elseif SelectMaterial == "Conjured Cocoa" then
					MMon = { "Chocolate Bar Battler", "Cocoa Warrior" }
					MPos = CFrame.new(620.63446044922, 78.936447143555, -12581.369140625)
					SP = "Default"
				elseif SelectMaterial == "Dragon Scale" then
					MMon = { "Dragon Crew Archer", "Dragon Crew Warrior" }
					MPos = CFrame.new(6594, 383, 139)
					SP = "Default"
				elseif SelectMaterial == "Gunpowder" then
					MMon = { "Pistol Billionaire" }
					MPos = CFrame.new(-84.855690002441, 85.620613098145, 6132.0087890625)
					SP = "Default"
				elseif SelectMaterial == "Mini Tusk" then
					MMon = { "Mythological Pirate" }
					MPos = CFrame.new(-13545, 470, -6917)
					SP = "Default"
				elseif SelectMaterial == "Demonic Wisp" then
					MMon = { "Demonic Soul" }
					MPos = CFrame.new(-9495.6806640625, 453.58624267578, 5977.3486328125)
					SP = "Default"
				end
			end
		end

		getfenv().QuestNeta = function()
			QuestCheck()
			return { [1] = Mon, [2] = Qdata, [3] = Qname, [4] = PosM, [5] = NameMon, [6] = PosQ }
		end
	end

	print("[SkiTaKi DEBUG] Bat dau load UI library...")
	getfenv().redzlib = nil

	do
		local v86 = table.pack(pcall(fn16))
		local v87 = v86[2]

		if not v86[1] or not redzlib then
			local v89 = print
			v89("[SkiTaKi DEBUG] redzlib LOAD FAILED:", tostring(v87))

			local function fn17()
				local v90 = loadstring
				redzlib = v90(game:HttpGet("https://pastefy.app/E6mn4Atl/raw"))()
			end

			task.wait(2)
			local v90 = table.pack(pcall(fn17))
			local v92 = v90[2]

			if not v90[1] or not redzlib then
				local v93 = print
				v93("[SkiTaKi DEBUG] redzlib RETRY FAILED:", tostring(v92))
				error("[SkiTaKi] Khong load duoc UI library, dung script.")
			end
		end
	end

	do
		local v86 = print
		v86("[SkiTaKi DEBUG] redzlib loaded OK:", tostring(redzlib))
	end

	Window = redzlib:MakeWindow({ Title = "black Hub", SubTitle = "Blox Fruits", SaveFolder = "DleteV5.lua" })
	local inset = Enum.BorderMode.Inset

	MinimizeButton = Window:AddMinimizeButton({
		Button = {
			Image = "rbxassetid://",
			BackgroundTransparency = 0,
			Size = UDim2.new(0, 28, 0, 28),
			BackgroundColor3 = Color3.fromRGB(30, 30, 30),
			BorderMode = inset,
			BorderSizePixel = 1,
			BorderColor3 = Color3.fromRGB(255, 140, 0),
		},
		Corner = { CornerRadius = UDim.new(1, 0) },
	})

	print("[SkiTaKi DEBUG] Window created OK")
	local v86 = Window

	Tabs = {
		Info = Window:MakeTab({ Title = "Status And Server", Icon = "home" }),
		Main = Window:MakeTab({ Title = "Tab General", Icon = "axe" }),
		Settings = Window:MakeTab({ Title = "Tab Setting", Icon = "rbxassetid://7734053495" }),
		Fish = Window:MakeTab({ Title = "Tab Fishing", Icon = "rbxassetid://127664059821666" }),
		Quests = Window:MakeTab({ Title = "Tab Stack Farm", Icon = "rbxassetid://13075622619" }),
		SeaEvent = Window:MakeTab({ Title = "Tab Sea Events", Icon = "rbxassetid://10709783577" }),
		Mirage = Window:MakeTab({ Title = "Tab Mirage", Icon = "mountain" }),
		Race = Window:MakeTab({ Title = "Tab Upgrade Race", Icon = "rbxassetid://11162889532" }),
		Drago = Window:MakeTab({ Title = "Tab Dragon Dojo", Icon = "flame" }),
		Prehistoric = Window:MakeTab({ Title = "Tab Volcano Event", Icon = "tent" }),
		Raids = Window:MakeTab({ Title = "Tab Fruit And Raid", Icon = "apple" }),
		PlayerPVP = Window:MakeTab({ Title = "Tab PvP", Icon = "crosshair" }),
		Travel = Window:MakeTab({ Title = "Tab Teleport", Icon = "rbxassetid://11155986081" }),
		Shop = Window:MakeTab({ Title = "Tab Shop", Icon = "shop" }),
		Misc = v86:MakeTab({ Title = "Tab Miscellaneous", Icon = "rbxassetid://6031280882" }),
	}

	print("[SkiTaKi DEBUG] Tabs created OK")

	do
		local env = getfenv()
		local genv = getgenv()

		local obj = setmetatable({
			Settings = Settings,
			HostWindow = Window,
			HostTabs = Tabs,
			HostGlobal = _G,
			_tp = _tp,
			StopTween = StopTween,
			debug = v75,
			_G = setmetatable({}, { __index = _G }),
		}, { __index = function(arg, arg2)
			local v87 = env[arg2]
			if v87 ~= nil then
				return v87
			end
			return genv[arg2]
		end })

		obj.getgenv = function()
			return obj
		end

		local v87 = table.pack(loadstring([=[pcall(function()
    if type(readfile) == "function" then
        local saved = game:GetService("HttpService"):JSONDecode(readfile("SkiTaKi_Merged/" .. game.Players.LocalPlayer.UserId .. ".json"))
        if type(saved) == "table" then
            for key, value in pairs(saved) do Settings[key] = value end
        end
    end
end)
-- Removed mastery modes: discard stale values loaded from previous merged configs.
for _, key in ipairs({
    "Farm Mastery", "Auto Farm Mastery 600 Melees", "Auto Farm Mastery 600 Sword In Inventory",
    "Select Method Farm Mastery", "Health %", "Start Farm"
}) do Settings[key] = nil end

Settings["Bring Mob"] = Settings["Bring Mob"] ~= false
Settings["Bring Mob Count"] = Settings["Bring Mob Count"] or 2
if Settings["Attack No Animation "] == nil then Settings["Attack No Animation "] = true end
Settings["Select Weapon"] = Settings["Select Weapon"] or "Melee"
Settings["Blox Fruit Sniper Shop"] = Settings["Blox Fruit Sniper Shop"] or {}
Settings["Select Sea Events"] = Settings["Select Sea Events"] or {}
Settings["Select Weapons Use Skill"] = Settings["Select Weapons Use Skill"] or {}
DaBringMob = false
PosDodgeskill = 0
holdskill = 0.5
IYMouse = game.Players.LocalPlayer:GetMouse()
Workspace = workspace

function SaveSettings(key, subkey, value)
    if value ~= nil then
        Settings[key] = type(Settings[key]) == "table" and Settings[key] or {}
        Settings[key][subkey] = value
    elseif key ~= nil then
        Settings[key] = subkey
    end
    if key == "Select Weapon" then HostGlobal.ChooseWP = Settings["Select Weapon"] end
    -- Update memory first: persistence is optional on executors without filesystem APIs.
    local ok, err = pcall(function()
        if type(writefile) ~= "function" or type(makefolder) ~= "function" then return end
        local folder = "SkiTaKi_Merged"
        if not isfolder(folder) then makefolder(folder) end
        writefile(folder .. "/" .. game.Players.LocalPlayer.UserId .. ".json",
            game:GetService("HttpService"):JSONEncode(Settings))
    end)
    if not ok then warn("[SkiTaKi Merge] Save settings:", err) end
end

-- [FIX v5] Auto Dodge Skill Seabeast
-- Ban cu chi la ham rong: no tu tat toggle va canh bao nen dodge khong bao gio chay.
-- Ban nay khong dung animation ID co dinh (khong biet chinh xac ID cua Kameha/waterbeam):
-- no nghe Animator cua SeaBeast, hanh dong nao khong lap (Looped=false) va dai >= 0.9s
-- thi coi la skill lon -> nang do cao nguoi choi (PosDodgeskill) trong thoi gian skill roi ha lai.
getgenv().SeaBeastDodgeHeight = getgenv().SeaBeastDodgeHeight or 350   -- co the chinh
_dodgeUntil = 0
_dodgeWatcher = false

function _SeaBeastDodgeTrigger(duration)
    _dodgeUntil = math.max(_dodgeUntil, tick() + duration)
    PosDodgeskill = getgenv().SeaBeastDodgeHeight
    if _dodgeWatcher then return end
    _dodgeWatcher = true
    task.spawn(function()
        while tick() < _dodgeUntil do task.wait(0.1) end
        PosDodgeskill = 0
        _dodgeWatcher = false
    end)
end

function AddAnimationSeabeastPlayed(model)
    if getgenv().PathAnimationSeabit then
        pcall(function() getgenv().PathAnimationSeabit:Disconnect() end)
        getgenv().PathAnimationSeabit = nil
    end
    if not model then return end
    local animator = model:FindFirstChildWhichIsA("Animator", true)
    if not animator then
        local hum = model:FindFirstChildOfClass("Humanoid") or model:FindFirstChildWhichIsA("AnimationController", true)
        animator = hum
    end
    if not animator then
        if not MissingDodgeWarning then
            MissingDodgeWarning = true
            warn("[Dodge Seabeast] Khong tim thay Animator tren SeaBeast.")
        end
        return
    end
    local seen = {}
    getgenv().PathAnimationSeabit = animator.AnimationPlayed:Connect(function(track)
        if not Settings["Auto Dodge Skill Seabeast"] then return end
        local ok = pcall(function()
            if track.Looped then return end
            local id = track.Animation and track.Animation.AnimationId or ""
            task.wait(0.05)   -- cho Length load
            if not track.IsPlaying or track.Length < 0.9 then return end
            local dur = track.Length / math.max(track.Speed, 0.1) + 0.5
            if not seen[id] then
                seen[id] = true
                print("[Dodge Seabeast] animation skill moi:", id, "dai", track.Length)
            end
            _SeaBeastDodgeTrigger(dur)
        end)
    end)
end

-- Dependencies shared by Race V4, Draco and the retained SkiTaKi farm callers.
Settings["Select Method Farm"] = Settings["Select Method Farm"] or "Level Farm"
Settings["Select Weapons Fix Lava"] = Settings["Select Weapons Fix Lava"] or {}
Settings["Select Weapon Kill Golem"] = Settings["Select Weapon Kill Golem"] or "Melee"
Settings["Select Method Kill Golem"] = Settings["Select Method Kill Golem"] or "Click M1"

function GetTempleOfTime()
    local temple = workspace.Map:FindFirstChild("Temple of Time")
    if temple and not temple:GetAttribute("ClientBorrowed") then return temple end
end
function HasImportedQuest()
    local player = game.Players.LocalPlayer
    local frame = player.PlayerGui:FindFirstChild("TrackedQuestFrame")
    local inner = frame and frame:FindFirstChild("Frame")
    local header = inner and inner:FindFirstChild("header")
    local abandon = header and header:FindFirstChild("abandonQuestButton")
    if abandon and abandon.Visible then return true end
    local main = player.PlayerGui:FindFirstChild("Main")
    local quest = main and main:FindFirstChild("Quest")
    return quest ~= nil and quest.Visible == true
end
function ImportedNearLocation(name, radius)
    local locations = workspace:FindFirstChild("_WorldOrigin")
    locations = locations and locations:FindFirstChild("Locations")
    local location = locations and locations:FindFirstChild(name)
    local char = game.Players.LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    return location ~= nil and root ~= nil and (location.Position - root.Position).Magnitude <= radius
end
function ImportedAttackBlocked()
    return getgenv().ObservationDodgeActive == true or getgenv().ReceivingCDKDamage == true
end
function PrepareMultiSelectList(b, t, A)
local a = {}
for s in pairs(b) do
local b = t and t[s]
if b == nil then
	a[s] = A and true or false
else
	a[s] = b
end
end
return a
end

function EnsureAllTrueDefaults(b, t)
if type(Settings[b]) ~= "table" then
Settings[b] = {}
end
local A = false
for a, a in ipairs(t) do
if Settings[b][a] == nil then
	Settings[b][a] = true
	A = true
end
end
if A then
for t, A in pairs(Settings[b]) do
	SaveSettings(b, t, A)
end
end
end

local b = game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)")
or (game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main"))

getgenv().ExploitReq = (syn and syn.request) or request or http_request or (http and http.request) or requests

getgenv().CheckPlaceId = game.PlaceId == 100117331123089 and 100117331123089 or 7449423635

getgenv().CheckPlaceId2 = game.PlaceId == 4442272183 and 4442272183 or 79091703265657

getgenv().CheckPlaceId3 = game.PlaceId == 2753915549 and 2753915549 or 85211729168715

local t = game.Players.LocalPlayer

getgenv().getupvalue = debug.getupvalue

getgenv().getupvalues = debug.getupvalues

wOrigin = game.workspace._WorldOrigin

CommF = game.ReplicatedStorage.Remotes.CommF_

vu = game:GetService("VirtualUser")

local A = (function()
--[[
Adapter: API UI cu -> redzlib (cung thu vien voi SkiTaKi_v4)
Thay the loadstring UI library cu trong 3nn_main_fixed
]]
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Options = {}
local NotiGui, NotiHolder

local api = { Options = Options }

local PageIcons = {
["Shop"] = "shoppingcart",
["Status And Server"] = "server",
["LocalPlayer"] = "user",
["Setting Farm"] = "settings",
["Hold and Select Skill"] = "swords",
["Farming"] = "axe",
["Stack Farming"] = "boxes",
["Farming Other"] = "shovel",
["Fruit and Raid, Dungeon"] = "apple",
["Sea Event"] = "waves",
["Upgrade Race"] = "medal",
["Get and Upgrade Items"] = "package",
["Volcano Event"] = "flame",
["ESP"] = "eye",
["PVP"] = "crosshair",
["Setting"] = "cog",
}

-- List co the la mang {..} hoac map {ten=true/false} (PrepareMultiSelectList)
local function normalizeList(list)
if type(list) ~= "table" then
	return {}
end
if list[1] ~= nil then
	local arr = {}
	for _, v in ipairs(list) do
		arr[#arr + 1] = v
	end
	return arr
end
local arr = {}
for k in pairs(list) do
	arr[#arr + 1] = k
end
table.sort(arr)
return arr
end

local function ensureNotiGui()
if NotiGui and NotiGui.Parent then
	return
end
NotiGui = Instance.new("ScreenGui")
NotiGui.Name = "black Notifier"
NotiGui.ResetOnSpawn = false
NotiGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
NotiGui.Parent = CoreGui
NotiHolder = Instance.new("Frame")
NotiHolder.Name = "Holder"
NotiHolder.AnchorPoint = Vector2.new(1, 0)
NotiHolder.Position = UDim2.new(1, -12, 0, 70)
NotiHolder.Size = UDim2.fromOffset(280, 0)
NotiHolder.AutomaticSize = Enum.AutomaticSize.Y
NotiHolder.BackgroundTransparency = 1
local layout = Instance.new("UIListLayout")
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Padding = UDim.new(0, 6)
layout.Parent = NotiHolder
NotiHolder.Parent = NotiGui
end

function api.CreateNoti(config)
config = config or {}
ensureNotiGui()
-- gioi han so toast cung luc
local frames = {}
for _, child in ipairs(NotiHolder:GetChildren()) do
	if child:IsA("Frame") then
		frames[#frames + 1] = child
	end
end
while #frames >= 6 do
	local oldest = table.remove(frames, 1)
	if oldest then
		oldest:Destroy()
	end
end
local showTime = tonumber(config.ShowTime) or 5
local toast = Instance.new("Frame")
toast.Name = "Toast"
toast.Size = UDim2.new(1, 0, 0, 0)
toast.AutomaticSize = Enum.AutomaticSize.Y
toast.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
toast.BorderSizePixel = 0
toast.BackgroundTransparency = 0.05
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(120, 100, 220)
stroke.Thickness = 1.5
stroke.Transparency = 0.25
stroke.Parent = toast
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = toast
local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 8)
pad.PaddingBottom = UDim.new(0, 8)
pad.PaddingLeft = UDim.new(0, 10)
pad.PaddingRight = UDim.new(0, 10)
pad.Parent = toast
local layout = Instance.new("UIListLayout")
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Padding = UDim.new(0, 2)
layout.Parent = toast
local titleLbl = Instance.new("TextLabel")
titleLbl.Name = "Title"
titleLbl.Size = UDim2.new(1, 0, 0, 0)
titleLbl.AutomaticSize = Enum.AutomaticSize.Y
titleLbl.BackgroundTransparency = 1
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextSize = 13
titleLbl.TextColor3 = Color3.fromRGB(230, 230, 235)
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.TextWrapped = true
titleLbl.Text = tostring(config.Title or "black Hub")
titleLbl.LayoutOrder = 1
titleLbl.Parent = toast
local descText = tostring(config.Desc or "")
if descText ~= "" then
	local descLbl = Instance.new("TextLabel")
	descLbl.Name = "Desc"
	descLbl.Size = UDim2.new(1, 0, 0, 0)
	descLbl.AutomaticSize = Enum.AutomaticSize.Y
	descLbl.BackgroundTransparency = 1
	descLbl.Font = Enum.Font.Gotham
	descLbl.TextSize = 12
	descLbl.TextColor3 = Color3.fromRGB(160, 160, 170)
	descLbl.TextXAlignment = Enum.TextXAlignment.Left
	descLbl.TextWrapped = true
	descLbl.Text = descText
	descLbl.LayoutOrder = 2
	descLbl.Parent = toast
end
local scale = Instance.new("UIScale")
scale.Parent = toast
scale.Scale = 0.6
toast.Parent = NotiHolder
TweenService:Create(
	scale,
	TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
	{ Scale = 1 }
):Play()
task.delay(math.max(showTime, 1), function()
	if not toast or not toast.Parent then
		return
	end
	local out = TweenService:Create(
		scale,
		TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
		{ Scale = 0.01 }
	)
	out.Completed:Connect(function()
		if toast then
			toast:Destroy()
		end
	end)
	out:Play()
end)
end

function api.ToggleVisibility(visible)
pcall(function()
	local gui = CoreGui:FindFirstChild("redz Library V5")
	if not gui then
		return
	end
	if visible == nil then
		gui.Enabled = not gui.Enabled
	else
		gui.Enabled = visible and true or false
	end
end)
end

local MainCache
function api.CreateMain(config)
if MainCache then
	return MainCache
end
config = config or {}

local Main = {}

function Main.CreatePage(pageConfig)
	pageConfig = pageConfig or {}
	local pageName = pageConfig.Page_Name or pageConfig.Page_Title or "Page"
	local tabMap = {
                ["Fruit and Raid, Dungeon"] = HostTabs.Raids,
                ["Sea Event"] = HostTabs.SeaEvent,
                ["PVP"] = HostTabs.PlayerPVP,
                ["Hold and Select Skill"] = HostTabs.Settings,
                ["Get and Upgrade Items"] = HostTabs.Quests,
                ["Farming"] = HostTabs.Main,
                ["Farming Other"] = HostTabs.Drago,
                ["Fishing Imported"] = HostTabs.Fish,
                ["Observation Imported"] = HostTabs.Quests,
                ["Secret Quest Imported"] = HostTabs.Quests,
                ["Upgrade Race"] = HostTabs.Race,
                ["Volcano Event"] = HostTabs.Prehistoric,
                ["Setting Farm"] = HostTabs.Settings,
                ["LocalPlayer"] = HostTabs.Settings,
            }
            local tab = assert(tabMap[pageName], "Unmapped imported page: " .. pageName)
	local Page = {}

	function Page.CreateSection(sectionName)
                local tab = (pageName == "Upgrade Race" and sectionName == "Race Draco") and HostTabs.Drago
                    or tab
		if type(sectionName) == "table" then
			sectionName = sectionName[1] or sectionName.Name or sectionName.Title or "Section"
		end
		sectionName = tostring(sectionName or "Section")
		tab:AddSection(sectionName)
		local Section = {}

		function Section.CreateButton(cfg, cb)
			cfg = cfg or {}
			local title = cfg.Title or cfg.Name or "Button"
			Options[title] = {
				type = "button",
				value = title,
				Page_Name = pageName,
				Section_Name = sectionName,
			}
			tab:AddButton({
				Name = title,
				Desc = cfg.Desc or "",
				Callback = function()
					if cb then
						cb()
					end
				end,
			})
		end

		function Section.CreateToggle(cfg, cb)
			cfg = cfg or {}
			local title = cfg.Title or cfg.Name or "Toggle"
			local default = cfg.Default
			if default == nil then
				default = false
			end
			local entry = {
				type = "toggle",
				value = default,
				Page_Name = pageName,
				Section_Name = sectionName,
			}
			Options[title] = entry
			local handle = {}
                    local emitted = nil
			local function onRz(v)
				if v == nil then
					v = false
				end
				entry.value = v
				if applying then
					return
				end
				if cb and emitted ~= v then
                            emitted = v
                            cb(v)
                        end
			end
			local rz = tab:AddToggle({
				Name = title,
				Desc = cfg.Desc or "",
				Default = default,
				Callback = onRz,
			})
			-- SetStage/SetValue: dot hay colon cung dung duoc, cb chay dung 1 lan
			local function setValue(a, b)
				local v = b
				if a ~= handle then
					v = a
				end
				if v == nil then
					v = false
				end
				applying = true
				pcall(function()
					rz:Set(v)
				end)
				applying = false
				entry.value = v
				if cb and emitted ~= v then
                            emitted = v
                            cb(v)
                        end
			end
			handle.SetStage = setValue
			handle.SetValue = setValue
			entry.FunctionCreate = handle
			return handle
		end

		function Section.CreateDropdown(cfg, cb)
			cfg = cfg or {}
			local title = cfg.Title or cfg.Name or "Dropdown"
			local multi = cfg.Selected == true
			local listArr = normalizeList(cfg.List)
			local default = cfg.Default
			local entry = {
				type = multi and "priority_dropdown" or "dropdown",
				list = listArr,
				value = multi and (type(default) == "table" and default or {}) or default,
				Page_Name = pageName,
				Section_Name = sectionName,
			}
			Options[title] = entry
			local handle = {}
			local rz, dropFrame
			local function onRz(v)
				entry.value = v
				if false then
					return
				end
				if cb then
					cb(v)
				end
			end
			-- giu ref cua NoClickFrame (child cua folder "Dropdown") de Select bang UI
			local holder = game.CoreGui:FindFirstChild("redz Library V5")
			holder = holder and holder:FindFirstChild("Dropdown")
			local before = {}
			if holder then
				for _, c in ipairs(holder:GetChildren()) do
					before[c] = true
				end
			end
			rz = tab:AddDropdown({
				Name = title,
				Desc = cfg.Desc or "",
				Options = listArr,
				Default = default,
				MultiSelect = multi,
				Callback = onRz,
			})
			if holder then
				for _, c in ipairs(holder:GetChildren()) do
					if not before[c] then
						dropFrame = c
					end
				end
			end
			local function findOptionButton(name)
				if not dropFrame then
					return nil
				end
				local scroll = dropFrame:FindFirstChildWhichIsA("ScrollingFrame", true)
				if not scroll then
					return nil
				end
				for _, b in ipairs(scroll:GetChildren()) do
					if b.Name == "Option" then
						local tl = b:FindFirstChildWhichIsA("TextLabel")
						if tl and tl.Text == name then
							return b
						end
					end
				end
				return nil
			end
		local function activate(name)
			local btn = findOptionButton(name)
			if not btn then
				return false
			end
			-- NoClickFrame mac dinh an -> hien thi tam thoi truoc khi Activate
			local wasVisible = false
			if dropFrame then
				wasVisible = dropFrame.Visible
				if not wasVisible then
					pcall(function()
						dropFrame.Visible = true
					end)
				end
			end
			pcall(function()
				btn:Activate()
			end)
			if dropFrame and not wasVisible then
				pcall(function()
					dropFrame.Visible = false
				end)
			end
			return true
		end
			-- SetValue: dot/colon; multi nhan map {ten=bool}
			local function setValue(a, b)
				local v = b
				if a ~= handle then
					v = a
				end
				if multi then
					if type(v) ~= "table" then
						return
					end
					applying = true
					local current = type(entry.value) == "table" and entry.value or {}
					for _, n in ipairs(listArr) do
						local want = false
						if v[n] then
							want = true
						end
						local have = false
						if current[n] then
							have = true
						end
						if want ~= have then
							activate(n)
						end
					end
					applying = false
					entry.value = current
					if cb then
						cb(current)
					end
				else
					v = tostring(v)
					applying = true
					local found = activate(v)
					applying = false
					if not found then
						entry.value = v
					end
					if cb then
						cb(entry.value)
					end
				end
			end
			-- GetNewList: thay list, giu ton trong neu con ton tai
			local function getNewList(a, b)
				local list = b
				if a ~= handle then
					list = a
				end
				list = normalizeList(list)
				local prevSingle = nil
				local prevMulti = nil
				if multi then
					prevMulti = {}
					local cur = type(entry.value) == "table" and entry.value or {}
					for k, val in pairs(cur) do
						if val then
							prevMulti[k] = true
						end
					end
				else
					prevSingle = entry.value
				end
				applying = true
				pcall(function()
					rz:Set(list)
				end)
				entry.list = list
				if multi then
					for _, n in ipairs(list) do
						if prevMulti[n] then
							activate(n)
						end
					end
				else
					if prevSingle ~= nil then
						activate(tostring(prevSingle))
					end
				end
				applying = false
				if cb then
					cb(entry.value)
				end
			end
			handle.SetValue = setValue
			handle.GetNewList = getNewList
			entry.FunctionCreate = handle
			return handle
		end

		function Section.CreateLabel(cfg)
			cfg = cfg or {}
			local title = cfg.Title or cfg.Name or ""
			local entry = {
				type = "textlabel",
				text = title,
				Page_Name = pageName,
				Section_Name = sectionName,
			}
			Options[title] = entry
			local handle = {}
			local currentText = title
			local para = tab:AddParagraph({
				Title = title,
				Text = "",
			})
			-- SetText: dot/colon; GetText: BuildSchema doc
			handle.SetText = function(a, b)
				local s = b
				if a ~= handle then
					s = a
				end
				if s == nil then
					s = ""
				else
					s = tostring(s)
				end
				currentText = s
				entry.text = s
				pcall(function()
					para:SetTitle(s)
				end)
			end
			handle.GetText = function()
				return currentText
			end
			entry.FunctionCreate = handle
			return handle
		end

		function Section.CreateBox(cfg, cb)
			cfg = cfg or {}
			local title = cfg.Title or cfg.Name or "Box"
			local default = cfg.Default
			local entry = {
				type = "box",
				value = default or "",
				Page_Name = pageName,
				Section_Name = sectionName,
			}
			Options[title] = entry
			local handle = {}
			local numberMode = cfg.Number and true or false
			local function emit(text)
				local out = text
				if numberMode then
					local n = tonumber(text)
					if n ~= nil then
						out = n
					end
				end
				entry.value = out
				if cb then
					cb(out)
				end
				return out
			end
			-- tim TextBox moi duoc tao de SetValue cap nhat UI
			local before = {}
			local gui = CoreGui:FindFirstChild("redz Library V5")
			if gui then
				for _, d in ipairs(gui:GetDescendants()) do
					if d:IsA("TextBox") then
						before[d] = true
					end
				end
			end
			tab:AddTextBox({
				Name = title,
				Desc = cfg.Desc or "",
				Default = default,
				PlaceholderText = cfg.Placeholder or "Input",
				Callback = function(text)
					emit(text)
				end,
			})
			local inst
			if gui then
				for _, d in ipairs(gui:GetDescendants()) do
					if d:IsA("TextBox") and not before[d] then
						inst = d
					end
				end
			end
			-- redzlib khong dung Default cua TextBox -> tu hien thi len UI
			if inst and default ~= nil then
				local dt = tostring(default)
				if dt:gsub(" ", ""):len() > 0 then
					pcall(function()
						inst.Text = dt
					end)
				end
			end
			local function setValue(a, b)
				local v = b
				if a ~= handle then
					v = a
				end
				v = tostring(v or "")
				emit(v)
				if inst then
					pcall(function()
						inst.Text = v
					end)
				end
			end
			handle.SetValue = setValue
			entry.FunctionCreate = handle
			return handle
		end

		function Section.CreateSlider(cfg, cb)
			cfg = cfg or {}
			local title = cfg.Title or cfg.Name or "Slider"
			local minV = tonumber(cfg.Min) or 0
			local maxV = tonumber(cfg.Max) or 100
			local defV = tonumber(cfg.Default)
			if defV == nil then
				defV = minV
			end
			-- Precise = true -> buoc 0.1 (so le), nguoc lai buoc nguyen
			local increase = 1
			if cfg.Precise then
				increase = 0.1
			end
			local entry = {
				type = "slider",
				min = minV,
				max = maxV,
				step = increase,
				value = defV,
				Page_Name = pageName,
				Section_Name = sectionName,
			}
			Options[title] = entry
			local handle = {}
			local applying = false
			local function onRz(v)
				v = tonumber(v)
				if v == nil then
					return
				end
				entry.value = v
				if applying then
					return
				end
				if cb then
					cb(v)
				end
			end
			local rz = tab:AddSlider({
				Name = title,
				Desc = cfg.Desc or "",
				Min = minV,
				Max = maxV,
				Increase = increase,
				Default = defV,
				Callback = onRz,
			})
			local function setValue(a, b)
				local v = b
				if a ~= handle then
					v = a
				end
				v = tonumber(v)
				if v == nil then
					return
				end
				applying = true
				pcall(function()
					rz:Set(v)
				end)
				applying = false
				entry.value = v
				if cb then
					cb(v)
				end
			end
			handle.SetValue = setValue
			entry.FunctionCreate = handle
			return handle
		end

		function Section.CreateBind(cfg, cb)
			cfg = cfg or {}
			local title = cfg.Title or cfg.Name or "Bind"
			local key = cfg.Key or Enum.KeyCode.LeftControl
			local rebinding = false
			local btn
			btn = tab:AddButton({
				Name = title,
				Desc = "Key: " .. tostring(key.Name),
				Callback = function()
					rebinding = true
					pcall(function()
						btn:Set(title, "Nhan phim moi ...")
					end)
				end,
			})
			UserInputService.InputBegan:Connect(function(input, gameProcessed)
				if rebinding then
					if input.UserInputType == Enum.UserInputType.Keyboard then
						key = input.KeyCode
						rebinding = false
						pcall(function()
							btn:Set(title, "Key: " .. key.Name)
						end)
					end
					return
				end
				if input.KeyCode == key and not gameProcessed then
					if cb then
						cb()
					end
				end
			end)
		end

		return Section
	end

	return Page
end

MainCache = Main
return Main
end

return api
end)()

Main = A.CreateMain({ Title = "black Hub", Desc = "Blox Fruits" })

getgenv().tablefruitausea3 = {}

whitelistedfruit = {}

TableDevilFruit = {}

local a, s, X = next, game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits", false)

for g, g in a, s, X do
if g.Price >= 1000000 then
table.insert(whitelistedfruit, string.split(g.Name, "-")[1] .. " Fruit")
getgenv().tablefruitausea3[g.Name] = g.Price
end
TableDevilFruit[g.Name] = false
end

getgenv().tablefruitausea3["Dragon (East)-Dragon (East)"] = 15000000

getgenv().tablefruitausea3["Dragon (West)-Dragon (West)"] = 15000000

NameWorldMaterials = {
Ectoplasm = { [getgenv().CheckPlaceId2] = "TravelDressrosa" },
["Magma Ore"] = { [getgenv().CheckPlaceId2] = "TravelDressrosa" },
Leather = { [getgenv().CheckPlaceId] = "TravelZou" },
["Scrap Metal"] = { [getgenv().CheckPlaceId] = "TravelZou" },
["Angel Wings"] = { [getgenv().CheckPlaceId3] = "TravelMain" },
["Fish Tail"] = { [getgenv().CheckPlaceId] = "TravelZou" },
["Radioactive Material"] = { [getgenv().CheckPlaceId2] = "TravelDressrosa" },
["Vampire Fang"] = { [getgenv().CheckPlaceId2] = "TravelDressrosa" },
["Mystic Droplet"] = { [getgenv().CheckPlaceId2] = "TravelDressrosa" },
["Mini Tusk"] = { [getgenv().CheckPlaceId] = "TravelZou" },
Gunpowder = { [getgenv().CheckPlaceId] = "TravelZou" },
["Demonic Wisp"] = { [getgenv().CheckPlaceId] = "TravelZou" },
["Dragon Scale"] = { [getgenv().CheckPlaceId] = "TravelZou" },
["Conjured Cocoa"] = { [getgenv().CheckPlaceId] = "TravelZou" },
Bones = { [getgenv().CheckPlaceId] = "TravelZou" },
}

NameMaterials = {
Ectoplasm = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer", "Cursed Captain" },
["Magma Ore"] = { "Lava Pirate", "Magma Ninja" },
Leather = { "Jungle Pirate", "Musketeer Pirate" },
["Scrap Metal"] = { "Jungle Pirate" },
["Angel Wings"] = { "God's Guard", "Shanda", "Royal Squad", "Royal Soldier" },
["Fish Tail"] = { "Fishman Raider", "Fishman Captain" },
["Radioactive Material"] = { "Factory Staff" },
["Vampire Fang"] = { "Vampire" },
["Mystic Droplet"] = { "Sea Soldier", "Water Fighter" },
["Mini Tusk"] = { "Mythological Pirate" },
Gunpowder = { "Pistol Billionaire" },
["Demonic Wisp"] = { "Demonic Soul" },
["Dragon Scale"] = { "Dragon Crew Archer", "Dragon Crew Warrior" },
["Conjured Cocoa"] = { "Cocoa Warrior", "Chocolate Bar Battler" },
Bones = { "Reborn Skeleton", "Demonic Soul", "Living Zombie", "Posessed Mummy" },
}

local g = {}

NPCManager = require(game:GetService("ReplicatedStorage").NPCManager)

function DetectNpc(f)
local K = t.Character and (t.Character:FindFirstChild("HumanoidRootPart"))
if not K then
return
end
local R, m, E, l = next, { workspace.NPCs, game:GetService("ReplicatedStorage").NPCs }, 1 / 0
for Q, Q in R, m, nil do
local R, m, S = next, Q:GetChildren()
for Q, L in R, m, S do
	if
		L:GetAttribute("NPCLoaded")
		and (L:GetAttribute("NPCReady"))
		and L.Name == f
		and (L:FindFirstChild("HumanoidRootPart"))
	then
		Q = (K.Position - L.HumanoidRootPart.Position).Magnitude
		if Q < E then
			E, l = Q, L
		end
	end
end
end
if not l then
-- [FIX DRAGON] Fallback an toan: truoc day goi thang
-- NPCManager.getNPCsByName(f)[1]._modelState._instance -> neu [1] = nil
-- (NPC chua co trong manager) la loi ngay -> pcall nuot loi -> toTarget
-- khong duoc goi -> TweenMonitor huy tween -> nhan vat bi giat/rroi.
local ok, res = pcall(function()
	local o = NPCManager.getNPCsByName(f)[1]
	return o and o._modelState and (o._modelState._instance)
end)
if ok then
	return res
end
return nil
end
return l, E
end

getgenv().DragonHunterFromManager = function()
local ok, res = pcall(function()
local o = NPCManager.getNPCsByName("Dragon Hunter")[1]
return o and o._modelState and (o._modelState._instance)
end)
if ok then
return res
end
return nil
end

local f = loadstring(
'local function EQ(a, r)\10 local b, c = nil, nil\10 local success = pcall(function()\10 b, c = a, r\10 end)\10\10 if not success or b == nil or c == nil then\10 return false\10 end\10\10 if type(b) ~= type(c) then\10 return false\10 end\10\10 local d = { c, b, c, b }\10 if d[1] ~= d[1] then\10 return false\10 end\10 if d[1] ~= d[2] then\10 return false\10 end\10 if d[2] ~= d[1] then\10 return false\10 end\10\10 local e, f, g = 1 and 2, 2 and nil, true == not not true\10\10 if type(b) == "number" and type(c) == "number" then\10 if e and g and not f then\10 return b == c\10 end\10 elseif type(b) == "string" and type(c) == "string" then\10 if e and g then\10 return b == c\10 end\10 else\10 return b == c\10 end\10\10 return false\10end\10\10local function _vrf()\10 local x = os.time and os.time() or 12345\10 if tostring(print):find("function") == nil then\10 while true do\10 end\10 end\10 if tostring(type):find("function") == nil then\10 while true do\10 end\10 end\10 if (x * x + x) % 2 ~= 0 then\10 while true do\10 end\10 end\10 if not EQ(x, x) then\10 while true do\10 end\10 end\10end\10\10local function _gct()\10 _vrf()\10 local s, p1, p2, p3 = 17, {}, {}, {}\10 local _m = { [17] = 23, [23] = 41, [41] = 999 }\10\10 while true do\10 if s == 17 then\10 for i = 0, 255 do\10 local c = ("%c"):format(i)\10 p1[i] = c\10 p2[c] = i\10 end\10 s = _m[17]\10 elseif s == 23 then\10 for i = 0, 255 do\10 p3[i] = p1[i]\10 end\10 s = _m[23]\10 elseif s == 41 then\10 if EQ(s, 41) then\10 return p3, p2\10 else\10 while true do\10 end\10 end\10 else\10 while true do\10 end\10 end\10 end\10end\10\10local _CT, _BT = _gct()\10\10local _sp = (function()\10 local _xk = { 0x61, 0x9A, 0x43, 0xF1, 0x27, 0xBC, 0x58, 0x0D, 0xE7, 0x33 }\10\10 local _enc = {\10 { 0x9A, 0x71, 0x24, 0xEF, 0x38, 0x4C },\10 { 0x7D, 0xA1, 0x55, 0x92, 0xB7, 0x44, 0x18 },\10 { 0x2F, 0xC3, 0x89, 0x11, 0xD4, 0x67 },\10 { 0xA8, 0x3E, 0xD1, 0x5B },\10 { 0x44, 0xE2, 0x71, 0x9C, 0x0A, 0xD8, 0x61, 0xF4 },\10 { 0x1E, 0x7B, 0xC0, 0x35, 0x92, 0xAF, 0x4D, 0x28 },\10 { 0xF3, 0x60, 0x1A, 0x87, 0xCE, 0x39, 0x54 },\10 { 0x88, 0x2D, 0xB6, 0x41, 0xFA, 0x73, 0x19, 0xCC, 0x05 },\10 }\10\10 local function _dec(data, seed)\10 local result = ""\10 local state = seed or 0x53\10\10 for i = 1, #data do\10 local byte = data[i]\10 local keyIdx = ((i - 1) % #_xk) + 1\10 local key = _xk[keyIdx]\10\10 byte = bit32.bxor(byte, key)\10 byte = (byte - state + 256) % 256\10 byte = bit32.bxor(byte, (i * 23) % 256)\10 state = (state + i + key + 17) % 256\10\10 result = result .. _CT[byte]\10 end\10\10 return result\10 end\10\10 local _d = {}\10 for i = 1, #_enc do\10 _d[i] = _dec(_enc[i], (i * 0x29) % 256)\10 end\10\10 return _d\10end)()\10\10local function _gb(str, pos)\10 _vrf()\10 local c, s = 0, 5\10 local _states = { [5] = 7, [7] = 11, [11] = 999 }\10\10 while true do\10 if s == 5 then\10 for ch in str:gmatch(".") do\10 c = c + 1\10 if c == pos then\10 s = _states[5]\10 break\10 end\10 end\10 if s ~= 7 then\10 s = _states[11]\10 end\10 elseif s == 7 then\10 local ch = ""\10 local cnt = 0\10 for c2 in str:gmatch(".") do\10 cnt = cnt + 1\10 if cnt == pos then\10 ch = c2\10 break\10 end\10 end\10 if EQ(_BT[ch] or 0, _BT[ch] or 0) then\10 return _BT[ch] or 0\10 end\10 elseif s == 11 then\10 return 0\10 end\10 end\10end\10\10local function _tc(num)\10 if EQ(num, num) then\10 return _CT[num % 256]\10 end\10 while true do\10 end\10end\10\10local function _js(tbl)\10 local r, s = "", 3\10 local _sm = { [3] = 8, [8] = 999 }\10\10 while true do\10 if s == 3 then\10 for i = 1, #tbl do\10 r = r .. tbl[i]\10 end\10 s = _sm[3]\10 elseif s == 8 then\10 if EQ(r, r) then\10 return r\10 end\10 end\10 end\10end\10\10local function _gl(str)\10 _vrf()\10 local c = 0\10 for _ in str:gmatch(".") do\10 c = c + 1\10 end\10 if EQ(c, c) then\10 return c\10 end\10 return 0\10end\10\10local function _rp(str, pat, rep)\10 _vrf()\10 local r, pl, m = "", _gl(pat), true\10\10 for i = 1, pl do\10 if _gb(str, i) ~= _gb(pat, i) then\10 m = false\10 break\10 end\10 end\10\10 if m and EQ(m, true) then\10 r = rep\10 for i = pl + 1, _gl(str) do\10 local ch = ""\10 local cnt = 0\10 for c in str:gmatch(".") do\10 cnt = cnt + 1\10 if cnt == i then\10 ch = c\10 break\10 end\10 end\10 r = r .. ch\10 end\10 return r\10 end\10\10 return str\10end\10\10local function _cs(...)\10 local args, r = { ... }, ""\10 for i = 1, #args do\10 r = r .. args[i]\10 end\10 if EQ(r, r) then\10 return r\10 end\10 return ""\10end\10\10local function _gks(key, len)\10 _vrf()\10 local ks, kl, st = {}, _gl(key), 0\10\10 for i = 1, len do\10 local kp = ((i - 1) % kl) + 1\10 local kb = _gb(key, kp)\10 st = (st + kb + i + ((i * 11) % 256)) % 256\10 ks[i] = (kb + st + (i * 17) + ((kb * 3) % 256)) % 256\10 end\10\10 if EQ(#ks, len) then\10 return ks\10 end\10 return {}\10end\10\10local function _mix_key_material(key, salt)\10 _vrf()\10 local rev = key:reverse()\10 local out = {}\10 local src = _cs(key, salt, rev, _tc(_gl(key) % 256), _tc(_gl(salt) % 256))\10\10 for i = 1, _gl(src) do\10 local b = _gb(src, i)\10 b = bit32.bxor(b, (i * 29) % 256)\10 b = (b + ((i * 7) % 256)) % 256\10 out[i] = _tc(b)\10 end\10\10 return _js(out)\10end\10\10local function _derive_stream(key, salt, len)\10 _vrf()\10 local km = _mix_key_material(key, salt)\10 return _gks(km, len)\10end\10\10local function _randb()\10 return math.random(0, 255)\10end\10\10local function _gensalt128()\10 _vrf()\10 local t = {}\10 for i = 1, 16 do\10 t[i] = _tc(_randb())\10 end\10 return _js(t)\10end\10\10local function _secure_round_enc(key, data, salt, round_idx)\10 _vrf()\10 local dl = _gl(data)\10 local ks = _derive_stream(_cs(key, _tc(48 + round_idx)), salt, dl)\10 local r = {}\10 local st = (_gl(key) + _gl(salt) + round_idx * 37 + 91) % 256\10\10 for i = 1, dl do\10 local db = _gb(data, i)\10 local sb = _gb(salt, ((i + round_idx - 2) % 16) + 1)\10 local kk = ks[i]\10\10 st = (st + kk + sb + i + round_idx) % 256\10\10 local enc = db\10 enc = bit32.bxor(enc, kk)\10 enc = (enc + st + sb) % 256\10 enc = bit32.bxor(enc, ((i * 31) + sb + round_idx * 9) % 256)\10 enc = (enc + ((kk * 5) % 256)) % 256\10\10 r[i] = _tc(enc)\10 end\10\10 return _js(r)\10end\10\10local function _secure_round_dec(key, data, salt, round_idx)\10 _vrf()\10 local dl = _gl(data)\10 local ks = _derive_stream(_cs(key, _tc(48 + round_idx)), salt, dl)\10 local r = {}\10 local st = (_gl(key) + _gl(salt) + round_idx * 37 + 91) % 256\10\10 for i = 1, dl do\10 local sb = _gb(salt, ((i + round_idx - 2) % 16) + 1)\10 local kk = ks[i]\10\10 st = (st + kk + sb + i + round_idx) % 256\10\10 local eb = _gb(data, i)\10\10 local db = eb\10 db = (db - ((kk * 5) % 256) + 256) % 256\10 db = bit32.bxor(db, ((i * 31) + sb + round_idx * 9) % 256)\10 db = (db - st - sb + 512) % 256\10 db = bit32.bxor(db, kk)\10\10 r[i] = _tc(db)\10 end\10\10 return _js(r)\10end\10\10local function _ae(key, data, salt, rnd)\10 _vrf()\10 rnd = rnd or 3\10 local r = data\10\10 for rd = 1, rnd do\10 r = _secure_round_enc(key, r, salt, rd)\10 if not EQ(r, r) then\10 while true do\10 end\10 end\10 end\10\10 return r\10end\10\10local function _ad(key, data, salt, rnd)\10 _vrf()\10 rnd = rnd or 3\10 local r = data\10\10 for rd = rnd, 1, -1 do\10 r = _secure_round_dec(key, r, salt, rd)\10 if not EQ(r, r) then\10 while true do\10 end\10 end\10 end\10\10 return r\10end\10\10local _b64 = (function()\10 local chs = string.char(\10 65,\10 66,\10 67,\10 68,\10 69,\10 70,\10 71,\10 72,\10 73,\10 74,\10 75,\10 76,\10 77,\10 78,\10 79,\10 80,\10 81,\10 82,\10 83,\10 84,\10 85,\10 86,\10 87,\10 88,\10 89,\10 90,\10 97,\10 98,\10 99,\10 100,\10 101,\10 102,\10 103,\10 104,\10 105,\10 106,\10 107,\10 108,\10 109,\10 110,\10 111,\10 112,\10 113,\10 114,\10 115,\10 116,\10 117,\10 118,\10 119,\10 120,\10 121,\10 122,\10 48,\10 49,\10 50,\10 51,\10 52,\10 53,\10 54,\10 55,\10 56,\10 57,\10 43,\10 47\10 )\10\10 local function enc(data)\10 _vrf()\10 local r, dl = {}, _gl(data)\10 local i = 1\10\10 while i <= dl do\10 local b1 = _gb(data, i)\10 local b2 = i + 1 <= dl and _gb(data, i + 1) or 0\10 local b3 = i + 2 <= dl and _gb(data, i + 2) or 0\10\10 local n = b1 * 65536 + b2 * 256 + b3\10\10 local c1 = (n // 262144) % 64 + 1\10 local c2 = (n // 4096) % 64 + 1\10 local c3 = (n // 64) % 64 + 1\10 local c4 = n % 64 + 1\10\10 r[#r + 1] = _gb(chs, c1)\10 r[#r + 1] = _gb(chs, c2)\10 r[#r + 1] = i + 1 <= dl and _gb(chs, c3) or 61\10 r[#r + 1] = i + 2 <= dl and _gb(chs, c4) or 61\10\10 i = i + 3\10 end\10\10 local out = {}\10 for idx = 1, #r do\10 out[idx] = _tc(r[idx])\10 end\10\10 if EQ(_js(out), _js(out)) then\10 return _js(out)\10 end\10 return ""\10 end\10\10 local function dec(data)\10 _vrf()\10 local r, dl = {}, _gl(data)\10 local i = 1\10\10 while i <= dl do\10 local c1 = _gb(data, i)\10 local c2 = _gb(data, i + 1)\10 local c3 = _gb(data, i + 2)\10 local c4 = _gb(data, i + 3)\10\10 local function fp(byte)\10 if byte == 61 then\10 return 0\10 end\10 for p = 1, 64 do\10 if _gb(chs, p) == byte then\10 return p - 1\10 end\10 end\10 return 0\10 end\10\10 local n1, n2, n3, n4 = fp(c1), fp(c2), fp(c3), fp(c4)\10 local n = n1 * 262144 + n2 * 4096 + n3 * 64 + n4\10\10 r[#r + 1] = _tc((n // 65536) % 256)\10 if c3 ~= 61 then\10 r[#r + 1] = _tc((n // 256) % 256)\10 end\10 if c4 ~= 61 then\10 r[#r + 1] = _tc(n % 256)\10 end\10\10 i = i + 4\10 end\10\10 if EQ(_js(r), _js(r)) then\10 return _js(r)\10 end\10 return ""\10 end\10\10 return { encode = enc, decode = dec }\10end)()\10\10local function _seed_rng()\10 local seed = (os.time and os.time() or 12345)\10 + math.floor((os.clock and os.clock() or 0) * 100000)\10 + math.random(1, 999999)\10\10 math.randomseed(seed)\10 math.random()\10 math.random()\10 math.random()\10end\10\10_seed_rng()\10\10local function ebgzqifrwa(plaintext)\10 _vrf()\10 local k = _cs(_sp[5], _sp[6], _sp[7], _sp[8])\10 if not EQ(k, k) then\10 while true do\10 end\10 end\10\10 local salt = _gensalt128()\10 local enc = _ae(k, plaintext, salt, 3)\10 local payload = _cs(salt, enc)\10 local b64 = _b64.encode(payload)\10\10 if EQ(b64, b64) then\10 return _cs("Cryptoric-", b64)\10 end\10 return ""\10end\10\10local function lebidlyjyf(encrypted)\10 _vrf()\10 local k = _cs(_sp[5], _sp[6], _sp[7], _sp[8])\10 if not EQ(k, k) then\10 while true do\10 end\10 end\10\10 local ed = _rp(encrypted, "Cryptoric-", "")\10 local dc = _b64.decode(ed)\10\10 if _gl(dc) < 16 then\10 return ""\10 end\10\10 local salt_tbl = {}\10 local data_tbl = {}\10\10 for i = 1, 16 do\10 salt_tbl[#salt_tbl + 1] = _tc(_gb(dc, i))\10 end\10\10 for i = 17, _gl(dc) do\10 data_tbl[#data_tbl + 1] = _tc(_gb(dc, i))\10 end\10\10 local salt = _js(salt_tbl)\10 local data = _js(data_tbl)\10\10 if EQ(data, data) then\10 return _ad(k, data, salt, 3)\10 end\10 return ""\10end\10return ebgzqifrwa, lebidlyjyf\10'
)

local G, K = {}, {}

function CheckJobIdServer()
local R, m, E, l = {}, next, (function() local ok, cache = pcall(function() return game:GetService("HttpService"):JSONDecode(readfile("SkiTaKi_Merged/Jobid.json")) end); return ok and type(cache) == "table" and cache or {} end)()
for Q, S in m, E, l do
table.insert(R, Q)
end
return R
end

function HopServer(R)
local function m()
for E = 1, 100 do
	for l, Q in pairs((game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer(E))) do
		if l ~= game.JobId and not table.find(CheckJobIdServer(), l) then
			game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", l)
			pcall(function() if not isfolder("SkiTaKi_Merged") then makefolder("SkiTaKi_Merged") end; writefile("SkiTaKi_Merged/Jobid.json", game:GetService("HttpService"):JSONEncode(K)) end)
			if type(getgenv().limit_type) == "function" then getgenv().limit_type("clearAll") end
		end
	end
end
end
local K = R or (Settings["Time Hop Server"] or 5)
require(game:GetService("ReplicatedStorage").Notification)
.new("<Color=Red>black Hub : Wait " .. K .. "s [Hop Server]<Color=/>")
:Display()
while (SwordTaskWait or task.wait)(K) do
require(game:GetService("ReplicatedStorage").Notification)
	.new("<Color=Red>black Hub : Hop Server<Color=/>")
	:Display()
m()
end
end

function HopLessAll()
pcall(function() if not isfolder("SkiTaKi_Merged") then makefolder("SkiTaKi_Merged") end end)
require(game:GetService("ReplicatedStorage").Notification)
.new("<Color=Red>black Hub : Hop Server<Color=/>")
:Display()
local K, R, m, E = game.PlaceId, {}, "", os.date("!*t").hour
if
not pcall(function()
	R = game:GetService("HttpService"):JSONDecode(readfile("SkiTaKi_Merged/NotSameServers.json"))
end)
then
table.insert(R, E)
writefile("SkiTaKi_Merged/NotSameServers.json", game:GetService("HttpService"):JSONEncode(R))
end
function HopServerLess()
local l, Q =
	(function() if m == "" then return (game.HttpService:JSONDecode(
			game:HttpGet("https://games.roblox.com/v1/games/" .. K .. "/servers/Public?sortOrder=Asc&limit=100")
		)) else return (game.HttpService:JSONDecode(
			game:HttpGet(
				"https://games.roblox.com/v1/games/"
					.. K
					.. "/servers/Public?sortOrder=Asc&limit=100&cursor="
					.. m
			)
		)) end end)(),
	""
local K = l.nextPageCursor and l.nextPageCursor ~= "null" and l.nextPageCursor ~= nil
if K then
	m = l.nextPageCursor
end
K = 0
for m, S in pairs(l.data) do
	m = true
	Q = tostring(S.id)
	if tonumber(S.maxPlayers) > tonumber(S.playing) and tonumber(S.playing) <= 3 then
		for l, l in pairs(R) do
			if K ~= 0 then
				m = (function() if Q == tostring(l) then return false else return m end end)()
			elseif tonumber(E) ~= tonumber(l) then
				pcall(function()
					delfile("SkiTaKi_Merged/NotSameServers.json")
					R = {}
					table.insert(R, E)
				end)
			end
			K = K + (1)
		end
		if m == true then
			table.insert(R, Q)
			wait()
			pcall(function()
				writefile("SkiTaKi_Merged/NotSameServers.json", game:GetService("HttpService"):JSONEncode(R))
				wait()
				game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", Q)
				if type(getgenv().limit_type) == "function" then getgenv().limit_type("clearAll") end
			end)
			wait(4)
		end
	end
end
end
while wait() do
HopServerLess()
end
end

function MoonTextureId()
if game.PlaceId == getgenv().CheckPlaceId3 then
return game:GetService("Lighting").Sky.MoonTextureId
elseif game.PlaceId == getgenv().CheckPlaceId2 then
return game:GetService("Lighting").FantasySky.MoonTextureId
elseif game.PlaceId == getgenv().CheckPlaceId then
return game:GetService("Lighting").Sky.MoonTextureId
end
end

function CheckMoon()
local K, R, m, E =
"http://www.roblox.com/asset/?id=9709149431",
"http://www.roblox.com/asset/?id=9709149052",
MoonTextureId(),
"Bad Moon"
return (function() if m == K or m == R then return (function() if m == K then return "Full Moon" else return (function() if m == R then return "Next Night" else return E end end)() end end)() else return E end end)()
end

function CheckAcientOneDracoStatus()
if not game.Players.LocalPlayer.Character:FindFirstChild("RaceTransformed") then
if game.PlaceId == getgenv().CheckPlaceId then
	local K = game.workspace.HydraIslandClient.RemoteFunction:InvokeServer("Interacted")
	if K == 1 or K == 2 or K == 3 or K == 4 then
		return "Ready For Trial"
	end
end
return "You have yet to achieve greatness"
end
local K, R, m = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeRace", "Check", 2)
if K == 1 then
return "Required Train More"
elseif K == 2 or K == 4 or K == 7 then
return "Can Buy Gear With " .. m .. " Fragments"
elseif K == 3 then
return "Required Train More"
elseif K == 5 then
return "You Are Done Your Race."
elseif K == 6 then
return "Upgrades completed: " .. R - 2 .. "/3, Need Trains More"
end
if K ~= 8 then
if K == 0 then
	return "Ready For Trial"
else
	return "You have yet to achieve greatness"
end
end
return "Remaining " .. 10 - R .. " training sessions."
end

do
local function K()
if not game.Players.LocalPlayer.Character:FindFirstChild("RaceTransformed") then
	return "You have yet to achieve greatness"
end
local R, m, E = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeRace", "Check")
if R == 1 then
	return "Required Train More"
elseif R == 2 or R == 4 or R == 7 then
	return "Can Buy Gear With " .. E .. " Fragments"
elseif R == 3 then
	return "Required Train More"
elseif R == 5 then
	return "You Are Done Your Race."
elseif R == 6 then
	return "Upgrades completed: " .. m - 2 .. "/3, Need Trains More"
end
if R ~= 8 then
	if R == 0 then
		return "Ready For Trial"
	else
		return "You have yet to achieve greatness"
	end
end
return "Remaining " .. 10 - m .. " training sessions."
end
local R
local m = 0
function CheckAcientOneStatus()
if R and tick() - m < 1 then
	return R
end
R = K()
m = tick()
return R
end
function ResetRaceStatus()
R = nil
end
end

function CheckGoTrain()
local K = CheckAcientOneStatus()
if
string.find(K, "Upgrades completed")
or K == "Required Train More"
or (string.find(K, "training sessions."))
or (string.find(K, "Can Buy Gear"))
then
return true
end
end

function CheckClockTime()
local K = game.Lighting.ClockTime
return (function() if K >= 18 or K < 5 then return "Night" else return "Day" end end)()
end

function StatusCheckLeviathan()
if game.PlaceId == getgenv().CheckPlaceId then
if
	game:GetService("ReplicatedStorage")
		:WaitForChild("Remotes")
		:WaitForChild("CommF_")
		:InvokeServer("InfoLeviathan", "1") ~= -1
then
	if
		game:GetService("ReplicatedStorage")
			:WaitForChild("Remotes")
			:WaitForChild("CommF_")
			:InvokeServer("InfoLeviathan", "1") == 5
	then
		return "You can find leviathan now"
	else
		return "Buy Find leviathan"
	end
else
	return "I DONT KNOW"
end
end
return "..."
end

function IsMobAlive(K)
if
K
and K.Parent
and (K:FindFirstChild("HumanoidRootPart"))
and (K:FindFirstChildWhichIsA("Humanoid"))
and K.Humanoid.Health > 0
then
return true
end
end

local K = { "Deandre", "Urban", "Diablo" }

function DetectEliteHunter()
local R, m, E = next, game:GetService("ReplicatedStorage"):GetChildren()
for l, l in R, m, E do
if l:IsA("Model") and (table.find(K, l.Name)) and (IsMobAlive(l)) then
	return l
end
end
E, m, R = next, game:GetService("Workspace").Enemies:GetChildren()
for l, l in E, m, R do
if l:IsA("Model") and (table.find(K, l.Name)) and (IsMobAlive(l)) then
	return l
end
end
end

local R, m = {}, {}

for E, E in pairs(game:GetService("Workspace").NPCs:GetChildren()) do
if not string.find(E.Name, "Boat") and not string.find(E.Name, "Set Home") then
table.insert(R, E.Name)
table.insert(m, E)
end
end

for E, E in pairs(game:GetService("ReplicatedStorage").NPCs:GetChildren()) do
if not string.find(E.Name, "Boat") and not string.find(E.Name, "Set Home") then
table.insert(R, E.Name)
table.insert(m, E)
end
end

function ToggleNoclip()
    if type(SecretQuestPhysicsPaused) == "function" and SecretQuestPhysicsPaused() then return false end
if
Settings["Auto Present Event"]
or Settings["Auto Celestial Soldier"]
or Settings["Auto Rip Commander"]
or Settings["Auto Event Halloween"]
or Settings["Auto Attack Dungeon"]
or Settings["Auto Fishing"]
        or Settings["Auto Secret Quest"]
or Settings["Teleport To Fruit"]
or Settings["Auto Factory"]
or Settings["Auto Pirate Raid"]
or Settings["Auto Elite Hunter"]
or Settings["Auto Touch Pad Haki"]
or Settings["Auto Summon Rip Indra"]
or Settings["Attack Rip Indra"]
or Settings["Attack Soul Reaper"]
or Settings["Attack Dough King"]
or Settings["Attack Darkbeard"]
or Settings["Auto Raid"]
or Settings["Auto Sea Event"]
or Settings["Auto Shipwright"]
or Settings["Teleport Acient Clock"]
or Settings["Auto Upgrade Race V2-V3"]
or Settings["Auto Trial"]
or Settings["Auto Get Ghoul"]
or Settings["Auto Get Cyborg"]
or Settings["Auto Pull Lever"]
or g["Teleport Mirage"]
or g["Teleport To Island"]
or g["Teleport To Npc"]
or g["Teleport Prehistoric Island"]
or g["Sanguine Art"]
or g["God Human"]
or g["Dragon Talon"]
or g["Electric Claw"]
or g["Sharkman Karate"]
or g["Death Step"]
or g.SuperHuman
or g.DragonClaw
or g.Electro
or g["Fishman Karate"]
or g["Black Leg"]
or Settings["Teleport To Kitsune Island"]
or Settings["Auto Spawn Kitsune Island"]
or Settings["Auto Collect Soul Ember"]
or Settings["Auto Summon Soul Ember"]
or Settings["Auto Attack Leviathan"]
or Settings["Auto Soul Guitar"]
or Settings["Auto CDK"]
or Settings["Auto Yama"]
or Settings["Auto Tushita"]
or Settings["Auto Upgrade Sword Inventory"]
or Settings["Teleport Player"]
or Settings["Auto Chest"]
or Settings["Farm Observation"]
or Settings["Auto Upgrade Gun Inventory"]
or Settings["Kill Boss"]
or Settings["Kill Mob"]
or Settings["Auto UP Observation V2"]
or Settings["Auto New World"]
or Settings["Auto Third World"]
or Settings["Tween Safe if have Items"]
or Settings["Teleport Frozen Dimension"]
or Settings["Auto Yoru Mini"]
or Settings["Auto Quest Dojo Trainer"]
or Settings["Auto Quest Dragon Hunter"]
or Settings["Auto Crafting Volcanic Magnet"]
or Settings["Auto Find Prehistoric Island"]
or Settings["Auto Find Mirage"]
or Settings["Auto Event Prehistoric Island"]
or Settings["Auto Collect Bone"]
or Settings["Auto Collect Berry"]
or Settings["Auto Upgrade Race V2-V3 Draco"]
or Settings["Auto Trial Draco"]
or Settings["Auto Get Rainbow Haki"]
or Settings["Follow Player Select"]
or Settings["Auto Tween To Prehistoric Island"]
or Settings["Auto Kill Golem"]
or Settings["Auto Fix Volcano"]
or Settings["Multi Find Leviathan"]
or Settings["Fully Event Prehistoric Island"]
or Settings["Auto Multi Raid"]
or Settings["Auto Fire Shoot Heart Leviathan"]
or Settings["Auto Buy Chip and Attack Law"]
or Settings["Fully Trial Draco"]
or Settings["Auto Finish Train Quest"]
or Settings["Auto Destroy IDK"]
or Settings["Auto Finish Train Draco Quest"]
or Settings["Auto TTK"]
or Settings["Auto Attack All Mob and Boss"]
or Settings["Auto Collect Egg"]
or Settings["Collect Chest When Server Spawn God's Chalice or Fist of Darkness"]
then
return true
end
end

local l = game:GetService("TweenService")

getgenv().TweenManager = {
currentTween = nil,
currentPart = nil,
currentGoal = nil,
TweenRunning = false,
CancelTweenOnly = function()
local Q, S = TweenManager.currentTween, getgenv().Tween
if Q then
	pcall(function()
		Q:Cancel()
		Q:Destroy()
	end)
end
if S and S ~= Q then
	pcall(function()
		S:Cancel()
		S:Destroy()
	end)
end
TweenManager.currentTween = nil
TweenManager.currentPart = nil
TweenManager.currentGoal = nil
TweenManager.TweenRunning = false
getgenv().Tween = nil
end,
PlayTween = function(Q, S, L, d)
if not Q or not S or not L or not L.CFrame then
	return
end
local I = (d or {}).TargetEpsilon or 12
if
	TweenManager.currentTween
	and TweenManager.currentPart == Q
	and TweenManager.currentGoal
	and I >= (TweenManager.currentGoal.Position - L.CFrame.Position).Magnitude
then
	return TweenManager.currentTween
end
TweenManager.CancelTweenOnly()
local d = l:Create(Q, S, L)
TweenManager.currentTween = d
TweenManager.currentPart = Q
TweenManager.currentGoal = L.CFrame
TweenManager.TweenRunning = true
getgenv().Tween = d
d.Completed:Connect(function()
	if TweenManager.currentTween == d then
		TweenManager.currentTween = nil
		TweenManager.currentPart = nil
		TweenManager.currentGoal = nil
		TweenManager.TweenRunning = false
		getgenv().Tween = nil
		pcall(function()
			d:Destroy()
		end)
	end
end)
d:Play()
return d
end,
CancelCurrent = function()
local l = t.Character
local Q = l and (l:FindFirstChild("HumanoidRootPart"))
if TweenManager.currentTween or getgenv().Tween or Q and (Q:FindFirstChild("FloatForce")) then
	TweenManager.CancelTweenOnly()
	pcall(function()
		if not l then
			return
		end
		for S, S in ipairs(l:GetDescendants()) do
			if S:IsA("BasePart") then
				S.CanCollide = true
			end
		end
		local S = l:FindFirstChildOfClass("Humanoid")
		if S then
			S.PlatformStand = false
		end
		if Q and (Q:FindFirstChild("FloatForce")) then
			Q.FloatForce:Destroy()
		end
	end)
end
end,
}

TweenManager = getgenv().TweenManager

local S, L, d = game:GetService("Players"), game:GetService("ReplicatedStorage"), game:GetService("VirtualInputManager")

local x, k, P, e, Y =
game:GetService("RunService"), { LastTP = 0, LastCF = nil, ActiveConnection = nil, LastCall = 0 }, 18, 120, 40

function toTarget(P, e)
if typeof(P) == "Vector3" then
P = CFrame.new(P)
end
if typeof(P) ~= "CFrame" then
return
end
return _tp(P)
end

function equiptool(g)
if g and (t:FindFirstChild("Backpack")) and (t.Backpack:FindFirstChild(g)) and not t.Character.Humanoid.Sit then
t.Character.Humanoid:EquipTool(t.Backpack:FindFirstChild(g))
end
end

function NameWeapon(g, G)
local function m(E)
local l, Q, d = next, E:GetChildren()
for E, E in l, Q, d do
	if E:IsA("Tool") and E.ToolTip == g then
		return G and E or E.Name
	end
end
end
return m(t.Backpack) or (m(t.Character))
end

local g, G, m, E =
require(game:GetService("ReplicatedStorage").Mouse),
require(game:GetService("ReplicatedStorage").Modules.CombatUtil),
require(game:GetService("ReplicatedStorage").Modules.Net),
game:GetService("ReplicatedStorage").Modules.Net:WaitForChild("RE/RegisterAttack")

local l = m:RemoteEvent("RegisterHit", true)

local function m(Q, d, I)
local _ = {}
for o, o in pairs(Q:GetChildren()) do
if o:IsA("BasePart") and (o.Position - d).Magnitude <= I then
	table.insert(_, o)
end
end
return _
end

local function Q(d)
local I = {}
for _, _ in pairs(game:GetService("Workspace"):WaitForChild("Enemies"):GetChildren()) do
table.insert(I, _)
end
if d then
for d, d in pairs(game:GetService("Workspace"):WaitForChild("Characters"):GetChildren()) do
	table.insert(I, d)
end
end
return I
end

getgenv().getBladeHits = function(d, I, _, o)
local V = {}
for N, y in pairs(Q(o)) do
if y:IsDescendantOf(Workspace) and y ~= d and (y:FindFirstChild("HumanoidRootPart")) then
	local Q, d = y.HumanoidRootPart, S:GetPlayerFromCharacter(y) and _ / 1.5 or _
	N = { Q.Position }
	if Q.Size.Y > 5 then
		table.insert(N, (Q.CFrame * CFrame.new(0, -Q.Size.Y * 1.5 + 3, 0)).Position)
	end
	for _, _ in pairs(N) do
		if (_ - I[1].Position).Magnitude < 10 + d + Q.Size.X / 2 then
			for _, _ in pairs(m(y, I[1].Position, d + Q.Size.X / 2)) do
				table.insert(V, _)
			end
			break
		end
	end
end
end
return V
end

local m = {
RightUpperArm = true,
RightLowerArm = true,
RightHand = true,
RightUpperLeg = true,
RightLowerLeg = true,
RightFoot = true,
LeftUpperArm = true,
LeftLowerArm = true,
LeftHand = true,
LeftUpperLeg = true,
LeftLowerLeg = true,
LeftFoot = true,
UpperTorso = true,
LowerTorso = true,
Head = true,
}

function AttackAOE(Q, d)
local I, _, o, V, N = {}, {}, getgenv().getBladeHits, t.Character, { t.Character.HumanoidRootPart }
for y, P in o(V, N, Q or 80, d) do
y = G:GetRigOfHitPart(P)
if y and not _[y] and m[P.Name] and (G:IsVulnerable(y)) then
	local m, Q = y:FindFirstChild("Summoner"), t.Character:FindFirstChild("Summoner")
	if
		y ~= t.Character
		and (not Q or y ~= Q.Value.Character)
		and (
			not S:GetPlayerFromCharacter(t.Character)
			or not m
			or m.Value ~= S:GetPlayerFromCharacter(t.Character)
		)
	then
		table.insert(I, { y, P })
		_[y] = true
	end
end
end
return #I > 0 and I or nil
end

v_u_27 = 0

v_u_28 = false

v_u_33 = false

v_u_31 = nil

v_u_32 = 0

v_u_21 = 0

v_u_16 = 1

CameraShakerMain = require(game:GetService("ReplicatedStorage").Util.CameraShaker.Main)

CameraShaker = require(game:GetService("ReplicatedStorage").Util.CameraShaker)

function attackMelee(m)
local Q = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
if not Q then
return
end
local d = AttackAOE(m, false)
if not d then
return
end
m = game.Players.LocalPlayer.Character.Humanoid
local I = m and m.RootPart
I = I and I.Parent
local _ = G:GetMovesetAnimCache(m)
if _ then
m = G:GetWeaponName(Q)
local Q = G:GetWeaponData(m)
local o, V = Q.WeaponType, Q.Moveset
if G:CanAttack(I, o) then
	v_u_33 = true
	v_u_32 = 5
	v_u_21 = os.clock()
	v_u_27 = v_u_27 + (1)
	if v_u_27 > #V.Basic then
		v_u_27 = 1
	end
	Q = _[G:GetPureWeaponName(m) .. "-basic" .. v_u_27]
	E:FireServer(Q.Length / (Q:GetAttribute("SpeedMult") or 1))
	l:FireServer(table.remove(d, 1)[2], d)
	Q:Play(0.100000001, 1, 1 * (Q:GetAttribute("SpeedMult") or 1))
	v_u_28 = true
	task.delay(Q.Length / (Q:GetAttribute("SpeedMult") or 1) * v_u_16, function()
		v_u_28 = false
	end)
	v_u_31 = Q
	table.clear(d)
end
end
end

local NetMod = game:GetService("ReplicatedStorage").Modules.Net

BananaFastHit = {}

BananaFastHit.Rate = 0.036

local BananaValidatorRemote, BananaValidatorId

local folders = {
game:GetService("ReplicatedStorage"):FindFirstChild("Util"),
game:GetService("ReplicatedStorage"):FindFirstChild("Common"),
game:GetService("ReplicatedStorage"):FindFirstChild("Remotes"),
game:GetService("ReplicatedStorage"):FindFirstChild("Assets"),
game:GetService("ReplicatedStorage"):FindFirstChild("FX"),
}
local function scanContainer(v)
if not v then
return
end
for _, x in next, v:GetChildren() do
if x:IsA("RemoteEvent") and x:GetAttribute("Id") then
	BananaValidatorRemote = x
	BananaValidatorId = x:GetAttribute("Id")
end
end
v.ChildAdded:Connect(function(x)
if x:IsA("RemoteEvent") and x:GetAttribute("Id") then
	BananaValidatorRemote = x
	BananaValidatorId = x:GetAttribute("Id")
end
end)
end
for _, v in next, folders do
pcall(scanContainer, v)
end

function BananaFastHit:GetMob(c, f)
local p, t2 = c:GetPivot().Position, {}
for _, mo in next, f:GetChildren() do
local h = mo:FindFirstChild("Humanoid")
local r = mo:FindFirstChild("HumanoidRootPart")
if h and r and h.Health > 0 and (r.Position - p).Magnitude <= 60 then
	t2[#t2 + 1] = mo
end
end
return t2
end

function BananaFastHit:Collect(c)
local t3, a, b = {}, self:GetMob(c, workspace.Enemies), self:GetMob(c, workspace.Characters)
for i = 1, #a do
t3[#t3 + 1] = a[i]
end
for i = 1, #b do
t3[#t3 + 1] = b[i]
end
return t3
end

function BananaFastHit:Fast()
local c = t.Character
if not c then
return
end
if not c:FindFirstChildOfClass("Tool") then
return
end
local list = self:Collect(c)
if #list < 1 then
return
end
local parts = {}
for i = 1, #list do
local h = list[i]:FindFirstChild("Head") or list[i].PrimaryPart
if h then
	parts[#parts + 1] = { list[i], h }
end
end
if #parts < 1 then
return
end
E:FireServer(BananaFastHit.Rate)
l:FireServer(parts[1][2], parts, {})
BananaFastHit.SendValidator(parts)
end

function BananaFastHit.SendValidator(gather)
if not BananaValidatorRemote or not gather or #gather < 1 then
return
end
local head = gather[1][1] and gather[1][1]:FindFirstChild("Head")
if not head then
return
end
local ok, seed = pcall(function()
return NetMod.seed:InvokeServer()
end)
local n = math.floor(workspace:GetServerTimeNow() / 10 % 10) + 1
pcall(function()
BananaValidatorRemote:FireServer(
	("RE/RegisterHit"):gsub(".", function(s)
		return string.char(bit32.bxor(s:byte(), n))
	end),
	bit32.bxor(BananaValidatorId + 909090, (seed or 0) * 2),
	head,
	gather
)
end)
end

AttackFunction = function(G)
if t.Character.Stun.Value ~= 0 then
return
end
if not Settings["Attack No Animation "] then
attackMelee(G)
else
local m = AttackAOE(G, false)
if not m then
	return
end
E:FireServer(0)
l:FireServer(table.remove(m, 1)[2], m, {})
-- [FIX ATTACK] gui them goi hit qua remote validator cua game moi
--> damage ap dung len TAT CA mob trong danh sach, khong chi 1 mob
BananaFastHit.SendValidator(m)
table.clear(m)
end
end

getgenv().AttackFunctionnhungSuperTrial = function()
if t.Character.Stun.Value ~= 0 then
return
end
local G = AttackAOE(80, true)
if not G then
return
end
E:FireServer(0)
l:FireServer(table.remove(G, 1)[2], G)
table.clear(G)
end

getgenv().AttackFunctionnhungSuper = getgenv().AttackFunctionnhungSuperTrial

local G = require(game:GetService("ReplicatedStorage").Mouse)

v_u_50 = nil

v_u_51 = 1

v_u_52 = time

v_u_53 = v_u_52()

local function m(E, l, Q)
local d = t.Character
local I = d and (d.PrimaryPart or (d:FindFirstChild("HumanoidRootPart")))
if not I or not E then
return false
end
local _ = Q and E.Position or E.PrimaryPart and E.PrimaryPart.Position
if not _ then
return false
end
local o, V, N =
(_ - I.Position).Unit, ((g.Hit.Position - I.Position) * Vector3.new(1, 0, 1)).Unit, NameWeapon("Blox Fruit")
I = N and (d:FindFirstChild(N))
if not I then
return false
end
d, E, Q = I:FindFirstChild("LeftClickRemote"), I:FindFirstChild("RemoteFunction"), I:FindFirstChild("RemoteEvent")
if not d and E then
if Q then
	Q:FireServer(_)
end
E:InvokeServer("TAP")
return true
end
if d and N == "Mammoth-Mammoth" then
d:FireServer(_)
return true
end
if d then
v_u_51 = v_u_51 + (1)
if v_u_51 > 5 then
	v_u_51 = 1
end
d:FireServer(o, v_u_51)
if l then
	d:FireServer(V, v_u_51)
end
return true
end
return false
end

getgenv().UseFruitM1 = function(g, E)
return m(g, E, false)
end

getgenv().UseFruitM1Boat = function(g, E)
return m(g, E, true)
end

getgenv().PathClickM1 = {}

local function g(m)
m.ChildAdded:Connect(function(m)
if m:IsA("Tool") then
	task.wait(0.5)
	local E = m:FindFirstChild("RemoteFunction")
	if E then
		getgenv().PathClickM1[m.Name] = E
	end
end
end)
end

if t.Character then
g(t.Character)
end

t.CharacterAdded:Connect(g)

local function m(E)
return t.Character
and (t.Character:FindFirstChild("HumanoidRootPart"))
and E
and (E:FindFirstChild("HumanoidRootPart"))
and E.Humanoid.Health > 0
and (t.Character.HumanoidRootPart.Position - E.HumanoidRootPart.Position).Magnitude < 70
end

getgenv().ClickM1 = function(E, l)
if ImportedAttackBlocked(E) then return end
if not m(E) then
return
end
if Settings["Select Weapon"] == "Blox Fruit" then
if getgenv().UseFruitM1(E) then
	return
end
end
AttackFunction(l and 80 or 30)
end

getgenv().ClickM1Dungeon = function(E, l)
if not m(E) then
return
end
if Settings["Select Weapon Dungeon"] == "Blox Fruit" then
if getgenv().UseFruitM1(E) then
	return
end
end
AttackFunction(l and 80 or 30)
end

getgenv().ClickM1Volcano = function(E, l)
if not m(E) then
return
end
if Settings["Select Weapon Kill Golem"] and Settings["Select Weapon Kill Golem"] == "Blox Fruit" then
if getgenv().UseFruitM1(E) then
	return
end
end
AttackFunction(l and 80 or 30)
end

local m = L:WaitForChild("Modules")

getgenv().SpamGunDragonStorm = function(E)
local l, Q = require(m.CombatUtil), t.Character
local d = Q and (Q:FindFirstChild("Dragonstorm"))
if not d or (l:IsGunReloading(d)) then
return
end
l = getupvalues(require(L.Controllers.CombatController).Attack)[9]
local I, _, o, V, N, y, P =
debug.getupvalue(l, 15),
debug.getupvalue(l, 13),
debug.getupvalue(l, 16),
debug.getupvalue(l, 17),
debug.getupvalue(l, 14),
debug.getupvalue(l, 12),
debug.getupvalue(l, 18)
Q = y * _
d = ((N * _ + y * I) % o * o + Q) % V
N = math.floor(d / o)
y = d - N * o
P = P + (1)
debug.setupvalue(l, 15, I)
debug.setupvalue(l, 13, _)
debug.setupvalue(l, 16, o)
debug.setupvalue(l, 17, V)
debug.setupvalue(l, 14, N)
debug.setupvalue(l, 12, y)
debug.setupvalue(l, 18, P)
L.Remotes.Validator2:FireServer(math.floor(d / V * 16777215), P)
m.Net:FindFirstChild("RE/ShootGunEvent"):FireServer(E.Position, { E })
end

function ShootM1(E)
spawn(function()
if
	not require(game:GetService("ReplicatedStorage").Modules.CombatUtil):IsGunReloading(
		t.Character[NameWeapon("Gun")]
	)
then
	if NameWeapon("Gun") ~= "Skull Guitar" then
		local l =
			getupvalues(require(game:GetService("ReplicatedStorage").Controllers.CombatController).Attack)[9]
		local Q, d, I, _, o, V, N =
			debug.getupvalue(l, 15),
			debug.getupvalue(l, 13),
			debug.getupvalue(l, 16),
			debug.getupvalue(l, 17),
			debug.getupvalue(l, 14),
			debug.getupvalue(l, 12),
			debug.getupvalue(l, 18)
		local y = V * d
		local P = ((o * d + V * Q) % I * I + y) % _
		o = math.floor(P / I)
		V = P - o * I
		N = N + (1)
		debug.setupvalue(l, 15, Q)
		debug.setupvalue(l, 13, d)
		debug.setupvalue(l, 16, I)
		debug.setupvalue(l, 17, _)
		debug.setupvalue(l, 14, o)
		debug.setupvalue(l, 12, V)
		debug.setupvalue(l, 18, N)
		game.ReplicatedStorage.Remotes.Validator2:FireServer(math.floor(P / _ * 16777215), N)
		if NameWeapon("Gun") == "Cannon" then
			game:GetService("ReplicatedStorage").Modules.Net
				:FindFirstChild("RE/ShootGunEvent")
				:FireServer(E)
		else
			_ = { [1] = E.HumanoidRootPart.Position, [2] = { [1] = E.HumanoidRootPart } }
			game:GetService("ReplicatedStorage").Modules.Net
				:FindFirstChild("RE/ShootGunEvent")
				:FireServer(unpack(_))
		end
		task.wait(t.Character[NameWeapon("Gun")].Cooldown.Value)
	else
		local l = { [1] = "TAP", [2] = E.HumanoidRootPart.Position }
		game:GetService("Players").LocalPlayer.Character
			:FindFirstChild("Skull Guitar").RemoteEvent
			:FireServer(unpack(l))
		task.wait(t.Character[NameWeapon("Gun")].Cooldown.Value)
	end
end
end)
end

getgenv().SpamGunSkullGuitar = function(E)
local l, Q = require(m.CombatUtil), t.Character
local m = Q and (Q:FindFirstChild("Skull Guitar"))
if not m or (l:IsGunReloading(m)) then
return
end
m.RemoteEvent:FireServer("TAP", E.Position)
end

local function m(E, l)
local Q, d, I, _, o, V, N =
require(game:GetService("ReplicatedStorage").Modules.CombatUtil),
getgenv().getBladeHits,
E.Character,
{ E.Character.HumanoidRootPart },
1 / 0
for y, P in d(I, _, l, true) do
y = Q:GetRigOfHitPart(P)
if y and (Q:IsVulnerable(y)) then
	local l = (E.Character.HumanoidRootPart.Position - P.Position).Magnitude
	if l < o then
		o, V, N = l, y, P
	end
end
end
if V and N then
return { V, N }
end
return nil
end

function DetectItemPlr(E)
-- [FIX RAID] Chong loi khi nhan vat chet/dang hoi sinh (t.Character == nil).
local c = t.Character
if c and c:FindFirstChild(E) then
return true
end
local bp = t:FindFirstChild("Backpack")
if bp and bp:FindFirstChild(E) then
return true
end
return false
end

function sizepart(E)
AttackingMob = E
if not E or not E.Parent or not E:FindFirstChild("HumanoidRootPart") then
return
end
if t:DistanceFromCharacter(E.HumanoidRootPart.Position) <= 50 then
local l, Q, d = next, E:GetDescendants()
for E, E in l, Q, d do
	if (E:IsA("Part") or (E:IsA("MeshPart"))) and E.CanCollide then
		E.CanCollide = false
	end
end
end
end

local E, l

function DeleteIgnoredMob()
for Q, Q in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
if Q:IsA("Model") and (Q:FindFirstChild("Ignored")) then
	Q.Ignored:Destroy()
end
end
end

function DetectMob(Q)
-- [FIX FARM 2] doi chieu ten mob mem de: dung khop chinh xac -> duyet tiep
-- ngoai (prefix) -> khop thuoc tinh DisplayName (game moi co the doi format
-- ten mob "Mob [Lv. X]" thanh "Mob" + attribute). Truoc day chi so sanh
-- bang == nen sai mot ky tu la khong tim thay mob -> dung yen khong danh.
local function mobMatch(o)
if typeof(Q) == "table" then
	return table.find(Q, o.Name) ~= nil
end
if typeof(Q) ~= "string" or Q == "" then
	return o.Name == Q
end
if o.Name == Q then
	return true
end
if o.Name:sub(1, #Q) == Q then
	return true
end
local dn = o.GetAttribute and o:GetAttribute("DisplayName")
if typeof(dn) == "string" and (dn == Q or dn:sub(1, #Q) == Q) then
	return true
end
return false
end
local d, I = 1 / 0
for _, o in pairs(game.Workspace.Enemies:GetChildren()) do
if mobMatch(o) and (IsMobAlive(o)) then
	_ = (
		o.HumanoidRootPart.Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position
	).magnitude
	if _ < d then
		d, I = _, o
	end
end
end
return I
end

function CheckNameBoss(Q)
local d, I, _ = next, game.ReplicatedStorage:GetChildren()
for o, o in d, I, _ do
if (typeof(Q) == "table" and (table.find(Q, o.Name)) or o.Name == Q) and (IsMobAlive(o)) then
	return o
end
end
d, _, I = next, game.Workspace.Enemies:GetChildren()
for o, o in d, _, I do
if (typeof(Q) == "table" and (table.find(Q, o.Name)) or o.Name == Q) and (IsMobAlive(o)) then
	return o
end
end
end

getgenv().TableMobSpawn = {}

spawn(function()
for Q, Q in pairs(getnilinstances()) do
if
	(function() if Q:GetAttribute("DisplayName") and (string.find(Q:GetAttribute("DisplayName"), "Lv.")) then return (Q:GetAttribute("DisplayName"):gsub(" %pLv. %d+%p", "")) else return nil end end)()
then
	table.insert(TableMobSpawn, Q)
end
end
for Q, Q in pairs(game:GetService("Workspace")._WorldOrigin.EnemySpawns:GetChildren()) do
if
	(function() if Q:GetAttribute("DisplayName") and (string.find(Q:GetAttribute("DisplayName"), "Lv.")) then return (Q:GetAttribute("DisplayName"):gsub(" %pLv. %d+%p", "")) else return nil end end)()
then
	table.insert(TableMobSpawn, Q)
end
end
end)

function getcenter(Q)
if string.find(Q, "Lv.") then
name1 = Q:gsub(" %pLv. %d+%p", "")
end
local d
local I = 0
for _, o in pairs(TableMobSpawn) do
_ = (function() if string.find(o.Name, "Lv.") then return (o.Name:gsub(" %pLv. %d+%p", "")) else return nil end end)()
if o:IsA("Part") and (_ and _ == Q or Q == o.Name or name1 and o.Name == name1) then
	if d == nil then
		d, I = o.Position, I + 1
	else
		d, I = d + o.Position, I + 1
	end
end
end
if not d or I == 0 then return nil end
d = d / I
return CFrame.new(d)
end

function DetectPartMobBring(Q, d, I, _)
local o, V = {}, (function() if string.find(Q, "Lv.") then return (Q:gsub(" %pLv. %d+%p", "")) else return nil end end)()
for N, y in pairs(TableMobSpawn) do
N = (function() if string.find(y.Name, "Lv.") then return (y.Name:gsub(" %pLv. %d+%p", "")) else return nil end end)()
if y:IsA("Part") and (N and N == Q or Q == y.Name or V and y.Name == V) then
	table.insert(o, y)
end
end
if I then
Q, V = 1 / 0
for I, N in next, o, nil do
	I = (d.HumanoidRootPart.Position - N.Position).Magnitude
	if Q > I then
		Q, V = I, N
	end
end
return V
else
local Q = {}
for d, d in next, o, nil do
	if (_.Position - d.Position).Magnitude <= 200 then
		table.insert(Q, d)
	end
end
if #Q < #o then
	return true
end
end
end

local NetworkOwnership = (syn and syn.set_network_ownership) or (setnetworkownership) or function(...) end

local RequestOwnership = (syn and syn.request_network_ownership) or (requestnetworkownership) or function(...) end

local BringStuckTimers = {}

local BringTargetPos = nil

function BringMob(Q)
if not Settings["Bring Mob"] then return end
if not Q then return end
local char = t.Character
if not char or not char:FindFirstChild("HumanoidRootPart") then return end

if Q and E ~= Q then
E = Q
local isCyborg = game:GetService("Players").LocalPlayer.Data.Race.Value == "Cyborg"
	and char:FindFirstChild("RaceTransformed")
	and char.RaceTransformed.Value
if isCyborg then
	local centerCF = getcenter(Q.Name)
	BringTargetPos = centerCF and centerCF.Position or char.HumanoidRootPart.Position
else
	local cf = DetectPartMobBring(Q.Name, Q, true)
	BringTargetPos = cf and cf.CFrame.Position or char.HumanoidRootPart.Position
end
DeleteIgnoredMob()
end

if not BringTargetPos then return end
local PosMon = BringTargetPos

local maxMob = Settings["Bring Mob Count"] or 2
local bringRange = (maxMob > 2) and 350 or 200

-- XÃ³a BodyPosition cá»§a mob ÄÃ£ ra ngoÃ i range
for _, v in ipairs(workspace.Enemies:GetChildren()) do
local r = v:FindFirstChild("HumanoidRootPart")
if r then
	local bp = r:FindFirstChild("BringBP")
	if bp and (r.Position - PosMon).Magnitude > bringRange + 150 then
		bp:Destroy()
		local bg = r:FindFirstChild("BringBG")
		if bg then bg:Destroy() end
		BringStuckTimers[v] = nil
	end
end
end

-- Thu tháº­p mob cáº§n bring
local mobList = {}
for _, v in ipairs(workspace.Enemies:GetChildren()) do
if #mobList >= maxMob then break end
local h = v:FindFirstChild("Humanoid")
local r = v:FindFirstChild("HumanoidRootPart")
if h and r and h.Health > 0
	and v.Name == Q.Name
	and not v:FindFirstChild("Ignored")
	and not r:FindFirstChild("BringBP")
	and (r.Position - PosMon).Magnitude <= bringRange
then
	mobList[#mobList + 1] = { mob = v, root = r }
end
end

if #mobList < 1 then return end

-- TÃ­nh center cá»§a nhÃ³m mob
local center = Vector3.zero
for _, m in ipairs(mobList) do center = center + m.root.Position end
center = center / #mobList

for i, m in ipairs(mobList) do
pcall(function()
	RequestOwnership(m.root)
	NetworkOwnership(m.root, t)
end)
sizepart(m.mob)
m.root.CanCollide = false
m.root.AssemblyLinearVelocity = Vector3.zero
m.root.AssemblyAngularVelocity = Vector3.zero

local offset = Vector3.new(((i - 1) % 3 - 1) * 5, 0, math.floor((i - 1) / 3 - 1) * 5)
local targetPos = PosMon + offset

local bp = Instance.new("BodyPosition")
bp.Name = "BringBP"
bp.MaxForce = Vector3.new(1e7, 1e7, 1e7)
bp.P = 500000
bp.D = 5000
bp.Position = targetPos
bp.Parent = m.root

local bg = Instance.new("BodyGyro")
bg.Name = "BringBG"
bg.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
bg.P = 10000
bg.D = 1000
bg.CFrame = CFrame.new(targetPos)
bg.Parent = m.root

getgenv().DaBringMob = true
end

pcall(function() sethiddenproperty(t, "SimulationRadius", math.huge) end)
end

function ResetImportedBring()
    E, l = nil, nil
    BringTargetPos = nil
    table.clear(BringStuckTimers)
    getgenv().DaBringMob = false
    for _, mob in ipairs(workspace.Enemies:GetChildren()) do
        local root = mob:FindFirstChild("HumanoidRootPart")
        if root then
            for _, name in ipairs({"BringBP", "BringBG"}) do
                local mover = root:FindFirstChild(name)
                if mover then mover:Destroy() end
            end
        end
    end
    DeleteIgnoredMob()
end

task.wait(1)

SettingFarmMain = Main.CreatePage({ Page_Name = "Setting Farm", Page_Title = "Setting Farm" })

SettingFarmMainSection = SettingFarmMain.CreateSection("Setting Farm")

local Q, d =
false,
SettingFarmMainSection.CreateDropdown(
{
	Title = "Select Weapon",
	List = { "Melee", "Sword", "Blox Fruit" },
	Search = true,
	Selected = false,
	Default = Settings["Select Weapon"] or nil,
},
function(I)
	SaveSettings("Select Weapon", I)
end
)

function TurnOnV4()
local m = t.Character
local I, _ = m and (m:FindFirstChild("RaceEnergy")), m and (m:FindFirstChild("RaceTransformed"))
if not I or I.Value < 1 or not _ or _.Value then
return
end
_ = t.Backpack:FindFirstChild("Awakening") or (m:FindFirstChild("Awakening"))
if _ then
_.RemoteFunction:InvokeServer(true)
end
end

local m = SettingFarmMainSection.CreateToggle(
{ Title = "Auto Turn On V4", Desc = nil, Default = Settings["Auto Turn On V4"] or false },
function(I)
if I then
	spawn(function()
		while Settings["Auto Turn On V4"] and (task.wait(1)) do
			pcall(TurnOnV4)
		end
	end)
end
SaveSettings("Auto Turn On V4", I)
end
)

SettingSkillMain =
Main.CreatePage({ Page_Name = "Hold and Select Skill", Page_Title = "Setting Hold & Select Skill" })

SelectSkillsSection = SettingSkillMain.CreateSection("Select Skills")

local function I(_, o)
local V, N = "Select Skills " .. _, {}
for y, y in ipairs(o) do
N[y] = false
end
EnsureAllTrueDefaults(V, o)
_ = PrepareMultiSelectList(N, Settings[V], true)
SelectSkillsSection.CreateDropdown(
{ Title = V, List = _, Search = true, Selected = true, Default = Settings[V] or nil },
function(_, o)
	SaveSettings(V, _, o)
end
)
end

I("Melee", { "Z", "X", "C" })

I("Sword", { "Z", "X" })

I("Gun", { "Z", "X" })

I("Blox Fruit", { "Z", "X", "C", "V", "F" })

HoldSkillsSection = SettingSkillMain.CreateSection("Hold Skills")

local function _(o, V)
local N = {}
for y, y in ipairs(V) do
N[y] = {
	Title = y,
	KeyName = y,
	Min = 0,
	Max = 5,
	Default = Settings["Skill " .. y .. " " .. o] or 0.5,
	Precise = true,
}
end
HoldSkillsSection.CreateDropdown({ Title = "Set Delay " .. o, List = N, Slider = true }, function(V, V)
if V and V.KeyName then
	SaveSettings("Skill " .. V.KeyName .. " " .. o, V.Default)
end
end)
end

HoldSkillsSection.CreateToggle(
{ Title = "Use skill fast dont hold", Desc = nil, Default = Settings["Use skill fast dont hold"] or false },
function(o)
SaveSettings("Use skill fast dont hold", o)
end
)

_("Melee", { "Z", "X", "C" })

_("Sword", { "Z", "X" })

_("Gun", { "Z", "X" })

_("Blox Fruit", { "Z", "X", "C", "V", "F" })

local V, N, y, P, e, Y =
{ "BartiloQuest", "Trainees", "MarineQuest", "CitizenQuest" },
{},
{ "Baking Staff", "Head Baker", "Cake Guard", "Cookie Crafter" },
{ "Cocoa Warrior", "Chocolate Bar Battler", "Candy Rebel", "Sweet Thief" },
{ "Reborn Skeleton", "Demonic Soul", "Living Zombie", "Posessed Mummy" },
{ "Isle Champion", "Serpent Hunter", "Skull Slayer", "Sun-kissed Warrior" }

getgenv().questpoint = {}

local H = require(game.ReplicatedStorage.Quests)

local Z = require(game.ReplicatedStorage:WaitForChild("GuideModule"))

function DontQuest()
return Z.Data and Z.Data.QuestData ~= nil
end

function GetNameDoubleQuest()
-- [FIX FARM 3] pcall toan bo: neu game doi cau truc QuestData (Task nil),
-- next(nil) bao loi -> ca FarmMethod chet o day -> farm dung yen sau khi
-- nhan quest. Loi thi tra nil deFarmMethod dung fallback duoi.
local ok, r = pcall(function()
if DontQuest() and Z.Data.QuestData.Task then
	for C, J in next, Z.Data.QuestData.Task, nil do
		return C
	end
end
end)
if ok then
return r
end
return nil
end

function CFrameQuest()
local B = {}
for C, J in next, H, nil do
if C ~= "MarineQuest" then
	for F, F in next, J, nil do
		B[F.LevelReq] = C
	end
end
end
getgenv().questpoint = {}
for C, J in next, Z.Data.NPCList, nil do
for F, q in next, J.Levels, nil do
	F = B[q]
	if C.Parent.Name ~= "Marine Leader" and F and not getgenv().questpoint[F] then
		getgenv().questpoint[F] = CFrame.new(J.Position)
	end
end
end
getgenv().questpoint.SkyExp1Quest = CFrame.new(-7857.28516, 5544.34033, -382.321503)
end

local function B(C)
local J = Z.Data.QuestData
local F, q, c = J and (next(J.Task)), 0, {}
for D, r in pairs(Z.Data.NPCList) do
-- [FIX FARM] them kiem tra nil: NPC/quest moi trong GuideModule co the chua
-- co trong module Quests -> H[r.InternalQuestName] = nil -> index nil bao loi
--> ca vong lap farm bao loi lien tuc va khong bao gio di tra quest.
if r.InternalQuestName and H[r.InternalQuestName] and not table.find(V, r.InternalQuestName) then
	for V, n in pairs(r.Levels) do
		D = H[r.InternalQuestName][V]
		if D then
			local u, W = next(D.Task)
			if W and W > 1 and n <= C and n >= q then
				c = {
					Level = n,
					Name = r.NPCName,
					QuestName = r.InternalQuestName,
					Pos = r.Position,
					Id = V,
					Mob = u,
					Count = W,
				}
				if F == u and V > 1 then
					J = H[r.InternalQuestName][V - 1]
					if J and J.Task then
						for H, C in pairs(J.Task) do
							if H ~= F and C > 1 then
								c.Mob = H
								c.Id = V - 1
								break
							end
						end
					end
				end
				q = n
			end
		end
	end
end
end
return c
end

getgenv().BananaQuest = { Mob = nil, Need = 0, Killed = 0, AcceptedAt = 0 }

function BananaMarkQuestAccepted(mob, count)
getgenv().BananaQuest = { Mob = mob, Need = count or 3, Killed = 0, AcceptedAt = tick() }
print("[BananaFix] Da nhan quest:", mob, "x", count)
end

task.spawn(function()
pcall(function()
game:GetService("Workspace").Enemies.ChildRemoved:Connect(function(m)
	local q = getgenv().BananaQuest
	if q and q.Mob and typeof(m.Name) == "string" and m.Name:sub(1, #q.Mob) == q.Mob then
		local h = m:FindFirstChildWhichIsA("Humanoid")
		if not h or h.Health <= 0 then
			q.Killed = (q.Killed or 0) + 1
		end
	end
end)
end)
end)

function BananaQuestActive()
local q = getgenv().BananaQuest
if q and q.Mob and (tick() - (q.AcceptedAt or 0)) < 900 then
-- quest hoan thanh theo tu dem cua script -> xoa de lan sau di nhan quest moi
if (q.Killed or 0) >= (q.Need or 3) then
	getgenv().BananaQuest = { Mob = nil, Need = 0, Killed = 0, AcceptedAt = 0 }
	print("[BananaFix] Quest hoan thanh (tu dem), di nhan quest moi")
	return nil
end
return q
end
return nil
end

TakeQuestLevel = function()
local V = B(t.Data.Level.Value)
if not V or not V.Pos then
return
end
local H, B, C =
typeof(V.Pos) == "CFrame" and V.Pos.Position or V.Pos,
t.Character and (t.Character:FindFirstChild("HumanoidRootPart")),
t.Character and (t.Character:FindFirstChild("Humanoid"))
if not B or not C then
return
end
if (H - B.Position).Magnitude <= 8 and C.Health > 0 then
wait(2)
CommF:InvokeServer("StartQuest", tostring(V.QuestName), V.Id)
-- [FIX FARM 4] ghi nhan quest vua nhan de farm khong phai doan rua UI
BananaMarkQuestAccepted(V.Mob, V.Count)
else
toTarget(CFrame.new(H) * CFrame.new(0, 4, 2), true)
end
end

function DetectPartSpawnMob(V, H)
local function B(C)
return C:gsub(" %p?Lv%.? %d+%p?", "")
end
local C = string.find(V, "Lv.") and (B(V)) or V
for J, F in pairs(TableMobSpawn) do
if F:IsA("Part") then
	J = string.find(F.Name, "Lv.") and (B(F.Name)) or F.Name
	if (J == V or J == C) and (not H or not F:FindFirstChild("Ignored")) then
		return F
	end
end
end
for J, F in pairs(workspace._WorldOrigin.EnemySpawns:GetChildren()) do
if F:IsA("Part") then
	J = string.find(F.Name, "Lv.") and (B(F.Name)) or F.Name
	if (J == V or J == C) and (not H or not F:FindFirstChild("Ignored")) then
		table.insert(TableMobSpawn, F)
		return F
	end
end
end
for J, F in pairs(getnilinstances()) do
if F:IsA("Part") then
	J = string.find(F.Name, "Lv.") and (B(F.Name)) or F.Name
	if (J == V or J == C) and (not H or not F:FindFirstChild("Ignored")) then
		table.insert(TableMobSpawn, F)
		return F
	end
end
end
return nil
end

function DeleteIgnoredMobSpawn()
for V, V in pairs(TableMobSpawn) do
if V:FindFirstChild("Ignored") then
	V.Ignored:Destroy()
end
end
end

function DetectNameTablePart(V)
for H, H in next, V, nil do
if not table.find(N, H) then
	return H
end
end
end

function QuestBoneAndkatakuri(V, H)
local B = getgenv().questpoint[V]
if not B then
CFrameQuest()
task.wait(1.5)
B = getgenv().questpoint[V]
if not B then
	return
end
end
local C, J =
t.Character and (t.Character:FindFirstChild("HumanoidRootPart")),
t.Character and (t.Character:FindFirstChildOfClass("Humanoid"))
if not C or not J then
return
end
if (B.Position - C.Position).Magnitude <= 8 then
if J.Health > 0 then
	CommF:InvokeServer("StartQuest", V, H)
	task.wait(0.5)
end
else
toTarget(B * CFrame.new(0, 4, 2), true)
end
end

function UsedualFlock()
equiptool(NameWeapon(Settings["Select Weapon"] or "Melee"))
end

getgenv().StackFarm = true

getgenv().StackFarmOther = true

StackFarm = getgenv().StackFarm

StackFarmOther = getgenv().StackFarmOther

function DetectMobAura()
local V, H = typeof(Settings["Distance Farm Aura"]) ~= "number" and (tonumber(Settings["Distance Farm Aura"]))
or Settings["Distance Farm Aura"]
or 300
for B, C in pairs(game.Workspace.Enemies:GetChildren()) do
if IsMobAlive(C) then
	B = (
		C.HumanoidRootPart.Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position
	).magnitude
	if B < V then
		V, H = B, C.Name
	end
end
end
return H
end

getgenv().StackFarm = true

getgenv().YPosFruit = 20

function CheckCDSkillTransformation(V, H)
local B, C, J = next, game:GetService("Players").LocalPlayer.PlayerGui.Main.Skills[V.Name]:GetChildren()
for F, F in B, C, J do
if F:IsA("Frame") then
	if
		F.Name ~= "Template"
			and not string.find(F.Title.Text, "Transformation")
			and H[F.Name]
			and F.Title.TextColor3 == Color3.new(1, 1, 1)
			and F.Cooldown.Size == UDim2.new(0, 0, 1, -1)
		or F.Cooldown.Size == UDim2.new(1, 0, 1, -1)
	then
		return F, Settings["Skill " .. F.Name .. " " .. V.ToolTip]
	end
end
end
end

function AutoAllSkill(V)
local V, H, B, C, J =
NameWeapon("Melee", true) or false,
NameWeapon("Sword", true) or false,
NameWeapon("Blox Fruit", true) or false,
NameWeapon("Gun", true) or false,
game:GetService("Players").LocalPlayer.PlayerGui.Main.Skills
if V and not J:FindFirstChild(V.Name) then
equiptool(V.Name)
return
end
if H and not J:FindFirstChild(H.Name) then
equiptool(H.Name)
return
end
if B and not J:FindFirstChild(B.Name) then
equiptool(B.Name)
return
end
if C and not J:FindFirstChild(C.Name) then
equiptool(C.Name)
return
end
J = (function() if V and (CheckCDSkillTransformation(V, Settings["Select Skills " .. V.ToolTip])) then return (CheckCDSkillTransformation(V, Settings["Select Skills " .. V.ToolTip])) else return (function() if H and (CheckCDSkillTransformation(H, Settings["Select Skills " .. H.ToolTip])) then return (CheckCDSkillTransformation(H, Settings["Select Skills " .. H.ToolTip])) else return (function() if C and (CheckCDSkillTransformation(C, Settings["Select Skills " .. C.ToolTip])) then return (CheckCDSkillTransformation(C, Settings["Select Skills " .. C.ToolTip])) else return (function() if B and (CheckCDSkillTransformation(B, Settings["Select Skills " .. B.ToolTip])) then return (CheckCDSkillTransformation(B, Settings["Select Skills " .. B.ToolTip])) else return nil end end)() end end)() end end)() end end)()
if J then
B = J.Parent.Name
equiptool(B)
if t.Character:FindFirstChild(B) then
	game:GetService("VirtualInputManager"):SendKeyEvent(true, J.Name, false, game)
	if Settings["Use skill fast dont hold"] then
		task.wait(0.05)
	else
		local tool = t.Character and t.Character:FindFirstChildOfClass("Tool")
                local key = (Y and typeof(Y) == "Instance" and Y.Name) or (X and typeof(X) == "Instance" and X.Name) or "Z"
                task.wait(tonumber(tool and Settings["Skill " .. key .. " " .. tool.ToolTip]) or 0.5)
	end
	game:GetService("VirtualInputManager"):SendKeyEvent(false, J.Name, false, game)
end
end
end

local V, H =
require(game:GetService("ReplicatedStorage"):WaitForChild("ItemReplicationService")),
require(game:GetService("ReplicatedStorage"):WaitForChild("ItemConfig"))

local function B()
local C, J = {}, require(game:GetService("ReplicatedStorage"):WaitForChild("ItemReplicationService")).KEYS
for F, F in V:GetItems(J.QUANTITY) do
if F.Value and F.Value > 0 then
	local q, c = pcall(function()
		return H.match(F.ItemId):unwrap()
	end)
	if q and c and c.Display then
		local H, q = c.Display.Category, c.Index and c.Index.StorageKey
		local D, r =
			(function() if H == "Blox Fruit" then return q or c.Display.Name or "ItemId_" .. F.ItemId else return c.Display.Name or q or "ItemId_" .. F.ItemId end end)(),
			V:ReadItem(J.MASTERY, F.ItemId, F.NetworkedUID) or 0
		table.insert(
			C,
			{ Name = D, Type = H, Count = F.Value, Mastery = r, ItemId = F.ItemId, UID = F.NetworkedUID }
		)
	end
end
end
return C
end

do
local V
local H = 0
function CheckItemInventory(C)
if not V or tick() - H > 1 then
	V = {}
	for J, J in B() do
		V[J.Name] = true
	end
	H = tick()
end
return V[C] == true
end
end

function DetectModelDestroyTyrant()
local V, H, C =
next,
(workspace.Map:FindFirstChild("TikiOutpost") and (workspace.Map.TikiOutpost.IslandModel:FindFirstChild(
	"EagleBossArena",
	true
))):GetChildren()
for J, J in V, H, C do
if J.Name == "Tree" and not J:GetAttribute("AlreadyDestroyedClient") then
	return J
end
end
end

local V = "https://raw.banana-hub.xyz/api"

local function H(C, J)
local J
local F, F = pcall(function()
J =
	ExploitReq({ Url = ("%s/data/recent?name=%s&limit=%s"):format(V, C, 100):gsub(" ", "%%20"), Method = "GET" })
end)
if F then
return false
end
return J.Body
end

local V

function SpecialHop(C)
if getgenv().Key and #getgenv().Key == 32 then
return
end
if V and tick() - V < 5 then
return
end
local J, F = {}, H(C, 700)
if not F then
return
end
Servers = game:GetService("HttpService"):JSONDecode(F)
for H, q in next, Servers.data, nil do
if q and q.name == C then
	table.insert(J, H)
end
end
V = tick()
if #J > 0 then
F = {}
for V, V in next, Servers.data, nil do
	if V and V.name == C then
		local H, C, J, q, q = V.jobid, V.Players, V.placeid, f()
		H = (function() if string.find(H, "Sus") then return (q(H)) else return H end end)()
		if
			H
			and H ~= game.JobId
			and not table.find(F, H)
			and not CheckIsplayingRaid()
			and not Settings[H]
			and (C and C < game.Players.MaxPlayers or not V.Players)
			and (J and game.PlaceId == J or not J)
		then
			table.insert(F, H)
			game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", tostring(H))
			SaveSettings(tostring(H), true)
			if type(getgenv().limit_type) == "function" then getgenv().limit_type("clearAll") end
		end
	end
end
end
end

function CheckTransformationHUDVisible()
local ok, r = pcall(function()
local hud = game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("TransformationHUD")
return (hud and hud:FindFirstChild("ImageLabel") and hud.ImageLabel.Visible) or false
end)
if ok then
return r and true or false
end
return false
end

function GetPathFruit()
local f, V, Y = next, game.Workspace:GetChildren()
for H, H in f, V, Y do
if (H:IsA("Tool") or (H:IsA("Model"))) and (string.find(H.Name, "Fruit")) and (H:FindFirstChild("Handle")) then
	return H
end
end
end

function GetPirateRaid(f)
for V, V in ipairs(((function() if f then return game.ReplicatedStorage else return game.workspace.Enemies end end)()):GetChildren()) do
if
	V:IsA("Model")
	and V.Name ~= "Oni2"
	and not string.find(V.Name, "Boss")
	and not string.find(V.Name, "Friend")
	and not string.find(V.Name, "Wraith")
	and V.Name ~= "rip_indra True Form"
	and (IsMobAlive(V))
	and (V.HumanoidRootPart.Position - Vector3.new(-5543, 313, -2964)).magnitude < 1000
then
	return V
end
end
end

getgenv().CheckCountItem = function(f, V)
local Y, H, C = next, B()
for J, J in Y, H, C do
if J.Name == f and J.Count and J.Count >= V then
	return true
end
end
return false
end

function getbackpack()
mybackpack = {}
local f, V, Y = next, game.Players.LocalPlayer.Backpack:GetChildren()
for H, H in f, V, Y do
if H:IsA("Tool") and (table.find(whitelistedfruit, H.Name)) then
	table.insert(mybackpack, H.Name)
end
end
f, Y, V = next, game.Players.LocalPlayer.Character:GetChildren()
for H, H in f, Y, V do
if H:IsA("Tool") and (table.find(whitelistedfruit, H.Name)) then
	table.insert(mybackpack, H.Name)
end
end
return mybackpack
end

function CheckFruitplr()
local f
for V, V in pairs(t.Backpack:GetChildren()) do
f = (function() if string.find(V.Name, "Fruit") then return V.Name else return f end end)()
end
for V, V in pairs(t.Character:GetChildren()) do
f = (function() if string.find(V.Name, "Fruit") then return V.Name else return f end end)()
end
return f
end

function TakeFruitInventory(f)
local V, Y, H = next, B()
local C, J = 1 / 0
for F, F in V, Y, H do
if F.Type == "Blox Fruit" then
	if not f then
		for f, V in pairs(getgenv().tablefruitausea3) do
			if F.Name == f then
				if tonumber(V) < tonumber(C) then
					C, J = V, f
				end
			end
		end
	elseif not getgenv().tablefruitausea3[F.Name] then
		return F.Name
	end
end
end
return J
end

function checkplatebarito()
return (function() if game:GetService("Workspace").Map.Dressrosa.BartiloPlates.Plate1.BrickColor
	== BrickColor.new("Sand yellow") then return "Plate1" else return (function() if game:GetService("Workspace").Map.Dressrosa.BartiloPlates.Plate2.BrickColor
		== BrickColor.new("Sand yellow") then return "Plate2" else return (function() if game:GetService("Workspace").Map.Dressrosa.BartiloPlates.Plate3.BrickColor
			== BrickColor.new("Sand yellow") then return "Plate3" else return (function() if game:GetService("Workspace").Map.Dressrosa.BartiloPlates.Plate4.BrickColor
				== BrickColor.new("Sand yellow") then return "Plate4" else return (function() if game:GetService("Workspace").Map.Dressrosa.BartiloPlates.Plate5.BrickColor
					== BrickColor.new("Sand yellow") then return "Plate5" else return (function() if game:GetService("Workspace").Map.Dressrosa.BartiloPlates.Plate6.BrickColor
						== BrickColor.new("Sand yellow") then return "Plate6" else return (function() if game:GetService("Workspace").Map.Dressrosa.BartiloPlates.Plate7.BrickColor
							== BrickColor.new("Sand yellow") then return "Plate7" else return (function() if game:GetService("Workspace").Map.Dressrosa.BartiloPlates.Plate8.BrickColor
								== BrickColor.new("Sand yellow") then return "Plate8" else return nil end end)() end end)() end end)() end end)() end end)() end end)() end end)() end end)()
end

function AutoQuestBarito()
if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 0 then
if
	string.find(game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Swan Pirates")
	and (string.find(game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "50"))
	and game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible
then
	local f, V = "Swan Pirate", DetectMob("Swan Pirate")
	if not V then
		if typeof(f) == "table" then
			if #N >= 11 then
				N = {}
				return
			end
			local Y = DetectPartSpawnMob(DetectNameTablePart(f))
			if Y then
				table.insert(N, DetectNameTablePart(f))
				repeat
					wait()
					toTarget(Y.CFrame * CFrame.new(0, 60, 0))
				until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100 or (DetectMob(f))
				wait(1)
			end
		else
			local Y = DetectPartSpawnMob(f, true)
			if Y then
				Instance.new("IntValue", Y).Name = "Ignored"
				repeat
					wait()
					toTarget(Y.CFrame * CFrame.new(0, 60, 0))
				until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100 or (DetectMob(f))
				wait(1)
			else
				DeleteIgnoredMobSpawn()
			end
		end
	else
		repeat
			task.wait()
			sizepart(V)
			BringMob(V)
			UsedualFlock()
			ClickM1(V)
			if Settings["Select Weapon"] == "Blox Fruit" then
				toTarget(V.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
			else
				toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
			end
		until not IsMobAlive(V)
	end
elseif
	(t.Character.HumanoidRootPart.Position - CFrame.new(-456.28952, 73.0200958, 299.895966).Position).Magnitude
	> 8
then
	toTarget(CFrame.new(-456.28952, 73.0200958, 299.895966))
else
	game:GetService("ReplicatedStorage").Remotes.CommF_
		:InvokeServer(unpack({ [1] = "StartQuest", [2] = "BartiloQuest", [3] = 1 }))
end
elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 1 then
local f = CheckNameBoss("Jeremy")
if f then
	repeat
		task.wait()
		sizepart(f)
		UsedualFlock()
		ClickM1(f)
		if Settings["Select Weapon"] == "Blox Fruit" then
			toTarget(f.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
		else
			toTarget(f.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
		end
	until not IsMobAlive(f)
end
elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 2 then
repeat
	task.wait()
	if (t.Character.HumanoidRootPart.Position - Vector3.new(-1835.65, 10.4325, 1679.75)).Magnitude > 100 then
		toTarget(CFrame.new(-1835.65, 10.4325, 1679.75))
	else
		t.Character.HumanoidRootPart.CFrame =
			game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()].CFrame
		task.wait()
		firetouchinterest(
			game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()],
			game.Players.LocalPlayer.Character.HumanoidRootPart,
			0
		)
		firetouchinterest(
			game:GetService("Workspace").Map.Dressrosa.BartiloPlates[checkplatebarito()],
			game.Players.LocalPlayer.Character.HumanoidRootPart,
			1
		)
	end
until game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 3
end
end

function PathFindChest()
local V, Y, H = next, game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()
for C, C in V, Y, H do
if C:IsA("Model") and (C:FindFirstChild("Part")) and not C:FindFirstChild("Ignored") then
	return C
end
end
end

function GetNearestChest()
local V, Y, H = next, game:GetService("CollectionService"):GetTagged("_ChestTagged")
local C, J, F = 1 / 0
for q, c in V, Y, H do
if not c:GetAttribute("IsDisabled") and not c:FindFirstChild("Ignored") then
	q = t:DistanceFromCharacter(c.Position)
	if q < C then
		C, J, F = q, i, c
	end
end
end
return F
end

FarmotherMain = Main.CreatePage({ Page_Name = "Farming Other", Page_Title = "Farming Other" })

QuestDragonSection = FarmotherMain.CreateSection("Quest Dragon")

function QuestDojoTrainer()
return game:GetService("ReplicatedStorage")
:WaitForChild("Modules")
:WaitForChild("Net")
:WaitForChild("RF/InteractDragonQuest")
:InvokeServer(unpack({ [1] = { NPC = "Dojo Trainer", Command = "RequestQuest" } }))
end

local X, _ = { "PirateBrigade", "PirateGrandBrigade" }, { "Fish Crew Member", "Shark" }

function DetectQuestSeaDragon()
local V, y, P = next, game:GetService("Workspace").Enemies:GetChildren()
for Y, Y in V, y, P do
if
	Y:FindFirstChild("Engine")
	and (Y:FindFirstChild("Health"))
	and Y.Health.Value > 0
	and t:DistanceFromCharacter(Y.Engine.Position) < 500
then
	return Y
end
end
V = DetectMob(_)
if V and t:DistanceFromCharacter(V.HumanoidRootPart.Position) < 500 then
return V
end
V = DetectMob("Piranha")
if V and t:DistanceFromCharacter(V.HumanoidRootPart.Position) < 500 then
return V
end
end

function checkboat()
local V = t.Name
V = (function() if Settings["Auto Sea Event With Friend"] and Settings["Auto Sea Event"] then return Settings["Select Friend"] else return V end end)()
local y, P, Y = next, game:GetService("Workspace").Boats:GetChildren()
for H, H in y, P, Y do
if H:IsA("Model") then
	if H:FindFirstChild("Owner") and tostring(H.Owner.Value) == V and H.Humanoid.Value > 0 then
		return H
	end
end
end
return false
end

getgenv().PosSEaY = -50

function TeleportSeaEvents(V)
if not V then
return
end
if V:FindFirstChild("Engine") and (V:FindFirstChild("Health")) and V.Health.Value > 0 then
-- [FIX] Cá»ng thÃªm SeaEventYBoost (slider "Sea Event Y Boost") Äá» lÆ°á»t skill khÃ´ng rÆ¡i xuá»ng nÆ°á»c
local y = (Settings["Use Click M1 Fruit For Sea Event"] and -25 or -15) + (Settings["Sea Event Y Boost"] or 30)
toTarget(V.Engine.CFrame * CFrame.new(0, y, 0))
return
end
if V.Name == "SeaBeast1" and (V:FindFirstChild("HumanoidRootPart")) then
if
	(Vector3.new(0, V:FindFirstChild("HumanoidRootPart").Position.Y, 0) - Vector3.new(0, -60, 0)).Magnitude
	<= 175
then
	if Settings["Use Click M1 Fruit For Sea Event"] then
		toTarget(V.HumanoidRootPart.CFrame * CFrame.new(0, 200 + PosDodgeskill, 0), true)
	else
		toTarget(V.HumanoidRootPart.CFrame * CFrame.new(0, 200 + PosDodgeskill, 50), true)
	end
else
	toTarget(CFrame.new(V.HumanoidRootPart.Position.X, 140 + (Settings["Sea Event Y Boost"] or 30), V.HumanoidRootPart.Position.Z), true)
end
else
local y = V.Name
local P = (function() if Settings["Use Click M1 Fruit For Sea Event"] then return 20 else return (function() if y == "Terrorshark" then return 60 else return 20 end end)() end end)()
if V:FindFirstChildWhichIsA("Humanoid") and V.Humanoid.Health > 0 then
	toTarget(V.HumanoidRootPart.CFrame * CFrame.new(0, P + (Settings["Sea Event Y Boost"] or 30), 0))
end
end
end

local V = 0

function DecectPartRoughSea()
local y, P, Y = next, game.workspace._WorldOrigin.Locations:GetChildren()
for H, H in y, P, Y do
if
	H.Name == "Rough Sea"
	and t:DistanceFromCharacter(H.Position) <= 3000
	and Vector3.new(0.0010000000474974513, 0.0010000000474974513, 0.0010000000474974513) ~= workspace._WorldOrigin.RainEmitterPart.Size
	and not H:FindFirstChild("Ignored")
then
	return H
end
end
end

function AutoQuestDojo()
local P = CFrame.new(5868.453125, 1207.7784423828125, 870.819580078125) * CFrame.new(0, 4, -2)
-- [FIX DRAGON] Chi goi RequestQuest khi DA den gan Dojo Trainer (<= 30 stud)
-- va toi da 1 lan / 0.5 giay.
-- Truoc day: QuestDojoTrainer() (InvokeServer) bi spam MOI FRAME ngay ca khi
-- con cach hang nghin stud -> server tra loi cham / rate-limit -> vong lap
-- dung cho remote, toTarget khong duoc goi > 2s -> TweenMonitor huy tween
-- giua khong -> nhan vat roi xuong roi moi bay tiep = "cu bi giat lui",
-- den gan NPC thi bi keo ve vi tri cu.
local y = nil
if
t.Character
and t.Character:FindFirstChild("HumanoidRootPart")
and t:DistanceFromCharacter(P.Position) <= 30
and tick() - (getgenv().LastDojoRequest or 0) >= 0.5
then
getgenv().LastDojoRequest = tick()
y = QuestDojoTrainer()
end
if not getgenv().QuestTrainer then
if t:DistanceFromCharacter(P.Position) > 8 then
	toTarget(P)
elseif not y then
	-- [FIX DRAGON] Da den noi nhung chua co tra loi RequestQuest (cooldown 0.5s):
	-- giu hover de lastTPTime lien tuc duoc cap nhat -> TweenMonitor khong
	-- huy hold lam nhan vat roi khoi cay than.
	toTarget(P)
elseif type(y) == "table" and type(y.Quest) == "table" then
	if y.Quest.Progress >= y.Quest.Goal then
		game:GetService("ReplicatedStorage")
			:WaitForChild("Modules")
			:WaitForChild("Net")
			:WaitForChild("RF/InteractDragonQuest")
			:InvokeServer(unpack({ [1] = { NPC = "Dojo Trainer", Command = "ClaimQuest" } }))
		wait(1)
		return
	end
	if y.Quest.BeltName == "White" then
		getgenv().QuestTrainer = { BeltName = "White", CountKillMob = 0 }
	elseif y.Quest.BeltName == "Yellow" then
		getgenv().QuestTrainer = { BeltName = "Yellow", CountKillMob = 0 }
	elseif y.Quest.BeltName == "Green" then
		getgenv().QuestTrainer = { BeltName = "Green", CountKillMob = 300, Progress = y.Quest.Progress }
	elseif y.Quest.BeltName == "Purple" then
		getgenv().QuestTrainer = { BeltName = "Purple", CountKillMob = 0 }
	elseif y.Quest.BeltName == "Red" then
		getgenv().QuestTrainer = { BeltName = "Red", CountKillMob = 0 }
	else
		A.CreateNoti({
			Title = "Sus Hub",
			Desc = "That's enough training for today... Come back tomorrow and we can continue.\10 or dont support Belt Currently",
			ShowTime = 5,
		})
		wait(5)
		return
	end
end
elseif getgenv().QuestTrainer.BeltName == "White" and getgenv().QuestTrainer.CountKillMob < 20 then
SaveSettings("QuestDojo", true)
local y = GetNameDoubleQuest() or ""
-- [FIX FARM 4] cung loi "nhan quest roi loop tai NPC": khi GuideModule hong,
-- dung ban ghi tu ghi nhan cua script lam ten mob
local bananaQ = BananaQuestActive()
if bananaQ and y == "" then
	y = bananaQ.Mob
end
if y == "" and not HasImportedQuest() and typeof(y) == "string" then
	TakeQuestLevel()
else
	local P = DetectMob(y)
	if not P then
		local Y = DetectPartSpawnMob(y, true)
		if Y then
			Instance.new("IntValue", Y).Name = "Ignored"
			repeat
				task.wait()
				toTarget(Y.CFrame * CFrame.new(0, 60, 0))
			until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
				or (DetectMob(y))
				or not Settings["Auto Quest Dojo Trainer"]
			wait(1)
		else
			DeleteIgnoredMobSpawn()
		end
	else
		repeat
			task.wait()
			sizepart(P)
			BringMob(P)
			UsedualFlock()
			ClickM1(P)
			if CheckTransformationHUDVisible()
				and (Settings["Auto Finish Train Quest"] or Settings["Auto Finish Train Draco Quest"])
			then
				toTarget(P.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
			elseif Settings["Select Weapon"] == "Blox Fruit" then
				toTarget(P.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit, 0))
			else
				toTarget(P.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
			end
		until not IsMobAlive(P) or not Settings["Auto Quest Dojo Trainer"]
		if getgenv().QuestTrainer and getgenv().QuestTrainer.CountKillMob then
			getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
		end
	end
end
elseif getgenv().QuestTrainer.BeltName == "White" and getgenv().QuestTrainer.CountKillMob >= 20 then
SaveSettings("QuestDojo", false)
getgenv().QuestTrainer = nil
elseif getgenv().QuestTrainer.BeltName == "Yellow" and getgenv().QuestTrainer.CountKillMob < 5 then
SaveSettings("QuestDojo", true)
local y, P = DetectQuestSeaDragon(), checkboat()
if not y then
	if not P then
		local Y = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
		if (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude > 8 then
			toTarget(Y)
		else
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
		end
	else
		task.spawn(function()
			NoclipBoat(P)
		end)
		local Y = DecectPartRoughSea()
		if Y then
			wait(1)
			V = (function() if V == 0 then return 7000 else return 0 end end)()
			Instance.new("IntValue", Y).Name = "Ignored"
			wait(0.5)
		end
		getgenv().RoughSea = V
		Y = CFrame.new(-32975.9921875, P.WorldPivot.Y, 25963.7109375)
			* CFrame.new(0, P.WorldPivot.Y, 0 + RoughSea)
		if not t.Character.Humanoid.Sit then
			toTarget(P.VehicleSeat.CFrame)
		else
			manageTween(P.VehicleSeat, Y, 350, "TweenBoat")
		end
	end
else
	repeat
		task.wait()
		TeleportSeaEvents(y)
		local P = y:FindFirstChild("HumanoidRootPart") or (y:FindFirstChild("Engine"))
		getgenv().AimPos = CFrame.new(P.Position.X, 40, P.Position.Z)
		if y:FindFirstChildWhichIsA("Humanoid") then
			UsedualFlock()
			ClickM1(y, true)
		elseif t:DistanceFromCharacter(P.Position) < 400 then
			AutoAllSkill()
		end
	until not y
		or not y.Parent
		or y:FindFirstChildWhichIsA("Humanoid") and y.Humanoid.Health <= 0
		or y:FindFirstChild("Health") and y.Health.Value <= 0
		or not Settings["Auto Quest Dojo Trainer"]
	if getgenv().QuestTrainer and getgenv().QuestTrainer.CountKillMob then
		getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
	end
end
elseif getgenv().QuestTrainer.BeltName == "Yellow" and getgenv().QuestTrainer.CountKillMob >= 5 then
SaveSettings("QuestDojo", false)
getgenv().QuestTrainer = nil
elseif getgenv().QuestTrainer.BeltName == "Purple" and getgenv().QuestTrainer.CountKillMob < 3 then
SaveSettings("QuestDojo", true)
local y = DetectEliteHunter()
if y then
	StackFarm = false
	if
		not string.find(game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, y.Name)
		or not game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Visible
	then
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AbandonQuest")
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter")
	else
		repeat
			task.wait()
			sizepart(y)
			if Settings["Select Weapon"] == "Blox Fruit" then
				toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
			else
				toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
			end
			ClickM1(y)
			UsedualFlock()
		until not IsMobAlive(y) or not Settings["Auto Quest Dojo Trainer"]
		if getgenv().QuestTrainer and getgenv().QuestTrainer.CountKillMob then
			getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
		end
	end
	return
end
elseif getgenv().QuestTrainer.BeltName == "Purple" and getgenv().QuestTrainer.CountKillMob >= 3 then
SaveSettings("QuestDojo", false)
getgenv().QuestTrainer = nil
elseif getgenv().QuestTrainer.BeltName == "Green" and getgenv().QuestTrainer.CountKillMob == 300 then
SaveSettings("QuestDojo", true)
if
	game:GetService("Players").LocalPlayer.PlayerGui.Main.Compass.Frame.DangerLevel.Visible
	and tonumber(
			game:GetService("Players").LocalPlayer.PlayerGui.Main.Compass.Frame.DangerLevel.TextLabel.Text
		)
		== 6
then
	local y = tick()
	repeat
		wait()
	until tick() - y >= getgenv().QuestTrainer.Progress
		or not game:GetService("Players").LocalPlayer.PlayerGui.Main.Compass.Frame.DangerLevel.Visible
		or not Settings["Auto Quest Dojo Trainer"]
	getgenv().QuestTrainer = nil
	SaveSettings("QuestDojo", false)
else
	local y = checkboat()
	if not y then
		local P = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
		if (P.Position - t.Character.HumanoidRootPart.Position).Magnitude > 8 then
			toTarget(P)
		else
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
		end
	else
		task.spawn(function()
			NoclipBoat(y)
		end)
		local P = DecectPartRoughSea()
		if P then
			wait(1)
			V = (function() if V == 0 then return 7000 else return 0 end end)()
			Instance.new("IntValue", P).Name = "Ignored"
			wait(0.5)
		end
		getgenv().RoughSea = V
		P = CFrame.new(-32975.9921875, y.WorldPivot.Y, 25963.7109375)
			* CFrame.new(0, y.WorldPivot.Y, 0 + RoughSea)
		if not t.Character.Humanoid.Sit then
			toTarget(y.VehicleSeat.CFrame)
		else
			manageTween(y.VehicleSeat, P, 350, "TweenBoat")
		end
	end
end
elseif getgenv().QuestTrainer.BeltName == "Red" and getgenv().QuestTrainer.CountKillMob == 0 then
SaveSettings("QuestDojo", true)
local y, P = CheckNameBoss("Terrorshark"), checkboat()
if not y then
	if not P then
		local Y = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
		if (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude > 8 then
			toTarget(Y)
		else
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
		end
	else
		local Y = DecectPartRoughSea()
		if Y then
			wait(1)
			V = (function() if V == 0 then return 7000 else return 0 end end)()
			Instance.new("IntValue", Y).Name = "Ignored"
			wait(0.5)
		end
		getgenv().RoughSea = V
		Y = CFrame.new(-32975.9921875, P.WorldPivot.Y, 25963.7109375)
			* CFrame.new(0, P.WorldPivot.Y, 0 + RoughSea)
		if not t.Character.Humanoid.Sit then
			toTarget(P.VehicleSeat.CFrame)
		else
			manageTween(P.VehicleSeat, Y, 350, "TweenBoat")
		end
	end
else
	repeat
		task.wait()
		TeleportSeaEvents(y)
		local P = y:FindFirstChild("HumanoidRootPart")
		getgenv().AimPos = CFrame.new(P.Position.X, 40, P.Position.Z)
		if y:FindFirstChildWhichIsA("Humanoid") then
			UsedualFlock()
			ClickM1(y, true)
		elseif t:DistanceFromCharacter(P.Position) < 400 then
			AutoAllSkill()
		end
	until not y or not y.Parent or y.Humanoid.Health <= 0 or not Settings["Auto Quest Dojo Trainer"]
	getgenv().QuestTrainer.CountKillMob = getgenv().QuestTrainer.CountKillMob + 1
end
elseif getgenv().QuestTrainer.BeltName == "Red" and getgenv().QuestTrainer.CountKillMob > 0 then
SaveSettings("QuestDojo", false)
getgenv().QuestTrainer = nil
end
end

QuestDragonSection.CreateToggle(
{ Title = "Auto Quest Dojo Trainer", Desc = nil, Default = Settings["Auto Quest Dojo Trainer"] or false },
function(y)
if y then
	spawn(function()
		while Settings["Auto Quest Dojo Trainer"] and (task.wait()) do
			local P, P = pcall(function()
				AutoQuestDojo()
			end)
			if P then
				print(P)
			end
		end
	end)
end
SaveSettings("Auto Quest Dojo Trainer", y)
end
)

game:GetService("Players").LocalPlayer.PlayerGui:WaitForChild("Notifications").ChildAdded:Connect(function(y)
if y.Name == "NotificationTemplate" then
repeat
	wait()
until y:FindFirstChild("TranslateMe")
if y.TranslateMe.Text == "Head back to the Dojo to complete more tasks." then
	getgenv().QuestHunterDragon = nil
end
end
if y.Name == "NotificationTemplate" then
repeat
	wait()
until y:FindFirstChild("TranslateMe")
if y.TranslateMe.Text == "{color1_Red}[ERROR]{color1_/} Can't perform actions while preparing to teleport!" then
	y:Destroy()
end
end
end)

function DetectTree()
local y = workspace.Map:FindFirstChild("Waterfall") and (workspace.Map.Waterfall:FindFirstChild("IslandModel"))
if not y then
toTarget((CFrame.new(5251.900390625, 17.18115234375, 453.6025390625)))
return nil
end
local function P(Y)
for H, C in ipairs(Y:GetChildren()) do
	if
		C:IsA("Model")
		and not C:FindFirstChild("Ignored")
		and C.Name == "Tree"
		and not C:GetAttribute("AlreadyDestroyedClient")
		and (C:FindFirstChild("Group"))
		and (C.Group:FindFirstChild("Meshes/bambootree") or (C.Group:FindFirstChild("Meshes/plant1_Icosphere")))
		and not workspace:FindFirstChild("EmberTemplate")
	then
		return C
	end
	H = P(C)
	if H then
		return H
	end
end
return nil
end
local Y = P(y)
if not Y then
local function P(H)
	for C, C in ipairs(H:GetChildren()) do
		if C:FindFirstChild("Ignored") then
			C.Ignored:Destroy()
		end
		P(C)
	end
end
P(y)
end
return Y
end

function DetectEmberTemplate()
for y, y in game.workspace:GetChildren() do
if
	y.Name == "EmberTemplate"
	and not y:FindFirstChild("Ignored")
	and (y:FindFirstChild("Part"))
	and y.Part.Position.Y > -100
then
	return y
end
end
end

function AutoDragonHunter()
local y = DetectNpc("Dragon Hunter")
-- [FIX DRAGON] NPC co the chua stream ve / thieu HumanoidRootPart:
-- truoc day index vao nil -> loi bi pcall nuot -> toTarget khong duoc goi
-- vai giay lien -> TweenMonitor huy tween giua khong -> nhan vat roi xuong
-- roi bay lai = "giat lui". Gio tra ve som, tween cu tiep tuc bay.
if not y or not y:FindFirstChild("HumanoidRootPart") then
return
end
if not getgenv().QuestHunterDragon then
if t:DistanceFromCharacter(y.HumanoidRootPart.Position) > 8 then
	toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, 0, 4))
else
	-- [FIX DRAGON] Tiep tuc giu hover sat NPC trong luc cho quest:
	-- giu lastTPTime tuoi de TweenMonitor khong huy hold -> khong bi roi khoi cay.
	toTarget(y.HumanoidRootPart.CFrame * CFrame.new(0, 0, 4))
	-- [FIX DRAGON] Check/RequestQuest toi da 1 lan/giay. Truoc day spam
	-- InvokeServer moi 0.1s -> server cham tra loi -> vong lap dung cho
	-- -> tween bi huy -> giat.
	if tick() - (getgenv().LastDragonHunterRequest or 0) < 1 then
		return
	end
	getgenv().LastDragonHunterRequest = tick()
	local DragonHunterRF = game:GetService("ReplicatedStorage")
		:WaitForChild("Modules")
		:WaitForChild("Net")
		:WaitForChild("RF/DragonHunter")
	local y = DragonHunterRF:InvokeServer(unpack({ [1] = { Context = "Check" } }))
	if y and y.Text then
		getgenv().QuestHunterDragon = y.Text
	else
		-- [FIX DRAGON] Boc pcall + kiem tra kieu: neu server khong tra ve .Text
		-- (dang cooldown / het quest hom nay) thi tu thu lai sau 1s thay vi loi.
		local ok, res = pcall(function()
			return DragonHunterRF:InvokeServer(unpack({ [1] = { Context = "RequestQuest" } }))
		end)
		if ok and type(res) == "table" and res.Text then
			getgenv().QuestHunterDragon = res.Text
		end
	end
end
else
local y = DetectEmberTemplate()
if y then
	Instance.new("IntValue", y).Name = "Ignored"
	repeat
		wait()
		toTarget(y.Part.CFrame)
	until not y or not y.Parent
	return
end
if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
	local P = DetectMob("Hydra Enforcer")
	if not P then
		local Y = DetectPartSpawnMob("Hydra Enforcer", true)
		if Y then
			Instance.new("IntValue", Y).Name = "Ignored"
			repeat
				wait()
				toTarget(Y.CFrame * CFrame.new(0, 60, 0))
			until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
				or (DetectMob("Hydra Enforcer"))
				or not Settings["Auto Quest Dragon Hunter"]
				or y
			wait(1)
		else
			DeleteIgnoredMobSpawn()
		end
	else
		repeat
			task.wait()
			sizepart(P)
			BringMob(P)
			UsedualFlock()
			ClickM1(P)
			if Settings["Select Weapon"] == "Blox Fruit" then
				toTarget(P.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
			else
				toTarget(P.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
			end
		until not IsMobAlive(P) or not Settings["Auto Quest Dragon Hunter"] or y
	end
elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
	local P = DetectMob("Venomous Assailant")
	if not P then
		local Y = DetectPartSpawnMob("Venomous Assailant", true)
		if Y then
			Instance.new("IntValue", Y).Name = "Ignored"
			repeat
				wait()
				toTarget(Y.CFrame * CFrame.new(0, 60, 0))
			until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
				or (DetectMob("Venomous Assailant"))
				or not Settings["Auto Quest Dragon Hunter"]
				or y
			wait(1)
		else
			DeleteIgnoredMobSpawn()
		end
	else
		repeat
			task.wait()
			sizepart(P)
			BringMob(P)
			UsedualFlock()
			ClickM1(P)
			if Settings["Select Weapon"] == "Blox Fruit" then
				toTarget(P.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
			else
				toTarget(P.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
			end
		until not IsMobAlive(P) or not Settings["Auto Quest Dragon Hunter"] or y
	end
elseif string.find(getgenv().QuestHunterDragon, "trees") then
	local P, Y = workspace.CurrentCamera, DetectTree()
	if Y then
		Instance.new("IntValue", Y).Name = "Ignored"
		local H = tick()
		repeat
			task.wait()
			local C = Y.WorldPivot.Position
			if t:DistanceFromCharacter(C) < 50 then
				AutoAllSkill()
			end
			if Y:FindFirstChild("Meshes/plant1_Icosphere", true) then
				toTarget(Y.WorldPivot)
				getgenv().AimPos = Y.WorldPivot
				G.Hit = CFrame.new(P.CFrame.Position, C)
				G.Target = Y
			else
				local C, J =
					(Y.WorldPivot * CFrame.new(5, -20, 0)).Position,
					(Y.WorldPivot * CFrame.new(0, -20, 0)).Position
				toTarget(CFrame.new(C))
				getgenv().AimPos = CFrame.new(J)
				G.Hit = CFrame.new(P.CFrame.Position, J)
				G.Target = Y
			end
		until not Y
			or not Y.Parent
			or not Settings["Auto Quest Dragon Hunter"]
			or y
			or (Y:GetAttribute("AlreadyDestroyedClient"))
			or tick() - H >= 15
	end
end
end
end

QuestDragonSection.CreateToggle(
{ Title = "Auto Quest Dragon Hunter", Desc = nil, Default = Settings["Auto Quest Dragon Hunter"] or false },
function(y)
if y then
	spawn(function()
		while Settings["Auto Quest Dragon Hunter"] and (task.wait(0.1)) do
			local P, P = pcall(function()
				AutoDragonHunter()
			end)
			if P then
				print(P)
			end
		end
	end)
end
SaveSettings("Auto Quest Dragon Hunter", y)
end
)

DFRaidMain = Main.CreatePage({ Page_Name = "Fruit and Raid, Dungeon", Page_Title = "Fruit and Raid" })

DevilFruitSection = DFRaidMain.CreateSection("Devil Fruit")

DevilFruitSection.CreateToggle(
{ Title = "Random Devil Fruit", Desc = nil, Default = Settings["Random Devil Fruit"] or false },
function(y)
SaveSettings("Random Devil Fruit", y)
if y then
	task.spawn(function()
		repeat
			task.wait()
			pcall(function()
				local args = {
					[1] = {
						["Context"] = "Purchase",
						["BoxName"] = "ZiolesGacha"
					}
				}
				game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/GachaNetworkRF"):InvokeServer(unpack(args))
			end)
		until not Settings["Random Devil Fruit"]
	end)
end
end
)

DevilFruitSection.CreateToggle(
{ Title = "Auto Store Devil Fruit", Desc = "", Default = Settings["Auto Store Fruit"] or false },
function(Value)
SaveSettings("Auto Store Fruit", Value)
_G.StoreF = Value
end
)

local function IsFruitTool(tool)
if not tool or not tool:IsA("Tool") then return false end
if tool:FindFirstChild("Ignored") then return false end
if tool:GetAttribute("OriginalName") then return true end
if string.find(tool.Name, "Fruit") then return true end
if string.match(tool.Name, "^(.+)%-%1$") then return true end
return false
end

function StoreOneFruit(tool)
local storeName = tool:GetAttribute("OriginalName")
if not storeName then
local base = string.gsub(tool.Name, " Fruit", "")
if string.find(base, "-") then
	storeName = base              -- "Dragon-Dragon"
else
	storeName = base .. "-" .. base -- "Dragon" -> "Dragon-Dragon"
end
end

-- Danh dau TRUOC khi goi remote -> loop khong goi lai
local ignored = Instance.new("IntValue")
ignored.Name = "Ignored"
ignored.Parent = tool

local ok, err = pcall(function()
game:GetService("ReplicatedStorage").Remotes.CommF_
	:InvokeServer("StoreFruit", storeName, tool)
end)
if not ok then
warn("[Auto Store Fruit] Store that bai:", storeName, err)
end
end

function UpdStFruit()
local player = game:GetService("Players").LocalPlayer
local backpack = player:FindFirstChild("Backpack")
local character = player.Character

if backpack then
for _, tool in ipairs(backpack:GetChildren()) do
	if IsFruitTool(tool) then
		StoreOneFruit(tool)
		task.wait(1)
	end
end
end

if character then
for _, tool in ipairs(character:GetChildren()) do
	if IsFruitTool(tool) then
		StoreOneFruit(tool)
		task.wait(1)
	end
end
end
end

getgenv().UpdStFruit = UpdStFruit

local Sec = 1

task.spawn(function()
while task.wait(Sec) do
if _G.StoreF or Settings["Auto Store Fruit"] then
	pcall(UpdStFruit)
end
end
end)

DevilFruitSection.CreateDropdown(
{
Title = "Blox Fruit Sniper Shop",
List = PrepareMultiSelectList(TableDevilFruit, Settings["Blox Fruit Sniper Shop"]),
Search = true,
Selected = true,
Default = Settings["Blox Fruit Sniper Shop"] or nil,
},
function(y, P)
SaveSettings("Blox Fruit Sniper Shop", y, P)
end
)

DevilFruitSection.CreateToggle(
{ Title = "Buy Blox Fruit Sniper Shop", Desc = nil, Default = Settings["Buy Blox Fruit Sniper Shop"] or false },
function(y)
SaveSettings("Buy Blox Fruit Sniper Shop", y)
end
)

RaidsSection = DFRaidMain.CreateSection("Raids")

g, b, s, R = {}, next, require(game.ReplicatedStorage.Raids)

for y, y in b, s, R do
for b, b in next, y, nil do
table.insert(g, b)
end
end

RaidsSection.CreateDropdown(
{ Title = "Select Raid", List = g, Search = true, Selected = false, Default = Settings["Select Raid"] or nil },
function(b)
SaveSettings("Select Raid", b)
end
)

RaidsSection.CreateToggle(
{
Title = "Get Fruit In Inventory Low Beli",
Desc = nil,
Default = Settings["Get Fruit In Inventory Low Beli"] or false,
},
function(b)
SaveSettings("Get Fruit In Inventory Low Beli", b)
end
)

getgenv().KillRaidEnemy = function()
for b, b in ipairs(game.workspace.Enemies:GetChildren()) do
if IsMobAlive(b) then
	b.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
end
end
end

getgenv().KillRaidEnemyLowhealth = function()
for b, b in ipairs(game.workspace.Enemies:GetChildren()) do
if IsMobAlive(b) and b.Humanoid.Health / b.Humanoid.MaxHealth < 0.2 then
	b.Humanoid.Health = 0
end
end
end

function isnetworkowner2(part)
if not part or not part.Parent then
return false
end
if typeof(isnetworkowner) == "function" then
local ok, res = pcall(isnetworkowner, part)
if ok then
	return res
end
end
-- Executor khong ho tro check ownership -> cho phep bring nhu ban cu.
return true
end

function GetRaidHRP()
local char = t.Character
if not char then
return nil
end
return char:FindFirstChild("HumanoidRootPart")
end

function DetectMobRaid()
-- [FIX RAID] Chon mob GAN NHAT trong 400 (ban cu lay mob dau tien tim thay,
-- co the la mob o xa) + chong loi khi nhan vat chet (DistanceFromCharacter
-- se error khi khong co character).
local myroot = GetRaidHRP()
if not myroot then
return nil
end
local best, bestDist = nil, 400
for _, mob in ipairs(game.workspace.Enemies:GetChildren()) do
if IsMobAlive(mob) then
	local mroot = mob:FindFirstChild("HumanoidRootPart")
	if mroot then
		local d = (mroot.Position - myroot.Position).Magnitude
		if d <= 400 and d < bestDist then
			best, bestDist = mob, d
		end
	end
end
end
return best
end

function DetectMobRaidAny()
-- [FIX RAID] Mob gan nhat o MOI khoang cach: dung lam fallback khi bi danh
-- vang ra xa (>400) hoac vua qua dao moi, tranh truong hop dung yen vi
-- DetectMobRaid() tra ve nil trong khi mob van con song.
local myroot = GetRaidHRP()
if not myroot then
return nil
end
local best, bestDist = nil, 1 / 0
for _, mob in ipairs(game.workspace.Enemies:GetChildren()) do
if IsMobAlive(mob) then
	local mroot = mob:FindFirstChild("HumanoidRootPart")
	if mroot then
		local d = (mroot.Position - myroot.Position).Magnitude
		if d < bestDist then
			best, bestDist = mob, d
		end
	end
end
end
return best
end

function BringMobNearst(b)
if DaBringMob then
delay(0.15, function()
	getgenv().DaBringMob = false
end)
return
end
if l and (t.Character.HumanoidRootPart.Position - b.HumanoidRootPart.Position).Magnitude <= 50 then
for y, y in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
	if
		y ~= b
		and not y:FindFirstChild("Ignored")
		and (IsMobAlive(y))
		and (isnetworkowner2(y.HumanoidRootPart))
	then
		if (y.HumanoidRootPart.Position - l.Position).Magnitude <= 350 then
			sizepart(y)
			y.HumanoidRootPart.CFrame = l * CFrame.new(0, math.random(0, 2), math.random(0, 2))
			getgenv().DaBringMob = true
		end
	end
end
end
end

function BringMobRaid(b)
-- [FIX RAID] Viet lai an toan: ban cu loi o isnetworkowner2 (nil) + dieu kien
-- "#E < 1" sai logic (khong bao gio gom them mob) + task 3.5s tu dich chuyen
-- mob ve WorldPivot gay vunteerlac mob trong raid.
if not Settings["Bring Mob"] then
return
end
if not b or not b.Parent then
return
end
local broot = b:FindFirstChild("HumanoidRootPart")
if not broot then
return
end
local char = t.Character
local myroot = char and char:FindFirstChild("HumanoidRootPart")
if not myroot then
return
end
if E ~= b then
E = b
l = broot.CFrame
pcall(DeleteIgnoredMob)
end
if not l then
return
end
if DaBringMob then
delay(0.1, function()
	getgenv().DaBringMob = false
end)
return
end
local maxBring = math.clamp(tonumber(Settings["Bring Mob Count"]) or 2, 1, 6)
local list = {}
if not b:FindFirstChild("Ignored") then
table.insert(list, b)
end
for _, y in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
if #list >= maxBring then
	break
end
if y ~= b and y.Name == b.Name and not y:FindFirstChild("Ignored") and IsMobAlive(y) then
	local yr = y:FindFirstChild("HumanoidRootPart")
	if yr and isnetworkowner2(yr) and (yr.Position - l.Position).Magnitude <= 200 then
		table.insert(list, y)
	end
end
end
-- Chi gom mob khi nguoi choi da o gan muc tieu (tranh keo mob xuyen map).
if (myroot.Position - broot.Position).Magnitude <= 50 then
for _, mb in pairs(list) do
	pcall(function()
		sizepart(mb)
		local r = mb:FindFirstChild("HumanoidRootPart")
		if r and isnetworkowner2(r) then
			r.CFrame = l * CFrame.new(0, math.random(0, 2), math.random(0, 2))
		end
	end)
	getgenv().DaBringMob = true
end
end
end

function RaidTimerVisible()
    local gui = t:FindFirstChild("PlayerGui")
    local main = gui and gui:FindFirstChild("Main")
    local hud = main and main:FindFirstChild("TopHUDList")
    local timer = hud and hud:FindFirstChild("RaidTimer")
    timer = timer or (main and (main:FindFirstChild("RaidTimer") or main:FindFirstChild("Timer")))
    return timer ~= nil and timer.Visible == true
end

function GetLastRaidIsland()
    local root = GetRaidHRP()
    local origin = workspace:FindFirstChild("_WorldOrigin")
    local locations = origin and origin:FindFirstChild("Locations")
    if not root or not locations then return nil end
    local candidates, nearest, distance = {}, nil, RaidTimerVisible() and 12000 or 3000
    for _, island in ipairs(locations:GetChildren()) do
        local index = tonumber(island.Name:match("^Island%s+(%d+)$"))
        if index and index >= 1 and index <= 5 and island:IsA("BasePart") then
            table.insert(candidates, {part = island, index = index})
            local d = (island.Position - root.Position).Magnitude
            if d < distance then nearest, distance = island, d end
        end
    end
    if not nearest then return nil end
    local best, highest = nearest, 0
    for _, entry in ipairs(candidates) do
        if (entry.part.Position - nearest.Position).Magnitude <= 7000 and entry.index > highest then
            best, highest = entry.part, entry.index
        end
    end
    return best
end

function CheckInRaid()
    local root = GetRaidHRP()
    local island = GetLastRaidIsland()
    return root ~= nil and island ~= nil and (island.Position - root.Position).Magnitude <= 7000
end

function RaidActiveStep()
    local island = GetLastRaidIsland()
    if not RaidTimerVisible() and not CheckInRaid() then return false end
    local root = GetRaidHRP()
    if not root then return true end
    local humanoid = t.Character:FindFirstChildOfClass("Humanoid")
    if not humanoid or humanoid.Health <= 0 then return true end
    getgenv().buychip = true
    getgenv().waitgoraid = true
    local enemies = workspace:FindFirstChild("Enemies")
    local target, distance = nil, math.huge
    if enemies then
        for _, mob in ipairs(enemies:GetChildren()) do
            local hrp = mob:FindFirstChild("HumanoidRootPart")
            if hrp and IsMobAlive(mob) then
                local d = (hrp.Position - root.Position).Magnitude
                -- Restrict targets to the newest raid island, not ordinary world mobs.
                local inArea = island and (hrp.Position - island.Position).Magnitude <= 1800
                    or (not island and d <= 1200)
                if inArea and d < distance then target, distance = mob, d end
            end
        end
    end
    if target then
        local hrp = target:FindFirstChild("HumanoidRootPart")
        if hrp then
            toTarget(hrp.CFrame * CFrame.new(Settings["Select Weapon"] == "Blox Fruit" and -7 or 10, 20, 0))
            if distance <= 150 then
                pcall(sizepart, target)
                pcall(UsedualFlock)
                pcall(ClickM1, target)
                pcall(BringMobRaid, target)
                if Settings["Kill Aura Only Raid And Volcano"] and os.clock() >= (getgenv().RaidAuraNext or 0) then
                    getgenv().RaidAuraNext = os.clock() + math.max(0.1, tonumber(Settings["Time Delay Kill"]) or 5)
                    pcall(function()
                        local hum = target:FindFirstChildOfClass("Humanoid")
                        if hum then hum:ChangeState(Enum.HumanoidStateType.Dead) end
                    end)
                end
            end
        end
    elseif island then
        local x = island.Name == "Island 2" and Settings["Select Raid"] == "Phoenix" and 300 or 0
        toTarget(island.CFrame * CFrame.new(x, 60, 0))
    end
    return true
end

function CheckAutoRaid()
if
not getgenv().buychip
or game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible and (CheckInRaid())
then
return true
end
end

getgenv().CheckIsplayingRaid = function()
if
DetectItemPlr("Special Microchip")
or not getgenv().buychip
or game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible and (CheckInRaid())
then
return true
end
end

getgenv().buychip = true

local generation = 0
local lastErrorAt = -math.huge
local function raidStep(alive)
    if RaidActiveStep() then return end
    if not GetRaidHRP() then return end
    if getgenv().TickTeleCastle and tick() - getgenv().TickTeleCastle < 8 then return end
    local map = workspace:FindFirstChild("Map")
    local lobby = map and map:FindFirstChild(game.PlaceId == getgenv().CheckPlaceId2 and "CircleIsland" or "Boat Castle")
    local summon = lobby and lobby:FindFirstChild("RaidSummon2")
    local button = summon and summon:FindFirstChild("Button")
    local main = button and button:FindFirstChild("Main")
    local detector = main and main:FindFirstChildOfClass("ClickDetector")
    if DetectItemPlr("Special Microchip") then
        if detector then
            fireclickdetector(detector)
            getgenv().buychip = false
            getgenv().TickTeleCastle = tick()
        else
            local position = game.PlaceId == getgenv().CheckPlaceId2
                and CFrame.new(-6438, 250, -4501) or CFrame.new(-5500, 314, -2855)
            toTarget(position)
        return
    end
    getgenv().buychip = true
    local l
			if
				getgenv().buychip
				and t.Data.Level.Value >= 1100
				and not RaidTimerVisible()
				and not DetectItemPlr("Special Microchip")
				and not CheckInRaid()
			then
				if Settings["Hop Sever Raid"] then
					l = GetPathFruit()
					if l then
						if not ((l.Handle.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 5) then
							toTarget(l.Handle.CFrame, true)
						end
						return
					elseif not CheckFruitplr() then
						HopServer()
						wait(5)
						return
					end
				end
				if
					not CheckFruitplr()
					and (TakeFruitInventory(true))
					and Settings["Get Fruit In Inventory Low Beli"]
				then
					if not alive() then return end
                        game:GetService("ReplicatedStorage").Remotes.CommF_
						:InvokeServer("LoadFruit", TakeFruitInventory(true))
				end
				if not alive() then return end
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Check")
				if not alive() then return end
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer(
					"RaidsNpc",
					"Select",
					Settings["Select Raid"] or "Flame"
				)
				wait(1)
			end
end
RaidsSection.CreateToggle({Title = "Auto Raid", Desc = nil, Default = Settings["Auto Raid"] or false}, function(enabled)
    generation = generation + 1
    local token = generation
    SaveSettings("Auto Raid", enabled)
    if not enabled then pcall(StopTween); return end
    spawn(function()
        while Settings["Auto Raid"] and token == generation do
            task.wait(0.15)
            if not Settings["Auto Raid"] or token ~= generation then break end
            local ok, err = pcall(raidStep, function() return Settings["Auto Raid"] and token == generation end)
            if not ok and os.clock() - lastErrorAt >= 5 then
                lastErrorAt = os.clock()
                warn("[Sus Raid]", err)
            end
        end
    end)
end)
end

RaidsSection.CreateToggle(
{ Title = "Hop Sever Raid", Desc = nil, Default = Settings["Hop Sever Raid"] or false },
function(b)
if b and not Settings["Auto Raid"] then
	A.CreateNoti({ Title = "Sus Hub", Desc = "Turn On Auto Raid Plz", ShowTime = 5 })
end
SaveSettings("Hop Sever Raid", b)
end
)

RaidsSection.CreateToggle(
{ Title = "Auto Awake Fruit", Desc = nil, Default = Settings["Auto Awake Fruit"] or false },
function(b)
SaveSettings("Auto Awake Fruit", b)
end
)

MultiRaidsSection = DFRaidMain.CreateSection("Multi Raid")

function DetectNamePlayerMulti()
local b = {}
for E, E in pairs(game:GetService("Players"):GetChildren()) do
if E.Name ~= t.Name then
	b[E.Name] = false
end
end
return b
end

DropdownSelectPlayerMultiRaid = MultiRaidsSection.CreateDropdown(
{
Title = "Select Player Multi Raid",
List = PrepareMultiSelectList(DetectNamePlayerMulti(), Settings["Select Player Multi Raid"]),
Search = true,
Selected = true,
Default = Settings["Select Player Multi Raid"] or nil,
},
function(b, E)
SaveSettings("Select Player Multi Raid", b, E)
end
)

MultiRaidsSection.CreateButton({ Title = "Refresh Player" }, function()
DropdownSelectPlayerMultiRaid:GetNewList(DetectNamePlayerMulti())
end)

MultiRaidsSection.CreateToggle(
{ Title = "Account Buy Chip", Desc = nil, Default = Settings["Account Buy Chip"] or false },
function(b)
SaveSettings("Account Buy Chip", b)
end
)

MultiRaidsSection.CreateToggle(
{ Title = "Account Pick Slot Raid", Desc = nil, Default = Settings["Account Pick Slot Raid"] or false },
function(b)
SaveSettings("Account Pick Slot Raid", b)
end
)

function DetectSlotRaid(b)
local E, l, y = next, b:GetChildren()
for b, b in E, l, y do
if b:FindFirstChild("Hitbox") and b.Color.BrickColor.Name ~= "Lime green" then
	return b
end
end
end

function NearSlotRaid(b)
local E, l, y = next, b:GetChildren()
for b, b in E, l, y do
if b:FindFirstChild("Hitbox") then
	if t:DistanceFromCharacter(b.Hitbox.Position) < 10 then
		return true
	end
end
end
end

function DetectMultiStartRaid(b)
local E = {}
if Settings["Select Player Multi Raid"] then
local l, y, P = next, b:GetChildren()
for b, b in l, y, P do
	if b:FindFirstChild("Hitbox") then
		for l, y in next, Settings["Select Player Multi Raid"], nil do
			if game.Players[l]:DistanceFromCharacter(b.Hitbox.Position) > 10 then
				table.insert(E, l)
			end
		end
	end
end
end
if #E == 0 then
return true
end
end

function Multiraid(b)
local E = game.PlaceId == getgenv().CheckPlaceId2
and (game:GetService("Workspace").Map.CircleIsland.RaidSummon2.Button:FindFirstChild("Main"))
E = (function() if game.PlaceId == getgenv().CheckPlaceId then return game:GetService("Workspace").Map:FindFirstChild("Boat Castle")
	and (game:GetService("Workspace").Map["Boat Castle"].RaidSummon2.Button:FindFirstChild("Main")) else return E end end)()
if not t.PlayerGui.Main.TopHUDList.RaidTimer.Visible and not CheckInRaid() then
if not E then
	if not DetectItemPlr("Special Microchip") then
		toTarget(CFrame.new(-5500, 314, -2855))
	else
		toTarget(CFrame.new(-5500, 314, -2855), false, true)
	end
	return
end
end
if Settings["Account Pick Slot Raid"] then
if
	not t.PlayerGui.Main.TopHUDList.RaidTimer.Visible
	and not CheckInRaid()
	and not NearSlotRaid(E.Parent.Parent)
then
	local l = Random.new():NextNumber(0, 2)
	task.wait(l)
	toTarget(DetectSlotRaid(E.Parent.Parent).Hitbox.CFrame * CFrame.new(0, -2, 0))
end
end
if DetectItemPlr("Special Microchip") then
if getgenv().waitgoraid then
	wait(5)
	getgenv().waitgoraid = false
end
getgenv().buychip = false
if DetectMultiStartRaid(E.Parent.Parent) and Settings["Account Buy Chip"] then
	fireclickdetector(E.ClickDetector)
end
if getgenv().Tween then
	getgenv().Tween:Pause()
	getgenv().Tween:Cancel()
end
return
end
if t.PlayerGui.Main.TopHUDList.RaidTimer.Visible and (CheckInRaid()) then
getgenv().waitgoraid = true
getgenv().buychip = true
E = DetectMobRaid()
if E then
	repeat
		task.wait()
		-- [FIX RAID] Tween chay dau tien + pcall rieng tung buoc (giong Auto Raid).
		pcall(function()
			local hrp = E:FindFirstChild("HumanoidRootPart")
			if hrp then
				if Settings["Select Weapon"] == "Blox Fruit" then
					toTarget(hrp.CFrame * CFrame.new(-7, 20, 0))
				else
					toTarget(hrp.CFrame * CFrame.new(10, 20, 0))
				end
			end
		end)
		pcall(UsedualFlock)
		pcall(function()
			ClickM1(E)
		end)
	until not IsMobAlive(E) or not Settings["Auto Multi Raid"]
else
	local E = GetLastRaidIsland()
	if E then
		if E.Name == "Island 2" and Settings["Select Raid"] == "Phoenix" then
			toTarget(E.CFrame * CFrame.new(300, 60, 0))
		else
			toTarget(E.CFrame * CFrame.new(0, 60, 0))
		end
	end
end
return
end
if
Settings["Account Buy Chip"]
and getgenv().buychip
and t.Data.Level.Value >= 1100
and not t.PlayerGui.Main.TopHUDList.RaidTimer.Visible
and not DetectItemPlr("Special Microchip")
and not CheckInRaid()
then
if not CheckFruitplr() and (TakeFruitInventory(true)) and Settings["Get Fruit In Inventory Low Beli"] then
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadFruit", TakeFruitInventory(true))
end
game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Check")
game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", b or "Flame")
wait(1)
end
end

MultiRaidsSection.CreateToggle(
{ Title = "Auto Multi Raid", Desc = nil, Default = Settings["Auto Multi Raid"] or false },
function(b)
if b then
	spawn(function()
		while Settings["Auto Multi Raid"] and (task.wait(0.1)) do
			local E, E = pcall(function()
				Multiraid(Settings["Select Raid"])
			end)
			if E then
				print(E)
			end
		end
	end)
end
SaveSettings("Auto Multi Raid", b)
end
)

local b = require(game:GetService("ReplicatedStorage").Controllers.BannerClient)

local function E()
local l = b.TryGetBannerItemIfActiveAsync()
if l and l.BoxName then
return l.BoxName, l
end
return "DLCBoxData", nil
end

local function b()
local l, y = game:GetService("ReplicatedStorage").Remotes.CommF_, E()
local E, P, Y = l:InvokeServer("Cousin", "Check", y)
if (P or 0) < 50 then
warn("Ch\198\176a Lv50")
return false
end
if (E or 0) < (Y or 1 / 0) then
return false
end
if l:InvokeServer("Cousin", "CheckTime", y) ~= true then
return false
end
if l:InvokeServer("Cousin", y) == 1 then
return true
end
return false
end

function RandomFruit()
-- [FIX RANDOM FRUIT] Game moi da bo spinner "Cousin" cu, chuyen sang
-- Zioles Gacha qua RF/GachaNetworkRF (lay tu SkiTaKi v4 - dang hoat dong).
-- Luong cu goi CommF_ "Cousin" -> im re khong lam gi -> toggle khong hieu luc.
local ok = pcall(function()
local remote = game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/GachaNetworkRF")
if remote then
	remote:InvokeServer({ Context = "Purchase", BoxName = "ZiolesGacha" })
	return
end
-- fallback: game cu van con NPC Cousin
b()
end)
if not ok then
warn("[Banana Fix] RandomFruit that bai")
end
end

function DetectCountDF()
local b = getbackpack()
if #b < 1 then
return
end
local E, l = t.Data.FruitCap.Value, B()
for y, P in b, nil, nil do
y = P:GetAttribute("OriginalName")
for b, b in l, nil, nil do
	if b.Type == "Blox Fruit" and (b.Name == y and b.Count < E or b.Name ~= y) then
		return true
	end
end
end
end

local b = require(game:GetService("ReplicatedStorage").FruitInfo)

function StoreFruit(E)
for l, y in pairs(E:GetChildren()) do
if y:IsA("Tool") and (string.find(y.Name, "Fruit")) and not y:FindFirstChild("Ignored") then
	l = string.gsub(y.Name, " Fruit", "")
	local E = y:GetAttribute("OriginalName") or l .. "-" .. l
	pcall(function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("StoreFruit", E, y)
	end)
	local l = Instance.new("IntValue")
	l.Name = "Ignored"
	l.Parent = y
	task.wait(2)
end
end
end

function DetectFruitShop()
local b, E, l = next, game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits", false)
for y, y in b, E, l do
if Settings["Blox Fruit Sniper Shop"][y.Name] then
	if y.OnSale then
		return y.Name
	end
end
end
end

function BuyFruitShop()
local b = DetectFruitShop()
if not Settings["Blox Fruit Sniper Shop"][game:GetService("Players").LocalPlayer.Data.DevilFruit.Value] and b then
game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PurchaseRawFruit", b)
end
end

DungeonJoinSection = DFRaidMain.CreateSection("Join Dungeon")

function DetectNamePlayer()
local b = {}
for E, E in pairs(game:GetService("Players"):GetChildren()) do
if E.Name ~= t.Name and not table.find(b, E.Name) then
	table.insert(b, E.Name)
end
end
return b
end

DropdownDropdownSelectAccountJoin = DungeonJoinSection.CreateDropdown(
{
Title = "Select Account Join",
List = DetectNamePlayer(),
Search = true,
Selected = false,
Default = Settings["Select Account Join"] or nil,
},
function(b)
SaveSettings("Select Account Join", b)
end
)

DungeonJoinSection.CreateButton({ Title = "Refresh Player" }, function()
DropdownDropdownSelectAccountJoin:GetNewList(DetectNamePlayer())
end)

function DetectPadJoinDungeon(b)
local E, l, y = next, workspace.Map["Simulation Hub"].Pads:GetChildren()
for P, P in E, l, y do
if
	b and P:GetAttribute("Initiator") == game.Players.LocalPlayer.UserId
	or P:GetAttribute("NumPlayersOnPad") == 0
then
	return P
end
end
end

DungeonJoinSection.CreateSlider(
{
Title = "Min Player Join Dungeon",
Min = 0,
Max = 4,
Default = Settings["Min Player Join Dungeon"] or 2,
Precise = true,
},
function(b)
SaveSettings("Min Player Join Dungeon", b)
end
)

DungeonJoinSection.CreateDropdown(
{
Title = "Select Difficulty",
List = { "Normal", "Hard", "Challenge" },
Search = true,
Selected = false,
Default = Settings["Select Difficulty"] or nil,
},
function(b)
SaveSettings("Select Difficulty", b)
end
)

DungeonJoinSection.CreateToggle(
{
Title = "Account Start Dungeon",
Desc = "Account Start Dungeon",
Default = Settings["Account Start Dungeon"] or false,
},
function(b)
SaveSettings("Account Start Dungeon", b)
end
)

DungeonJoinSection.CreateToggle(
{ Title = "Auto Join Dungeon", Desc = "Auto Join Dungeon", Default = Settings["Auto Join Dungeon"] or false },
function(b)
spawn(function()
	while Settings["Auto Join Dungeon"] and (task.wait()) do
		local E, E = pcall(function()
			if
				game:GetService("ReplicatedStorage").DungeonReplicationObjects:FindFirstChildWhichIsA("Folder")
			then
				return
			end
			if Settings["Account Start Dungeon"] then
				if
					not game:GetService("Players").LocalPlayer.PlayerGui
						:FindFirstChild("DungeonQueueSettingsMenu")
					or not game:GetService("Players").LocalPlayer.PlayerGui.DungeonQueueSettingsMenu.Enabled
				then
					local l = DetectPadJoinDungeon()
					if l then
						toTarget(l.PrimaryPart.CFrame * CFrame.new(0, 5, 0))
					end
				else
					local l = DetectPadJoinDungeon(true)
					local y, P =
						l and (l:GetAttribute("NumPlayersOnPad")) or 0,
						Settings["Select Difficulty"] or "Normal"
					if l:GetAttribute("Difficulty") ~= P then
						l.DungeonSettingsChanged:FireServer(unpack({ [1] = "Difficulty", [2] = P }))
					end
					if y >= Settings["Min Player Join Dungeon"] then
						l:FindFirstChild("DungeonSettingsChanged"):FireServer("Start")
						wait(2)
					end
				end
			elseif
				not game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("DungeonQueueSettingsMenu")
				or not game:GetService("Players").LocalPlayer.PlayerGui.DungeonQueueSettingsMenu.Enabled
			then
				local l = game:GetService("Players"):FindFirstChild(Settings["Select Account Join"] or "")
				if l then
					toTarget(l.Character.HumanoidRootPart.CFrame)
				end
			end
		end)
		if E then
			print(E)
		end
	end
end)
SaveSettings("Auto Join Dungeon", b)
end
)

DungeonSection = DFRaidMain.CreateSection("Dungeon")

DungeonSection.CreateDropdown(
{
Title = "Select Weapon Dungeon",
List = { "Melee", "Sword", "Blox Fruit", "Gun" },
Search = true,
Selected = false,
Default = Settings["Select Weapon Dungeon"] or nil,
},
function(b)
SaveSettings("Select Weapon Dungeon", b)
end
)

function GetInfoDungeon(b)
local E = game.ReplicatedStorage:WaitForChild("DungeonReplicationObjects"):FindFirstChild(b, true)
if E then
return E
end
end

function GetCurrentFloor()
local b = t:GetAttribute("ExplorerGUID")
local E = b and (GetInfoDungeon(b))
if E then
return E:GetAttribute("FloorId")
end
end

function GetHightFloor()
local b = t:GetAttribute("ExplorerGUID")
local E = b and (GetInfoDungeon(b))
if E then
return E.Parent.Parent:GetAttribute("CurrentExploredLevel")
end
end

function IsPointInsideModel(b, E)
if not b or not b:IsA("Model") then
return false
end
local l, y = b:GetBoundingBox()
local b, P = l:PointToObjectSpace(E), y * 0.5
return math.abs(b.X) <= P.X and math.abs(b.Y) <= P.Y and math.abs(b.Z) <= P.Z
end

function DetectMobDungeon()
local b = t.Character
local E = b and (b:FindFirstChild("HumanoidRootPart"))
if not E then
return nil
end
b = GetHightFloor()
if not b then
return nil
end
local l = workspace.Map.Dungeon:FindFirstChild(tostring(b))
if not l then
return nil
end
local y, P = 1 / 0
for Y, H in ipairs(workspace.Enemies:GetChildren()) do
if IsMobAlive(H) and H.Name ~= "Blank Buddy" then
	Y = H:FindFirstChild("HumanoidRootPart")
	H:FindFirstChildOfClass("Humanoid")
	if IsPointInsideModel(l, Y.Position) then
		b = (Y.Position - E.Position).Magnitude
		if b < y then
			y, P = b, H
		end
	end
end
end
return P
end

function DetectPropHitboxPlaceholder()
local b = t.Character
local E = b and (b:FindFirstChild("HumanoidRootPart"))
if not E then
return nil
end
b = GetHightFloor()
if not b then
return nil
end
local l = workspace.Map.Dungeon:FindFirstChild(tostring(b))
if not l then
return nil
end
local y, P = 1 / 0
for Y, H in ipairs(workspace.Enemies:GetChildren()) do
if IsMobAlive(H) and H.Name == "PropHitboxPlaceholder" then
	b = H:FindFirstChild("HumanoidRootPart")
	H:FindFirstChildOfClass("Humanoid")
	if IsPointInsideModel(l, b.Position) then
		Y = (b.Position - E.Position).Magnitude
		if Y < y then
			y, P = Y, H
		end
	end
end
end
return P
end

ExplorerBuffs = require(game:GetService("ReplicatedStorage").DungeonShared.ExplorerBuffs)

function stripFont(b)
return (b:gsub("<.->", ""))
end

DisplayNameToKey = {}

for b, E in pairs(ExplorerBuffs.ExplorerBuffs) do
if E.DisplayName then
DisplayNameToKey[stripFont(E.DisplayName)] = b
end
end

CORE_BUFF_KEYS = {
"Lifesteal",
"AllCooldown",
"AttackSpeedMultiplier",
"FruitTAPCooldown",
"Armor",
"Sniper",
"Overflow",
"Gun",
"Sword",
"Melee",
"Fruit",
"Defense",
}

TableCardpriority = {}

for b, E in ipairs(CORE_BUFF_KEYS) do
b = ExplorerBuffs.ExplorerBuffs[E]
if b and b.DisplayName then
table.insert(TableCardpriority, stripFont(b.DisplayName))
end
end

function BuildPriorityMap(b)
local E = {}
for l, y in ipairs(b) do
l = DisplayNameToKey[y]
if l then
	E[l] = true
end
end
return E
end

function IsSkillCooldown(b)
if not b then
return false
end
if b:find("Cooldown") then
if b:find("ZCooldown") or (b:find("XCooldown")) or (b:find("CCooldown")) or (b:find("VCooldown")) then
	return true
end
end
return false
end

DungeonSection.CreateDropdown(
{
Title = "Select Card Priority",
List = TableCardpriority,
Search = true,
Priority = true,
Default = Settings["Select Card Priority"] or {},
},
function(b)
if typeof(b) ~= "table" then
	return
end
SaveSettings("Select Card Priority", table.clone(b))
end
)

function AutoPickDungeonCard()
local b, E, l, y = Settings["Select Card Priority"] or {}, {}, 1 / 0
for P, Y in pairs(t.PlayerGui:GetChildren()) do
local H, C, J =
	Y:FindFirstChild("DisplayName", true),
	Y:FindFirstChild("BuffDescription", true),
	Y:FindFirstChildWhichIsA("TextButton", true)
if H and C and J and (H:IsA("TextLabel")) then
	P = DisplayNameToKey[stripFont(H.Text)]
	if P then
		if not IsSkillCooldown(P) then
			for Y, H in ipairs(b) do
			if DisplayNameToKey[H] == P then
				if Y < l then
					l, y = Y, J
				end
				break
			end
		end
		table.insert(E, J)
		end
	end
end
end
if y then
print("AUTO PICK (PRIORITY INDEX):", l)
for l, l in pairs(getconnections(y.Activated)) do
	l.Function()
end
return true
end
if #E > 0 then
b = E[math.random(1, #E)]
print("AUTO PICK (RANDOM)")
for E, E in pairs(getconnections(b.Activated)) do
	E.Function()
end
return true
end
return false
end

DungeonSection.CreateToggle(
{
Title = "Auto Attack Dungeon",
Desc = "Auto Attack Mob and go next Floor",
Default = Settings["Auto Attack Dungeon"] or false,
},
function(b)
SaveSettings("Auto Attack Dungeon", b)
if not b then
	return
end
task.spawn(function()
	while Settings["Auto Attack Dungeon"] do
		task.wait()
		local b, b = pcall(function()
			if t.Character.Humanoid.Health <= 0 then
				return
			end
			local E, l = GetCurrentFloor(), GetHightFloor()
			if not E or not l then
				return
			end
			if E ~= l then
				getgenv().AutoDungeonNextFloor = true
				local y = l - 1
				local P = workspace.Map.Dungeon:FindFirstChild(tostring(y))
				if
					P
					and (P:FindFirstChild("ExitTeleporter"))
					and (P.ExitTeleporter:FindFirstChild("Root"))
					and (P.ExitTeleporter.Root:FindFirstChild("TouchInterest"))
				then
					if t:DistanceFromCharacter(P.ExitTeleporter.Root.Position) > 15 then
						task.wait(1)
						toTarget(P.ExitTeleporter.Root.CFrame * CFrame.new(0, 5, 0))
					else
						task.wait(3)
					end
				end
				return
			end
			if getgenv().AutoDungeonNextFloor then
				StopTween(); TweenManager.CancelCurrent()
				getgenv().AutoDungeonNextFloor = false
			end
			l, E = DetectMobDungeon(), DetectPropHitboxPlaceholder()
			if not l or not IsMobAlive(l) then
				return
			end
			if E then
				repeat
					task.wait()
					if not Settings["Auto Attack Dungeon"] then
						break
					end
					if not IsMobAlive(E) then
						break
					end
					if not GetCurrentFloor() or GetCurrentFloor() ~= GetHightFloor() then
						break
					end
					local y = Settings["Select Weapon Dungeon"] or "Melee"
					equiptool(NameWeapon(y))
					if y == "Gun" then
						if NameWeapon(y) == "Dragonstorm" then
							SpamGunDragonStorm(E.HumanoidRootPart)
						else
							ShootM1(E)
						end
					else
						ClickM1Dungeon(E)
					end
					sizepart(E)
					if y == "Blox Fruit" then
						toTarget(E.HumanoidRootPart.CFrame * CFrame.new(-7, 12, 0))
					else
						toTarget(E.HumanoidRootPart.CFrame * CFrame.new(10, 20, 0))
					end
				until t.Character.Humanoid.Health <= 0
			else
				repeat
					task.wait()
					if not Settings["Auto Attack Dungeon"] then
						break
					end
					if not IsMobAlive(l) then
						break
					end
					if not GetCurrentFloor() or GetCurrentFloor() ~= GetHightFloor() then
						break
					end
					local E = Settings["Select Weapon Dungeon"] or "Melee"
					equiptool(NameWeapon(E))
					if E == "Gun" then
						if NameWeapon(E) == "Dragonstorm" then
							SpamGunDragonStorm(l.HumanoidRootPart)
						else
							ShootM1(l)
						end
					else
						ClickM1Dungeon(l)
					end
					sizepart(l)
					if E == "Blox Fruit" then
						toTarget(l.HumanoidRootPart.CFrame * CFrame.new(-7, 12, 0))
					else
						toTarget(l.HumanoidRootPart.CFrame * CFrame.new(10, 20, 0))
					end
				until t.Character.Humanoid.Health <= 0 or (DetectPropHitboxPlaceholder())
			end
		end)
		if b then
			warn("[Auto Dungeon Error]:", b)
		end
	end
end)
end
)

DungeonSection.CreateToggle(
{ Title = "Auto Pick Card Dungeon", Desc = nil, Default = Settings["Auto Pick Card Dungeon"] or false },
function(b)
SaveSettings("Auto Pick Card Dungeon", b)
if not b then
	return
end
task.spawn(function()
	while Settings["Auto Pick Card Dungeon"] do
		task.wait()
		local b, b = pcall(function()
			AutoPickDungeonCard()
		end)
		if b then
			warn("[Auto Pick Card Dungeon Error]:", b)
		end
	end
end)
end
)

local b, E =
{
["Zone 1"] = CFrame.new(-21767.4765625, 0, 5815.41259765625),
["Zone 2"] = CFrame.new(-26017.931640625, 0, 5657.8837890625),
["Zone 3"] = CFrame.new(-29545.703125, 0, 6377.98974609375),
["Zone 4"] = CFrame.new(-33609.7578125, 0, 7422.890625),
["Zone 5"] = CFrame.new(-38480.42578125, 0, 10350.943359375),
["Zone 6"] = CFrame.new(-32975.9921875, 0, 25963.7109375),
},
{ Melee = false, Sword = false, Gun = false, ["Blox Fruit"] = false }

SeaEventTab = Main.CreatePage({ Page_Name = "Sea Event", Page_Title = "Sea Event Tab" })

SettingSeaEventSection = SeaEventTab.CreateSection("Setting")

SettingSeaEventSection.CreateDropdown(
{
Title = "Select Zone",
List = { "Zone 1", "Zone 2", "Zone 3", "Zone 4", "Zone 5", "Zone 6" },
Search = true,
Selected = false,
Default = Settings["Select Zone"] or nil,
},
function(l)
SaveSettings("Select Zone", l)
end
)

SettingSeaEventSection.CreateDropdown(
{
Title = "Select Sea Events",
List = PrepareMultiSelectList(
	{
		SeaBeast = false,
		Ship = false,
		Shark = false,
		Terrorshark = false,
		Piranha = false,
		["Only Farm Ship Brigade"] = false,
	},
	Settings["Select Sea Events"]
),
Search = true,
Selected = true,
Default = Settings["Select Sea Events"] or nil,
},
function(l, y)
SaveSettings("Select Sea Events", l, y)
end
)

SettingSeaEventSection.CreateDropdown(
{
Title = "Select Boat",
List = { "Beast Hunter", "Guardian", "Lantern", "Seleigh", "Brigade", "GrandBrigade" },
Search = true,
Selected = false,
Default = Settings["Select Boat"] or nil,
},
function(l)
SaveSettings("Select Boat", l)
end
)

SettingSeaEventSection.CreateDropdown(
{
Title = "Select Weapons Use Skill",
List = PrepareMultiSelectList(E, Settings["Select Weapons Use Skill"]),
Search = true,
Selected = true,
Default = Settings["Select Weapons Use Skill"] or nil,
},
function(l, y)
SaveSettings("Select Weapons Use Skill", l, y)
end
)

SettingSeaEventSection.CreateToggle(
{
Title = "Use Dragonstorm For Sea Event",
Desc = "Only Farm Boat and Fish and TerrorShark",
Default = Settings["Use Dragonstorm For Sea Event"] or false,
},
function(l)
SaveSettings("Use Dragonstorm For Sea Event", l)
end
)

SettingSeaEventSection.CreateToggle(
{
Title = "Use Click M1 Skull Guitar For Sea Event",
Desc = "Only Farm Boat and Seabeast",
Default = Settings["Use Click M1 Skull Guitar For Sea Event"] or false,
},
function(l)
SaveSettings("Use Click M1 Skull Guitar For Sea Event", l)
end
)

SettingSeaEventSection.CreateToggle(
{
Title = "Auto Change Dragonstorm With Skull Guitar",
Desc = "When Kill Boat and Fish and TerrorShark use Dragonstorm\10Kill Seabeast use Seabeast",
Default = Settings["Auto Change Dragonstorm With Skull Guitar"] or false,
},
function(l)
SaveSettings("Auto Change Dragonstorm With Skull Guitar", l)
end
)

SettingSeaEventSection.CreateToggle(
{
Title = "Auto Change Dragonstorm When Kill Boat",
Desc = nil,
Default = Settings["Auto Change Dragonstorm When Kill Boat"] or false,
},
function(l)
SaveSettings("Auto Change Dragonstorm When Kill Boat", l)
end
)

SettingSeaEventSection.CreateToggle(
{
Title = "Use Click M1 Fruit For Sea Event",
Desc = nil,
Default = Settings["Use Click M1 Fruit For Sea Event"] or false,
},
function(l)
SaveSettings("Use Click M1 Fruit For Sea Event", l)
end
)

SettingSeaEventSection.CreateToggle(
{
Title = "Reset Character Buy Boat",
Desc = "if u spawn in tiki it will reset for buy boat",
Default = Settings["Reset Character Buy Boat"] or false,
},
function(l)
SaveSettings("Reset Character Buy Boat", l)
end
)

SettingSeaEventSection.CreateToggle(
{
Title = "Auto Dodge Skill Seabeast",
Desc = "Dodge Only Skill Kameha and waterbeam",
Default = Settings["Auto Dodge Skill Seabeast"] or false,
},
function(l)
if l then
	spawn(function()
		while Settings["Auto Dodge Skill Seabeast"] and (task.wait(0.15)) do
			pcall(function()
				if getgenv().PathSeaBeast then
					local y = getgenv().PathSeaBeast
					spawn(function()
						AddAnimationSeabeastPlayed(y)
					end)
					repeat
						wait(0.1)
					until not y
						or not y.Parent
						or getgenv().PathSeaBeast ~= y
						or not Settings["Auto Dodge Skill Seabeast"]
					if getgenv().PathAnimationSeabit then
						getgenv().PathAnimationSeabit:Disconnect()
					end
				end
			end)
		end
	end)
end
SaveSettings("Auto Dodge Skill Seabeast", l)
end
)

SettingSeaEventSection.CreateToggle(
{
Title = "Teleport Boat Other CFrame if Rough Sea",
Desc = nil,
Default = Settings["Teleport Boat Other CFrame if Rough Sea"] or false,
},
function(l)
SaveSettings("Teleport Boat Other CFrame if Rough Sea", l)
end
)

SettingSeaEventSection.CreateToggle(
{
Title = "Tween Until Have Sea Event",
Desc = "When there's a sea event, it will stop to fight, and after finishing the fight, it will continue tweening",
Default = Settings["Tween Until Have Sea Event"] or false,
},
function(l)
SaveSettings("Tween Until Have Sea Event", l)
end
)

SettingSeaEventSection.CreateToggle(
{ Title = "Will Back When over 10km", Desc = nil, Default = Settings["Will Back When over 10km"] or false },
function(l)
SaveSettings("Will Back When over 10km", l)
end
)

local function l(y)
local P = t and t.Character
if not P then
return
end
for Y, Y in ipairs(P:GetDescendants()) do
if Y:IsA("BasePart") then
	Y.CanCollide = not y
end
end
end

local y, P, Y = setmetatable({}, { __mode = "k" }), 0, getgenv().BoatSpeed

if type(Y) ~= "table" then
-- [FIX TWEEN CHAM] Khoi tao cap = gia tri slider thay vi hardcode 100
local _initCap = tonumber(Settings["Value Speed Tween Boat"]) or 350
Y = { cap = _initCap, ceiling = math.huge, nextRaise = 0 }
getgenv().BoatSpeed = Y
end

local H = 5

local function C()
local J, F = pcall(function()
return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
end)
return J and F / 1000 or 0.1
end

function manageTween(J, F, q, c)
if not J or not J:IsA("BasePart") or typeof(F) ~= "CFrame" then
return
end
q, c = math.max(tonumber(Settings["Value Speed Tween Boat"]) or (tonumber(q)) or 350, 1), c or "TweenBoat"
if not y[J] and (J.Position - F.Position).Magnitude <= H then
return
end
local D = y[J]
if D and D.TweenKey == c and D.PlaybackState == Enum.PlaybackState.Playing then
D.Target = F
D.Speed = q
getgenv()[c] = D
return D
end
if D then
D:Cancel()
end
local D = getgenv()[c]
if D then
pcall(function()
D:Cancel()
end)
end
-- [FIX TWEEN CHAM LAI] Reset cap moi khi tao tween moi
-- Truoc day cap bi ha xuong 0.7*y khi lag, roi chi tang 25%/0.4s
-- va KHONG BAO GIO duoc reset -> sau khi farm xong thuyen rat cham
if Y.cap < q then
Y.cap = q
end
Y.ceiling = math.huge
Y.nextRaise = 0
local D, r, n, u, W =
{ PlaybackState = Enum.PlaybackState.Playing, Speed = q, Target = F, TweenKey = c },
false,
false,
false,
J.CFrame
local function F(q)
if u then
	return
end
u = true
D.PlaybackState = q
P = math.max(P - 1, 0)
if y[J] == D then
	y[J] = nil
end
if getgenv()[c] == D then
	getgenv()[c] = nil
end
if P == 0 and not (type(ToggleNoclip) == "function" and ToggleNoclip() == true) then
	l(false)
	getgenv().noclip = false
end
end
D.Play = function(q)
if u then
	return
end
n = false
q.PlaybackState = Enum.PlaybackState.Playing
end
D.Pause = function(q)
if u then
	return
end
n = true
q.PlaybackState = Enum.PlaybackState.Paused
end
D.Cancel = function(q)
if u then
	return
end
r = true
F(Enum.PlaybackState.Cancelled)
end
D.Destroy = function(q)
q:Cancel()
end
y[J] = D
getgenv()[c] = D
P = P + (1)
l(true)
getgenv().noclip = true
task.spawn(function()
while not r and not u and J.Parent do
	local l = x.Heartbeat:Wait()
	if not n then
		local y = t.Character and (t.Character:FindFirstChildOfClass("Humanoid"))
		if not y or y.SeatPart ~= J then
			WarnOnce(
				"BoatNotSeated",
				"Chua ngoi tren ghe thuyen nen server khong nhan vi tri tween. Da dung tween."
			)
			F(Enum.PlaybackState.Cancelled)
			break
		end
		local y, P = math.min(D.Speed, Y.cap), D.Target
		local q, c = (P.Position - W.Position).Magnitude, y * l
		if (J.Position - W.Position).Magnitude > math.max(20, c * 3) then
			Y.ceiling = y * 0.9
			Y.cap = math.max(y * 0.7, 40)
			Y.nextRaise = tick() + math.max(C() * 4, 1)
			W = J.CFrame
			c, q = Y.cap * l, (P.Position - W.Position).Magnitude
		elseif q > c and Y.cap <= D.Speed and Y.cap < Y.ceiling and tick() >= Y.nextRaise then
			Y.cap = math.min(Y.cap * 1.25, Y.ceiling)
			Y.nextRaise = tick() + math.max(C() * 2, 0.4)
		end
		if q <= c or q <= H then
			W = P
			J.CFrame = P
			J.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
			J.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
			F(Enum.PlaybackState.Completed)
			break
		end
		W = W:Lerp(P, c / q)
		J.CFrame = W
		J.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
		J.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
	end
end
if not u then
	F(Enum.PlaybackState.Cancelled)
end
end)
return D
end

local function l(y, P, Y)
if not (y and (y:FindFirstChild("VehicleSeat"))) then
return
end
return manageTween(y.VehicleSeat, P, Y or 350, "TweenBoat")
end

local function y()
local P = getgenv().TweenBoat
if P then
pcall(function()
	P:Cancel()
end)
end
getgenv().TweenBoat = nil
end

function SpinBoat()
local P = checkboat()
if
getgenv().PathSpinBoat
and P
and not Settings["Auto Sea Event With Friend"]
and game.PlaceId == getgenv().CheckPlaceId
and not t.Character.Humanoid.Sit
then
RoughSeaSpin = Settings["Teleport Boat Other CFrame if Rough Sea"] and V or 0
local Y, H =
	SelectedZoneCFrame() * CFrame.new(0, P.WorldPivot.Y, 0 + RoughSeaSpin) * CFrameSpinBoat[NumberSpinBoat],
	tick()
local C = l(P, Y, 300)
repeat
	task.wait()
until tick() - H >= 3
	or not getgenv().PathSpinBoat
	or not Settings["Auto Sea Event"]
	or not C
	or C.PlaybackState == Enum.PlaybackState.Completed
if NumberSpinBoat >= 6 then
	NumberSpinBoat = 1
else
	NumberSpinBoat = NumberSpinBoat + (1)
end
end
end

function NoclipBoat(P)
for Y, Y in ipairs(P:GetDescendants()) do
if (Y:IsA("BasePart") or (Y:IsA("Part")) or (Y:IsA("MeshPart"))) and Y.CanCollide then
	Y.CanCollide = false
end
end
end

-- [FIX] Noclip thuyá»n liÃªn tá»¥c má»i frame (Stepped) khi Äang Auto Find Leviathan / Drive Boat / Sea Event.
-- KhÃ´ng dÃ¹ng BodyClip (BodyVelocity) cá»§a noclip nhÃ¢n váº­t vÃ¬ nÃ³ kÃ©o cháº­m cáº£ thuyá»n Äang ngá»i.
BoatClipParts, BoatClipModel, BoatClipScan = {}, nil, 0
function BoatNoclipWanted()
return _G.autoDrive or Settings["Auto Find Leviathan"] or Settings["Multi Find Leviathan"]
or Settings["Auto Sea Event"] or false
end
RunSer.Stepped:Connect(function()
if not BoatNoclipWanted() then
return
end
local char = plr.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
local seat = hum and hum.SeatPart
if not seat or seat.Name ~= "VehicleSeat" or not seat.Parent then
return
end
local boat = seat.Parent
if boat ~= BoatClipModel or tick() - BoatClipScan > 1 then
BoatClipModel, BoatClipScan, BoatClipParts = boat, tick(), {}
for _, p in ipairs(boat:GetDescendants()) do
	if p:IsA("BasePart") then
		BoatClipParts[#BoatClipParts + 1] = p
	end
end
end
for i = 1, #BoatClipParts do
local p = BoatClipParts[i]
if p.Parent and p.CanCollide then
	p.CanCollide = false
end
end
end)

function TurnOffNoclipBoat(P)
for Y, Y in ipairs(P:GetDescendants()) do
if (Y:IsA("BasePart") or (Y:IsA("Part")) or (Y:IsA("MeshPart"))) and not Y.CanCollide then
	Y.CanCollide = true
end
end
end

function BuyBoatAndTeleBoat(P)
local Y = checkboat()
if Settings["Auto Sea Event With Friend"] and Settings["Auto Sea Event"] then
toTarget(game:GetService("Players")[Settings["Select Friend"]].Character.HumanoidRootPart.CFrame)
return
end
if not Settings["Auto Sea Event"] and not P then
return
end
if not Y or Y and t:DistanceFromCharacter(Y.VehicleSeat.Position) >= 4000 then
local H = CFrame.new(-13.488054275512695, 10.311711311340332, 2927.692)
H = (function() if game.PlaceId == getgenv().CheckPlaceId then return (CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)) else return H end end)()
if (H.Position - t.Character.HumanoidRootPart.Position).Magnitude > 8 then
	if
		(H.Position - t.Character.HumanoidRootPart.Position).Magnitude > 1000
		and game.PlaceId == getgenv().CheckPlaceId
	then
		if Settings["Reset Character Buy Boat"] then
			if not t:GetAttribute("CurrentLocation") or t:GetAttribute("CurrentLocation") ~= "Tiki Outpost" then
				if
					game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki"
					or game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki2"
				then
					t.Character.Humanoid.Health = 0
					return
				end
			end
		end
	end
	toTarget(H)
else
	local H = Settings["Select Boat"]
	if not H then
		WarnOnce("SelectBoat", "Chon thuyen o Sea Event > Select Boat truoc da.")
		return
	end
	local C = H == "Brigade"
	game:GetService("ReplicatedStorage").Remotes.CommF_
		:InvokeServer("BuyBoat", (function() if C or H == "GrandBrigade" then return "Pirate" .. H else return H end end)())
	task.wait(3)
end
else
task.spawn(function()
	NoclipBoat(Y)
end)
if Settings["Tween Until Have Sea Event"] then
	local H = CFrame.new(-118834.515625, Y.WorldPivot.Y, 999920.0494155884)
	if not t.Character.Humanoid.Sit then
		toTarget(Y.VehicleSeat.CFrame)
	else
		l(Y, H, 350)
	end
else
	local H, C = CFrame.new(654.3875732421875, Y.WorldPivot.Y, 6321.95947265625), DecectPartRoughSea()
	if C then
		task.wait(1)
		V = (function() if V == 0 then return 7000 else return 0 end end)()
		Instance.new("IntValue", C).Name = "Ignored"
		task.wait(0.5)
	end
	getgenv().RoughSea = Settings["Teleport Boat Other CFrame if Rough Sea"] and V or 0
	H = (function() if game.PlaceId == getgenv().CheckPlaceId then return SelectedZoneCFrame() * CFrame.new(0, Y.WorldPivot.Y, 0 + RoughSea) else return H end end)()
	if (Y.VehicleSeat.Position - H.Position).Magnitude > 200 then
		C = CFrame.new(H.Position.X, Y.WorldPivot.Y, H.Position.Z)
		if not t.Character.Humanoid.Sit then
			toTarget(Y.VehicleSeat.CFrame)
		else
			l(Y, C, 350)
		end
	else
		if Settings["Auto Repair Ur Ship"] then
			if t.PlayerGui.Main.BottomHUDList.ShipHealthBar.Visible then
				local C = string.gsub(
					game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.ShipHealthBar.TextLabel.Text,
					"Ship ",
					""
				)
				C = string.split(C, "/")
				if tonumber(C[1]) < tonumber(C[2]) then
					if t:DistanceFromCharacter(Y.PrimaryPart.Position) < 20 then
						if not t.Character.Humanoid.Sit then
							if t.Character:FindFirstChild("_RepairHammer") then
								if t.Character._RepairHammer:FindFirstChild("M1UP") then
									t.Character._RepairHammer.M1UP:Destroy()
								elseif not t.Character._RepairHammer:GetAttribute("Repairing") then
									t.Character._RepairHammer.M1Down:FireServer("Default")
									task.wait(0.5)
								end
							else
								game:GetService("ReplicatedStorage").Remotes.SubclassNetwork.UseSubclass
									:InvokeServer(unpack({ [1] = { Action = "RequestHammer" } }))
								task.wait(3)
							end
						else
							toTarget(Y.PrimaryPart.CFrame * CFrame.new(0, 15, 0))
						end
					else
						toTarget(Y.PrimaryPart.CFrame * CFrame.new(0, 15, 0))
					end
					return
				end
			end
		end
		if not P then
			if not t.Character.Humanoid.Sit then
				toTarget(Y.VehicleSeat.CFrame)
			end
			local P = CFrame.new(H.Position.X, Y.WorldPivot.Y, H.Position.Z)
			if DetectSeaEvents(true) then
				local H = tick()
				repeat
					task.wait()
					toTarget(P * CFrame.new(0, 2500, 0))
				until tick() - H >= 12
			elseif t.Character.Humanoid.Sit then
				l(Y, P, 350)
			end
		end
	end
end
end
end

function SafeMultiSelect(l)
local P = Settings[l]
if type(P) ~= "table" then
P = {}
Settings[l] = P
end
return P
end

function SelectedZoneCFrame()
local l = Settings["Select Zone"]
return l and b[l] or b["Zone 1"]
end

function WarnOnce(b, l)
getgenv().__BFWarned = getgenv().__BFWarned or {}
local P = getgenv().__BFWarned[b]
if P and tick() - P < 15 then
return
end
getgenv().__BFWarned[b] = tick()
pcall(function()
A.CreateNoti({ Title = "Sus Hub", Desc = l, ShowTime = 5 })
end)
end

function DetectSeaEvents(b)
local l = SafeMultiSelect("Select Sea Events")
if b or l.SeaBeast then
local P, Y, H = next, game:GetService("Workspace").SeaBeasts:GetChildren()
for C, C in P, Y, H do
	if C.Name == "SeaBeast1" and (C:FindFirstChild("HumanoidRootPart")) and (C:FindFirstChild("HealthBBG")) then
		local P, Y = C.HealthBBG.Frame.TextLabel.Text:gsub("/%d+,%d+", ""), C.HealthBBG.Frame.TextLabel.Text
		if
			tonumber(
					(
						((function() if string.find(P, ",") then return (Y:gsub("%d+,%d+/", "")) else return (Y:gsub("%d+/", "")) end end)()):gsub(
							",",
							""
						)
					)
				)
				>= 90000
			and t:DistanceFromCharacter(C.HumanoidRootPart.Position) < 2000
		then
			return C
		end
	end
end
end
if b or l.Terrorshark then
local P = CheckNameBoss("Terrorshark")
if P and t:DistanceFromCharacter(P.HumanoidRootPart.Position) < 2000 then
	return P
end
end
if b or l.Ship then
local P, Y, H = next, game:GetService("Workspace").Enemies:GetChildren()
for C, C in P, Y, H do
	if
		C:FindFirstChild("Engine")
		and (C:FindFirstChild("Health"))
		and C.Health.Value > 0
		and t:DistanceFromCharacter(C.Engine.Position) < 2000
	then
		if l["Only Farm Ship Brigade"] then
			if table.find(X, C.Name) then
				return C
			end
		else
			return C
		end
	end
end
end
if b or l.Shark then
local X = DetectMob(_)
if X and t:DistanceFromCharacter(X.HumanoidRootPart.Position) < 2000 then
	return X
end
end
if b or l.Piranha then
local b = DetectMob("Piranha")
if b and t:DistanceFromCharacter(b.HumanoidRootPart.Position) < 2000 then
	return b
end
end
return false
end

function UseSkillGun()
local b = NameWeapon("Gun", true) or false
if b and not game:GetService("Players").LocalPlayer.PlayerGui.Main.Skills:FindFirstChild(b.Name) then
equiptool(b.Name)
return
end
local X = (function() if b and (CheckCDSkillTransformation(b, Settings["Select Skills " .. b.ToolTip])) then return (CheckCDSkillTransformation(b, Settings["Select Skills " .. b.ToolTip])) else return nil end end)()
if X then
b = X.Parent.Name
equiptool(b)
if t.Character:FindFirstChild(b) then
	task.wait(0.2)
	game:GetService("VirtualInputManager"):SendKeyEvent(true, X.Name, false, game)
	if Settings["Use skill fast dont hold"] then
		task.wait(0.05)
	else
		local tool = t.Character and t.Character:FindFirstChildOfClass("Tool")
                local key = (Y and typeof(Y) == "Instance" and Y.Name) or (X and typeof(X) == "Instance" and X.Name) or "Z"
                task.wait(tonumber(tool and Settings["Skill " .. key .. " " .. tool.ToolTip]) or 0.5)
	end
	game:GetService("VirtualInputManager"):SendKeyEvent(false, X.Name, false, game)
end
end
end

function AutoUseSkillSeabeast(b)
b = SafeMultiSelect("Select Weapons Use Skill")
local X, l, _, P, Y =
b.Melee and (NameWeapon("Melee", true)) or false,
b.Sword and (NameWeapon("Sword", true)) or false,
b["Blox Fruit"] and (NameWeapon("Blox Fruit", true)) or false,
b.Gun and (NameWeapon("Gun", true)) or false,
game:GetService("Players").LocalPlayer.PlayerGui.Main.Skills
if X and not Y:FindFirstChild(X.Name) then
equiptool(X.Name)
return
end
if l and not Y:FindFirstChild(l.Name) then
equiptool(l.Name)
return
end
if _ and not Y:FindFirstChild(_.Name) then
equiptool(_.Name)
return
end
if P and not Y:FindFirstChild(P.Name) then
equiptool(P.Name)
return
end
Y = (function() if X and (CheckCDSkillTransformation(X, Settings["Select Skills " .. X.ToolTip])) then return (CheckCDSkillTransformation(X, Settings["Select Skills " .. X.ToolTip])) else return (function() if l and (CheckCDSkillTransformation(l, Settings["Select Skills " .. l.ToolTip])) then return (CheckCDSkillTransformation(l, Settings["Select Skills " .. l.ToolTip])) else return (function() if P and (CheckCDSkillTransformation(P, Settings["Select Skills " .. P.ToolTip])) then return (CheckCDSkillTransformation(P, Settings["Select Skills " .. P.ToolTip])) else return (function() if _ and (CheckCDSkillTransformation(_, Settings["Select Skills " .. _.ToolTip])) then return (CheckCDSkillTransformation(_, Settings["Select Skills " .. _.ToolTip])) else return nil end end)() end end)() end end)() end end)()
if Y then
X = Y.Parent.Name
equiptool(X)
if t.Character:FindFirstChild(X) then
	game:GetService("VirtualInputManager"):SendKeyEvent(true, Y.Name, false, game)
	if Settings["Use skill fast dont hold"] then
		task.wait(0.05)
	else
		local tool = t.Character and t.Character:FindFirstChildOfClass("Tool")
                local key = (Y and typeof(Y) == "Instance" and Y.Name) or (X and typeof(X) == "Instance" and X.Name) or "Z"
                task.wait(tonumber(tool and Settings["Skill " .. key .. " " .. tool.ToolTip]) or 0.5)
	end
	game:GetService("VirtualInputManager"):SendKeyEvent(false, Y.Name, false, game)
end
end
end

function UseSkillonlyFruit()
local b = NameWeapon("Blox Fruit", true)
if b and not game:GetService("Players").LocalPlayer.PlayerGui.Main.Skills:FindFirstChild(b.Name) then
equiptool(b.Name)
return
end
local X = (function() if b and (CheckCDSkillTransformation(b, Settings["Select Skills " .. b.ToolTip])) then return (CheckCDSkillTransformation(b, Settings["Select Skills " .. b.ToolTip])) else return nil end end)()
if X then
b = X.Parent.Name
equiptool(b)
if t.Character:FindFirstChild(b) then
	game:GetService("VirtualInputManager"):SendKeyEvent(true, X.Name, false, game)
	if Settings["Use skill fast dont hold"] then
		task.wait(0.05)
	else
		local tool = t.Character and t.Character:FindFirstChildOfClass("Tool")
                local key = (Y and typeof(Y) == "Instance" and Y.Name) or (X and typeof(X) == "Instance" and X.Name) or "Z"
                task.wait(tonumber(tool and Settings["Skill " .. key .. " " .. tool.ToolTip]) or 0.5)
	end
	game:GetService("VirtualInputManager"):SendKeyEvent(false, X.Name, false, game)
end
end
end

function AutoSeabeast()
if not StackFarmOther then
return
end
local b = false
for X, l in next, SafeMultiSelect("Select Sea Events"), nil do
if l and X ~= "Only Farm Ship Brigade" then
	b = true
	break
end
end
if not b then
WarnOnce("NoSeaEvent", "Chua chon su kien nao o Sea Event > Select Sea Events.")
return
end
b = DetectSeaEvents()
if not b then
getgenv().PathSeaBeast = false
getgenv().PathTerrorshark = false
getgenv().PathSpinBoat = false
BuyBoatAndTeleBoat()
else
y()
if b.Name == "Terrorshark" then
	getgenv().PathTerrorshark = b
end
getgenv().PathSpinBoat = b
-- [FIX SEA EVENT] Thoat khoi VehicleSeat truoc khi bay den event
if t.Character and t.Character.Humanoid and t.Character.Humanoid.Sit then
	t.Character.Humanoid.Sit = false
	task.wait(0.3)
end
repeat
	task.wait()
	TeleportSeaEvents(b)
	if b:FindFirstChildWhichIsA("Humanoid") then
		if Settings["Use Dragonstorm For Sea Event"] then
			if Settings["Auto Change Dragonstorm With Skull Guitar"] then
				if not NameWeapon("Gun") or NameWeapon("Gun") ~= "Dragonstorm" then
					game:GetService("ReplicatedStorage").Remotes.CommF_
						:InvokeServer(unpack({ [1] = "LoadItem", [2] = "Dragonstorm" }))
				end
			end
			equiptool(NameWeapon("Gun"))
			SpamGunDragonStorm(b.HumanoidRootPart)
			if t:DistanceFromCharacter(b.HumanoidRootPart.Position) < 400 then
				UseSkillGun()
			end
		elseif Settings["Use Click M1 Fruit For Sea Event"] then
			equiptool(NameWeapon("Blox Fruit"))
			local X = NameWeapon("Blox Fruit")
			if t.Character:FindFirstChild(X) and (t.Character[X]:FindFirstChild("LeftClickRemote")) then
				getgenv().UseFruitM1(b)
			end
		else
			UsedualFlock()
			ClickM1(b, true)
		end
	else
		local X = b:FindFirstChild("HumanoidRootPart") or (b:FindFirstChild("Engine"))
		if X then
			if b.Name == "SeaBeast1" then
				getgenv().PathSeaBeast = b
				getgenv().AimPos = CFrame.new(X.Position.X, 40, X.Position.Z)
			else
				getgenv().AimPos = CFrame.new(
					t.Character.HumanoidRootPart.Position.X,
					-58,
					t.Character.HumanoidRootPart.Position.Z
				)
			end
			if Settings["Use Dragonstorm For Sea Event"] and b.Name ~= "SeaBeast1" then
				if Settings["Auto Change Dragonstorm With Skull Guitar"] then
					if not NameWeapon("Gun") or NameWeapon("Gun") ~= "Dragonstorm" then
						game:GetService("ReplicatedStorage").Remotes.CommF_
							:InvokeServer(unpack({ [1] = "LoadItem", [2] = "Dragonstorm" }))
					end
				end
				equiptool(NameWeapon("Gun"))
				SpamGunDragonStorm(X)
				if t:DistanceFromCharacter(X.Position) < 400 then
					UseSkillGun()
				end
			elseif Settings["Use Click M1 Skull Guitar For Sea Event"] then
				if Settings["Auto Change Dragonstorm With Skull Guitar"] then
					if not NameWeapon("Gun") or NameWeapon("Gun") ~= "Skull Guitar" then
						game:GetService("ReplicatedStorage").Remotes.CommF_
							:InvokeServer(unpack({ [1] = "LoadItem", [2] = "Skull Guitar" }))
					end
				end
				equiptool(NameWeapon("Gun"))
				SpamGunSkullGuitar(X)
				if t:DistanceFromCharacter(X.Position) < 400 then
					UseSkillGun()
				end
			elseif
				Settings["Auto Change Dragonstorm When Kill Boat"]
				and (b:FindFirstChild("Health"))
				and b.Health.Value > 0
				and (b:FindFirstChild("Engine"))
			then
				if not NameWeapon("Gun") or NameWeapon("Gun") ~= "Dragonstorm" then
					game:GetService("ReplicatedStorage").Remotes.CommF_
						:InvokeServer(unpack({ [1] = "LoadItem", [2] = "Dragonstorm" }))
				end
				equiptool(NameWeapon("Gun"))
				SpamGunDragonStorm(X)
				if t:DistanceFromCharacter(X.Position) < 400 then
					UseSkillGun()
				end
			elseif Settings["Use Click M1 Fruit For Sea Event"] then
				equiptool(NameWeapon("Blox Fruit"))
				local l = NameWeapon("Blox Fruit")
				if t.Character:FindFirstChild(l) and (t.Character[l]:FindFirstChild("LeftClickRemote")) then
					if b.Name == "SeaBeast1" then
						getgenv().UseFruitM1(b)
					else
						getgenv().UseFruitM1Boat(X.CFrame * CFrame.new(0, -35, 0))
					end
				end
			elseif t:DistanceFromCharacter(X.Position) < 400 then
				AutoUseSkillSeabeast()
			end
		end
	end
until not b
	or not b.Parent
	or not Settings["Auto Sea Event"]
	or b:FindFirstChild("Health") and b.Health.Value == 0
	or b:FindFirstChildWhichIsA("Humanoid") and b.Humanoid.Health == 0
	or not StackFarmOther
end
end

SettingSeaEventSection.CreateSlider(
{ Title = "Sea Event Y Boost", Min = 0, Max = 120, Default = Settings["Sea Event Y Boost"] or 30, Precise = true },
function(b)
SaveSettings("Sea Event Y Boost", b)
end
)

FarmingSeaEventSection = SeaEventTab.CreateSection("Farming")

local b = FarmingSeaEventSection.CreateDropdown(
{
Title = "Select Friend",
List = DetectNamePlayer(),
Search = true,
Selected = false,
Default = Settings["Select Friend"] or nil,
},
function(X)
SaveSettings("Select Friend", X)
end
)

FarmingSeaEventSection.CreateButton({ Title = "Refresh Player" }, function()
b:GetNewList(DetectNamePlayer())
end)

FarmingSeaEventSection.CreateToggle(
{ Title = "Auto Sea Event With Friend", Desc = nil, Default = Settings["Auto Sea Event With Friend"] or false },
function(b)
SaveSettings("Auto Sea Event With Friend", b)
end
)

local b, X, l = 0, 0, false

spawn(function()
repeat
wait()
until game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main")
and (game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main"):FindFirstChild("DmgCounter"))
game:GetService("Players").LocalPlayer.PlayerGui.Main.DmgCounter.Text
:GetPropertyChangedSignal("Text")
:Connect(function()
	if tonumber(game:GetService("Players").LocalPlayer.PlayerGui.Main.DmgCounter.Text.Text) == 0 then
		b, X, l = 0, 0, false
	else
		l = true
		b = tonumber(game:GetService("Players").LocalPlayer.PlayerGui.Main.DmgCounter.Text.Text) - X
	end
end)
end)

FarmingSeaEventSection.CreateToggle(
{ Title = "Auto Repair Ur Ship", Desc = nil, Default = Settings["Auto Repair Ur Ship"] or false },
function(_)
SaveSettings("Auto Repair Ur Ship", _)
end
)

FarmingSeaEventSection.CreateToggle(
{ Title = "Auto Sea Event", Desc = nil, Default = Settings["Auto Sea Event"] or false },
function(_)
if _ then
	getgenv().StopBoatSeaEvent = true
	spawn(function()
		while Settings["Auto Sea Event"] and (task.wait()) do
			local P, Y = pcall(function()
				AutoSeabeast()
			end)
			if not P and Y then
				print(Y)
			end
		end
	end)
elseif getgenv().StopBoatSeaEvent then
	y()
	getgenv().StopBoatSeaEvent = false
end
SaveSettings("Auto Sea Event", _)
end
)

local _

if game.PlaceId == getgenv().CheckPlaceId then
_ = require(game:GetService("ReplicatedStorage").DangerDistance)
end

function DistanceFindLeviathan()
local y = Z:GetNearestNPC(game.Players.LocalPlayer.Character.HumanoidRootPart.Position, 2600)[1]
return (
math.floor((Z:GetDistance(y) - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude / 10)
)
end

ToggleFindMirage = FarmingSeaEventSection.CreateToggle(
{ Title = "Auto Find Mirage", Desc = nil, Default = Settings["Auto Find Mirage"] or false },
function(y)
spawn(function()
	while Settings["Auto Find Mirage"] and (wait(0.1)) do
		pcall(function()
			if not game:GetService("Workspace").Map:FindFirstChild("MysticIsland") then
				getgenv().RespawnMirage = true
				local P = checkboat()
				if not P or P and t:DistanceFromCharacter(P.VehicleSeat.Position) >= 4000 then
					local Y = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
					if (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude > 8 then
						if (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude > 1000 then
							if game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki" then
								t.Character.Humanoid.Health = 0
								return
							end
						end
						toTarget(Y)
					else
						game:GetService("ReplicatedStorage").Remotes.CommF_
							:InvokeServer("BuyBoat", "PirateBrigade")
						wait(3)
					end
				elseif t.Character.Humanoid.Sit then
					local Y, H, Z =
						CFrame.new(-118834.515625, 160, -78.9505844116211) * CFrame.new(0, 0, 99999999),
						CFrame.new(-32975.9921875, 160, 25963.7109375),
						(function() if Settings["Will Back When over 10km"] then return (function() if DistanceFindLeviathan() >= 12000 then return true else return (function() if DistanceFindLeviathan() <= 4800 then return false else return false end end)() end end)() else return false end end)()
					repeat
						task.wait(0.5)
						NoclipBoat(P)
						if Settings["Will Back When over 10km"] then
							Z = (function() if DistanceFindLeviathan() >= 10000 then return true else return (function() if DistanceFindLeviathan() <= 4800 then return false else return Z end end)() end end)()
							if Z then
								manageTween(P.VehicleSeat, H, 350, "TweenBoatBack")
							end
						end
						if not Z or not Settings["Will Back When over 10km"] then
							manageTween(P.VehicleSeat, Y, 350, "TweenBoat")
						end
					until not Settings["Auto Find Mirage"]
						or not t.Character.Humanoid.Sit
						or (game:GetService("Workspace").Map:FindFirstChild("MysticIsland"))
					if getgenv().TweenBoat then
						getgenv().TweenBoat:Pause()
						getgenv().TweenBoat:Cancel()
					end
					if getgenv().TweenBoatBack then
						getgenv().TweenBoatBack:Pause()
						getgenv().TweenBoatBack:Cancel()
					end
				else
					if getgenv().TweenBoat then
						getgenv().TweenBoat:Pause()
						getgenv().TweenBoat:Cancel()
					end
					if getgenv().TweenBoatBack then
						getgenv().TweenBoatBack:Pause()
						getgenv().TweenBoatBack:Cancel()
					end
					toTarget(P.VehicleSeat.CFrame)
				end
			else
				if getgenv().TweenBoat then
					getgenv().TweenBoat:Pause()
					getgenv().TweenBoat:Cancel()
				end
				A.CreateNoti({ Title = "Sus Hub", Desc = "Mirage Island Spawned", ShowTime = 5 })
				ToggleFindMirage:SetStage(false)
				wait(5)
			end
		end)
	end
end)
SaveSettings("Auto Find Mirage", y)
end
)

KitsuneEventSection = SeaEventTab.CreateSection("Kitsune Event")

KitsuneEventSection.CreateToggle(
{ Title = "Teleport To Kitsune Island", Desc = nil, Default = Settings["Teleport To Kitsune Island"] or false },
function(y)
SaveSettings("Teleport To Kitsune Island", y)
end
)

KitsuneEventSection.CreateToggle(
{
Title = "Hop Server [ Next Night or Near Full Moon > 2m ]",
Desc = nil,
Default = Settings["Hop Server Kitsune Island"] or false,
},
function(y)
SaveSettings("Hop Server Kitsune Island", y)
end
)

KitsuneEventSection.CreateToggle(
{ Title = "Auto Spawn Kitsune Island", Desc = nil, Default = Settings["Auto Spawn Kitsune Island"] or false },
function(y)
if y then
	A.CreateNoti({
		Title = "Sus Hub",
		Desc = "Turn On after Status Full Moon|( Will Full Moon In >= 0 Minutes )",
		ShowTime = 5,
	})
end
SaveSettings("Auto Spawn Kitsune Island", y)
end
)

KitsuneEventSection.CreateToggle(
{ Title = "Auto Summon Soul Ember", Desc = nil, Default = Settings["Auto Summon Soul Ember"] or false },
function(y)
SaveSettings("Auto Summon Soul Ember", y)
end
)

KitsuneEventSection.CreateToggle(
{ Title = "Auto Collect Soul Ember", Desc = nil, Default = Settings["Auto Collect Soul Ember"] or false },
function(y)
SaveSettings("Auto Collect Soul Ember", y)
end
)

KitsuneEventSection.CreateSlider(
{ Title = "Values Azure Ember", Min = 0, Max = 25, Default = Settings["Values Azure Ember"] or 10, Precise = true },
function(y)
SaveSettings("Values Azure Ember", y)
end
)

KitsuneEventSection.CreateToggle(
{ Title = "Auto Trade Azure Ember", Desc = nil, Default = Settings["Auto Trade Azure Ember"] or false },
function(y)
SaveSettings("Auto Trade Azure Ember", y)
end
)

function DetectIslandKitsune()
if
game.workspace.Map:FindFirstChild("KitsuneIsland")
and workspace.Map.KitsuneIsland.ShrineDialogPart.ProximityPrompt.Enabled
then
return true
end
end

function AutoSpawnKitsune()
local y, P = game.Lighting.ClockTime, checkboat()
if Settings["Hop Server Kitsune Island"] then
local Y = CheckMoon()
if
	not (
		Y == "Full Moon" and math.floor(18 - y) <= 5 and math.floor(18 - y) >= 0
		or Y == "Next Night"
		or Y == "Full Moon" and y <= 5 and math.floor(5 - y) >= 11
	)
then
	HopServer()
	return
end
end
if not P then
local Y = CFrame.new(-13.488054275512695, 10.311711311340332, 2927.692)
Y = (function() if game.PlaceId == getgenv().CheckPlaceId then return (CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)) else return Y end end)()
if (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude > 8 then
	toTarget(Y)
else
	local Y = Settings["Select Boat"]
	if not Y then
		WarnOnce("SelectBoat", "Chon thuyen o Sea Event > Select Boat truoc da.")
		return
	end
	local H = Y == "Brigade"
	game:GetService("ReplicatedStorage").Remotes.CommF_
		:InvokeServer("BuyBoat", (function() if H or Y == "GrandBrigade" then return "Pirate" .. Y else return Y end end)())
	task.wait(3)
end
return
end
NoclipBoat(P)
local Y = P.WorldPivot.Y
local H = CFrame.new(-32975.9921875, Y, 25963.7109375) * CFrame.new(0, 0, 1000)
if CheckMoon() == "Full Moon" and math.floor(18 - y) <= 0 then
if (P.VehicleSeat.Position - H.Position).Magnitude > 200 then
	if not t.Character.Humanoid.Sit then
		toTarget(P.VehicleSeat.CFrame)
	else
		manageTween(P.VehicleSeat, H, 350, "TweenBoat")
	end
elseif not t.Character.Humanoid.Sit then
	toTarget(P.VehicleSeat.CFrame)
end
else
if (P.VehicleSeat.Position - H.Position).Magnitude > 200 then
	manageTween(P.VehicleSeat, H, 350, "TweenBoat")
end
toTarget(H * CFrame.new(0, 2000, 0))
end
end

function DetectSoulEmber()
local y, P, Y = next, game.Workspace:GetChildren()
for H, H in y, P, Y do
if H.Name == "EmberTemplate" and (H:FindFirstChild("Part")) then
	return H
end
end
end

function CollectSoulEmber()
local y = DetectSoulEmber()
if y then
if t:DistanceFromCharacter(y.Part.Position) > 100 then
	toTarget(y.Part.CFrame)
else
	t.Character.HumanoidRootPart.CFrame = y.Part.CFrame
end
else
toTarget(game.workspace._WorldOrigin.Locations["Kitsune Island"].CFrame)
end
end

function AutoSummonAzureEmber()
if
not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
and (DetectIslandKitsune())
then
if t:DistanceFromCharacter(game.Workspace.Map.KitsuneIsland.ShrineInactive.WorldPivot.Position) >= 10 then
	toTarget(game.Workspace.Map.KitsuneIsland.ShrineInactive.WorldPivot)
else
	game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RE/TouchKitsuneStatue"):FireServer()
	wait(5)
end
end
end

function TradeAzureEmber()
if
CheckCountItem("Azure Ember", tonumber(Settings["Values Azure Ember"]))
and game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
then
game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/KitsuneStatuePray"):InvokeServer()
wait(5)
end
end

spawn(function()
repeat
wait(0.15)
until Settings["Teleport To Kitsune Island"]
or Settings["Auto Spawn Kitsune Island"]
or Settings["Auto Collect Soul Ember"]
or Settings["Auto Trade Azure Ember"]
while task.wait(0.1) do
pcall(function()
	if Settings["Teleport To Kitsune Island"] then
		if game.workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island") then
			toTarget(game.workspace._WorldOrigin.Locations["Kitsune Island"].CFrame)
		end
	end
	if Settings["Auto Spawn Kitsune Island"] then
		pcall(function()
			if not DetectIslandKitsune() then
				AutoSpawnKitsune()
			end
		end)
	end
	if Settings["Auto Collect Soul Ember"] then
		if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
			CollectSoulEmber()
		end
	end
	if Settings["Auto Summon Soul Ember"] then
		AutoSummonAzureEmber()
	end
	if Settings["Auto Trade Azure Ember"] then
		TradeAzureEmber()
	end
end)
end
end)

LeviathanEventSection = SeaEventTab.CreateSection("Leviathan Event")

LeviathanEventSection.CreateButton({ Title = "Buy Spy" }, function()
local y = require(game.ReplicatedStorage.DialoguesList).Spy
require(game.ReplicatedStorage.DialogueController):Start(y)
end)

LeviathanEventSection.CreateButton({ Title = "Teleport your boat to current Position" }, function()
checkboat().VehicleSeat.CFrame = t.Character.HumanoidRootPart.CFrame
end)

LeviathanEventSection.CreateToggle(
{ Title = "Auto Buy Spy", Desc = nil, Default = Settings["Auto Buy Spy"] or false },
function(y)
if y then
	spawn(function()
		while Settings["Auto Buy Spy"] and (task.wait(5)) do
			pcall(function()
				if StatusCheckLeviathan() == "Buy Find leviathan" then
					game.ReplicatedStorage.Remotes.CommF_:InvokeServer("InfoLeviathan", "1")
					game.ReplicatedStorage.Remotes.CommF_:InvokeServer("InfoLeviathan", "2")
				end
			end)
		end
	end)
end
SaveSettings("Auto Buy Spy", y)
end
)

LeviathanEventSection.CreateToggle(
{ Title = "Auto Buy Boat Beast Hunter", Desc = nil, Default = Settings["Auto Buy Boat Beast Hunter"] or false },
function(y)
SaveSettings("Auto Buy Boat Beast Hunter", y)
end
)

function checkboatFind()
local y, P, Y = next, game:GetService("Workspace").Boats:GetChildren()
for H, H in y, P, Y do
if H:IsA("Model") then
	if
		H:FindFirstChild("Owner")
		and t:DistanceFromCharacter(H.VehicleSeat.Position) < 10
		and t.Character.Humanoid.SeatPart
		and t.Character.Humanoid.SeatPart.Name == "VehicleSeat"
		and H.Humanoid.Value > 0
	then
		return H
	end
end
end
end

g, s, a, I = {}, next, game:GetService("ReplicatedStorage").RockGenerator.Rocks:GetChildren()

for y, y in s, a, I do
table.insert(g, y.Name)
end

function DetectRockNear(s)
local g, I = s.VehicleSeat.Position, s:GetAttribute("Size")
s = workspace:FindPartsInRegion3(Region3.new(g - I / 2, g + I / 2), nil, 1 / 0)
if #s > 0 then
for g, g in pairs(s) do
	return true
end
end
end

local function s(g, I)
return I - g
end

function DetectSeaEventDodge(g)
if g then
local I, y, P = next, game:GetService("Workspace").SeaBeasts:GetChildren()
for Y, Y in I, y, P do
	if Y.Name == "SeaBeast1" and (Y:FindFirstChild("HumanoidRootPart")) and (Y:FindFirstChild("HealthBBG")) then
		local I, y = Y.HealthBBG.Frame.TextLabel.Text:gsub("/%d+,%d+", ""), Y.HealthBBG.Frame.TextLabel.Text
		if
			tonumber(
					(
						((function() if string.find(I, ",") then return (y:gsub("%d+,%d+/", "")) else return (y:gsub("%d+/", "")) end end)()):gsub(
							",",
							""
						)
					)
				)
				>= 90000
			and t:DistanceFromCharacter(Y.HumanoidRootPart.Position) < 2000
		then
			return Y
		end
	end
end
end
if g then
local I = CheckNameBoss("Terrorshark")
if I and t:DistanceFromCharacter(I.HumanoidRootPart.Position) < 2000 then
	return I
end
end
if g then
local g, I, y = next, game:GetService("Workspace").Enemies:GetChildren()
for P, P in g, I, y do
	if
		P:FindFirstChild("Engine")
		and (P:FindFirstChild("Health"))
		and P.Health.Value > 0
		and t:DistanceFromCharacter(P.Engine.Position) < 2000
	then
		return P
	end
end
end
return false
end

function AutoFindLeviathan()
if Settings["Auto Destroy IDK"] and getgenv().DesIdk then
getgenv().DesIdk2 = true
return
end
if Settings["Auto Destroy IDK"] and getgenv().DesIdk2 then
toTarget(getgenv().OldBoat.VehicleSeat.CFrame)
if t.Character.Humanoid.Sit then
	getgenv().DesIdk2 = false
end
return
end
local g = checkboatFind()
if not game.workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
getgenv().RespawnLeviathan = true
local I = checkboat()
-- [FIX] ThÃªm `not g`: Äang ngá»i trÃªn thuyá»n (ká» cáº£ Beast Hunter cá»§a ngÆ°á»i khÃ¡c) thÃ¬ KHÃNG Äi mua/tÃ¬m
-- thuyá»n cá»§a mÃ¬nh ná»¯a mÃ  lÃ¡i luÃ´n thuyá»n Äang ngá»i (nhÃ¡nh `elseif g` bÃªn dÆ°á»i).
if not g and not I and Settings["Auto Buy Boat Beast Hunter"] then
	local y = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
	if (y.Position - t.Character.HumanoidRootPart.Position).Magnitude > 8 then
		if (y.Position - t.Character.HumanoidRootPart.Position).Magnitude > 1000 then
			if game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki" then
				t.Character.Humanoid.Health = 0
				return
			end
		end
		toTarget(y)
	else
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "Beast Hunter")
		wait(3)
	end
elseif g then
	getgenv().noclip = false
	local y, P, Y, H, Z =
		CFrame.new(-118834.515625, 160, -78.9505844116211) * CFrame.new(0, 0, 99999999),
		CFrame.new(-32975.9921875, 160, 25963.7109375),
		(function() if Settings["Will Back When over 10km"] then return (function() if DistanceFindLeviathan() >= 12000 then return true else return (function() if DistanceFindLeviathan() <= 4800 then return false else return false end end)() end end)() else return false end end)(),
		g.VehicleSeat.Position.Y,
		g.VehicleSeat.BodyVelocity.MaxForce
	wait(0.5)
	local C = false
	g.VehicleSeat.BodyVelocity.MaxForce = Vector3.new(1 / 0, 1 / 0, 1 / 0)
	local J = s(g.VehicleSeat.Position.Y, 1000)
	if not t.PlayerGui.Main.Compass.Frame.DangerLevel.Visible then
		wait(0.2)
		g.VehicleSeat.CFrame = g.VehicleSeat.CFrame * CFrame.new(0, J, 0)
		wait(1)
		C = true
	else
		wait(0.2)
		g.VehicleSeat.CFrame = g.VehicleSeat.CFrame * CFrame.new(0, s(g.VehicleSeat.Position.Y, 160), 0)
		wait(1)
	end
	J = false
	repeat
		task.wait(0.5)
		NoclipBoat(g)
		if t.Character:FindFirstChild("HumanoidRootPart") and (t.Character:FindFirstChild("Humanoid")) then
			local F, q, c = next, t.Character:GetDescendants()
			for D, D in F, q, c do
				if (D:IsA("MeshPart") or (D:IsA("Part"))) and D.CanCollide then
					D.CanCollide = false
				end
			end
		end
		if
			C
			and (
				t.PlayerGui.Main.Compass.Frame.DangerLevel.Visible
					and t.PlayerGui.Main.Compass.Frame.DangerText.Visible
					and tonumber(
						game:GetService("Players").LocalPlayer.PlayerGui.Main.Compass.Frame.DangerLevel.TextLabel.Text
					) >= 1
				or _(t.Character.HumanoidRootPart.CFrame) >= 4000
			)
		then
			getgenv().TweenBoat:Pause()
			getgenv().TweenBoat:Cancel()
			wait(0.5)
			g.VehicleSeat.CFrame = g.VehicleSeat.CFrame * CFrame.new(0, s(g.VehicleSeat.Position.Y, 160), 0)
			wait(0.5)
			C = false
		end
		if not C and g.VehicleSeat.Position.Y < 150 then
			if getgenv().TweenBoat then
				getgenv().TweenBoat:Pause()
				getgenv().TweenBoat:Cancel()
			end
			if getgenv().TweenBoatBack then
				getgenv().TweenBoatBack:Pause()
				getgenv().TweenBoatBack:Cancel()
			end
			wait(0.5)
			g.VehicleSeat.CFrame = g.VehicleSeat.CFrame * CFrame.new(0, s(g.VehicleSeat.Position.Y, 160), 0)
		end
		if not J and (DetectSeaEventDodge(true)) and g.VehicleSeat.Position.Y < 500 then
			y, P =
				CFrame.new(-118834.515625, 500, -78.9505844116211) * CFrame.new(0, 0, 99999999),
				CFrame.new(-32975.9921875, 500, 25963.7109375)
			if getgenv().TweenBoat then
				getgenv().TweenBoat:Pause()
				getgenv().TweenBoat:Cancel()
			end
			if getgenv().TweenBoatBack then
				getgenv().TweenBoatBack:Pause()
				getgenv().TweenBoatBack:Cancel()
			end
			wait(0.5)
			g.VehicleSeat.CFrame = g.VehicleSeat.CFrame * CFrame.new(0, s(g.VehicleSeat.Position.Y, 500), 0)
			wait(0.5)
			J = true
		elseif J and not DetectSeaEventDodge(true) then
			y, P =
				CFrame.new(-118834.515625, 160, -78.9505844116211) * CFrame.new(0, 0, 99999999),
				CFrame.new(-32975.9921875, 160, 25963.7109375)
			if getgenv().TweenBoat then
				getgenv().TweenBoat:Pause()
				getgenv().TweenBoat:Cancel()
			end
			if getgenv().TweenBoatBack then
				getgenv().TweenBoatBack:Pause()
				getgenv().TweenBoatBack:Cancel()
			end
			wait(0.5)
			g.VehicleSeat.CFrame = g.VehicleSeat.CFrame * CFrame.new(0, s(g.VehicleSeat.Position.Y, 160), 0)
			wait(0.5)
			J = false
		end
		if Settings["Will Back When over 10km"] then
			Y = (function() if DistanceFindLeviathan() >= 10000 then return true else return (function() if DistanceFindLeviathan() <= 4800 then return false else return Y end end)() end end)()
			if Y then
				manageTween(g.VehicleSeat, P, 350, "TweenBoatBack")
			end
		end
		if not Y or not Settings["Will Back When over 10km"] then
			manageTween(g.VehicleSeat, y, 350, "TweenBoat")
		end
	until not Settings["Auto Find Leviathan"]
		or not t.Character.Humanoid.Sit
		or (game.workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension"))
		or Settings["Auto Destroy IDK"] and getgenv().DesIdk
	g.VehicleSeat.BodyVelocity.MaxForce = Z
	getgenv().OldBoat = g
	if getgenv().TweenBoat then
		getgenv().TweenBoat:Pause()
		getgenv().TweenBoat:Cancel()
	end
	if getgenv().TweenBoatBack then
		getgenv().TweenBoatBack:Pause()
		getgenv().TweenBoatBack:Cancel()
	end
	g.VehicleSeat.CFrame = CFrame.new(g.VehicleSeat.Position.X, H, g.VehicleSeat.Position.Z)
elseif I and Settings["Auto Buy Boat Beast Hunter"] then
	if not t.Character.Humanoid.Sit then
		toTarget(I.VehicleSeat.CFrame)
	end
end
else
if getgenv().TweenBoat then
	getgenv().TweenBoat:Pause()
	getgenv().TweenBoat:Cancel()
end
if getgenv().TweenBoatBack then
	getgenv().TweenBoatBack:Pause()
	getgenv().TweenBoatBack:Cancel()
end
A.CreateNoti({ Title = "Sus Hub", Desc = "Frozen Dimension Spawned", ShowTime = 5 })
wait(5)
end
end

function DestroyIDK()
if StatusCheckLeviathan() == "I DONT KNOW" then
local s = DetectSeaEvents(true)
if not s then
	getgenv().PathSeaBeast = false
	getgenv().PathTerrorshark = false
	getgenv().PathSpinBoat = false
else
	getgenv().DesIdk = true
	if getgenv().TweenBoat then
		getgenv().TweenBoat:Pause()
		getgenv().TweenBoat:Cancel()
	end
	if s.Name == "Terrorshark" then
		getgenv().PathTerrorshark = s
	end
	getgenv().PathSpinBoat = s
	repeat
		task.wait()
		spawn(function()
			TeleportSeaEvents(s)
		end)
		if s:FindFirstChildWhichIsA("Humanoid") then
			if Settings["Use Dragonstorm For Sea Event"] then
				if Settings["Auto Change Dragonstorm With Skull Guitar"] then
					if not NameWeapon("Gun") or NameWeapon("Gun") ~= "Dragonstorm" then
						game:GetService("ReplicatedStorage").Remotes.CommF_
							:InvokeServer(unpack({ [1] = "LoadItem", [2] = "Dragonstorm" }))
					end
				end
				equiptool(NameWeapon("Gun"))
				SpamGunDragonStorm(s.HumanoidRootPart)
				if t:DistanceFromCharacter(s.HumanoidRootPart.Position) < 400 then
					UseSkillGun()
				end
			elseif Settings["Use Click M1 Fruit For Sea Event"] then
				equiptool(NameWeapon("Blox Fruit"))
				local g = NameWeapon("Blox Fruit")
				if t.Character:FindFirstChild(g) and (t.Character[g]:FindFirstChild("LeftClickRemote")) then
					getgenv().UseFruitM1(s)
				end
			else
				UsedualFlock()
				ClickM1(s, true)
			end
		else
			local g = s:FindFirstChild("HumanoidRootPart") or (s:FindFirstChild("Engine"))
			if s.Name == "SeaBeast1" then
				getgenv().PathSeaBeast = s
				getgenv().AimPos = CFrame.new(g.Position.X, 40, g.Position.Z)
			else
				getgenv().AimPos = CFrame.new(
					t.Character.HumanoidRootPart.Position.X,
					-58,
					t.Character.HumanoidRootPart.Position.Z
				)
			end
			if Settings["Use Dragonstorm For Sea Event"] and s.Name ~= "SeaBeast1" then
				if Settings["Auto Change Dragonstorm With Skull Guitar"] then
					if not NameWeapon("Gun") or NameWeapon("Gun") ~= "Dragonstorm" then
						game:GetService("ReplicatedStorage").Remotes.CommF_
							:InvokeServer(unpack({ [1] = "LoadItem", [2] = "Dragonstorm" }))
					end
				end
				equiptool(NameWeapon("Gun"))
				SpamGunDragonStorm(g)
				if t:DistanceFromCharacter(g.Position) < 400 then
					UseSkillGun()
				end
			elseif Settings["Use Click M1 Skull Guitar For Sea Event"] then
				if Settings["Auto Change Dragonstorm With Skull Guitar"] then
					if not NameWeapon("Gun") or NameWeapon("Gun") ~= "Skull Guitar" then
						game:GetService("ReplicatedStorage").Remotes.CommF_
							:InvokeServer(unpack({ [1] = "LoadItem", [2] = "Skull Guitar" }))
					end
				end
				equiptool(NameWeapon("Gun"))
				SpamGunSkullGuitar(g)
				if t:DistanceFromCharacter(g.Position) < 400 then
					UseSkillGun()
				end
			elseif Settings["Use Click M1 Fruit For Sea Event"] then
				equiptool(NameWeapon("Blox Fruit"))
				local I = NameWeapon("Blox Fruit")
				if t.Character:FindFirstChild(I) and (t.Character[I]:FindFirstChild("LeftClickRemote")) then
					if s.Name == "SeaBeast1" then
						getgenv().UseFruitM1(s)
					else
						getgenv().UseFruitM1Boat(g.CFrame * CFrame.new(0, -35, 0))
					end
				end
			elseif t:DistanceFromCharacter(g.Position) < 400 then
				AutoUseSkillSeabeast()
			end
		end
	until not s
		or not s.Parent
		or not Settings["Auto Destroy IDK"]
		or s:FindFirstChild("Health") and s.Health.Value == 0
		or s:FindFirstChildWhichIsA("Humanoid") and s.Humanoid.Health == 0
	getgenv().DesIdk = false
end
end
getgenv().DesIdk = false
end

getgenv().SpeedTeleportTiki = 70

local s = LeviathanEventSection.CreateDropdown(
{
Title = "Select Owner Boat Find Leviathan",
List = DetectNamePlayer(),
Search = true,
Selected = false,
Default = Settings["Select Owner Boat Find Leviathan"] or nil,
},
function(g)
SaveSettings("Select Owner Boat Find Leviathan", g)
end
)

LeviathanEventSection.CreateButton({ Title = "Refresh Player" }, function()
s:GetNewList(DetectNamePlayer())
end)

function checkboatMulti()
local s, g, I, _ =
Settings["Select Owner Boat Find Leviathan"], next, game:GetService("Workspace").Boats:GetChildren()
local y
for P, P in g, I, _ do
y = (function() if P:IsA("Model") then return (function() if P:FindFirstChild("Owner") and tostring(P.Owner.Value) == s and P.Humanoid.Value > 0 then return P else return y end end)() else return y end end)()
end
if y then
I, g, s = next, y:GetChildren()
for _, _ in I, g, s do
	if _.Name == "Cannon" and not _.Seat:FindFirstChild("SeatWeld") then
		return _
	end
end
end
return false
end

LeviathanEventSection.CreateToggle(
{ Title = "Multi Find Leviathan", Desc = nil, Default = Settings["Multi Find Leviathan"] or false },
function(s)
if s then
	spawn(function()
		while Settings["Multi Find Leviathan"] and (task.wait(0.1)) do
			pcall(function()
				if Settings["Auto Destroy IDK"] and getgenv().DesIdk then
					return
				end
				local g = checkboatMulti()
				if g and not t.Character.Humanoid.Sit then
					toTarget(g.Seat.CFrame)
				elseif
					t.Character.Humanoid.Sit
					and (t.Character:FindFirstChild("HumanoidRootPart"))
					and (t.Character:FindFirstChild("HumanoidRootPart"):FindFirstChild("FloatForce"))
				then
					StopTween(); TweenManager.CancelCurrent()
				end
			end)
		end
	end)
end
SaveSettings("Multi Find Leviathan", s)
end
)

LeviathanEventSection.CreateToggle(
{ Title = "Auto Find Leviathan", Desc = nil, Default = Settings["Auto Find Leviathan"] or false },
function(s)
if s then
	spawn(function()
		while Settings["Auto Find Leviathan"] and (task.wait()) do
			local g, g = pcall(function()
				AutoFindLeviathan()
			end)
			if g then
				print(g)
			end
		end
	end)
end
SaveSettings("Auto Find Leviathan", s)
end
)

LeviathanEventSection.CreateToggle(
{ Title = "Auto Start Leviathan", Desc = nil, Default = Settings["Auto Start Leviathan"] or false },
function(s)
if s then
	spawn(function()
		while Settings["Auto Start Leviathan"] and (task.wait(2.5)) do
			local g, g = pcall(function()
				if game.workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
					local I
					for _, _ in pairs(game:GetService("Workspace").NPCs:GetChildren()) do
						I = (function() if _.Name == "Frozen Watcher" then return _ else return I end end)()
					end
					for _, _ in pairs(game:GetService("ReplicatedStorage").NPCs:GetChildren()) do
						I = (function() if _.Name == "Frozen Watcher" then return _ else return I end end)()
					end
					if I and t:DistanceFromCharacter(I.HumanoidRootPart.Position) < 8 then
						game.ReplicatedStorage.Remotes.CommF_:InvokeServer("OpenLeviathanGate")
					else
						toTarget(I.HumanoidRootPart.CFrame)
					end
				end
			end)
			if g then
				print(g)
			end
		end
	end)
end
SaveSettings("Auto Start Leviathan", s)
end
)

LeviathanEventSection.CreateToggle(
{ Title = "Auto Destroy IDK", Desc = nil, Default = Settings["Auto Destroy IDK"] or false },
function(s)
if s then
	spawn(function()
		while Settings["Auto Destroy IDK"] and (task.wait(0.1)) do
			local g, g = pcall(function()
				DestroyIDK()
			end)
			if g then
				print(g)
			end
		end
	end)
end
SaveSettings("Auto Destroy IDK", s)
end
)

LeviathanEventSection.CreateToggle(
{
Title = "Attack Multi Segments Leviathan",
Desc = "Please enable the damage counter so I can calculate the damage dealt to that segment.\10plz Turn on multi Segments first.",
Default = Settings["Attack Multi Segments Leviathan"] or false,
},
function(s)
if s and not Settings["Auto Attack Leviathan"] then
	A.CreateNoti({ Title = "Sus Hub", Desc = "Turn On Auto Attack Leviathan, plz", ShowTime = 5 })
end
SaveSettings("Attack Multi Segments Leviathan", s)
end
)

LeviathanEventSection.CreateSlider(
{
Title = "Value Damage Multi Segments",
Min = 0,
Max = 1000000,
Default = Settings["Value Damage Multi Segments"] or 30000,
Precise = true,
},
function(s)
SaveSettings("Value Damage Multi Segments", s)
end
)

function DetectLeviathan(s, g)
local I, _, y = next, s:GetChildren()
for P, P in I, _, y do
if P.Name == "Leviathan Tail" and (P:GetAttribute("HealthEnabled")) and P.Health.Value > 0 then
	return P
end
end
y, I, _ = next, s:GetChildren()
for P, P in y, I, _ do
if P.Name == "Leviathan" and not P:GetAttribute("Armored") and P.Health.Value > 0 then
	return P
end
end
if g then
_, I, y = next, s:GetChildren()
for s, s in _, I, y do
	if s.Name == "Leviathan Segment" and s:GetAttribute("SegmentId") == g and s.Health.Value > 0 then
		return s
	end
end
end
end

function MultiSegmentLeviathan(s, g)
if g then
local I, _, y, P = Settings["Value Damage Multi Segments"] or 30000, next, s:GetChildren()
for s, s in _, y, P do
	if
		s.Name == "Leviathan Segment"
		and s:GetAttribute("SegmentId") == g
		and s.Health.Value > 0
		and (not s:FindFirstChild("Tinhdamage") or s:FindFirstChild("Tinhdamage") and s.Tinhdamage.Value < I)
	then
		return s
	end
end
end
end

getgenv().CFrameLeviathan = CFrame.new(0, 142, 0)

function AutoAttackLeviathan()
local s = MultiSegmentLeviathan(game.workspace.SeaBeasts, 2)
or (MultiSegmentLeviathan(game.workspace.SeaBeasts, 3))
or (MultiSegmentLeviathan(game.workspace.SeaBeasts, 4))
if Settings["Attack Multi Segments Leviathan"] then
local g = Settings["Value Damage Multi Segments"] or 30000
if s then
	repeat
		task.wait()
		if not s:FindFirstChild("Tinhdamage") then
			Instance.new("IntValue", s).Name = "Tinhdamage"
		end
		if s:FindFirstChild("Tinhdamage") and s.Tinhdamage.Value < g then
			if game:GetService("Players").LocalPlayer.PlayerGui.Main.DmgCounter.Visible and l then
				s.Tinhdamage.Value = s.Tinhdamage.Value + b
				X, l = b, false
				task.wait(0.1)
			end
		end
		if s.Name == "Leviathan" then
			getgenv().AimPos = s.Hitbox11.CFrame
			spawn(function()
				toTarget((CFrame.new(s.HumanoidRootPart.Position.X, 140, s.HumanoidRootPart.Position.Z)))
			end)
		else
			getgenv().AimPos = s.Hitbox11.CFrame
			spawn(function()
				toTarget((CFrame.new(s.HumanoidRootPart.Position.X, 142, s.HumanoidRootPart.Position.Z)))
			end)
		end
		if Settings["Use Click M1 Fruit Leviathan"] then
			equiptool(NameWeapon("Blox Fruit"))
			local b = NameWeapon("Blox Fruit")
			if t.Character:FindFirstChild(b) and (t.Character[b]:FindFirstChild("LeftClickRemote")) then
				getgenv().UseFruitM1(s, true)
			end
		elseif Settings["Use Click M1 Skull Guitar Leviathan"] then
			equiptool(NameWeapon("Gun"))
			SpamGunSkullGuitar(v.Hitbox11)
			if t:DistanceFromCharacter(v.Hitbox11.Position) < 400 then
				UseSkillGun()
			end
		elseif t:DistanceFromCharacter(s.RootPart.Position) < 400 then
			AutoUseSkillSeabeast()
		end
	until not s
		or not s.Parent
		or s.Health.Value == 0
		or not Settings["Auto Attack Leviathan"]
		or s:FindFirstChild("Tinhdamage") and s.Tinhdamage.Value >= g
	return
end
end
local b = DetectLeviathan(game.workspace.SeaBeasts, 2)
or (DetectLeviathan(game.workspace.SeaBeasts, 3))
or (DetectLeviathan(game.workspace.SeaBeasts, 4))
or (DetectLeviathan(game.workspace.SeaBeasts))
if b then
repeat
	task.wait()
	if b.Name == "Leviathan" then
		getgenv().AimPos = b.Hitbox11.CFrame
		spawn(function()
			toTarget((CFrame.new(b.HumanoidRootPart.Position.X, 140, b.HumanoidRootPart.Position.Z)))
		end)
	else
		getgenv().AimPos = b.Hitbox11.CFrame
		spawn(function()
			toTarget((CFrame.new(b.HumanoidRootPart.Position.X, 142, b.HumanoidRootPart.Position.Z)))
		end)
	end
	if Settings["Use Click M1 Fruit Leviathan"] then
		equiptool(NameWeapon("Blox Fruit"))
		local X = NameWeapon("Blox Fruit")
		if t.Character:FindFirstChild(X) and (t.Character[X]:FindFirstChild("LeftClickRemote")) then
			getgenv().UseFruitM1(b, true)
		end
	elseif Settings["Use Click M1 Skull Guitar Leviathan"] then
		equiptool(NameWeapon("Gun"))
		SpamGunSkullGuitar(b.Hitbox11)
		if t:DistanceFromCharacter(b.Hitbox11.Position) < 400 then
			UseSkillGun()
		end
	elseif t:DistanceFromCharacter(b.Hitbox11.Position) < 400 then
		AutoUseSkillSeabeast()
	end
until not b
	or not b.Parent
	or b.Health.Value == 0
	or not Settings["Auto Attack Leviathan"]
	or Settings["Attack Multi Segments Leviathan"] and s
end
end

local function b(s, X)
local g = s.PrimaryPart.CFrame
local l, I = g.Position, (g.LookVector * Vector3.new(1, 0, 1)).Unit
s = ((X - l) * Vector3.new(1, 0, 1)).Unit
l = I:Dot(s)
X, g = math.acos(math.clamp(l, -1, 1)), I:Cross(s)
I = math.deg(X)
return (function() if g.Y < 0 then return -I else return I end end)()
end

local function s(X, g)
local l = X.PrimaryPart.Position
local I = Vector3.new(g.X, l.Y, g.Z)
X:SetPrimaryPartCFrame((CFrame.lookAt(l, I)))
end

game:GetService("VirtualInputManager")

local X, g =
{
Vector3.new(7415.83251953125, 24.0008487701416, -6664.6826171875),
Vector3.new(-4703.16015625, 24.000019073486328, -7.822202682495117),
Vector3.new(-8762.3310546875, 23.99974822998047, -452.2586669921875),
Vector3.new(-15018.0634765625, 23.999053955078125, 199.0315399169922),
Vector3.new(-16065.728515625, 23.9991512298584, 421.8982238769531),
},
{
Vector3.new(7415.83251953125, 24.0008487701416, -6664.6826171875),
Vector3.new(1162.8353271484375, 24.00018882751465, -1825.8121337890625),
Vector3.new(2517.887451171875, 24.000118255615234, 5109.43115234375),
Vector3.new(5172.72607421875, 23.999813079833984, 3893.62451171875),
Vector3.new(5203.80908203125, 24.001039505004883, 2013.0904541015625),
}

playerModule = require(game.Players.LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule"))

function AutoMoveTo(l)
playerModule:GetClickToMoveController():MoveTo(l, false, false)
end

-- ===== [FIX] LÃI THUYá»N Tá»° Äá»NG (Tiki / Hydra) =====
-- Lá»i cÅ©: (1) cá»© lá»ch > 5 Äá» lÃ  ngáº¯t Throttle + snap gÃ³c => thuyá»n máº¥t ÄÃ , cÃ ng cháº¡y nhanh cÃ ng
-- bá» cháº­m; (2) bÃ¡n kÃ­nh tá»i Äiá»m chá» 10 stud nÃªn á» tá»c Äá» cao thuyá»n cháº¡y lá» Äiá»m, quay Äáº§u rá»i
-- cá»© láº·p láº¡i (Hydra cÃ²n wait(0.1) => lá» nhiá»u hÆ¡n); (3) gá»i NoclipBoat + spawn thread Má»I frame.
-- Má»i: xoay mÆ°á»£t, chá» ngáº¯t ga khi lá»ch > 70 Äá», bÃ¡n kÃ­nh tá»i Äiá»m theo tá»c Äá», noclip má»i 1 giÃ¢y.
function BoatTurnToward(boat, targetPos, alpha)
local cf = boat.PrimaryPart.CFrame
local goal = CFrame.lookAt(cf.Position, Vector3.new(targetPos.X, cf.Position.Y, targetPos.Z))
boat:SetPrimaryPartCFrame(cf:Lerp(goal, alpha))
end

function DriveBoatAlong(points)
local lastClip = 0
for _, point in ipairs(points) do
local lastDist = math.huge
while _G.autoDrive do
	task.wait()
	local boat = checkboatFind()
	if not boat then
		return
	end
	local part, seat = boat.PrimaryPart, boat.VehicleSeat
	local speed = Settings["Speed Boat Auto Drive"] or 300
	if seat.MaxSpeed ~= speed then
		seat.MaxSpeed = speed
	end
	if tick() - lastClip > 1 then
		lastClip = tick()
		NoclipBoat(boat)
	end
	local dist = Vector3.new(point.X - part.Position.X, 0, point.Z - part.Position.Z).Magnitude
	local arriveRadius = math.max(25, speed * 0.2)
	-- tá»i Äiá»m, hoáº·c ÄÃ£ cháº¡y lá» qua Äiá»m (khoáº£ng cÃ¡ch báº¯t Äáº§u tÄng láº¡i) => sang Äiá»m káº¿
	if dist < arriveRadius or (lastDist < arriveRadius * 3 and dist > lastDist + 2) then
		break
	end
	lastDist = dist
	local angle = math.abs(b(boat, point))
	if angle > 4 then
		BoatTurnToward(boat, point, angle > 30 and 0.25 or 0.1)
	end
	local throttle = angle > 70 and 0 or 1
	part.ThrottleFloat = throttle
	part.Throttle = throttle
end
end
local boat = checkboatFind()
if boat then
boat.PrimaryPart.ThrottleFloat = 0
boat.PrimaryPart.Throttle = 0
end
end

function DriveBoatToTiki()
DriveBoatAlong(X)
end

function DriveBoatToHydra()
DriveBoatAlong(g)
end

LeviathanEventSection.CreateToggle(
{ Title = "Auto Attack Leviathan", Desc = nil, Default = Settings["Auto Attack Leviathan"] or false },
function(b)
if b then
	spawn(function()
		while Settings["Auto Attack Leviathan"] and (wait(0.1)) do
			local X, X = pcall(function()
				AutoAttackLeviathan()
			end)
			if X then
				print(X)
			end
		end
	end)
end
SaveSettings("Auto Attack Leviathan", b)
end
)

LeviathanEventSection.CreateToggle(
{ Title = "Use Click M1 Fruit Leviathan", Desc = nil, Default = Settings["Use Click M1 Fruit Leviathan"] or false },
function(b)
SaveSettings("Use Click M1 Fruit Leviathan", b)
end
)

LeviathanEventSection.CreateToggle(
{
Title = "Use Click M1 Skull Guitar Leviathan",
Desc = nil,
Default = Settings["Use Click M1 Skull Guitar Leviathan"] or false,
},
function(b)
SaveSettings("Use Click M1 Skull Guitar Leviathan", b)
end
)

local b = LeviathanEventSection.CreateDropdown(
{
Title = "Select Owner Boat Beast Hunter Shoot Heart",
List = DetectNamePlayer(),
Search = true,
Selected = false,
Default = Settings["Select Owner Boat Beast Hunter"] or nil,
},
function(X)
SaveSettings("Select Owner Boat Beast Hunter", X)
end
)

LeviathanEventSection.CreateButton({ Title = "Refresh Player" }, function()
b:GetNewList(DetectNamePlayer())
end)

LeviathanEventSection.CreateToggle(
{ Title = "Use Your Boat Beast Hunter", Desc = nil, Default = Settings["Use Your Boat Beast Hunter"] or false },
function(b)
SaveSettings("Use Your Boat Beast Hunter", b)
end
)

function checkboatBeastHunter()
local b = Settings["Select Owner Boat Beast Hunter"]
b = (function() if Settings["Use Your Boat Beast Hunter"] then return t.Name else return b end end)()
local X, g, l = next, game:GetService("Workspace").Boats:GetChildren()
for I, I in X, g, l do
if I:IsA("Model") then
	if I:FindFirstChild("Owner") and tostring(I.Owner.Value) == b and I.Humanoid.Value > 0 then
		return I
	end
end
end
return false
end

function ShootHeartLeviathan()
if workspace.Map:FindFirstChild("FrozenHeart") then
if not workspace.Map.FrozenHeart.Inside:GetAttribute("Harpooned") then
	local b = checkboatBeastHunter()
	NoclipBoat(b)
	local X, g, l, I =
		game:service("TweenService"),
		CFrame.new(
			workspace.Map:FindFirstChild("FrozenHeart").Cube.Position.X,
			b.WorldPivot.Y,
			workspace.Map:FindFirstChild("FrozenHeart").Cube.Position.Z
		) * CFrame.new(0, 0, 300),
		CFrame.Angles,
		math.rad
	local I = g * l(0, 6.283185307179586, 0)
	if (I.Position - b.VehicleSeat.Position).Magnitude > 5 then
		if t.Character.Humanoid.SeatPart and t.Character.Humanoid.SeatPart.Name == "VehicleSeat" then
			l = TweenInfo.new((I.Position - b.VehicleSeat.Position).Magnitude / 150, Enum.EasingStyle.Quad)
			g = X:Create(b.VehicleSeat, l, { CFrame = I })
			g:Play()
			g.Completed:wait()
			wait(1)
			s(b, workspace.Map:FindFirstChild("FrozenHeart").Inside.Position)
		else
			toTarget(b.VehicleSeat.CFrame)
		end
	elseif t.Character.Humanoid.SeatPart and t.Character.Humanoid.SeatPart.Parent.Name == "Harpoon" then
		local s = {
			[1] = "FireHarpoon",
			[2] = 0.7853981633974483,
			[3] = 4.4342573293783646E-4,
			[4] = b.Harpoon,
			[5] = workspace:GetServerTimeNow(),
		}
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(s))
	else
		toTarget(b.Harpoon.Seat.CFrame)
	end
else
	A.CreateNoti({ Title = "Sus Hub", Desc = "Successfully Fire Shoot Heart Leviathan", ShowTime = 5 })
	wait(5)
end
end
end

LeviathanEventSection.CreateToggle(
{
Title = "Auto Fire Shoot Heart Leviathan",
Desc = nil,
Default = Settings["Auto Fire Shoot Heart Leviathan"] or false,
},
function(b)
if b then
	spawn(function()
		while Settings["Auto Fire Shoot Heart Leviathan"] and (task.wait(0.1)) do
			local s, s = pcall(function()
				ShootHeartLeviathan()
			end)
			if s then
				print(s)
			end
		end
	end)
end
SaveSettings("Auto Fire Shoot Heart Leviathan", b)
end
)

LeviathanEventSection.CreateToggle(
{ Title = "Teleport Frozen Dimension", Desc = nil, Default = Settings["Teleport Frozen Dimension"] or false },
function(b)
if b then
	spawn(function()
		while Settings["Teleport Frozen Dimension"] and (wait()) do
			pcall(function()
				if game.workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
					local s = DetectNpc("Frozen Watcher")
					if s then
						toTarget(s.HumanoidRootPart.CFrame)
						return
					end
				end
			end)
		end
	end)
end
SaveSettings("Teleport Frozen Dimension", b)
end
)

LeviathanEventSection.CreateToggle(
{
Title = "Tween Boat To Frozen Dimension",
Desc = nil,
Default = Settings["Tween Boat To Frozen Dimension"] or false,
},
function(b)
if b then
	spawn(function()
		while Settings["Tween Boat To Frozen Dimension"] and (wait()) do
			pcall(function()
				if game.workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
					AllNPCS = {}
					for s, s in pairs(game:GetService("Workspace").NPCs:GetChildren()) do
						table.insert(AllNPCS, s)
					end
					for s, s in pairs(game:GetService("ReplicatedStorage").NPCs:GetChildren()) do
						table.insert(AllNPCS, s)
					end
					for s, X in pairs(AllNPCS) do
						if X.Name == "Frozen Watcher" then
							s = checkboatFind()
							repeat
								task.wait()
								local g = CFrame.new(
									X.HumanoidRootPart.Position.X,
									s.VehicleSeat.Position.Y,
									X.HumanoidRootPart.Position.Z
								)
								manageTween(s.VehicleSeat, g, 350, "TweenBoatToFrozen")
								NoclipBoat(s)
							until game:GetService("Workspace").NPCs:FindFirstChild("Frozen Watcher")
								or not Settings["Tween Boat To Frozen Dimension"]
							if getgenv().TweenBoatToFrozen then
								getgenv().TweenBoatToFrozen:Pause()
								getgenv().TweenBoatToFrozen:Cancel()
							end
						end
					end
				end
			end)
		end
	end)
end
SaveSettings("Tween Boat To Frozen Dimension", b)
end
)

LeviathanEventSection.CreateSlider(
{
Title = "Speed Boat Auto Drive",
Min = 0,
Max = 500,
Default = Settings["Speed Boat Auto Drive"] or 300,
Precise = true,
},
function(b)
SaveSettings("Speed Boat Auto Drive", b)
end
)

LeviathanEventSection.CreateToggle(
{ Title = "Drive Boat To Tiki", Desc = nil, Default = Settings["Drive Boat To Tiki"] or false },
function(b)
_G.autoDrive = b
if b then
	spawn(function()
		local s, X = pcall(DriveBoatToTiki)
		if not s then
			warn("L\225\187\151i khi ch\225\186\161y DriveBoatToTiki:", X)
		end
	end)
end
SaveSettings("Drive Boat To Tiki", b)
end
)

LeviathanEventSection.CreateToggle(
{ Title = "Drive Boat To Hydra", Desc = nil, Default = Settings["Drive Boat To Hydra"] or false },
function(b)
_G.autoDrive = b
if b then
	spawn(function()
		local s, X = pcall(DriveBoatToHydra)
		if not s then
			warn("L\225\187\151i khi ch\225\186\161y DriveBoatToHydra:", X)
		end
	end)
end
SaveSettings("Drive Boat To Hydra", b)
end
)

BoatSettingSection = SeaEventTab.CreateSection("Boat Setting")

local b = table.find({ Enum.Platform.IOS, Enum.Platform.Android }, game:GetService("UserInputService"):GetPlatform())

FLYING = false

QEfly = true

iyflyspeed = 1

function getRoot(s)
return s:FindFirstChild("HumanoidRootPart") or (s:FindFirstChild("Torso")) or (s:FindFirstChild("UpperTorso"))
end

function sFLY(s)
repeat
wait()
until t and t.Character and (getRoot(t.Character)) and (t.Character:FindFirstChildOfClass("Humanoid"))
repeat
wait()
until IYMouse
if flyKeyDown or flyKeyUp then
flyKeyDown:Disconnect()
flyKeyUp:Disconnect()
end
local X, g, l, I =
getRoot(t.Character),
{ F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0 },
{ F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0 },
0
local function _()
FLYING = true
local y = Instance.new("BodyVelocity")
y.Parent = X
y.velocity = Vector3.new(0, 0, 0)
y.maxForce = Vector3.new(9000000000, 9000000000, 9000000000)
task.spawn(function()
	repeat
		wait()
		if not s and (S.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")) then
			S.LocalPlayer.Character:FindFirstChildOfClass("Humanoid").PlatformStand = true
		end
		if g.L + g.R ~= 0 or g.F + g.B ~= 0 or g.Q + g.E ~= 0 then
			I = 50
		else
			if not (g.L + g.R ~= 0 or g.F + g.B ~= 0 or g.Q + g.E ~= 0) and I ~= 0 then
				I = 0
			end
		end
		if g.L + g.R ~= 0 or g.F + g.B ~= 0 or g.Q + g.E ~= 0 then
			y.velocity = (
				workspace.CurrentCamera.CoordinateFrame.lookVector * (g.F + g.B)
				+ (
					workspace.CurrentCamera.CoordinateFrame
						* CFrame.new(g.L + g.R, (g.F + g.B + g.Q + g.E) * 0.2, 0).p
					- workspace.CurrentCamera.CoordinateFrame.p
				)
			) * I
			l = { F = g.F, B = g.B, L = g.L, R = g.R }
		elseif g.L + g.R == 0 and g.F + g.B == 0 and g.Q + g.E == 0 and I ~= 0 then
			y.velocity = (
				workspace.CurrentCamera.CoordinateFrame.lookVector * (l.F + l.B)
				+ (
					workspace.CurrentCamera.CoordinateFrame
						* CFrame.new(l.L + l.R, (l.F + l.B + g.Q + g.E) * 0.2, 0).p
					- workspace.CurrentCamera.CoordinateFrame.p
				)
			) * I
		else
			y.velocity = Vector3.new(0, 0, 0)
		end
	until not FLYING
	g, l, I = { F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0 }, { F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0 }, 0
	y:Destroy()
	if S.LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
		S.LocalPlayer.Character:FindFirstChildOfClass("Humanoid").PlatformStand = false
	end
end)
end
flyKeyDown = IYMouse.KeyDown:Connect(function(X)
if X:lower() == "w" then
	g.F = s and vehicleflyspeed or iyflyspeed
elseif X:lower() == "s" then
	g.B = -(s and vehicleflyspeed or iyflyspeed)
elseif X:lower() == "a" then
	g.L = -(s and vehicleflyspeed or iyflyspeed)
elseif X:lower() == "d" then
	g.R = s and vehicleflyspeed or iyflyspeed
elseif QEfly and X:lower() == "e" then
	g.Q = (s and vehicleflyspeed or iyflyspeed) * 2
elseif QEfly and X:lower() == "q" then
	g.E = -(s and vehicleflyspeed or iyflyspeed) * 2
end
pcall(function()
	workspace.CurrentCamera.CameraType = Enum.CameraType.Track
end)
end)
flyKeyUp = IYMouse.KeyUp:Connect(function(s)
if s:lower() == "w" then
	g.F = 0
elseif s:lower() == "s" then
	g.B = 0
elseif s:lower() == "a" then
	g.L = 0
elseif s:lower() == "d" then
	g.R = 0
elseif s:lower() == "e" then
	g.Q = 0
elseif s:lower() == "q" then
	g.E = 0
end
end)
_()
end

function randomStringfly()
local s = {}
for X = 1, math.random(10, 20) do
s[X] = string.char(math.random(32, 126))
end
return table.concat(s)
end

function NOFLY()
FLYING = false
if game.Players.LocalPlayer.PlayerGui:FindFirstChild("ScreenGuiFly") then
game.Players.LocalPlayer.PlayerGui.ScreenGuiFly:Destroy()
end
if flyKeyDown or flyKeyUp then
flyKeyDown:Disconnect()
flyKeyUp:Disconnect()
end
if S.LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
S.LocalPlayer.Character:FindFirstChildOfClass("Humanoid").PlatformStand = false
end
pcall(function()
workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
end)
end

local s, X = randomStringfly(), randomStringfly()

local g, l

local function S(I)
pcall(function()
FLYING = false
game.Players.LocalPlayer.PlayerGui.ScreenGuiFly:Destroy()
local _ = getRoot(I.Character)
_:FindFirstChild(s):Destroy()
_:FindFirstChild(X):Destroy()
I.Character:FindFirstChildWhichIsA("Humanoid").PlatformStand = false
g:Disconnect()
l:Disconnect()
end)
end

local function X(I, _)
S(I)
FLYING = true
local y, P, Y, H, Z, C, J =
getRoot(I.Character),
workspace.CurrentCamera,
Vector3.new(),
Vector3.new(0, 0, 0),
Vector3.new(9000000000, 9000000000, 9000000000),
require(I.PlayerScripts:WaitForChild("PlayerModule"):WaitForChild("ControlModule")),
Instance.new("BodyVelocity")
J.Name = s
J.Parent = y
J.MaxForce = H
J.Velocity = H
g = I.CharacterAdded:Connect(function()
local g = Instance.new("BodyVelocity")
g.Name = s
g.Parent = y
g.MaxForce = H
g.Velocity = H
end)
local g, H, J = Instance.new("ScreenGui"), Instance.new("TextButton"), Instance.new("TextButton")
g.Name = "ScreenGuiFly"
g.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
g.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
g.ResetOnSpawn = false
H.Name = "FlyUp"
H.Parent = g
H.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
H.BackgroundTransparency = 1
H.BorderColor3 = Color3.fromRGB(0, 0, 0)
H.BorderSizePixel = 0
H.Position = UDim2.new(0.158661261, 0, 0.82663101, 0)
H.Size = UDim2.new(0.0538219661, 0, 0.0765434727, 0)
H.Font = Enum.Font.SourceSans
H.Text = "\226\134\145"
H.TextColor3 = Color3.fromRGB(0, 0, 0)
H.TextScaled = true
H.TextSize = 14
H.TextWrapped = true
J.Name = "FlyDown"
J.Parent = g
J.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
J.BackgroundTransparency = 1
J.BorderColor3 = Color3.fromRGB(0, 0, 0)
J.BorderSizePixel = 0
J.Position = UDim2.new(0.158661261, 0, 0.922887683, 0)
J.Size = UDim2.new(0.0538219661, 0, 0.0765434727, 0)
J.Font = Enum.Font.SourceSans
J.Text = "\226\134\147"
J.TextColor3 = Color3.fromRGB(0, 0, 0)
J.TextScaled = true
J.TextSize = 14
J.TextWrapped = true
l = game:GetService("RunService").RenderStepped:Connect(function()
y = getRoot(I.Character)
P = workspace.CurrentCamera
if I.Character:FindFirstChildWhichIsA("Humanoid") and y and (y:FindFirstChild(s)) then
	local g, l = I.Character:FindFirstChildWhichIsA("Humanoid"), y:FindFirstChild(s)
	l.MaxForce = Z
	if not _ then
		g.PlatformStand = true
	end
	l.Velocity = Y
	g = C:GetMoveVector()
	if g.X > 0 then
		l.Velocity = l.Velocity + P.CFrame.RightVector * (g.X * ((_ and vehicleflyspeed or iyflyspeed) * 50))
	end
	if g.X < 0 then
		l.Velocity = l.Velocity + P.CFrame.RightVector * (g.X * ((_ and vehicleflyspeed or iyflyspeed) * 50))
	end
	if g.Z > 0 then
		l.Velocity = l.Velocity - P.CFrame.LookVector * (g.Z * ((_ and vehicleflyspeed or iyflyspeed) * 50))
	end
	if g.Z < 0 then
		l.Velocity = l.Velocity - P.CFrame.LookVector * (g.Z * ((_ and vehicleflyspeed or iyflyspeed) * 50))
	end
	J.MouseButton1Click:Connect(function()
		l.Velocity = Vector3.new(0, -20, 0)
	end)
	H.MouseButton1Click:Connect(function()
		l.Velocity = Vector3.new(0, 20, 0)
	end)
end
end)
end

BoatSettingSection.CreateToggle({ Title = "Fly Boat", Desc = nil, Default = Settings["Fly Boat"] or false }, function(s)
if s then
spawn(function()
	-- [FIX FLY BOAT v2] Truc tiep dieu khien CFrame thay vi BodyVelocity
	-- BodyVelocity bi he thong buoyancy cua thuyen ghi de -> khong bay len duoc
	-- Cach nay chac chan hoat dong tren moi executor
	local _lastT = tick()
	while Settings["Fly Boat"] and task.wait(0.03) do
		pcall(function()
			local char = t.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hum and hum.Sit and hum.SeatPart then
				local seat = hum.SeatPart
				local spd = tonumber(getgenv().vehicleflyspeed) or 3
				local now = tick()
				local dt = math.clamp(now - _lastT, 0, 0.1)
				_lastT = now
				-- spd = 3 -> ~180 studs/s; spd = 5 -> ~300 studs/s; spd = 8 -> ~480 studs/s
				local lift = spd * 60 * dt
				seat.CFrame = seat.CFrame + Vector3.new(0, lift, 0)
				seat.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			else
				_lastT = tick()
			end
		end)
	end
end)
end
SaveSettings("Fly Boat", s)
end)

R = Settings["Value Speed Fly Boat"]

getgenv().vehicleflyspeed = tonumber(Settings["Value Speed Fly Boat"]) or 3

BoatSettingSection.CreateSlider(
{ Title = "Value Speed Boat", Min = 0, Max = 500, Default = Settings["Value Speed Boat"] or 200, Precise = true },
function(b)
SaveSettings("Value Speed Boat", b)
end
)

BoatSettingSection.CreateSlider(
{
Title = "Value Speed Tween Boat",
Min = 50,
Max = 2000,
Default = tonumber(Settings["Value Speed Tween Boat"]) or 350,
Precise = true,
},
function(b)
SaveSettings("Value Speed Tween Boat", b)
local s = getgenv().TweenBoat
if s and s.Speed then
s.Speed = math.max(tonumber(b) or 350, 1)
end
-- [FIX] Cap phai update theo, neu khong thuyen van bi chan o gia tri cu
local _bs = getgenv().BoatSpeed
if _bs and type(_bs) == "table" then
_bs.cap = math.max(_bs.cap, math.max(tonumber(b) or 350, 1))
end
end
)

BoatSettingSection.CreateSlider(
{
Title = "Value Speed Fly Boat",
Min = 0,
Max = 10,
Default = Settings["Value Speed Fly Boat"] or 3,
Precise = true,
},
function(b)
SaveSettings("Value Speed Fly Boat", b)
getgenv().vehicleflyspeed = tonumber(b) or 3
end
)

function checkSpeedboat()
local b, s = tonumber(Settings["Value Speed Boat"]) or 200, checkboat()
if s then
local X = s:FindFirstChild("VehicleSeat")
if X and X.MaxSpeed + 1 < b then
	return s
end
end
return false
end

function ChangeSpeedBoat()
local b, s = tonumber(Settings["Value Speed Boat"]) or 200, checkSpeedboat()
if s then
s.VehicleSeat.MaxSpeed = b
end
end

BoatSettingSection.CreateToggle(
{ Title = "Change Speed Boat", Desc = nil, Default = Settings["Change Speed Boat"] or false },
function(b)
if b then
	spawn(function()
		while Settings["Change Speed Boat"] and (task.wait(0.3)) do
			local s, X = pcall(ChangeSpeedBoat)
			if not s then
				WarnOnce("ChangeSpeedBoat", "Change Speed Boat loi: " .. tostring(X))
			end
		end
	end)
end
SaveSettings("Change Speed Boat", b)
end
)

RaceMain = Main.CreatePage({ Page_Name = "Upgrade Race", Page_Title = "Upgrade Race Tab" })

RaceDracoSection = RaceMain.CreateSection("Race Draco")

function DetectGearUp(b)
local s = require(game:GetService("Players").LocalPlayer.PlayerGui.TempleGui.LocalScriptTemple.Buttons)
b = b or (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TempleClock", "Check"))
if type(b) ~= "table" then
return
end
local X, g = b.HadPoint == true, b.RaceLevel >= 2
s.Gear1.GearType = "Default"
s.Gear4.GearType = "Default"
s.Gear5.GearType = "Default"
s.Gear2.GearType = "Alpha"
s.Gear2.CanSelect = false
s.Gear3.CanSelect = false
s.Gear2.GearType = b.RaceDetails.Gears[1] == "A" and "Alpha" or b.RaceDetails.Gears[1] == "B" and "Omega" or "Blank"
s.Gear3.GearType = b.RaceDetails.Gears[2] == "A" and "Alpha" or b.RaceDetails.Gears[2] == "B" and "Omega" or "Blank"
s.Gear4.GearType = b.RaceDetails.Gears[3] == "A" and "Alpha" or b.RaceDetails.Gears[3] == "B" and "Omega" or "Blank"
s.Gear2.Unlocked = (function() if b.RaceDetails.A + b.RaceDetails.B >= 0 then return g else return false end end)()
s.Gear3.Unlocked = (function() if b.RaceDetails.A + b.RaceDetails.B >= 1 then return g else return false end end)()
s.Gear4.Unlocked = (function() if b.RaceDetails.A + b.RaceDetails.B >= 2 then return g else return false end end)()
s.Gear5.CanSelect = false
s.Gear5.Unlocked = false
if b.RaceDetails.C >= 1 then
s.Gear5.Unlocked = true
end
s.Gear1.Unlocked = true
if not g then
s.Gear1.CanSelect = true
s.Gear1.GearType = "Blank"
X = true
else
s.Gear1.CanSelect = false
s.Gear1.GearType = "Default"
end
if not X then
s.Gear2.CanSelect = false
s.Gear3.CanSelect = false
s.Gear4.CanSelect = false
else
s.Gear2.CanSelect = (function() if b.RaceDetails.A + b.RaceDetails.B == 0 then return g else return false end end)()
s.Gear3.CanSelect = (function() if b.RaceDetails.A + b.RaceDetails.B == 1 then return g else return false end end)()
s.Gear4.CanSelect = (function() if b.RaceDetails.A + b.RaceDetails.B >= 2 then return g else return false end end)()
if b.RaceDetails.A + b.RaceDetails.B >= 3 then
	s.Gear2.CanSelect = true
	s.Gear3.CanSelect = true
	s.Gear4.CanSelect = true
	if s.Gear2.GearType == "Alpha" and s.Gear3.GearType == "Alpha" and s.Gear4.GearType == "Omega" then
		s.Gear4.CanSelect = false
	elseif s.Gear2.GearType == "Omega" and s.Gear3.GearType == "Omega" and s.Gear4.GearType == "Alpha" then
		s.Gear4.CanSelect = false
	elseif s.Gear2.GearType == "Alpha" and s.Gear3.GearType == "Omega" and s.Gear4.GearType == "Omega" then
		s.Gear4.CanSelect = false
		s.Gear2.CanSelect = false
	elseif s.Gear2.GearType == "Omega" and s.Gear3.GearType == "Alpha" and s.Gear4.GearType == "Omega" then
		s.Gear4.CanSelect = false
		s.Gear3.CanSelect = false
	elseif s.Gear2.GearType == "Omega" and s.Gear3.GearType == "Alpha" and s.Gear4.GearType == "Alpha" then
		s.Gear4.CanSelect = false
		s.Gear2.CanSelect = false
	elseif s.Gear2.GearType == "Alpha" and s.Gear3.GearType == "Omega" and s.Gear4.GearType == "Alpha" then
		s.Gear4.CanSelect = false
		s.Gear3.CanSelect = false
	end
end
end
for X = 1, 5 do
b = s["Gear" .. X]
if b and b.CanSelect then
	return "Gear" .. X
end
end
end

function ChooseGearV4()
local b = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TempleClock", "Check")
if not b or not b.HadPoint then
return
end
local s = DetectGearUp(b)
if not s then
return
end
b = Settings["Select Gear V4"] == "Alpha" and "Alpha" or "Omega"
game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TempleClock", "SpendPoint", s, b)
local X = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TempleClock", "Check")
if X and X.HadPoint and DetectGearUp(X) == s then
game.ReplicatedStorage.Remotes.CommF_:InvokeServer(
	"TempleClock",
	"SpendPoint",
	s,
	b == "Alpha" and "Omega" or "Alpha"
)
end
end

function DetectFireFlower()
local flowers = workspace:FindFirstChild("FireFlowers")
if not flowers then return nil end
local b, s, X = next, flowers:GetChildren()
for g, g in b, s, X do
if g:IsA("Model") then
	return g
end
end
end

local b = { "V2InProgress", "V3InProgress", "V2TurnInReady", "V3TurnInReady" }

function AutoUpgradeRaceDraco()
if game.Players.LocalPlayer.Data.Race.Value ~= "Draco" then
A.CreateNoti({ Title = "Sus Hub", Desc = "Change Race Draco plz", ShowTime = 5 })
wait(5)
return
elseif DetectItemPlr("Primordial Reign") then
A.CreateNoti({ Title = "Sus Hub", Desc = "Done V3 Draco", ShowTime = 5 })
wait(5)
return
end
local s = DetectNpc("Dragon Wizard")
    if not s or not s:FindFirstChild("HumanoidRootPart") then return end
if not getgenv().QuestDraco or getgenv().QuestDraco and not table.find(b, getgenv().QuestDraco.AvailableVQuest) then
if t:DistanceFromCharacter(s.HumanoidRootPart.Position) > 8 then
	toTarget(s.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
else
	getgenv().QuestDraco = game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]
		:InvokeServer({ NPC = "Dragon Wizard", Command = "Speak" })
	wait(1)
	if
		getgenv().QuestDraco and getgenv().QuestDraco.AvailableVQuest == "V2"
		or (getgenv().QuestDraco and getgenv().QuestDraco.AvailableVQuest == "V3")
	then
		game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]
			:InvokeServer({ NPC = "Dragon Wizard", Command = "Ascension", Action = "Begin" })
		getgenv().QuestDraco = game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]
			:InvokeServer({ NPC = "Dragon Wizard", Command = "Speak" })
	end
end
elseif getgenv().QuestDraco.AvailableVQuest == "V2TurnInReady" then
game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]
	:InvokeServer({ NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete" })
getgenv().QuestDraco = nil
elseif getgenv().QuestDraco.AvailableVQuest == "V3TurnInReady" then
game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]
	:InvokeServer({ NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete" })
getgenv().QuestDraco = nil
elseif getgenv().QuestDraco.AvailableVQuest == "V2InProgress" then
if not CheckCountItem("Fire Flower", 5) then
	local b = DetectFireFlower()
	if b then
		toTarget(b.PrimaryPart.CFrame)
		if t:DistanceFromCharacter(b.PrimaryPart.Position) < 8 then
			fireproximityprompt(b.ProximityPrompt, 1)
		end
	else
		local b = DetectMob("Forest Pirate")
		if not b then
			local X = DetectPartSpawnMob("Forest Pirate", true)
			if X then
				Instance.new("IntValue", X).Name = "Ignored"
				repeat
					wait()
					toTarget(X.CFrame * CFrame.new(0, 60, 0))
				until (X.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
					or (DetectMob("Forest Pirate"))
					or not Settings["Auto Upgrade Race V2-V3 Draco"]
					or (wait(1))
			else
				DeleteIgnoredMobSpawn()
			end
		else
			repeat
				task.wait()
				sizepart(b)
				BringMob(b)
				UsedualFlock()
				ClickM1(b)
				if Settings["Select Weapon"] == "Blox Fruit" then
					toTarget(b.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
				else
					toTarget(b.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
				end
			until not IsMobAlive(b) or not Settings["Auto Upgrade Race V2-V3 Draco"]
		end
	end
elseif t:DistanceFromCharacter(s.HumanoidRootPart.Position) > 8 then
	toTarget(s.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
else
	game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]
		:InvokeServer({ NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete" })
	getgenv().QuestDraco = nil
end
elseif getgenv().QuestDraco.AvailableVQuest == "V3InProgress" then
SaveSettings("V3InProgress", true)
if not getgenv().KilledTerroshark then
	local b, X = CheckNameBoss("Terrorshark"), checkboat()
	if not b then
		if not X then
			local g = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
			if (g.Position - t.Character.HumanoidRootPart.Position).Magnitude > 8 then
				toTarget(g)
			else
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
			end
		else
			local g = DecectPartRoughSea()
			if g then
				wait(1)
				V = (function() if V == 0 then return 7000 else return 0 end end)()
				Instance.new("IntValue", g).Name = "Ignored"
				wait(0.5)
			end
			getgenv().RoughSea = V
			g = CFrame.new(-32975.9921875, X.WorldPivot.Y, 25963.7109375)
				* CFrame.new(0, X.WorldPivot.Y, 0 + RoughSea)
			if not t.Character.Humanoid.Sit then
				toTarget(X.VehicleSeat.CFrame)
			else
				manageTween(X.VehicleSeat, g, 350, "TweenBoat")
			end
		end
	else
		repeat
			task.wait()
			TeleportSeaEvents(b)
			local X = b:FindFirstChild("HumanoidRootPart")
			getgenv().AimPos = CFrame.new(X.Position.X, 40, X.Position.Z)
			UsedualFlock()
			ClickM1(b, true)
		until not IsMobAlive(b) or not Settings["Auto Upgrade Race V2-V3 Draco"]
		getgenv().KilledTerroshark = true
	end
elseif t:DistanceFromCharacter(s.HumanoidRootPart.Position) > 8 then
	toTarget(s.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
else
	game:GetService("ReplicatedStorage").Modules.Net["RF/InteractDragonQuest"]
		:InvokeServer({ NPC = "Dragon Wizard", Command = "Ascension", Action = "Complete" })
	getgenv().QuestDraco = nil
	getgenv().KilledTerroshark = false
end
end
end

RaceDracoSection.CreateToggle(
{ Title = "Auto Upgrade Race V2-V3 Draco", Desc = nil, Default = Settings["Auto Upgrade Race V2-V3 Draco"] or false },
function(b)
if b then
	spawn(function()
		while Settings["Auto Upgrade Race V2-V3 Draco"] and (task.wait()) do
			local s, s = pcall(function()
				AutoUpgradeRaceDraco()
			end)
			if s then
				print(s)
			end
		end
	end)
end
SaveSettings("Auto Upgrade Race V2-V3 Draco", b)
end
)

function CheckRelicChuaDat(b)
for s, s in pairs(b:GetDescendants()) do
if s:IsA("ParticleEmitter") and s.Enabled then
	return true
end
end
end

function GetRelicChuaDat(b)
for s, X in next, b, nil do
if string.find(s, "RelicModel") and (CheckRelicChuaDat(X)) then
	return X, s
end
end
end

function GetRelicChuanbiDat(b)
for s, X in next, b, nil do
if
	string.find(s, "RelicModel")
	and (X.PrimaryPart:FindFirstChild("AlignPosition"))
	and (CheckRelicChuaDat(X))
then
	return X, s
end
end
end

function CheckModelTrialDraco()
local b = {}
v28 = workspace:WaitForChild("Map"):WaitForChild("DracoTrial")
local s = {
"Relic1",
"Relic2",
"Relic3",
"EndRelic1",
"EndRelic2",
"EndRelic3",
"Door1",
"Door2",
"Door3",
"Brazier1",
"Brazier2",
"Brazier3",
"Center",
"EndPlatform",
"TeleportOut",
}
for X, X in pairs(s) do
b[X] = v28:FindFirstChild(X, true)
end
local X, g, R = next, workspace._WorldOrigin:GetChildren()
for l, l in X, g, R do
if l:IsA("Model") and l.Name == "Relic" then
	s = l:FindFirstChildWhichIsA("MeshPart")
	if s.Color == Color3.fromRGB(132, 203, 0) then
		b.RelicModel1 = l
	end
	if s.Color == Color3.fromRGB(232, 106, 110) then
		b.RelicModel2 = l
	end
	if s.Color == Color3.fromRGB(191, 153, 0) then
		b.RelicModel3 = l
	end
end
end
return b
end

getgenv().StatusGearDraco = RaceDracoSection.CreateLabel({ Title = "Acient One Draco Status" })

ToggleAutoTrialDraco = RaceDracoSection.CreateToggle(
{ Title = "Auto Trial Draco", Desc = nil, Default = Settings["Auto Trial Draco"] or false },
function(b)
if b then
	spawn(function()
		while Settings["Auto Trial Draco"] and (task.wait(0.1)) do
			local s, s = pcall(function()
				if
					ImportedNearLocation("Trial of Flames", 3000)
				then
					if workspace.Map.DracoTrial.TrialDoor.DoorTouch:FindFirstChild("TouchInterest") then
						getgenv().DoneTrialDraco = true
						toTarget(workspace.Map.DracoTrial.TrialDoor.DoorTouch.CFrame)
						wait(2)
						return
					end
					if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
						local X = CheckModelTrialDraco()
						local g, R = GetRelicChuaDat(X)
						local l, S = GetRelicChuanbiDat(X)
						if l then
							local l = X["EndRelic" .. S:split("RelicModel")[2]]
							local S = l:FindFirstChildWhichIsA("ProximityPrompt", true)
							if t:DistanceFromCharacter(l.WorldPivot.Position) > 8 then
								toTarget(l.WorldPivot)
							else
								wait(2)
								fireproximityprompt(S)
								wait(2)
							end
						elseif g then
							local g = X["Relic" .. R:split("RelicModel")[2]]
							local X = g:FindFirstChildWhichIsA("ProximityPrompt", true)
							if t:DistanceFromCharacter(g.WorldPivot.Position) > 8 then
								toTarget(g.WorldPivot)
							else
								wait(2)
								fireproximityprompt(X)
								wait(2)
							end
						end
					else
						game.ReplicatedStorage.Remotes.DracoTrial:InvokeServer()
						wait(3)
					end
				else
					if getgenv().DoneTrialDraco then
						A.CreateNoti({ Title = "Sus Hub", Desc = "Done Trial", ShowTime = 5 })
						getgenv().DoneTrialDraco = false
						ToggleAutoTrialDraco:SetStage(false)
						return
					end
					if game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
						if workspace.Map.PrehistoricIsland:FindFirstChild("TrialTeleport") then
							toTarget(workspace.Map.PrehistoricIsland.TrialTeleport.CFrame)
						else
							local X = DetectNpc("Fossil Expert")
							if X then
								toTarget(X.HumanoidRootPart.CFrame)
								return
							end
						end
					else
						A.CreateNoti({
							Title = "Sus Hub",
							Desc = "Not have Prehistoric Island",
							ShowTime = 5,
						})
						wait(5)
					end
				end
			end)
			if s then
				print(s)
			end
		end
	end)
end
SaveSettings("Auto Trial Draco", b)
end
)

function DetectRockVolcano()
local b, s, X = next, workspace.Map.PrehistoricIsland.Core.VolcanoRocks:GetChildren()
local g, R = 1 / 0
for l, S in b, s, X do
if
	S.Name == "Rock"
	and (S:FindFirstChild("VFXLayer"))
	and (S.VFXLayer:FindFirstChild("Specs"))
	and S.VFXLayer.Specs.Enabled
then
	l = t:DistanceFromCharacter(S.WorldPivot.Position)
	if g > l then
		g, R = l, S
	end
end
end
return R
end

function AutoUseSkillFixLava(b)
b = Settings["Select Weapons Fix Lava"] or {}
local s, X, g, R, l =
b.Melee and (NameWeapon("Melee", true)) or false,
b.Sword and (NameWeapon("Sword", true)) or false,
b["Blox Fruit"] and (NameWeapon("Blox Fruit", true)) or false,
b.Gun and (NameWeapon("Gun", true)) or false,
game:GetService("Players").LocalPlayer.PlayerGui.Main.Skills
if s and not l:FindFirstChild(s.Name) then
equiptool(s.Name)
return
end
if X and not l:FindFirstChild(X.Name) then
equiptool(X.Name)
return
end
if g and not l:FindFirstChild(g.Name) then
equiptool(g.Name)
return
end
if R and not l:FindFirstChild(R.Name) then
equiptool(R.Name)
return
end
l = (function() if s and (CheckCDSkillTransformation(s, Settings["Select Skills " .. s.ToolTip])) then return (CheckCDSkillTransformation(s, Settings["Select Skills " .. s.ToolTip])) else return (function() if X and (CheckCDSkillTransformation(X, Settings["Select Skills " .. X.ToolTip])) then return (CheckCDSkillTransformation(X, Settings["Select Skills " .. X.ToolTip])) else return (function() if R and (CheckCDSkillTransformation(R, Settings["Select Skills " .. R.ToolTip])) then return (CheckCDSkillTransformation(R, Settings["Select Skills " .. R.ToolTip])) else return (function() if g and (CheckCDSkillTransformation(g, Settings["Select Skills " .. g.ToolTip])) then return (CheckCDSkillTransformation(g, Settings["Select Skills " .. g.ToolTip])) else return nil end end)() end end)() end end)() end end)()
if l then
X = l.Parent.Name
equiptool(X)
if t.Character:FindFirstChild(X) then
	game:GetService("VirtualInputManager"):SendKeyEvent(true, l.Name, false, game)
	if Settings["Use skill fast dont hold"] then
		task.wait(0.05)
	else
		local tool = t.Character and t.Character:FindFirstChildOfClass("Tool")
                local key = l.Name
                task.wait(tonumber(tool and Settings["Skill " .. key .. " " .. tool.ToolTip]) or 0.5)
	end
	game:GetService("VirtualInputManager"):SendKeyEvent(false, l.Name, false, game)
end
end
end

function DetectLava()
local b, s, X = next, workspace.Map.PrehistoricIsland:GetDescendants()
for g, g in b, s, X do
if g.Name == "TouchInterest" and g.Parent.Name ~= "TrialTeleport" then
	return true
end
end
end

function DetectGolem()
for b, b in ipairs(game.workspace.Enemies:GetChildren()) do
if
	b.Name == "Lava Golem"
	and (IsMobAlive(b))
	and t:DistanceFromCharacter(b.HumanoidRootPart.Position) <= 1500
then
	return b
end
end
end

function DeleteLava()
local b, s, X = next, workspace.Map.PrehistoricIsland.Core.InteriorLava:GetChildren()
for g, g in b, s, X do
g:Destroy()
end
end

function DetectPositionVolcano()
local b, s, X, g =
{ [1] = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull.Position },
next,
workspace.Map.PrehistoricIsland:GetDescendants()
for R, R in s, X, g do
if R:IsA("MeshPart") and R.MeshId == "rbxassetid://87519803677536" and math.floor(R.Position.Y) == 293 then
	b[2] = R.Position
end
if R:IsA("MeshPart") and R.MeshId == "rbxassetid://9664674474" and math.floor(R.Position.Y) == 234 then
	b[3] = R.Position
end
if R:IsA("MeshPart") and R.MeshId == "rbxassetid://14130842310" and math.floor(R.Position.Y) == 266 then
	b[4] = R.Position
end
if R:IsA("MeshPart") and R.MeshId == "rbxassetid://15672470777" and math.floor(R.Position.Y) == 86 then
	b[5] = R.Position
end
if R:IsA("MeshPart") and R.MeshId == "rbxassetid://5159878936" and math.floor(R.Position.Y) == 261 then
	b[6] = R.Position
end
if R:IsA("MeshPart") and R.MeshId == "rbxassetid://138849514693209" and math.floor(R.Position.Y) == 242 then
	b[7] = R.Position
end
if R:IsA("MeshPart") and R.MeshId == "rbxassetid://87519803677536" and math.floor(R.Position.Y) == 279 then
	b[8] = R.Position
end
end
return b
end

function CheckPosnearRock(b, s)
local X, g = 1 / 0
local R = 0
for l, S in next, b, nil do
local b = Vector3.new(S.X, 0, S.Z)
local I = (Vector3.new(s.Position.X, 0, s.Position.Z) - b).Magnitude
if X > I then
	X, g, R = I, S, l
end
end
return g, R
end

local b, s, X =
false,
1,
{
[273] = CFrame.new(40, 0, 0),
[286] = CFrame.new(40, 0, 0),
[246] = CFrame.new(0, -40, 0),
[486] = CFrame.new(40, 0, 0),
[364] = CFrame.new(40, 0, 0),
[682] = CFrame.new(0, 0, -40),
[490] = CFrame.new(0, 40, 0),
[691] = CFrame.new(40, 0, 0),
[502] = CFrame.new(-40, 0, 0),
[256] = CFrame.new(-40, 0, 0),
[290] = CFrame.new(0, 40, 0),
[427] = CFrame.new(0, 40, 0),
[692] = CFrame.new(0, 0, 40),
[316] = CFrame.new(0, 40, 0),
[481] = CFrame.new(0, 40, 0),
[594] = CFrame.new(0, 40, 0),
[649] = CFrame.new(40, 0, 0),
[285] = CFrame.new(0, -40, 0),
[250] = CFrame.new(0, 40, 0),
[454] = CFrame.new(-40, 0, 0),
}

function BuyGearDracoV4()
if string.find(CheckAcientOneDracoStatus(), "Can Buy Gear") then
game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeRace", "Buy", 2)
end
end

function FullyDraco()
if not Settings["Auto Turn On V4"] then
m:SetStage(true)
end
if not Settings["Auto Choose Gears"] and getgenv().ToggleAutoChooseGears then
getgenv().ToggleAutoChooseGears:SetStage(true)
end
if CheckAcientOneDracoStatus() == "Ready For Trial" then
if getgenv().WaitingjoinTrial then
	wait(5)
	getgenv().WaitingjoinTrial = false
end
if ImportedNearLocation("Trial of Flames", 3000) then
	if workspace.Map.DracoTrial.TrialDoor.DoorTouch:FindFirstChild("TouchInterest") then
		getgenv().DoneTrialDraco = true
		toTarget(workspace.Map.DracoTrial.TrialDoor.DoorTouch.CFrame)
		wait(2)
		return
	end
	if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
		local g = CheckModelTrialDraco()
		local R, m = GetRelicChuaDat(g)
		local l, S = GetRelicChuanbiDat(g)
		if l then
			local l = g["EndRelic" .. S:split("RelicModel")[2]]
			local S = l:FindFirstChildWhichIsA("ProximityPrompt", true)
			if t:DistanceFromCharacter(l.WorldPivot.Position) > 8 then
				toTarget(l.WorldPivot)
			else
				wait(2)
				fireproximityprompt(S)
				wait(2)
			end
		elseif R then
			local R = g["Relic" .. m:split("RelicModel")[2]]
			local g = R:FindFirstChildWhichIsA("ProximityPrompt", true)
			if t:DistanceFromCharacter(R.WorldPivot.Position) > 8 then
				toTarget(R.WorldPivot)
			else
				wait(2)
				fireproximityprompt(g)
				wait(2)
			end
		end
	else
		game.ReplicatedStorage.Remotes.DracoTrial:InvokeServer()
		wait(3)
	end
else
	if getgenv().DoneTrialDraco then
		wait(5)
		getgenv().DoneTrialDraco = false
		return
	end
	if not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
		getgenv().RespawnVolcano = true
		getgenv().turnoffnoclipBoatt = true
		if not CheckItemInventory("Volcanic Magnet") and not Settings["Ignore Craft Volcanic Magnet Draco"] then
			if getgenv().dacoMagnet then
				local g = tick()
				repeat
					wait()
				until tick() - g >= 5 or (game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland"))
				getgenv().dacoMagnet = false
				return
			end
			if not CheckCountItem("Scrap Metal", 10) then
				local g = { "Jungle Pirate", "Musketeer Pirate" }
				local R = DetectMob(g)
				if not R then
					if typeof(g) == "table" then
						if #N >= #g then
							N = {}
							return
						end
						local m = DetectPartSpawnMob(DetectNameTablePart(g))
						if m then
							table.insert(N, DetectNameTablePart(g))
							repeat
								wait()
								toTarget(m.CFrame * CFrame.new(0, 60, 0))
							until (m.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
								or (DetectMob(g))
								or not Settings["Fully Trial Draco"]
							wait(1)
						end
					end
				else
					repeat
						task.wait()
						sizepart(R)
						BringMob(R)
						UsedualFlock()
						ClickM1(R)
						if Settings["Select Weapon"] == "Blox Fruit" then
							toTarget(R.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
						else
							toTarget(R.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
						end
					until not IsMobAlive(R) or not Settings["Fully Trial Draco"]
				end
				return
			elseif not CheckCountItem("Blaze Ember", 15) then
				local g = workspace.NPCs:FindFirstChild("Dragon Hunter")
					or (game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Hunter"))
					or getgenv().DragonHunterFromManager() -- [FIX DRAGON] fallback nil-safe
				if not getgenv().QuestHunterDragon then
					-- [FIX DRAGON] Guard: NPC chua load (streaming) -> bo qua tick nay,
					-- khong de loi nil lam pcall nuot -> tween doi bay bi huy (giat lui).
					if not (g and g:FindFirstChild("HumanoidRootPart")) then
						return
					elseif t:DistanceFromCharacter(g.HumanoidRootPart.Position) > 8 then
						toTarget(g.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
					else
						-- [FIX DRAGON] Giu hover sat NPC trong luc cho quest (giu lastTPTime tuoi
						-- de TweenMonitor khong huy hold -> khong bi roi khoi cay than),
						-- va chi Check/RequestQuest toi da 1 lan/giay (het spam InvokeServer
						-- moi 0.1s -> server khong bi cham -> het canh bay bi giat lui).
						toTarget(g.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
						if tick() - (getgenv().LastDragonHunterRequest or 0) >= 1 then
							getgenv().LastDragonHunterRequest = tick()
							local DragonHunterRF = game:GetService("ReplicatedStorage")
								:WaitForChild("Modules")
								:WaitForChild("Net")
								:WaitForChild("RF/DragonHunter")
							local q = DragonHunterRF:InvokeServer(unpack({ [1] = { Context = "Check" } }))
							if q and q.Text then
								getgenv().QuestHunterDragon = q.Text
							else
								local ok, res = pcall(function()
									return DragonHunterRF:InvokeServer(unpack({ [1] = { Context = "RequestQuest" } }))
								end)
								if ok and type(res) == "table" and res.Text then
									getgenv().QuestHunterDragon = res.Text
								end
							end
						end
					end
				else
					local g = DetectEmberTemplate()
					if g then
						Instance.new("IntValue", g).Name = "Ignored"
						repeat
							wait()
							toTarget(g.Part.CFrame)
						until not g or not g.Parent
						return
					end
					if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
						local R = DetectMob("Hydra Enforcer")
						if not R then
							local m = DetectPartSpawnMob("Hydra Enforcer", true)
							if m then
								Instance.new("IntValue", m).Name = "Ignored"
								repeat
									wait()
									toTarget(m.CFrame * CFrame.new(0, 60, 0))
								until (m.Position - t.Character.HumanoidRootPart.Position).Magnitude
										<= 100
									or (DetectMob("Hydra Enforcer"))
									or not Settings["Fully Trial Draco"]
									or g
								wait(1)
							else
								DeleteIgnoredMobSpawn()
							end
						else
							repeat
								task.wait()
								sizepart(R)
								BringMob(R)
								UsedualFlock()
								ClickM1(R)
								if Settings["Select Weapon"] == "Blox Fruit" then
									toTarget(R.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
								else
									toTarget(R.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
								end
							until not IsMobAlive(R) or not Settings["Fully Trial Draco"] or g
						end
					elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
						local R = DetectMob("Venomous Assailant")
						if not R then
							local m = DetectPartSpawnMob("Venomous Assailant", true)
							if m then
								Instance.new("IntValue", m).Name = "Ignored"
								repeat
									wait()
									toTarget(m.CFrame * CFrame.new(0, 60, 0))
								until (m.Position - t.Character.HumanoidRootPart.Position).Magnitude
										<= 100
									or (DetectMob("Venomous Assailant"))
									or not Settings["Fully Trial Draco"]
									or g
								wait(1)
							else
								DeleteIgnoredMobSpawn()
							end
						else
							repeat
								task.wait()
								sizepart(R)
								BringMob(R)
								UsedualFlock()
								ClickM1(R)
								if Settings["Select Weapon"] == "Blox Fruit" then
									toTarget(R.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
								else
									toTarget(R.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
								end
							until not IsMobAlive(R) or not Settings["Fully Trial Draco"] or g
						end
					elseif string.find(getgenv().QuestHunterDragon, "trees") then
						local R, m = workspace.CurrentCamera, DetectTree()
						if m then
							Instance.new("IntValue", m).Name = "Ignored"
							local l = tick()
							repeat
								wait()
								local S = m.WorldPivot.Position
								if t:DistanceFromCharacter(S) < 50 then
									AutoAllSkill()
								end
								if m:FindFirstChild("Meshes/plant1_Icosphere", true) then
									toTarget(m.WorldPivot)
									getgenv().AimPos = m.WorldPivot
									G.Hit = CFrame.new(R.CFrame.Position, S)
									G.Target = m
								else
									local S, I =
										(m.WorldPivot * CFrame.new(5, -20, 0)).Position,
										(m.WorldPivot * CFrame.new(0, -20, 0)).Position
									toTarget(CFrame.new(S))
									getgenv().AimPos = CFrame.new(I)
									G.Hit = CFrame.new(R.CFrame.Position, I)
									G.Target = m
								end
							until not m
								or not m.Parent
								or not Settings["Fully Trial Draco"]
								or g
								or (m:GetAttribute("AlreadyDestroyedClient"))
								or tick() - l >= 15
						end
					end
				end
				return
			end
			if CheckCountItem("Scrap Metal", 10) and (CheckCountItem("Blaze Ember", 15)) then
				game:GetService("ReplicatedStorage").Modules.Net
					:FindFirstChild("RF/Craft")
					:InvokeServer(unpack({ [1] = "Craft", [2] = "Volcanic Magnet", [3] = 1, [4] = {} }))
				wait(2)
			end
		else
			getgenv().dacoMagnet = true
			if
				not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
				and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
				and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
			then
				local g = checkboat()
				if not g or g and t:DistanceFromCharacter(g.VehicleSeat.Position) >= 4000 then
					local R = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
					if (R.Position - t.Character.HumanoidRootPart.Position).Magnitude > 8 then
						if (R.Position - t.Character.HumanoidRootPart.Position).Magnitude > 1000 then
							if
								not t:GetAttribute("CurrentLocation")
								or t:GetAttribute("CurrentLocation") ~= "Tiki Outpost"
							then
								if
									game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value
										== "Tiki"
									or game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value
										== "Tiki2"
								then
									t.Character.Humanoid.Health = 0
									return
								end
							end
						end
						toTarget(R)
					else
						game:GetService("ReplicatedStorage").Remotes.CommF_
							:InvokeServer("BuyBoat", "PirateBrigade")
						wait(3)
					end
				elseif t.Character.Humanoid.Sit then
					task.spawn(function()
						NoclipBoat(g)
					end)
					local R = CFrame.new(-118834.515625, g.WorldPivot.Y, -78.9505844116211)
						* CFrame.new(0, 0, 99999999)
					manageTween(g.VehicleSeat, R, 350, "TweenBoat")
				else
					if getgenv().TweenBoat then
						getgenv().TweenBoat:Pause()
						getgenv().TweenBoat:Cancel()
					end
					toTarget(g.VehicleSeat.CFrame)
				end
			end
		end
	else
		if getgenv().turnoffnoclipBoatt then
			getgenv().turnoffnoclipBoatt = false
			local g = checkboat()
			if g then
				TurnOffNoclipBoat(g)
			end
		end
		if getgenv().TweenBoat then
			getgenv().TweenBoat:Pause()
			getgenv().TweenBoat:Cancel()
		end
		if
			not t:GetAttribute("CurrentLocation")
			or t:GetAttribute("CurrentLocation") ~= "Prehistoric Island"
		then
			local g = DetectNpc("Fossil Expert")
			if g then
				toTarget(g.HumanoidRootPart.CFrame)
				return
			end
		end
		if workspace.Map.PrehistoricIsland:FindFirstChild("TrialRock", true).Transparency == 1 then
			getgenv().WaitingjoinTrial = true
			toTarget(workspace.Map.PrehistoricIsland.TrialTeleport.CFrame)
			return
		end
		if DetectLava() then
			local g, R, m = next, workspace.Map.PrehistoricIsland:GetDescendants()
			for l, l in g, R, m do
				if l.Name == "TouchInterest" and l.Parent.Name ~= "TrialTeleport" then
					l:Destroy()
				end
			end
		end
		if #workspace.Map.PrehistoricIsland.Core.InteriorLava:GetChildren() > 0 then
			DeleteLava()
		end
		if
			not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
			and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
		then
			if
				workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt")
				and (workspace.Map.PrehistoricIsland.Core.ActivationPrompt:FindFirstChild("ProximityPrompt"))
			then
				toTarget(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.CFrame)
				if
					t:DistanceFromCharacter(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.Position) < 8
				then
					fireproximityprompt(
						workspace.Map.PrehistoricIsland.Core.ActivationPrompt.ProximityPrompt,
						1
					)
					wait(3)
				end
				return
			elseif
				not workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt")
				and not workspace.Map.PrehistoricIsland.Core:FindFirstChild("FossilExpertSpawn")
			then
				local g = DetectNpc("Fossil Expert")
				if g then
					toTarget(g.HumanoidRootPart.CFrame)
					return
				end
			end
		else
			if b then
				local g = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull
				repeat
					task.wait()
					toTarget(g.Position, g.CFrame)
				until t:DistanceFromCharacter(g.Position) <= 200 or (DetectGolem()) or (DetectRockVolcano())
				b = false
				return
			end
			local g = DetectGolem()
			if g then
				repeat
					task.wait()
					toTarget(g.HumanoidRootPart.CFrame * CFrame.new(0, 20, 7))
					if
						Settings["Select Method Kill Golem"] == "Instant Kill [ Risk and can bug no die mob ]"
					then
						if t:DistanceFromCharacter(g.HumanoidRootPart.Position) < 50 then
							KillRaidEnemy()
						end
					else
						equiptool(NameWeapon(Settings["Select Weapon Kill Golem"] or "Melee"))
						getgenv().ClickM1Volcano(g)
					end
					if not getgenv().KillMobRaid and Settings["Kill Aura Only Raid And Volcano"] then
						getgenv().KillMobRaid = true
						local R = Settings["Time Delay Kill"] or 5
						g.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
						delay(R, function()
							getgenv().KillMobRaid = false
						end)
					end
				until not IsMobAlive(g)
					or not Settings["Fully Trial Draco"]
					or not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
					or not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
						and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
			end
			g = DetectRockVolcano()
			if g then
				if Settings["Fix Volcano Safe"] then
					local R = DetectPositionVolcano()
					local m, m = CheckPosnearRock(R, t.Character.HumanoidRootPart)
					if t:DistanceFromCharacter((CheckPosnearRock(R, g.WorldPivot))) >= 400 then
						s = m + 1
						if m >= 7 then
							s = 1
						end
						local m = R[s]
						toTarget(CFrame.new(m))
					else
						local R = X[math.floor(g.WorldPivot.Position.Y)]
						repeat
							task.wait()
							if t:DistanceFromCharacter((g.WorldPivot * R).Position) > 8 then
								toTarget(g.WorldPivot * R)
							end
							if t:DistanceFromCharacter(g.WorldPivot.Position) < 100 then
								AutoUseSkillFixLava()
							end
							getgenv().AimPos = g.WorldPivot
							local m = workspace.CurrentCamera
							G.Hit = g.WorldPivot
							G.Target = g
						until not g
							or not g.Parent
							or not Settings["Fully Trial Draco"]
							or not g.VFXLayer.Specs.Enabled
							or (DetectGolem())
							or not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
							or not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
								and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
						R = DetectGolem()
						if not R then
							b = true
						end
						wait(1)
					end
				else
					local R = X[math.floor(g.WorldPivot.Position.Y)]
					repeat
						task.wait()
						if t:DistanceFromCharacter((g.WorldPivot * R).Position) > 8 then
							toTarget(g.WorldPivot * R)
						end
						if t:DistanceFromCharacter(g.WorldPivot.Position) < 100 then
							AutoUseSkillFixLava()
						end
						getgenv().AimPos = g.WorldPivot
						local m = workspace.CurrentCamera
						G.Hit = g.WorldPivot
						G.Target = g
					until not g
						or not g.Parent
						or not Settings["Fully Trial Draco"]
						or not g.VFXLayer.Specs.Enabled
						or (DetectGolem())
						or not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
						or not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
							and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
					R = DetectGolem()
					if not R then
						b = true
					end
				end
			end
		end
	end
end
elseif string.find(CheckAcientOneDracoStatus(), "Can Buy Gear") then
BuyGearDracoV4()
else
local g = DetectMob(e)
if g then
	repeat
		task.wait()
		sizepart(g)
		BringMob(g)
		UsedualFlock()
		ClickM1(g)
		if Settings["Select Weapon"] == "Blox Fruit" then
			toTarget(g.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
		else
			toTarget(g.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
		end
	until not IsMobAlive(g) or not Settings["Fully Trial Draco"]
elseif typeof(e) == "table" then
	if #N >= #e then
		N = {}
		return
	end
	local g = DetectPartSpawnMob(DetectNameTablePart(e))
	if g then
		table.insert(N, DetectNameTablePart(e))
		repeat
			wait()
			toTarget(g.CFrame * CFrame.new(0, 60, 0))
		until (g.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
			or (DetectMob(e))
			or not Settings["Fully Trial Draco"]
		wait(1)
	end
else
	local g = DetectPartSpawnMob(e, true)
	if g then
		Instance.new("IntValue", g).Name = "Ignored"
		repeat
			wait()
			toTarget(g.CFrame * CFrame.new(0, 60, 0))
		until (g.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
			or (DetectMob(e))
			or not Settings["Fully Trial Draco"]
		wait(1)
	else
		DeleteIgnoredMobSpawn()
	end
end
end
end

RaceDracoSection.CreateToggle(
{
Title = "Fully Trial Draco",
Desc = "Auto Craft and Auto Find and Auto Attack and Fix\10 Auto Trial and auto Train Race and Buy Gear and Choose Gear",
Default = Settings["Fully Trial Draco"] or false,
},
function(g)
if g then
	spawn(function()
		while Settings["Fully Trial Draco"] and (task.wait(0.1)) do
			local R, R = pcall(function()
				FullyDraco()
			end)
			if R then
				print(R)
			end
		end
	end)
end
SaveSettings("Fully Trial Draco", g)
end
)

RaceDracoSection.CreateToggle(
{
Title = "Ignore Craft Volcanic Magnet [ Fully Draco ]",
Desc = nil,
Default = Settings["Ignore Craft Volcanic Magnet Draco"] or false,
},
function(g)
SaveSettings("Ignore Craft Volcanic Magnet Draco", g)
end
)

RaceDracoSection.CreateToggle(
{ Title = "Auto Buy Gear Draco", Desc = nil, Default = Settings["Auto Buy Gear Draco"] or false },
function(g)
if g then
	spawn(function()
		while Settings["Auto Buy Gear Draco"] and (wait(0.3)) do
			pcall(function()
				BuyGearDracoV4()
			end)
		end
	end)
end
SaveSettings("Auto Buy Gear Draco", g)
end
)

RaceDracoSection.CreateToggle(
{ Title = "Auto Finish Train Draco Quest", Desc = nil, Default = Settings["Auto Finish Train Draco Quest"] or false },
function(g)
if g then
	spawn(function()
		while Settings["Auto Finish Train Draco Quest"] and (wait(0.1)) do
			pcall(function()
				if string.find(CheckAcientOneDracoStatus(), "Can Buy Gear") then
					BuyGearDracoV4()
				else
					local R = DetectMob(e)
					if R then
						repeat
							task.wait()
							sizepart(R)
							BringMob(R)
							UsedualFlock()
							ClickM1(R)
							if Settings["Select Weapon"] == "Blox Fruit" then
								toTarget(R.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
							else
								toTarget(R.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
							end
						until not IsMobAlive(R) or not Settings["Auto Finish Train Draco Quest"]
					elseif typeof(e) == "table" then
						if #N >= #e then
							N = {}
							return
						end
						local R = DetectPartSpawnMob(DetectNameTablePart(e))
						if R then
							table.insert(N, DetectNameTablePart(e))
							repeat
								wait()
								toTarget(R.CFrame * CFrame.new(0, 60, 0))
							until (R.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
								or (DetectMob(e))
								or not Settings["Auto Finish Train Draco Quest"]
							wait(1)
						end
					else
						local R = DetectPartSpawnMob(e, true)
						if R then
							Instance.new("IntValue", R).Name = "Ignored"
							repeat
								wait()
								toTarget(R.CFrame * CFrame.new(0, 60, 0))
							until (R.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
								or (DetectMob(e))
								or not Settings["Auto Finish Train Draco Quest"]
							wait(1)
						else
							DeleteIgnoredMobSpawn()
						end
					end
				end
			end)
		end
	end)
end
SaveSettings("Auto Finish Train Draco Quest", g)
end
)

RaceNormalSection = RaceMain.CreateSection("Race Normal")

function AutoMinkV2()
local g = GetNearestChest()
if g then
local R
repeat
	task.wait()
	if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - g.Position).Magnitude <= 5 then
		if not R then
			R = (tick())
		elseif tick() - R >= 5 then
			Instance.new("IntValue", g).Name = "Ignored"
			wait(0.5)
		end
		game:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, game)
		wait()
		game:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, game)
		StopTween(); TweenManager.CancelCurrent()
	end
	toTarget(g.CFrame, true)
until not g
	or not g.Parent
	or not Settings["Auto Upgrade Race V2-V3"]
	or (g:GetAttribute("IsDisabled"))
	or (g:FindFirstChild("Ignored"))
	or not g:FindFirstChild("TouchInterest")
else
local g = PathFindChest()
if g then
	toTarget(g.Part.CFrame)
	if (g.Part.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100 or (GetNearestChest()) then
		Instance.new("IntValue", g).Name = "Ignored"
	end
else
	for g, g in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
		if g:FindFirstChild("Ignored") then
			g:FindFirstChild("Ignored"):Destroy()
		end
	end
end
end
end

function DetectSeabeast()
local g, R, m = next, game:GetService("Workspace").SeaBeasts:GetChildren()
for l, l in g, R, m do
if l.Name == "SeaBeast1" then
	local g, R = l.HealthBBG.Frame.TextLabel.Text:gsub("/%d+,%d+", ""), l.HealthBBG.Frame.TextLabel.Text
	if
		tonumber(
			(((function() if string.find(g, ",") then return (R:gsub("%d+,%d+/", "")) else return (R:gsub("%d+/", "")) end end)()):gsub(",", ""))
		) >= 90000
	then
		return l
	end
end
end
return false
end

function AutoFishV2()
local g, R = DetectSeabeast(), checkboat()
if not g then
if not R then
	local m = CFrame.new(-11.94833755493164, 10.293913841247559, 2957.010498046875)
	if (m.Position - t.Character.HumanoidRootPart.Position).Magnitude > 8 then
		toTarget(m)
	else
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
	end
else
	local m = CFrame.new(753.0653686523438, R.WorldPivot.Y, 6994.5146484375)
	if (R.VehicleSeat.Position - m.Position).Magnitude > 50 then
		R.VehicleSeat.CFrame = m
	elseif not t.Character.Humanoid.Sit then
		toTarget(R.VehicleSeat.CFrame)
	end
end
else
repeat
	task.wait()
	TeleportSeaEvents(g)
	local R = g:FindFirstChild("HumanoidRootPart")
	getgenv().AimPos = CFrame.new(R.Position.X, 40, R.Position.Z)
	if t:DistanceFromCharacter(R.Position) < 400 then
		AutoAllSkill()
	end
until not g or not g.Parent or g.Health.Value <= 0 or not Settings["Auto Upgrade Race V2-V3"]
end
end

function CheckRace()
local g, R =
game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "1"),
game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1")
if game.Players.LocalPlayer.Character:FindFirstChild("RaceTransformed") then
return " V4"
end
if g == -2 then
return " V3"
end
if R == -2 then
return " V2"
end
return " V1"
end

getgenv().Chests = {}

getgenv().BlBossHuman = {}

local g, R = {}, {}

function DetectPlayerAngel()
for m, m in pairs(game:GetService("Players"):GetChildren()) do
if
	m.Name ~= t.Name
	and (game:GetService("Workspace").Characters:FindFirstChild(m.Name))
	and m.Data.Race.Value == "Skypiea"
	and not table.find(g, m.Name)
	and (m.Character:FindFirstChild("Humanoid"))
	and m.Character.Humanoid.Health > 0
then
	return m
end
end
end

function DetectPlayerGhoul()
for m, m in pairs(game:GetService("Players"):GetChildren()) do
if
	m.Name ~= t.Name
	and (game:GetService("Workspace").Characters:FindFirstChild(m.Name))
	and not table.find(R, m.Name)
	and (m.Character:FindFirstChild("Humanoid"))
	and m.Character.Humanoid.Health > 0
then
	return m
end
end
end

function CheckSafezone(m)
for l, l in pairs(game:GetService("Workspace")._WorldOrigin.SafeZones:GetChildren()) do
if l:IsA("Part") then
	if
		(l.Position - m.HumanoidRootPart.Position).magnitude <= 400
		and m.Humanoid.Health / m.Humanoid.MaxHealth >= 0.9
	then
		return true
	end
end
end
return false
end

function CheckPlayercantAttack(m)
for l, S in pairs(game.Players.LocalPlayer.PlayerGui.Notifications:GetDescendants()) do
if S:IsA("TextLabel") then
	if string.find(S.Text, "attack") and not S:FindFirstChild(m.Name) then
		l = Instance.new("TextBox")
		l.Parent = S.Parent
		l.Name = m.Name
		S:Destroy()
		return true
	end
end
end
end

function UpgradeRaceV2AndV3()
local m = CheckRace()
if m == " V3" then
A.CreateNoti({ Title = "Sus Hub", Desc = "Done V3", ShowTime = 5 })
wait(5)
return
end
if game.PlaceId ~= getgenv().CheckPlaceId2 then
game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelDressrosa")
return
end
if m == " V1" then
if t.Data.Beli.Value < 500000 then
	A.CreateNoti({ Title = "Sus Hub", Desc = "Beli >= 500k", ShowTime = 5 })
	wait(5)
	return
end
if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1") == 0 then
	game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "2")
elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1") == 1 then
	if not DetectItemPlr("Flower 1") then
		toTarget(game:GetService("Workspace").Flower1.CFrame)
	elseif not DetectItemPlr("Flower 2") then
		toTarget(game:GetService("Workspace").Flower2.CFrame)
	elseif not DetectItemPlr("Flower 3") then
		local l = DetectMob("Swan Pirate")
		if not l then
			local S = "Swan Pirate"
			if typeof(S) == "table" then
				if #N >= 11 then
					N = {}
					return
				end
				local I = DetectPartSpawnMob(DetectNameTablePart(S))
				if I then
					table.insert(N, DetectNameTablePart(S))
					repeat
						wait()
						toTarget(I.CFrame * CFrame.new(0, 60, 0))
					until (I.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
						or (DetectMob(S))
						or not Settings["Auto Upgrade Race V2-V3"]
					wait(1)
				end
			else
				local I = DetectPartSpawnMob(S, true)
				if I then
					Instance.new("IntValue", I).Name = "Ignored"
					repeat
						wait()
						toTarget(I.CFrame * CFrame.new(0, 60, 0))
					until (I.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
						or (DetectMob(S))
						or not Settings["Auto Upgrade Race V2-V3"]
					wait(1)
				else
					DeleteIgnoredMobSpawn()
				end
			end
		else
			repeat
				task.wait()
				sizepart(l)
				BringMob(l)
				UsedualFlock()
				ClickM1(l)
				if Settings["Select Weapon"] == "Blox Fruit" then
					toTarget(l.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
				else
					toTarget(l.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
				end
			until not IsMobAlive(l) or not Settings["Auto Upgrade Race V2-V3"]
		end
	end
elseif game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1") == 2 then
	if
		(CFrame.new(-2777.6001, 72.9661407, -3571.42285).Position - t.Character.HumanoidRootPart.Position).Magnitude
		< 8
	then
		toTarget(CFrame.new(-2777.6001, 72.9661407, -3571.42285))
	else
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Alchemist", "3")
	end
else
	AutoQuestBarito()
end
else
local l = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "1")
if l == 0 then
	game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "2")
	return
elseif l == 2 then
	game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "3")
	return
elseif l == -1 then
	A.CreateNoti({ Title = "Sus Hub", Desc = "Beli >= 2m", ShowTime = 5 })
	wait(5)
	return
end
l = game:GetService("Players").LocalPlayer.Data.Race.Value .. m
if l == "Human V2" then
	local m = not table.find(BlBossHuman, "Jeremy") and (CheckNameBoss("Jeremy"))
		or not table.find(BlBossHuman, "Orbitus") and (CheckNameBoss("Orbitus"))
		or not table.find(BlBossHuman, "Diamond") and (CheckNameBoss("Diamond"))
	if m then
		local S = CheckNameBoss(m.Name)
		if S then
			repeat
				task.wait()
				sizepart(S)
				UsedualFlock()
				ClickM1(S)
				if Settings["Select Weapon"] == "Blox Fruit" then
					toTarget(S.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
				else
					toTarget(S.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
				end
			until not IsMobAlive(S)
			if not table.find(BlBossHuman, m.Name) then
				table.insert(BlBossHuman, m.Name)
			end
		end
	else
		A.CreateNoti({ Title = "Sus Hub", Desc = "Waiting Boss Spawn", ShowTime = 5 })
		wait(5)
	end
elseif l == "Mink V2" then
	AutoMinkV2()
elseif l == "Cyborg V2" then
	if not CheckFruitplr() then
		if TakeFruitInventory(true) then
			game:GetService("ReplicatedStorage").Remotes.CommF_
				:InvokeServer("LoadFruit", TakeFruitInventory(true))
		end
	end
elseif l == "Fishman V2" then
	AutoFishV2()
elseif l == "Skypiea V2" then
	local m = DetectPlayerAngel()
	if m then
		table.insert(g, m.Name)
		local g = tick()
		repeat
			wait()
			spawn(function()
				if game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.PvpDisabled.Visible then
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp")
				end
			end)
			spawn(function()
				getgenv().AimPos = CFrame.new(
					m.Character.HumanoidRootPart.CFrame.p,
					m.Character.HumanoidRootPart.Position + m.Character.HumanoidRootPart.Velocity / 1.2
				)
				if t:DistanceFromCharacter(m.Character.HumanoidRootPart.Position) < 50 then
					t.Character.HumanoidRootPart.CFrame = m.Character.HumanoidRootPart.CFrame
						* CFrame.new(0, 0, 3)
				else
					toTarget(m.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
				end
			end)
			spawn(function()
				if t:DistanceFromCharacter(m.Character.HumanoidRootPart.Position) < 50 then
					AutoAllSkill(true)
				end
			end)
		until tick() - g >= 70
			or not m.Character
			or not m.Character.Parent
			or m.Character.Humanoid.Health == 0
			or (CheckSafezone(m.Character))
			or (CheckPlayercantAttack(m.Character))
			or not Settings["Auto Upgrade Race V2-V3"]
	else
		HopServer()
		wait(5)
	end
elseif l == "Ghoul V2" then
	local g = DetectPlayerGhoul()
	if g then
		table.insert(R, g.Name)
		local R = tick()
		repeat
			wait()
			spawn(function()
				if game:GetService("Players").LocalPlayer.PlayerGui.Main.BottomHUDList.PvpDisabled.Visible then
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp")
				end
			end)
			spawn(function()
				getgenv().AimPos = CFrame.new(
					g.Character.HumanoidRootPart.CFrame.p,
					g.Character.HumanoidRootPart.Position + g.Character.HumanoidRootPart.Velocity / 1.2
				)
				if t:DistanceFromCharacter(g.Character.HumanoidRootPart.Position) < 50 then
					t.Character.HumanoidRootPart.CFrame = g.Character.HumanoidRootPart.CFrame
						* CFrame.new(0, 0, 3)
				else
					toTarget(g.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
				end
			end)
			spawn(function()
				if t:DistanceFromCharacter(g.Character.HumanoidRootPart.Position) < 50 then
					AutoAllSkill(true)
				end
			end)
		until tick() - R >= 70
			or not g.Character
			or not g.Character.Parent
			or g.Character.Humanoid.Health == 0
			or (CheckSafezone(g.Character))
			or (CheckPlayercantAttack(g.Character))
			or not Settings["Auto Upgrade Race V2-V3"]
	else
		HopServer()
		wait(5)
	end
end
end
end

RaceNormalSection.CreateToggle(
{ Title = "Auto Upgrade Race V2-V3", Desc = nil, Default = Settings["Auto Upgrade Race V2-V3"] or false },
function(g)
if g then
	spawn(function()
		while Settings["Auto Upgrade Race V2-V3"] and (wait(0.1)) do
			local R, R = pcall(function()
				UpgradeRaceV2AndV3()
			end)
			if R then
				print(R)
			end
		end
	end)
end
SaveSettings("Auto Upgrade Race V2-V3", g)
end
)

function BuyChipLaw()
v354 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "Microchip", "2")
if v354 == 1 then
return true
end
if v354 == 0 then
return false
end
if v354 == 2 then
return true
end
end

local R, m = false, false

-- Cyborg notification parsing / bounded actions. Kept local to this feature.
local CyborgRun = {token = 0, running = nil, nextProbe = 0, hopping = false, visited = {}}
local CyborgThreads = setmetatable({}, {__mode = "k"})
local CyborgCancelled = {}
local CyborgStatus = RaceNormalSection.CreateLabel({Title = "Cyborg: Off"})
local function CyborgSetStatus(text)
    local context = CyborgThreads[coroutine.running()]
    if context and context.token ~= CyborgRun.token then return end
    CyborgStatus:SetText("Cyborg: " .. text)
end
local function CyborgGuard()
    local context = CyborgThreads[coroutine.running()]
    local humanoid = context and context.character:FindFirstChildOfClass("Humanoid")
    if context and (context.token ~= CyborgRun.token or not Settings["Auto Get Cyborg"]
        or t.Character ~= context.character or not context.character.Parent
        or not humanoid or humanoid.Health <= 0) then
        error(CyborgCancelled, 0)
    end
end
local function CyborgWait(seconds)
    CyborgGuard()
    local deadline = os.clock() + math.max(0, tonumber(seconds) or 0)
    repeat
        task.wait(math.min(0.1, math.max(0, deadline - os.clock())))
        CyborgGuard()
    until os.clock() >= deadline
end
local function CyborgNormalize(text)
    text = tostring(text or ""):lower()
    text = text:gsub("<[^>]+>", function(tag)
        if tag:find("core brain", 1, true) then return " core brain " end
        if tag:find("fist of darkness", 1, true) then return " fist of darkness " end
        return " "
    end)
    text = text:gsub("{item%d+}", " item "):gsub("{[^}]*}", " ")
    return (text:gsub("%s+", " "):match("^%s*(.-)%s*$"))
end
local function CyborgNoticeKind(text)
    local value = CyborgNormalize(text)
    if value:find("microchip not found", 1, true) then return "need_fist" end
    if value:find("supply", 1, true) and value:find("continue", 1, true)
        and (value:find("core brain", 1, true) or value:find(" item ", 1, true)) then return "need_core" end
    if value:find("core brain", 1, true) and value:find("processed", 1, true) then return "unlocked" end
end
local function CyborgNotices()
    local result = {}
    local gui = t:FindFirstChild("PlayerGui")
    local folder = gui and (gui:FindFirstChild("Notifications", true) or gui:FindFirstChild("Notification", true) or gui)
    if not folder then return result end
    for _, object in ipairs(folder:GetDescendants()) do
        if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("StringValue") then
            local visible, ancestor = true, object
            while ancestor and ancestor ~= folder do
                if ancestor:IsA("GuiObject") and not ancestor.Visible then visible = false; break end
                ancestor = ancestor.Parent
            end
            if visible then
                local text = object:IsA("StringValue") and object.Value or object.Text
                result[object] = CyborgNormalize(text)
            end
        end
    end
    return result
end
function DetectkeyCyborg(text)
    local kind = CyborgNoticeKind(text)
    for _, value in pairs(CyborgNotices()) do
        if kind and CyborgNoticeKind(value) == kind or value == CyborgNormalize(text) then return true end
    end
    return false
end
local function CyborgButton()
    local map = workspace:FindFirstChild("Map")
    local island = map and map:FindFirstChild("CircleIsland")
    local summon = island and island:FindFirstChild("RaidSummon")
    local button = summon and summon:FindFirstChild("Button")
    local main = button and button:FindFirstChild("Main")
    return main and main:FindFirstChildOfClass("ClickDetector")
end
local function CyborgProbe()
    if os.clock() < CyborgRun.nextProbe then return nil end
    CyborgRun.nextProbe = os.clock() + 15
    local button = CyborgButton()
    if not button then CyborgSetStatus("Raid Machine Not Loaded; Try Hot and Cold Then Try Again"); return nil end
    CyborgSetStatus("kiá»m tra mÃ¡y (tá»i Äa 6 giÃ¢y)")
    local baseline = CyborgNotices()
    CyborgGuard()
    fireclickdetector(button) -- one click per probe, never an unbounded repeat
    local deadline = os.clock() + 6
    repeat
        CyborgWait(0.1)
        for object, value in pairs(CyborgNotices()) do
            if baseline[object] ~= value then
                local kind = CyborgNoticeKind(value)
                if kind then return kind end
            end
        end
    until os.clock() >= deadline
    CyborgSetStatus("chÆ°a Äá»c ÄÆ°á»£c pháº£n há»i má»i; chá» thá»­ láº¡i, khÃ´ng spam mÃ¡y")
    -- [FIX] ChÆ°a cÃ³ Fist/Core thÃ¬ Äá»«ng probe láº¡i sá»m (má»i láº§n probe cháº·n ~6s) => dÃ nh thá»i gian Äi nháº·t rÆ°Æ¡ng.
    if not DetectItemPlr("Fist of Darkness") and not DetectItemPlr("Core Brain") then
        CyborgRun.nextProbe = os.clock() + 90
    end
    return nil
end
-- Count correlated collection receipts, never target selections or failed attempts.
local CyborgChestLimitKey = "Cyborg Chests Per Server"
local function CyborgLimit(value)
    value = tonumber(value)
    if not value or value ~= value then value = 40 end
    return math.clamp(math.floor(value), 1, 70)
end
Settings[CyborgChestLimitKey] = CyborgLimit(Settings[CyborgChestLimitKey])
local CyborgChestSession = HostGlobal.CyborgChestSession
if type(CyborgChestSession) ~= "table" or CyborgChestSession.job ~= game.JobId then
    CyborgChestSession = {job = game.JobId, count = 0}
    HostGlobal.CyborgChestSession = CyborgChestSession
end
local CyborgChestLabel = RaceNormalSection.CreateLabel({Title = "RÆ°Æ¡ng Cyborg: 0 / 40"})
local function CyborgChestCount()
    if CyborgChestSession.job ~= game.JobId then
        CyborgChestSession.job, CyborgChestSession.count = game.JobId, 0
    end
    return CyborgChestSession.count
end
local function CyborgChestRefresh()
    CyborgChestLabel:SetText(("Chest: %d / %d "):format(
        CyborgChestCount(), CyborgLimit(Settings[CyborgChestLimitKey])))
end
local CyborgChestBox
local CyborgChestEditing = false
CyborgChestBox = RaceNormalSection.CreateBox({
    Title = "Number Of Chests Picked Up",
    Desc = "",
    Default = tostring(Settings[CyborgChestLimitKey]), Number = true, Placeholder = "40 - 70",
}, function(value)
    if CyborgChestEditing then return end
    local number = tonumber(value)
    local limit = CyborgLimit(number and number == number and number or Settings[CyborgChestLimitKey])
    SaveSettings(CyborgChestLimitKey, limit)
    if CyborgChestBox then
        CyborgChestEditing = true
        pcall(function() CyborgChestBox:SetValue(tostring(limit)) end)
        CyborgChestEditing = false
    end
    CyborgChestRefresh()
end)
CyborgChestRefresh()
local function CyborgChestQuota()
    return CyborgChestCount() >= CyborgLimit(Settings[CyborgChestLimitKey])
end
local function CyborgShouldHopQuota()
    return Settings["Auto Get Cyborg"] and Settings["Auto Get Fully Cyborg"]
        and Settings["Auto Get Cyborg Hop Collect Chest"] and CyborgChestQuota()
        and not DetectItemPlr("Fist of Darkness") and not DetectItemPlr("Core Brain")
end
-- A receipt requires BOTH a close-range terminal chest transition and a positive
-- replicated Beli delta within 2 seconds. Disappearance alone is not ownership proof.
local function CyborgConfirmChest(ticket)
    if ticket.confirmed or ticket.token ~= CyborgRun.token or ticket.job ~= game.JobId then return false end
    if not ticket.rewardAt or not ticket.terminalAt or not ticket.nearAt then return false end
    if math.abs(ticket.rewardAt - ticket.terminalAt) > 2
        or math.abs(ticket.nearAt - ticket.terminalAt) > 2 then return false end
    ticket.confirmed = true
    CyborgChestCount()
    CyborgChestSession.count += 1
    CyborgChestRefresh()
    if CyborgShouldHopQuota() then StopTween() end
    return true
end
local function CyborgCollectChest(chest)
    if not chest or not chest.Parent or chest:GetAttribute("IsDisabled") or chest:FindFirstChild("Ignored") then return end
    local character = t.Character
    local data = t:FindFirstChild("Data")
    local beli = data and data:FindFirstChild("Beli")
    if not beli then
        CyborgSetStatus("khÃ´ng Äá»c ÄÆ°á»£c Beli Äá» xÃ¡c nháº­n rÆ°Æ¡ng; chÆ°a cá»ng bá» Äáº¿m")
        CyborgWait(2)
        return
    end
    local ticket = {token = CyborgRun.token, job = game.JobId, position = chest.Position,
        hadTouch = chest:FindFirstChild("TouchInterest") ~= nil, confirmed = false}
    local lastBeli = tonumber(beli.Value) or 0
    local function nearby()
        local root = character and character:FindFirstChild("HumanoidRootPart")
        return t.Character == character and root and (root.Position - ticket.position).Magnitude <= 12
    end
    local function observe()
        if nearby() then ticket.nearAt = os.clock() end
        if not ticket.terminalAt and (not chest.Parent or chest:GetAttribute("IsDisabled")
            or (ticket.hadTouch and not chest:FindFirstChild("TouchInterest"))) then
            ticket.terminalAt = os.clock()
        end
        CyborgConfirmChest(ticket)
    end
    local receipt = beli:GetPropertyChangedSignal("Value"):Connect(function()
        if ticket.token ~= CyborgRun.token or ticket.confirmed then return end
        local currentBeli = tonumber(beli.Value) or lastBeli
        if currentBeli > lastBeli and nearby() then ticket.rewardAt = os.clock() end
        lastBeli = currentBeli
        observe()
    end)
    local ok, err = pcall(function()
        local deadline = os.clock() + 90
        local closeSince
        repeat
            CyborgGuard()
            observe()
            if ticket.confirmed or CyborgShouldHopQuota() then break end
            if ticket.terminalAt then
                -- Allow replication order to differ: chest may vanish before Beli arrives.
                if os.clock() - ticket.terminalAt >= 2.1 then break end
            elseif not Settings["Auto Get Fully Cyborg"] or DetectItemPlr("Fist of Darkness")
                or DetectItemPlr("Core Brain") or chest:FindFirstChild("Ignored") then
                break
            else
                toTarget(chest.CFrame, true)
                observe()
                if nearby() then
                    closeSince = closeSince or os.clock()
                    if os.clock() - closeSince >= 5 then
                        if chest.Parent and not chest:FindFirstChild("Ignored") then
                            Instance.new("IntValue", chest).Name = "Ignored"
                        end
                        break
                    end
                    local hum = character:FindFirstChildOfClass("Humanoid")
                    if hum then hum.Jump = true end
                else closeSince = nil end
            end
            CyborgWait(0.05)
        until os.clock() >= deadline
        observe()
    end)
    receipt:Disconnect()
    if not ok then error(err, 0) end
    if ticket.terminalAt and not ticket.confirmed then
        CyborgSetStatus("rÆ°Æ¡ng biáº¿n máº¥t nhÆ°ng chÆ°a xÃ¡c nháº­n tiá»n thÆ°á»ng â khÃ´ng cá»ng")
    end
end

-- Public API ASC pagination -> donor ServerBrowser; never run two hop loops.
local function CyborgHop()
    if CyborgRun.hopping then return end
    CyborgRun.hopping = true
    local originJob, originPlace = game.JobId, game.PlaceId
    local failed, departing = false, false
    local failureConnection, stateConnection
    local attempted = CyborgRun.hopAttempts or {}
    CyborgRun.hopAttempts = attempted
    local function allowed()
        CyborgGuard()
        return game.JobId == originJob and game.PlaceId == originPlace and CyborgShouldHopQuota()
    end
    -- Donor anti-repeat history, isolated from other features; file APIs are optional.
    local history = CyborgRun.hopHistory or {}
    if not CyborgRun.hopHistory then
        pcall(function()
            if type(readfile) ~= "function" then return end
            local decoded = game:GetService("HttpService"):JSONDecode(readfile("SkiTaKi_Merged/CyborgHopVisited.json"))
            if type(decoded) == "table" then history = decoded end
        end)
        CyborgRun.hopHistory = history
    end
    for id, stamp in pairs(history) do
        if type(stamp) ~= "number" or os.time() - stamp >= 3600 or stamp > os.time() then history[id] = nil end
    end
    history[originJob] = os.time()
    pcall(function()
        if type(writefile) ~= "function" then return end
        if type(makefolder) == "function" then pcall(makefolder, "SkiTaKi_Merged") end
        writefile("SkiTaKi_Merged/CyborgHopVisited.json", game:GetService("HttpService"):JSONEncode(history))
    end)
    local function validId(id)
        return type(id) == "string" and id ~= originJob and not history[id]
            and id:match("^%x+%-%x+%-%x+%-%x+%-%x+$") ~= nil
            and (not attempted[id] or os.clock() - attempted[id] >= 60)
    end
    local teleportService = game:GetService("TeleportService")
    local httpService = game:GetService("HttpService")
    local browser = game:GetService("ReplicatedStorage"):FindFirstChild("__ServerBrowser")
    local function awaitTeleport()
        local started = os.clock()
        repeat
            if not allowed() then return "stop" end
            if failed then return "failed" end
            -- Let an acknowledged departure finish rather than firing competing requests.
            if not departing and os.clock() - started >= 4 then return "timeout" end
            if os.clock() - started >= 20 then return "timeout" end
            CyborgWait(0.2)
        until false
    end
    local function tryServer(id)
        if not validId(id) or not allowed() then return false end
        attempted[id] = os.clock()
        failed, departing = false, false
        StopTween()
        CyborgSetStatus("Äá»§ rÆ°Æ¡ng â hop server " .. id:sub(1, 8))
        local ok, result = pcall(function()
            if not browser then error("ServerBrowser unavailable") end
            return browser:InvokeServer("teleport", id)
        end)
        if not allowed() then return true end
        local outcome = ok and result ~= false and awaitTeleport() or "failed"
        if outcome == "stop" then return true end
        if not allowed() then return true end
        -- The donor remote may return without initiating a teleport on some clients.
        -- Use Roblox's instance teleport as a fallback, not a concurrent second loop.
        failed, departing = false, false
        CyborgSetStatus("hop chÆ°a thÃ nh cÃ´ng â thá»­ TeleportService")
        local directOk = pcall(function()
            teleportService:TeleportToPlaceInstance(originPlace, id, t)
        end)
        if directOk and awaitTeleport() == "stop" then return true end
        CyborgSetStatus("Server unavailable â switch to another server")
        return false
    end
    local function publicPage(cursor)
        local url = "https://games.roblox.com/v1/games/" .. originPlace
            .. "/servers/Public?sortOrder=Asc&limit=100"
        if cursor then url = url .. "&cursor=" .. httpService:UrlEncode(cursor) end
        local ok, data = pcall(function()
            local body
            if type(ExploitReq) == "function" then
                local response = ExploitReq({Url = url, Method = "GET"})
                if type(response) ~= "table" or type(response.Body) ~= "string"
                    or (tonumber(response.StatusCode) and tonumber(response.StatusCode) >= 400) then
                    error("Public server HTTP request failed")
                end
                body = response.Body
            else body = game:HttpGet(url) end
            return httpService:JSONDecode(body)
        end)
        if not ok or type(data) ~= "table" or type(data.data) ~= "table" then return nil end
        return data
    end
    local ok, err = pcall(function()
        -- Optional event APIs: failure must not kill the entire hop path on an executor.
        pcall(function()
            failureConnection = teleportService.TeleportInitFailed:Connect(function(player)
                if player == t then failed, departing = true, false end
            end)
            stateConnection = t.OnTeleport:Connect(function(state)
                if state == Enum.TeleportState.Failed then failed, departing = true, false
                elseif state == Enum.TeleportState.Started or state == Enum.TeleportState.WaitingForServer
                    or state == Enum.TeleportState.InProgress then departing = true end
            end)
        end)
        while allowed() do
            CyborgSetStatus("Äá»§ rÆ°Æ¡ng â tÃ¬m server Ã­t ngÆ°á»i theo licgadonglanh")
            local cursor, seenCursors = nil, {}
            -- Same endpoint and ASC selection as HopLessAll. Prefer <=3 players,
            -- but do not get stuck when no such server exists: accept any open slot.
            for page = 1, 10 do
                if not allowed() then return end
                local data = publicPage(cursor)
                if not allowed() then return end
                if not data then
                    CyborgSetStatus("API server is unresponsive.")
                    break
                end
                local candidates = {}
                for _, server in pairs(data.data) do
                    if type(server) == "table" and validId(server.id)
                        and tonumber(server.playing) and tonumber(server.maxPlayers)
                        and tonumber(server.playing) < tonumber(server.maxPlayers) then
                        table.insert(candidates, server)
                    end
                end
                table.sort(candidates, function(a, b) return tonumber(a.playing) < tonumber(b.playing) end)
                for _, server in ipairs(candidates) do
                    if tryServer(server.id) then return end
                    if not allowed() then return end
                end
                local nextCursor = data.nextPageCursor
                if type(nextCursor) ~= "string" or nextCursor == "" or nextCursor == "null" or seenCursors[nextCursor] then break end
                seenCursors[nextCursor] = true
                cursor = nextCursor
                CyborgWait(0.2)
            end
            -- Donor HopServer scans pages 1..100, with cancellation and ID validation.
            if browser then
                for page = 1, 100 do
                    if not allowed() then return end
                    local pageOk, servers = pcall(function() return browser:InvokeServer(page) end)
                    if not allowed() then return end
                    if not pageOk or type(servers) ~= "table" or next(servers) == nil then break end
                    for key, server in pairs(servers) do
                        local id = type(server) == "table" and (server.id or server.JobId or server.jobId) or nil
                        id = id or key
                        local playing = type(server) == "table" and tonumber(server.Count or server.playing or server.Players)
                        local maximum = type(server) == "table" and tonumber(server.maxPlayers or server.MaxPlayers)
                        if validId(id) and (not playing or not maximum or playing < maximum) then
                            if tryServer(id) then return end
                        end
                        if not allowed() then return end
                    end
                    CyborgWait(0.1)
                end
            end
            CyborgSetStatus("Server transfer failed â keep the counter running, try again after 3 seconds.")
            CyborgWait(3)
        end
    end)
    if failureConnection then failureConnection:Disconnect() end
    if stateConnection then stateConnection:Disconnect() end
    CyborgRun.hopping = false
    if not ok then error(err, 0) end
end

ToggleAutoGetFullyCyborg = RaceNormalSection.CreateToggle(
{ Title = "Auto Get Fully Cyborg", Desc = nil, Default = Settings["Auto Get Fully Cyborg"] or false },
function(l)
SaveSettings("Auto Get Fully Cyborg", l)
if l and not Settings["Auto Get Cyborg"] then
	A.CreateNoti({ Title = "Sus Hub", Desc = "Turn On Auto Get Cyborg plz", ShowTime = 5 })
end
end
)

RaceNormalSection.CreateToggle(
{
Title = "Auto Get Cyborg Hop Collect Chest",
Desc = nil,
Default = Settings["Auto Get Cyborg Hop Collect Chest"] or false,
},
function(l)
SaveSettings("Auto Get Cyborg Hop Collect Chest", l)
end
)

function GetCyborg()
    CyborgGuard()
    CyborgChestRefresh()
    if game.PlaceId == getgenv().CheckPlaceId2 and CyborgShouldHopQuota() then
        CyborgHop()
        return
    end
    if not CyborgRun.nextTrainer or os.clock() >= CyborgRun.nextTrainer then
        CyborgRun.trainer = CommF:InvokeServer("CyborgTrainer", "Check")
        CyborgRun.nextTrainer = os.clock() + 3
    end
    local trainer = CyborgRun.trainer
    CyborgGuard()
if trainer == 2 then
CyborgSetStatus("ÄÃ£ cÃ³/má» Cyborg theo pháº£n há»i mÃ¡y; cÃ³ thá» táº¯t Auto Get Cyborg")
CyborgWait(5)
return
end
if game.PlaceId ~= getgenv().CheckPlaceId2 then
game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelDressrosa")
return
end
if trainer == true or trainer == 1 then
        CyborgSetStatus("mua Cyborg â cáº§n Äá»§ Fragments")
game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CyborgTrainer", "Buy")
        CyborgWait(3)
return
end
    if DetectItemPlr("Core Brain") then R, m = true, true end
    if not m then
        local kind = CyborgProbe()
        if kind == "need_fist" then R, m = false, true
        elseif kind == "need_core" then R, m = true, true
        elseif kind == "unlocked" then
            CyborgSetStatus("ÄÃ£ ná»p Core Brain; kiá»m tra mua Cyborg")
            CyborgWait(3)
            return
        else
            -- [FIX] TrÆ°á»c ÄÃ¢y chá» nÃ y lÃ  `return` => mÃ¡y chÆ°a pháº£n há»i thÃ¬ script chá»
            -- Äá»©ng check chip mÃ£i, khÃ´ng bao giá» Äi nháº·t rÆ°Æ¡ng. Giá»: náº¿u báº­t Fully thÃ¬
            -- cá»© coi nhÆ° Äang cáº§n Fist of Darkness (R = false) vÃ  Äi nháº·t rÆ°Æ¡ng luÃ´n.
            if not Settings["Auto Get Fully Cyborg"] then
                CyborgSetStatus("báº­t Auto Get Fully Cyborg Äá» Äi nháº·t rÆ°Æ¡ng láº¥y Fist of Darkness")
                CyborgWait(1)
                return
            end
            R = false
        end
    end
if Settings["Auto Get Fully Cyborg"] and not CheckNameBoss("Order") and not R then
if not DetectItemPlr("Fist of Darkness") then
            if CyborgShouldHopQuota() then
                CyborgHop()
                return
            end
            CyborgSetStatus("tÃ¬m rÆ°Æ¡ng láº¥y Fist of Darkness")
            local chest = GetNearestChest()
            if chest then
                CyborgCollectChest(chest)
                if CyborgShouldHopQuota() then
                    CyborgHop()
                    return
                end
	else
		local g = PathFindChest()
		if g then
			toTarget(g.Part.CFrame)
			if
				(g.Part.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
				or (GetNearestChest())
			then
				Instance.new("IntValue", g).Name = "Ignored"
			end
		else
			print("delete")
			for g, g in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
				if g:FindFirstChild("Ignored") then
					g:FindFirstChild("Ignored"):Destroy()
				end
			end
		end
	end
else
            if DetectItemPlr("Microchip") then
                CyborgSetStatus("Äang giá»¯ Microchip; cáº§n dÃ¹ng chip trÆ°á»c khi ná»p Fist")
                CyborgWait(3)
                return
            end
            CyborgSetStatus("ná»p Fist / xÃ¡c nháº­n tiáº¿n Äá»")
            local kind = CyborgProbe()
            if kind == "need_core" or kind == "unlocked" then
                R, m = true, true
                ToggleAutoGetFullyCyborg:SetStage(false)
            end
end
return
end
    if not R then CyborgSetStatus("báº­t Fully Äá» tÃ¬m vÃ  ná»p Fist"); return end
if R then
if DetectItemPlr("Core Brain") then
            CyborgSetStatus("ná»p Core Brain")
            local kind = CyborgProbe()
            if kind == "unlocked" then CyborgSetStatus("Core Brain ÄÃ£ ÄÆ°á»£c nháº­n; kiá»m tra mua tá»c") end
	return
end
if CheckNameBoss("Order") then
            CyborgSetStatus("ÄÃ¡nh Order láº¥y Core Brain")
	repeat
		CyborgWait()
                if not IsMobAlive(g) then break end
		sizepart(g)
		UsedualFlock()
		ClickM1(g)
		if Settings["Select Weapon"] == "Blox Fruit" then
			toTarget(g.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
		else
			toTarget(g.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
		end
	until not IsMobAlive(g) or not Settings["Auto Get Cyborg"]
elseif not DetectItemPlr("Microchip") and game.Players.LocalPlayer.Data.Fragments.Value >= 1000 then
	CyborgSetStatus("mua Microchip")
	BuyChipLaw()
	CyborgWait(2)
elseif DetectItemPlr("Microchip") then
            CyborgSetStatus("triá»u há»i Order")
            local button = CyborgButton()
            if button then fireclickdetector(button) end
            CyborgWait(3)
        else
            CyborgSetStatus("cáº§n Ã­t nháº¥t 1000 Fragments Äá» mua Microchip")
            CyborgWait(3)
end
end
end

-- Single worker: settings update before spawn, stale generations cannot act after restart.
local function SetAutoCyborg(enabled)
    enabled = enabled == true
    if enabled and Settings["Auto Get Cyborg"] and CyborgRun.running == CyborgRun.token then return end
    SaveSettings("Auto Get Cyborg", enabled)
    CyborgRun.token += 1
    local token = CyborgRun.token
    pcall(function() game:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, game) end)
    if not enabled then
        StopTween()
        CyborgSetStatus("Off")
        return
    end
    R, m = false, false
    CyborgChestRefresh()
    CyborgRun.nextProbe = 0
    CyborgRun.running = token
    task.spawn(function()
        local thread = coroutine.running()
        while Settings["Auto Get Cyborg"] and token == CyborgRun.token do
            local character = t.Character
            local hum = character and character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 and character:FindFirstChild("HumanoidRootPart") then
                CyborgThreads[thread] = {token = token, character = character}
                local ok, err = pcall(GetCyborg)
                if not ok and err ~= CyborgCancelled and token == CyborgRun.token then
                    CyborgSetStatus("lá»i thao tÃ¡c; thá»­ láº¡i sau 2 giÃ¢y (xem console)")
                    warn("[Cyborg]", err)
                    pcall(function() game:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, game) end)
                    task.wait(2)
                end
            else
                CyborgSetStatus("chá» há»i sinh")
            end
            task.wait(0.2)
        end
        CyborgThreads[thread] = nil
        if CyborgRun.running == token then CyborgRun.running = nil end
    end)
end
RaceNormalSection.CreateToggle(
    {Title = "Auto Get Cyborg", Desc = nil, Default = Settings["Auto Get Cyborg"] or false},
    SetAutoCyborg
)
if Settings["Auto Get Cyborg"] then SetAutoCyborg(true) end

RaceV4Section = RaceMain.CreateSection("Race V4")

RaceV4Section.CreateToggle({ Title = "No Frog", Desc = nil, Default = Settings["No Frog"] or false }, function(g)
if g then
local R = game.Lighting
R.FogEnd = 100000
for m, m in pairs(R:GetDescendants()) do
	if m:IsA("Atmosphere") then
		m:Destroy()
	end
end
end
SaveSettings("No Frog", g)
end)

RaceV4Section.CreateToggle(
{ Title = "Teleport Acient Clock", Desc = nil, Default = Settings["Teleport Acient Clock"] or false },
function(g)
if g then
	spawn(function()
		while Settings["Teleport Acient Clock"] and (wait()) do
			local R = game:GetService("Workspace").Map["Temple of Time"]:FindFirstChild("Prompt")
			if R then
				toTarget(R.CFrame)
			end
		end
	end)
end
SaveSettings("Teleport Acient Clock", g)
end
)

function BuyGearV4()
if string.find(CheckAcientOneStatus(), "Can Buy Gear") then
game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeRace", "Buy")
ResetRaceStatus()
end
end

local g, R =
CFrame.new(
28576.4688,
14935.9512,
75.469101,
-1,
-4.22219593E-8,
1.13133396E-8,
0,
-0.258819044,
-0.965925813,
4.37113883E-8,
-0.965925813,
0.258819044
),
0.2

function getBlueGear()
if game.workspace.Map:FindFirstChild("MysticIsland") then
for m, m in pairs(game.workspace.Map.MysticIsland:GetChildren()) do
	if m:IsA("MeshPart") and m.MeshId == "rbxassetid://10153114969" then
		return m
	end
end
end
end

function getHighestPoint()
if not game.workspace.Map:FindFirstChild("MysticIsland") then
return nil
end
for m, m in pairs(game:GetService("Workspace").Map.MysticIsland:GetDescendants()) do
if m:IsA("MeshPart") then
	if m.MeshId == "rbxassetid://6745037796" then
		return m
	end
end
end
end

local m = { "Last Resort", "Agility", "Water Body", "Heavenly Blood", "Energy Core", "Heightened Senses" }

function CheckAbility()
local l, S, I = next, game.Players.LocalPlayer.Backpack:GetChildren()
for _, _ in l, S, I do
if table.find(m, _.Name) then
	return true
end
end
l, S, I = next, game.Players.LocalPlayer.Character:GetChildren()
for _, _ in l, S, I do
if table.find(m, _.Name) then
	return true
end
end
end

function CollectBlueGear()
if not getHighestPoint() then
local l = DetectNpc("Advanced Fruit Dealer")
if l then
	toTarget(l.HumanoidRootPart.CFrame)
	return
end
end
local l = getBlueGear()
if l and not l.CanCollide and l.Transparency ~= 1 then
if game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("Agility") then
	game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("Agility"):Destroy()
end
toTarget(getBlueGear().CFrame)
elseif l and l.Transparency == 1 then
if
	getHighestPoint()
	and (
			(getHighestPoint().CFrame * CFrame.new(0, 211.88, 0)).Position - t.Character.HumanoidRootPart.Position
		).Magnitude
		> 10
then
	toTarget(getHighestPoint().CFrame * CFrame.new(0, 211.88, 0))
else
	game.Players.LocalPlayer.CameraMode = "LockFirstPerson"
	game.Players.LocalPlayer.CameraMode = "Classic"
	local l = tick()
	repeat
		wait()
		game:GetService("Workspace").CurrentCamera.CFrame = CFrame.new(
			game:GetService("Workspace").CurrentCamera.CFrame.Position,
			game:GetService("Lighting"):GetMoonDirection()
				+ game:GetService("Workspace").CurrentCamera.CFrame.Position
		)
	until tick() - l >= 3
	game:GetService("VirtualInputManager"):SendKeyEvent(true, "T", false, game)
	task.wait(0.5)
	game:GetService("VirtualInputManager"):SendKeyEvent(false, "T", false, game)
	if
		not CheckAbility() and not game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("Agility")
	then
		l = game:GetService("ReplicatedStorage").FX.Agility:Clone()
		l.Parent = game.Players.LocalPlayer.Character.HumanoidRootPart
		l.Enabled = false
	end
	task.wait(1.5)
end
end
end

function PullLeverV4()
if not CheckItemInventory("Valkyrie Helm") or not CheckItemInventory("Mirror Fractal") then
A.CreateNoti({ Title = "Sus Hub", Desc = "Not Valkyrie Helm or not Mirror Fractal", ShowTime = 5 })
wait(5)
return
end
if
not game:GetService("ReplicatedStorage")
	:WaitForChild("Remotes")
	:WaitForChild("CommF_")
	:InvokeServer("CheckTempleDoor")
then
local l = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Check")
if l == 1 then
	game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Begin")
	return
elseif l == 2 then
	toTarget(CFrame.new(3032.780029296875, 2280.85107421875, -7325.47802734375))
	if
		(
			CFrame.new(3032.780029296875, 2280.85107421875, -7325.47802734375).Position
			- t.Character.HumanoidRootPart.Position
		).Magnitude < 8
	then
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("RaceV4Progress", "Teleport")
	end
	return
elseif l == 3 then
	game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Continue")
	return
end
if game:GetService("Workspace").Map:FindFirstChild("MysticIsland") and CheckClockTime() == "Night" then
	CollectBlueGear()
elseif game:GetService("Workspace").Map:FindFirstChild("MysticIsland") and CheckClockTime() ~= "Night" then
	if not getHighestPoint() then
		l = DetectNpc("Advanced Fruit Dealer")
		if l then
			toTarget(l.HumanoidRootPart.CFrame)
			return
		end
	end
	if
		getHighestPoint()
		and (
				(getHighestPoint().CFrame * CFrame.new(0, 211.88, 0)).Position
				- t.Character.HumanoidRootPart.Position
			).Magnitude
			> 10
	then
		toTarget(getHighestPoint().CFrame * CFrame.new(0, 211.88, 0))
	end
elseif
	not game:GetService("Workspace").Map:FindFirstChild("MysticIsland")
	and Settings["Hop Server [Trial Or Pull Lever]"]
then
	SpecialHop("Mirage")
end
else
local l = GetTempleOfTime()
if not l then
	toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
	return
end
if l.Lever.Lever.CFrame.Z > g.Z + R or l.Lever.Lever.CFrame.Z < g.Z - R then
	if (t.Character.HumanoidRootPart.Position - l.Lever.Part.Position).Magnitude > 10 then
		toTarget(l.Lever.Part.CFrame)
	else
		fireproximityprompt(l.Lever.Prompt.ProximityPrompt, 1)
	end
else
	A.CreateNoti({ Title = "Sus Hub", Desc = "Done Pull Lever", ShowTime = 5 })
	wait(5)
end
end
end

RaceV4Section.CreateToggle(
{ Title = "Auto Buy Gear", Desc = nil, Default = Settings["Auto Buy Gear"] or false },
function(g)
if g then
	spawn(function()
		while Settings["Auto Buy Gear"] and (wait(0.2)) do
			pcall(function()
				BuyGearV4()
			end)
		end
	end)
end
SaveSettings("Auto Buy Gear", g)
end
)

RaceV4Section.CreateDropdown(
{
Title = "Select Gear V4",
List = { "Alpha", "Omega" },
Search = false,
Selected = false,
Default = Settings["Select Gear V4"] or "Omega",
},
function(g)
SaveSettings("Select Gear V4", g)
end
)

getgenv().ToggleAutoChooseGears = RaceV4Section.CreateToggle(
{ Title = "Auto Choose Gears", Desc = nil, Default = Settings["Auto Choose Gears"] or false },
function(g)
if g then
	spawn(function()
		while Settings["Auto Choose Gears"] and (wait(0.3)) do
			local R, R = pcall(function()
				ChooseGearV4()
			end)
			if R then
				print(R)
			end
		end
	end)
end
SaveSettings("Auto Choose Gears", g)
end
)

RaceV4Section.CreateToggle(
{ Title = "Auto Finish Train Quest", Desc = nil, Default = Settings["Auto Finish Train Quest"] or false },
function(g)
if g then
	spawn(function()
		while Settings["Auto Finish Train Quest"] and (task.wait()) do
			local R, R = pcall(function()
				if Settings["Stack Train With Trial Race"] and not CheckGoTrain() then
					return
				end
				TurnOnV4()
				BuyGearV4()
				local l = DetectMob(e)
				if l then
					repeat
						task.wait()
						sizepart(l)
						BringMob(l)
						UsedualFlock()
						ClickM1(l)
						if Settings["Select Weapon"] == "Blox Fruit" then
							toTarget(l.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
						else
							toTarget(l.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
						end
					until not IsMobAlive(l) or not Settings["Auto Finish Train Quest"] or not CheckGoTrain()
				elseif typeof(e) == "table" then
					if #N >= #e then
						N = {}
						return
					end
					local l = DetectPartSpawnMob(DetectNameTablePart(e))
					if l then
						table.insert(N, DetectNameTablePart(e))
						repeat
							wait()
							toTarget(l.CFrame * CFrame.new(0, 60, 0))
						until (l.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
							or (DetectMob(e))
							or not Settings["Auto Finish Train Quest"]
							or not CheckGoTrain()
						wait(1)
					end
				else
					local l = DetectPartSpawnMob(e, true)
					if l then
						Instance.new("IntValue", l).Name = "Ignored"
						repeat
							wait()
							toTarget(l.CFrame * CFrame.new(0, 60, 0))
						until (l.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
							or (DetectMob(e))
							or not Settings["Auto Finish Train Quest"]
							or not CheckGoTrain()
						wait(1)
					else
						DeleteIgnoredMobSpawn()
					end
				end
			end)
			if R then
				print(R)
			end
		end
	end)
end
SaveSettings("Auto Finish Train Quest", g)
end
)

RaceV4Section.CreateToggle(
{ Title = "Stack Train With Trial Race", Desc = nil, Default = Settings["Stack Train With Trial Race"] or false },
function(g)
SaveSettings("Stack Train With Trial Race", g)
end
)

getgenv().TurnOffHOPSVPullAndTrial = RaceV4Section.CreateToggle(
{
Title = "Hop Server [Trial Or Pull Lever]",
Desc = nil,
Default = Settings["Hop Server [Trial Or Pull Lever]"] or false,
},
function(g)
SaveSettings("Hop Server [Trial Or Pull Lever]", g)
end
)

RaceV4Section.CreateToggle(
{ Title = "Auto Pull Lever", Desc = nil, Default = Settings["Auto Pull Lever"] or false },
function(g)
if g then
	spawn(function()
		while Settings["Auto Pull Lever"] and (wait(0.1)) do
			pcall(function()
				PullLeverV4()
			end)
		end
	end)
end
SaveSettings("Auto Pull Lever", g)
end
)

function DetectNameMulti(g)
local R = {}
if Settings["Select Players Multi"] and not g then
for g, l in next, Settings["Select Players Multi"], nil do
	if l then
		R[g] = true
	end
end
end
for g, g in pairs(game:GetService("Players"):GetChildren()) do
if g.Name ~= t.Name and not table.find(R, g.Name) then
	R[g.Name] = false
end
end
return R
end

DropdownSelectPlayerMulti = RaceV4Section.CreateDropdown(
{
Title = "Select Players Multi",
List = PrepareMultiSelectList(DetectNameMulti(), Settings["Select Players Multi"]),
Search = true,
Selected = true,
Default = Settings["Select Players Multi"] or nil,
},
function(g, R)
SaveSettings("Select Players Multi", g, R)
end
)

RaceV4Section.CreateButton({ Title = "Refresh Player" }, function()
DropdownSelectPlayerMulti:GetNewList(DetectNameMulti(true))
end)

RaceV4Section.CreateToggle(
{ Title = "Multi Trial", Desc = nil, Default = Settings["Multi Trial"] or false },
function(g)
SaveSettings("Multi Trial", g)
end
)

RaceV4Section.CreateToggle(
{ Title = "Auto Reset Character", Desc = nil, Default = Settings["Auto Reset Character"] or false },
function(g)
SaveSettings("Auto Reset Character", g)
end
)

ToggleAutoTrial = RaceV4Section.CreateToggle(
{ Title = "Auto Trial", Desc = nil, Default = Settings["Auto Trial"] or false },
function(g)
SaveSettings("Auto Trial", g)
end
)

RaceV4Section.CreateToggle(
{
Title = "Auto Turn On V3 Near Door",
Desc = "will auto turn on race \10if have players near door",
Default = Settings["Auto Turn On V3 Near Door"] or false,
},
function(g)
SaveSettings("Auto Turn On V3 Near Door", g)
end
)

KillTrialSection = RaceMain.CreateSection("Kill Trial")

KillTrialSection.CreateDropdown(
{
Title = "Select Weapon Attack Trial",
List = { "Melee", "Sword", "Blox Fruit" },
Search = true,
Selected = false,
Default = Settings["Select Weapon Attack Trial"] or nil,
},
function(g)
SaveSettings("Select Weapon Attack Trial", g)
end
)

KillTrialSection.CreateToggle(
{
Title = "Kill players When complete Trial",
Desc = "Turn on before Start Attack and Turn on Auto Trial",
Default = Settings["Kill players When complete Trial"] or false,
},
function(g)
SaveSettings("Kill players When complete Trial", g)
end
)

KillTrialSection.CreateToggle(
{ Title = "Use Skill when Kill Player", Desc = nil, Default = Settings["Use Skill when Kill Player"] or false },
function(g)
SaveSettings("Use Skill when Kill Player", g)
end
)

KillTrialSection.CreateToggle(
{
Title = "Just Use Skill when Player Active Ken",
Desc = nil,
Default = Settings["Just Use Skill when Player Active Ken"] or false,
},
function(g)
SaveSettings("Just Use Skill when Player Active Ken", g)
end
)

function DetectNameAbility(g)
local R, l, S = next, g:GetChildren()
for g, g in R, l, S do
if table.find(m, g.Name) then
	return true
end
end
end

function GetOtherPlayerRaces()
local g = {}
for R, R in pairs(game:GetService("Players"):GetChildren()) do
if R.Name ~= t.Name then
	g[R.Name] = R.Data.Race.Value
end
end
return g
end

function CheckMultiPlayerNearDoor()
local g, R, m = next, game.Workspace.Characters:GetChildren()
local l = 0
for S, I in g, R, m do
S = GetOtherPlayerRaces()[I.Name]
l = (function() if S
		and (DetectNameAbility(I.HumanoidRootPart))
		and (
				I.HumanoidRootPart.Position
				- game:GetService("Workspace").Map["Temple of Time"][S .. "Corridor"].Door.Door.RightDoor.Union.Position
			).Magnitude
			< 100 then return l + 1 else return l end end)()
end
if l >= 2 then
return true
end
end

function CheckMultiAccount()
local g = {}
for R, R in pairs(game:GetService("Players"):GetChildren()) do
if Settings["Select Players Multi"] and Settings["Select Players Multi"][R.Name] then
	g[R.Name] = R.Data.Race.Value
end
end
return g
end

function CheckMultiTeleDoor()
local g, R, m = next, game.Workspace.Characters:GetChildren()
local l = 0
for S, I in g, R, m do
S = CheckMultiAccount()[I.Name]
l = (function() if S
		and (
				I.HumanoidRootPart.Position
				- game:GetService("Workspace").Map["Temple of Time"][S .. "Corridor"].Door.Door.RightDoor.Union.Position
			).Magnitude
			< 100 then return l + 1 else return l end end)()
end
if l >= 2 then
return true
end
end

function TrialHuman()
if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Strength") then
StrengthPart = game:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"]
if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - StrengthPart.Position).Magnitude <= 1000 then
	for g, g in pairs(game.Workspace.Enemies:GetChildren()) do
		if IsMobAlive(g) and (g.HumanoidRootPart.Position - StrengthPart.Position).Magnitude <= 1000 then
			return g
		end
	end
end
end
end

function TrialGhoul()
if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Carnage") then
if
	(
		game.Players.LocalPlayer.Character.HumanoidRootPart.Position
		- game:GetService("Workspace")._WorldOrigin.Locations["Trial of Carnage"].Position
	).Magnitude <= 1000
then
	for g, g in pairs(game.Workspace.Enemies:GetChildren()) do
		if
			IsMobAlive(g)
			and (
					g.HumanoidRootPart.Position
					- game:GetService("Workspace")._WorldOrigin.Locations["Trial of Carnage"].Position
				).Magnitude
				<= 1000
		then
			return g
		end
	end
end
end
end

function GetSeaBeastTrial()
if not game.Workspace.Map:FindFirstChild("FishmanTrial") then
return
end
local g = (function() if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water") then return (game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water")) else return nil end end)()
if g then
local R, m, l = next, game:GetService("Workspace").SeaBeasts:GetChildren()
for S, S in R, m, l do
	if
		string.find(S.Name, "SeaBeast")
		and (S:FindFirstChild("HumanoidRootPart"))
		and (S.HumanoidRootPart.Position - g.Position).Magnitude <= 1500
	then
		if S.Health.Value > 0 then
			return S
		end
	end
end
end
end

getgenv().TrialDone = false

getgenv().KillAuraDone = false

function TeleportSeabeast2(g)
if
(Vector3.new(0, g:FindFirstChild("HumanoidRootPart").Position.Y, 0) - Vector3.new(0, -60, 0)).Magnitude <= 175
then
toTarget(g.HumanoidRootPart.CFrame * CFrame.new(0, 200, 50))
else
toTarget(CFrame.new(g.HumanoidRootPart.Position.X, 140, g.HumanoidRootPart.Position.Z))
end
end

function DetectPlayerKillName()
local g, R, m, l = {}, next, game.Workspace.Characters:GetChildren()
for S, S in R, m, l do
if
	S:IsA("Model")
	and S.Name ~= game.Players.LocalPlayer.Name
	and (S:FindFirstChild("HumanoidRootPart"))
	and (S:FindFirstChild("Humanoid"))
	and S.Humanoid.Health > 0
	and (S.HumanoidRootPart.Position - Vector3.new(28718.068359375, 14887.5625, -60.5482177734375)).Magnitude
		<= 400
then
	table.insert(g, S.Name)
end
end
return g
end

getgenv().PlayerKillTrial = {}

getgenv().BlackListPlayerTrial = {}

function NameAttackTrial()
for g, R in next, getgenv().PlayerKillTrial, nil do
if not table.find(getgenv().BlackListPlayerTrial, R) then
	return R, g
end
end
end

function CheckCDSkill(g)
if not game:GetService("Players").LocalPlayer.PlayerGui.Main.Skills:FindFirstChild(g) then
equiptool(g)
return
end
local R, m, l = next, game:GetService("Players").LocalPlayer.PlayerGui.Main.Skills[g]:GetChildren()
for g, g in R, m, l do
if g:IsA("Frame") then
	if
		g.Name ~= "Template"
			and g.Title.TextColor3 == Color3.new(1, 1, 1)
			and g.Cooldown.Size == UDim2.new(0, 0, 1, -1)
		or g.Cooldown.Size == UDim2.new(1, 0, 1, -1)
	then
		return g
	end
end
end
end

function VerifyNearbyTrial()
local g, R, m, l =
{
	"Trial of the Machine",
	"Trial of Speed",
	"Trial of Strength",
	"Trial of Water",
	"Trial of the King",
	"Trial of Carnage",
	"Trial of Flames",
},
next,
workspace._WorldOrigin.Locations:GetChildren()
for S, S in R, m, l do
if table.find(g, S.Name) and t:DistanceFromCharacter(S.Position) < 1500 then
	return true
end
end
end

function AutoTrialV4()
if Settings["Auto Finish Train Quest"] and Settings["Stack Train With Trial Race"] and (CheckGoTrain()) then
return
end
local g = game.Lighting.ClockTime
if
(CheckMoon() == "Full Moon" and not (g > 5 and g < 12) or CheckMoon() == "Next Night")
and Settings["Hop Server [Trial Or Pull Lever]"]
then
if getgenv().TurnOffHOPSVPullAndTrial then
	getgenv().TurnOffHOPSVPullAndTrial:SetStage(false)
end
task.wait(3)
elseif Settings["Hop Server [Trial Or Pull Lever]"] then
HopServer()
return
end
g = GetTempleOfTime()
if not g and not VerifyNearbyTrial() then
toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
return
end
if
g and (g.FFABorder:FindFirstChild("Forcefield")) and g.FFABorder.Forcefield.Transparency == 1
or (VerifyNearbyTrial())
then
if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
	if VerifyNearbyTrial() and not getgenv().VerifyTrial then
		getgenv().VerifyTrial = true
	end
	repeat
		wait()
	until VerifyNearbyTrial()
		or not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
	local R = game.Players.LocalPlayer.Data.Race.Value
	if R == "Human" then
		repeat
			task.wait()
			local m = TrialHuman()
			if m then
				repeat
					task.wait()
					sizepart(m)
					if Settings["Select Weapon"] == "Blox Fruit" then
						toTarget(m.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
					else
						toTarget(m.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					end
					ClickM1(m)
					UsedualFlock()
				until not IsMobAlive(m)
					or not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
					or (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService(
							"Workspace"
						)._WorldOrigin.Locations["Trial of Strength"].Position).Magnitude
						> 1000
			end
		until not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
			or (
					game.Players.LocalPlayer.Character.HumanoidRootPart.Position
					- game:GetService("Workspace")._WorldOrigin.Locations["Trial of Strength"].Position
				).Magnitude
				> 1000
	elseif R == "Skypiea" then
		repeat
			task.wait()
			if
				game:GetService("Workspace")._WorldOrigin.Locations["Trial of the King"]
				and (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game:GetService(
						"Workspace"
					)._WorldOrigin.Locations["Trial of the King"].CFrame.Position).Magnitude
					<= 1000
			then
				toTarget(game:GetService("Workspace").Map.SkyTrial.Model.FinishPart.CFrame)
				task.wait(3)
			end
		until not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
			or workspace.Map:FindFirstChild("Temple of Time") and workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency == 0
			or t:DistanceFromCharacter(game:GetService("Workspace").Map.SkyTrial.Model.FinishPart.Position)
				> 1000
	elseif R == "Fishman" then
		local m = (function() if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water") then return (game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Trial of Water")) else return nil end end)()
		if m and (m.Position - t.Character.HumanoidRootPart.Position).Magnitude < 1500 then
			local m = GetSeaBeastTrial()
			repeat
				task.wait()
				if m then
					local l = m:FindFirstChild("HumanoidRootPart")
					getgenv().AimPos = CFrame.new(l.Position.X, 40, l.Position.Z)
					TeleportSeabeast2(m)
					if t:DistanceFromCharacter(l.Position) < 400 then
						AutoAllSkill()
					end
				end
			until not m
				or not m.Parent
				or m.Health.Value == 0
				or not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
				or workspace.Map:FindFirstChild("Temple of Time") and workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency == 0
				or t:DistanceFromCharacter(
						game:GetService("Workspace")._WorldOrigin.Locations
							:FindFirstChild("Trial of Water").Position
					)
					> 1000
		end
	elseif R == "Mink" then
		repeat
			task.wait()
			if
				(
					game.Players.LocalPlayer.Character.HumanoidRootPart.Position
					- game:GetService("Workspace")._WorldOrigin.Locations["Trial of Speed"].Position
				).Magnitude <= 1000
			then
				toTarget(game:GetService("Workspace").StartPoint.CFrame * CFrame.new(0, 2, 0))
			end
		until not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
			or t:DistanceFromCharacter(
					game:GetService("Workspace")._WorldOrigin.Locations
						:FindFirstChild("Trial of Speed").Position
				)
				> 1000
	elseif R == "Ghoul" then
		repeat
			task.wait()
			local m = TrialGhoul()
			if m then
				repeat
					task.wait()
					sizepart(m)
					if Settings["Select Weapon"] == "Blox Fruit" then
						toTarget(m.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
					else
						toTarget(m.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					end
					UsedualFlock()
					ClickM1(m)
				until not IsMobAlive(m)
					or not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
					or t:DistanceFromCharacter(
							game:GetService("Workspace")._WorldOrigin.Locations
								:FindFirstChild("Trial of Carnage").Position
						)
						> 1000
			end
		until not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
			or t:DistanceFromCharacter(
					game:GetService("Workspace")._WorldOrigin.Locations
						:FindFirstChild("Trial of Carnage").Position
				)
				> 1000
	elseif R == "Cyborg" then
		repeat
			task.wait()
			toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
		until not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
	end
else
	if not g then
		return
	end
	local R = g[t.Data.Race.Value .. "Corridor"].Door.Door.RightDoor.Union
	if t:DistanceFromCharacter(R.Position) > 8 then
		toTarget(R.CFrame)
	end
	if Settings["Multi Trial"] and (CheckMultiTeleDoor()) and t:DistanceFromCharacter(R.Position) <= 8 then
		game:service("VirtualInputManager"):SendKeyEvent(true, "T", false, game)
		task.wait()
		game:service("VirtualInputManager"):SendKeyEvent(false, "T", false, game)
		return
	end
	if Settings["Auto Turn On V3 Near Door"] and (CheckMultiPlayerNearDoor()) then
		game:service("VirtualInputManager"):SendKeyEvent(true, "T", false, game)
		task.wait()
		game:service("VirtualInputManager"):SendKeyEvent(false, "T", false, game)
	end
end
elseif getgenv().VerifyTrial then
if not Settings["Multi Trial"] and not Settings["Auto Reset Character"] then
	Settings["Auto Trial"] = false
	ToggleAutoTrial:SetStage(false)
end
getgenv().VerifyTrial = false
end
end

function PlayerTrial()
local g = workspace.Map["Temple of Time"].FFABorder.Forcefield
local R, m = g.Position, g.Size
for l, S in pairs((workspace:FindPartsInRegion3(Region3.new(R - m / 2, R + m / 2), nil, 1 / 0))) do
l = S.Parent
if l and (l:FindFirstChild("Humanoid")) then
	g = game.Players:GetPlayerFromCharacter(l)
	if g and g.Name ~= t.Name and g.Character.Humanoid.Health > 0 then
		return g.Character
	end
end
end
end

local g

function hasCooldownChanged(R)
local m, l = R:GetAttributes(), g
if not l then
g = R:GetAttributes()
end
for R, l in next, m, nil do
if
	(
		string.find(R, "GunCooldown")
		or (string.find(R, "MeleeCooldown"))
		or (string.find(R, "SwordCooldown"))
		or (string.find(R, "BloxFruitCooldown"))
	) and l > 0
then
	if g[R] ~= l then
		g = m
		return true
	end
end
end
return false
end

spawn(function()
while task.wait(0.1) do
pcall(function()
	if Settings["Kill players When complete Trial"] then
		if
			workspace.Map:FindFirstChild("Temple of Time")
			and workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency ~= 1
		then
			if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
				local g, R = PlayerTrial(), false
				if g then
					repeat
						task.wait()
						task.spawn(function()
							if not game:GetService("Lighting").Blur.Enabled then
								game:GetService("VirtualInputManager"):SendKeyEvent(true, "E", false, game)
								task.wait()
								game:GetService("VirtualInputManager"):SendKeyEvent(false, "E", false, game)
								task.wait(3)
							end
							getgenv().AimPos = g.HumanoidRootPart.CFrame
						end)
						if hasCooldownChanged(g) then
							local m = tick()
							repeat
								task.wait()
								task.spawn(getgenv().AttackFunctionnhungSuperTrial)
								t.Character.HumanoidRootPart.CFrame = g.HumanoidRootPart.CFrame
									* CFrame.new(0, 50, 0)
							until tick() - m >= 0.75
							R = false
						else
							if R then
								return
							end
							t.Character.HumanoidRootPart.CFrame = g.HumanoidRootPart.CFrame
								* CFrame.new(0, 0, 4)
						end
						task.spawn(getgenv().AttackFunctionnhungSuperTrial)
						equiptool(NameWeapon(Settings["Select Weapon Attack Trial"]))
						if
							Settings["Use Skill when Kill Player"]
							or Settings["Just Use Skill when Player Active Ken"]
						then
							if
								Settings["Just Use Skill when Player Active Ken"]
									and (game.Players[g.Name]:GetAttribute("KenActive"))
								or not Settings["Just Use Skill when Player Active Ken"]
							then
								task.spawn(function()
									local R = CheckCDSkill(NameWeapon(Settings["Select Weapon Attack Trial"]))
									if R then
										game:GetService("VirtualInputManager")
											:SendKeyEvent(true, R.Name, false, game)
										task.wait(0.05)
										game:GetService("VirtualInputManager")
											:SendKeyEvent(false, R.Name, false, game)
									end
								end)
							end
						end
					until not g
						or not g.Parent
						or g.Humanoid.Health <= 0
						or not Settings["Kill players When complete Trial"]
						or not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
						or t.Character.Humanoid.Health <= 0
				end
			end
		end
	end
end)
end
end)

spawn(function()
while task.wait(0.1) do
if Settings["Auto Trial"] then
	local g, R = pcall(function()
		AutoTrialV4()
	end)
	if R then
		print(g, R)
	end
end
pcall(function()
	if
		workspace.Map:FindFirstChild("Temple of Time")
		and workspace.Map["Temple of Time"].FFABorder.Forcefield.Transparency ~= 1
	then
		if Settings["Auto Reset Character"] then
			t.Character.Humanoid.Health = 0
		end
	end
end)
end
end)

GetItemsMain = Main.CreatePage({ Page_Name = "Get and Upgrade Items", Page_Title = "Get & Upgrade Items" })

GetItemsSection = GetItemsMain.CreateSection("Yama / Tushita / Cursed Dual Katana")

-- Same NPCs, purchase commands, <8 stud check and NPC-relative tween.
-- Use donor DetectNpc with a Buy-Melee-only smooth host movement option.
-- No spawn bypass, vertical snap, <100-stud snap or added +3 Y offset.
    local styles = {
        {"Black Leg", "Dark Step Teacher", "BuyBlackLeg"},
        {"Fishman Karate", "Water Kung-fu Teacher", "BuyFishmanKarate"},
        {"Electro", "Mad Scientist", "BuyElectro"},
        {"Dragon Breath", "Sabi", "DragonClaw"},
        {"SuperHuman", "Martial Arts Master", "BuySuperhuman"},
        {"Death Step", "Phoeyu, the Reformed", "BuyDeathStep"},
        {"Sharkman Karate", "Sharkman Teacher", "BuySharkmanKarate"},
        {"Electric Claw", "Previous Hero", "BuyElectricClaw"},
        {"Dragon Talon", "Uzoth", "BuyDragonTalon"},
        {"God Human", "Ancient Monk", "BuyGodhuman"},
        {"Sanguine Art", "Shafi", "BuySanguineArt"},
    }
    -- Transient, matching donor notsave: no saved toggles auto-start on load.
    local runs = {}
    local mounted = false
    local statusLabel
    local function setStatus(text)
        if statusLabel then pcall(function() statusLabel:SetDesc(text) end) end
    function BuyMeleeActive()
        for _, run in pairs(runs) do if run.enabled then return true end end
        return false
    end
    local function setEnabled(style, value)
        local key = style[1]
        local run = runs[key]
        if not run then run = {token = 0, enabled = false}; runs[key] = run end
        local enabled = value == true
        if enabled and run.enabled and run.running == run.token then return end
        run.token += 1
        local token = run.token
        run.enabled = enabled
        local function current() return run.enabled and run.token == token end
        if not enabled then
            StopTween()
            if not BuyMeleeActive() then setStatus("Off") end
            return
        end
        run.running = token
        run.lastPurchase = nil
        -- Clear a previous host movement before taking over the shop route.
        StopTween()
        task.spawn(function()
            while current() do
                task.wait(0.1)
                if not current() then break end
                local ok, err = pcall(function()
                    local character = t.Character
                    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                    local playerRoot = character and character:FindFirstChild("HumanoidRootPart")
                    if not humanoid or humanoid.Health <= 0 or not playerRoot then
                        setStatus(key .. ": chá» nhÃ¢n váº­t há»i sinh")
                        return
                    end
                    local npc = DetectNpc(style[2])
                    if not current() then return end
                    local npcRoot = npc and npc:FindFirstChild("HumanoidRootPart")
                    if not npcRoot then
                        setStatus(key .. ": chÆ°a tÃ¬m tháº¥y " .. style[2] .. " á» Sea hiá»n táº¡i")
                        return
                    end
                    if t:DistanceFromCharacter(npcRoot.Position) < 8 then
                        setStatus(key .. ": gá»­i yÃªu cáº§u mua (cáº§n Äá»§ Äiá»u kiá»n cá»§a game)")
                        if not run.lastPurchase or os.clock() - run.lastPurchase >= 1 then
                            run.lastPurchase = os.clock()
                            if style[3] == "DragonClaw" then
                                CommF:InvokeServer("BlackbeardReward", "DragonClaw", "1")
                                if not current() then return end
                                CommF:InvokeServer("BlackbeardReward", "DragonClaw", "2")
                            else
                                CommF:InvokeServer(style[3])
                            end
                        end
                    else
                        setStatus(key .. ": Äáº¿n " .. style[2])
                    end
                    if current() and t.Character == character and humanoid.Health > 0 then
                        _tp(npcRoot.CFrame * CFrame.new(0, 4, 4), {BuyMeleeSafe = true})
                    end
                end)
                if not ok and current() then
                    if not run.lastError or os.clock() - run.lastError >= 5 then
                        run.lastError = os.clock()
                        warn("[SkiTaKi Buy Melee] " .. key, err)
                    end
                    setStatus(key .. ": Äang thá»­ láº¡i â xem console náº¿u lá»i láº·p láº¡i")
                end
            end
            if run.running == token then run.running = nil end
        end)
    end
    function MountBuyMeleeUI(tab)
        if mounted then return end
        mounted = true
        statusLabel = tab:AddParagraph({Title = "Buy Melee", Content = "Chá» báº­t má»t vÃµ má»i láº§n. Táº¯t sau khi mua xong."})
        for index, style in ipairs(styles) do
            tab:AddToggle({
                Name = style[1], Flag = "LicBuyMelee_" .. index,
                Description = "",
                Default = false,
                Callback = function(value) setEnabled(style, value) end,
            })
        end
    end
end

local SoulRun = {generation = 0, running = nil, status = "Off"}
local SoulContexts = setmetatable({}, {__mode = "k"})
local SoulCancelled = {}
local SoulUI
local function SoulContextValid(context)
    if not context then return true end
    if context.generation ~= SoulRun.generation or not Settings["Auto Soul Guitar"] then return false end
    local character = t.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    return humanoid ~= nil and humanoid.Health > 0 and character:FindFirstChild("HumanoidRootPart") ~= nil
end
local function SoulSetStatus(value)
    local context = SoulContexts[coroutine.running()]
    if context and context.generation ~= SoulRun.generation then return end
    SoulRun.status = value
end
local function SoulWait(seconds)
    local context = SoulContexts[coroutine.running()]
    if not SoulContextValid(context) then error(SoulCancelled, 0) end
    local delaySeconds = math.max(tonumber(seconds) or 0, 0)
    if delaySeconds == 0 then
        task.wait()
    else
        local deadline = os.clock() + delaySeconds
        repeat
            task.wait(math.min(0.1, math.max(0, deadline - os.clock())))
            if not SoulContextValid(context) then error(SoulCancelled, 0) end
        until os.clock() >= deadline
    end
    if not SoulContextValid(context) then error(SoulCancelled, 0) end
    return delaySeconds
end
local function SoulRecordProgress(progress)
    if type(progress) ~= "table" then
        SoulSetStatus("Chá» Full Moon / nháº­n quest á» gravestone")
        return
    end
    for _, key in ipairs({"Swamp", "Gravestones", "Ghost", "Trophies", "Pipes"}) do
        if not progress[key] then SoulSetStatus("Puzzle: " .. key); return end
    end
    SoulSetStatus("Puzzle hoÃ n táº¥t â kiá»m tra/mua Soul Guitar")
end
local function SoulReleaseInput()
    pcall(function() game:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, game) end)
end
function SoulGuitarRunning()
    return Settings["Auto Soul Guitar"] == true and SoulRun.running == SoulRun.generation
end
local SoulSpawnVisited = {}
local function SoulNextSpawnName(names)
    for _, name in ipairs(names) do
        if not table.find(SoulSpawnVisited, name) then return name end
    end
end
local SoulLastHop = -math.huge
local SoulDecodeJob
local function SoulFullMoonHop()
    if os.clock() - SoulLastHop < 10 then return end
    SoulLastHop = os.clock()
    SoulSetStatus("TÃ¬m server Full Moon")
    local ok, response = pcall(function()
        return ExploitReq({Url = "https://raw.banana-hub.xyz/api/data/recent?name=FullMoon&limit=100", Method = "GET"})
    end)
    SoulWait()
    if not ok or type(response) ~= "table" or type(response.Body) ~= "string" then
        SoulSetStatus("KhÃ´ng láº¥y ÄÆ°á»£c server Full Moon â chá»/thá»­ láº¡i")
        return
    end
    local decoded, servers = pcall(function() return game:GetService("HttpService"):JSONDecode(response.Body) end)
    if not decoded or type(servers) ~= "table" or type(servers.data) ~= "table" then
        SoulSetStatus("Danh sÃ¡ch Full Moon khÃ´ng há»£p lá» â chá»/thá»­ láº¡i")
        return
    end
    for _, server in pairs(servers.data) do
        SoulWait()
        if type(server) == "table" and server.name == "FullMoon" then
            local job = server.jobid
            if type(job) == "string" and string.find(job, "Sus", 1, true) then
                if not SoulDecodeJob then
                    local loaded, _, decoder = pcall(f)
                    if loaded and type(decoder) == "function" then SoulDecodeJob = decoder end
                end
                local valid, value = pcall(function() return SoulDecodeJob(job) end)
                job = valid and value or nil
            end
            if type(job) == "string" and #job > 0 and job ~= game.JobId and not Settings[job]
                and (not server.placeid or tonumber(server.placeid) == game.PlaceId)
                and (not server.Players or (tonumber(server.Players) and tonumber(server.Players) < game.Players.MaxPlayers))
                and not CheckIsplayingRaid() then
                SoulSetStatus("Hop Full Moon")
                game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", job)
                SaveSettings(job, true)
                SoulWait(5)
                return
            end
        end
    end
    SoulSetStatus("ChÆ°a cÃ³ server Full Moon phÃ¹ há»£p â chá»/thá»­ láº¡i")
end

function CountZombie(g)
local R = 0
for m, m in pairs(game.workspace.Enemies:GetChildren()) do
R = (function() if m.Name == "Living Zombie" and m:FindFirstChild("Humanoid") and m.Humanoid.Health > 0 then return (function() if not g then return R + 1 else return R end end)() else return R end end)()
end
return R
end
BlankTablets = { "Segment6", "Segment2", "Segment8", "Segment9", "Segment5" }
Trophy =
{ Segment1 = "Trophy1", Segment3 = "Trophy2", Segment4 = "Trophy3", Segment7 = "Trophy4", Segment10 = "Trophy5" }
Pipes = {
Part1 = "Really black",
Part2 = "Really black",
Part3 = "Dusty Rose",
Part4 = "Storm blue",
Part5 = "Really black",
Part6 = "Parsley green",
Part7 = "Really black",
Part8 = "Dusty Rose",
Part9 = "Really black",
Part10 = "Storm blue",
}
function DetectHighHealthMob(g)
local R, m = 0
for l, S in pairs(game.Workspace.Enemies:GetChildren()) do
if (typeof(g) == "table" and (table.find(g, S.Name)) or S.Name == g) and (IsMobAlive(S)) then
	l = S.Humanoid.Health
	if l > R then
		R, m = l, S
	end
end
end
return m
end
function GuitarPuzzleProgress()
local progress = CommF:InvokeServer("GuitarPuzzleProgress", "Check")
SoulWait()
SoulRecordProgress(progress)
if progress and type(progress) ~= "table" then return end
if not progress then
if
	game.Lighting.Sky.MoonTextureId == "http://www.roblox.com/asset/?id=9709149431"
	and (game.Lighting.ClockTime > 16 or game.Lighting.ClockTime < 5)
then
	if t:DistanceFromCharacter(Vector3.new(-8654.314453125, 140.9499053955078, 6167.5283203125)) > 50 then
		toTarget(CFrame.new(-8654.314453125, 140.9499053955078, 6167.5283203125))
	end
	CommF:InvokeServer("gravestoneEvent", 2)
	CommF:InvokeServer("gravestoneEvent", 2, true)
	SoulWait(1)
else
	A.CreateNoti({ Title = "Sus Hub", Desc = "Hop Full Moon", ShowTime = 5 })
	SoulFullMoonHop()
end
else
if t.PlayerGui.Main.Dialogue.Visible then
	game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
	game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
end
if not progress.Swamp then
	if
		(
			CFrame.new(-10171.7607421875, 138.62667846679688, 6008.0654296875).Position
			- t.Character.HumanoidRootPart.Position
		).Magnitude > 100
	then
		toTarget(CFrame.new(-10171.7607421875, 158.62667846679688, 6008.0654296875))
	elseif CountZombie() == 6 then
		repeat
			SoulWait()
			local g = (DetectHighHealthMob("Living Zombie"))
			repeat
				SoulWait()
				g = DetectHighHealthMob("Living Zombie")
				if not IsMobAlive(g) then break end
				sizepart(g)
				UsedualFlock()
				ClickM1(g)
				if Settings["Select Weapon"] == "Blox Fruit" then
					toTarget(g.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
				else
					toTarget(g.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
				end
			until not IsMobAlive(g)
		until CountZombie() == 0
	end
	return
elseif not progress.Gravestones then
	if t:DistanceFromCharacter(Vector3.new(-8761.4765625, 142.10487365722656, 6086.07861328125)) > 50 then
		toTarget(CFrame.new(-8761.4765625, 142.10487365722656, 6086.07861328125))
	else
		local g = {
			game.workspace.Map["Haunted Castle"].Placard1.Right.ClickDetector,
			game.workspace.Map["Haunted Castle"].Placard2.Right.ClickDetector,
			game.workspace.Map["Haunted Castle"].Placard3.Left.ClickDetector,
			game.workspace.Map["Haunted Castle"].Placard4.Right.ClickDetector,
			game.workspace.Map["Haunted Castle"].Placard5.Left.ClickDetector,
			game.workspace.Map["Haunted Castle"].Placard6.Left.ClickDetector,
			game.workspace.Map["Haunted Castle"].Placard7.Left.ClickDetector,
		}
		for R, R in pairs(g) do
			fireclickdetector(R)
		end
	end
elseif not progress.Ghost then
	if t:DistanceFromCharacter(Vector3.new(-9755.6591796875, 271.0661315917969, 6290.61474609375)) > 50 then
		toTarget(CFrame.new(-9755.6591796875, 271.0661315917969, 6290.61474609375))
	end
	CommF:InvokeServer("GuitarPuzzleProgress", "Ghost")
	SoulWait(3)
elseif not progress.Trophies then
	if t:DistanceFromCharacter(Vector3.new(-9530.0126953125, 6.104853630065918, 6054.83349609375)) > 50 then
		toTarget(CFrame.new(-9530.0126953125, 6.104853630065918, 6054.83349609375))
	end
	local g = game.workspace.Map["Haunted Castle"].Tablet
	for R, m in pairs(BlankTablets) do
		R = g[m]
		if R.Line.Position.X ~= -9707.86328125 then
			repeat
				SoulWait()
				fireclickdetector(R.ClickDetector)
			until R.Line.Position.X == -9707.86328125
		end
	end
	for R, m in pairs(Trophy) do
		local l = tostring(game.workspace.Map["Haunted Castle"].Trophies.Quest[m].Handle.CFrame):split(", ")[4]
		m = (function() if l == "1" or l == "-1" then return "90" else return "180" end end)()
		if not string.find(tostring(g[R].Line.Rotation.Z), m) then
			repeat
				SoulWait()
				fireclickdetector(g[R].ClickDetector)
			until string.find(tostring(g[R].Line.Rotation.Z), m)
			print(R, m)
		end
	end
elseif not progress.Pipes then
	for g, R in pairs(Pipes) do
		local m = game.workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model[g]
		if m.BrickColor.Name ~= R then
			repeat
				SoulWait()
				fireclickdetector(m.ClickDetector)
			until m.BrickColor.Name == R
		end
	end
end
end
end
function DetectRequestSoulGuitar()
local g, R, m = {}
if not CheckCountItem("Ectoplasm", 250) then
m, g, R =
	"TravelDressrosa",
	{ "Ship Deckhand", "Ship Steward", "Ship Officer", "Ship Engineer" },
	getgenv().CheckPlaceId2
elseif not CheckCountItem("Bones", 500) then
m, g, R =
	"TravelZou",
	{ "Reborn Skeleton", "Demonic Soul", "Living Zombie", "Posessed Mummy" },
	getgenv().CheckPlaceId
end
return g, R, m
end
function AutoSoulGuitar()
SoulWait()
SoulSetStatus("Kiá»m tra Soul Guitar / nguyÃªn liá»u")
if
game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("soulGuitarBuy", true)
== "[You already own this item.]"
then
SoulSetStatus("ÄÃ£ sá» há»¯u Soul Guitar")
SoulWait(5)
return
end
if t.Data.Fragments.Value < 5000 then
SoulSetStatus("Cáº§n Ã­t nháº¥t 5000 Fragments (khÃ´ng tá»± farm Fragments)")
SoulWait(5)
return
end
if CheckCountItem("Dark Fragment", 1) and (CheckCountItem("Ectoplasm", 250)) and (CheckCountItem("Bones", 500)) then
game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("soulGuitarBuy", true)
game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("soulGuitarBuy")
if game.PlaceId == getgenv().CheckPlaceId then
	GuitarPuzzleProgress()
else
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
end
return
end
if not CheckCountItem("Dark Fragment", 1) then
SoulSetStatus("Dark Fragment: tÃ¬m Fist of Darkness / ÄÃ¡nh Darkbeard")
if game.PlaceId == getgenv().CheckPlaceId2 then
	if CheckNameBoss("Darkbeard") then
		local g = CheckNameBoss("Darkbeard")
		if g then
			repeat
				SoulWait()
				if not IsMobAlive(g) then break end
				sizepart(g)
				if Settings["Select Weapon"] == "Blox Fruit" then
					toTarget(g.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
				else
					toTarget(g.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
				end
				UsedualFlock()
				ClickM1(g)
			until not IsMobAlive(g) or not Settings["Auto Soul Guitar"]
		end
	elseif
		t.Character:FindFirstChild("Fist of Darkness") or (t.Backpack:FindFirstChild("Fist of Darkness"))
	then
		if
			(
				game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection.Position
				- t.Character.HumanoidRootPart.Position
			).Magnitude <= 5
		then
			equiptool("Fist of Darkness")
			firetouchinterest(
				game.Players.LocalPlayer.Character["Fist of Darkness"].Handle,
				game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection,
				0
			)
			firetouchinterest(
				game.Players.LocalPlayer.Character["Fist of Darkness"].Handle,
				game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection,
				1
			)
			firetouchinterest(
				t.Character.HumanoidRootPart,
				game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection,
				0
			)
			firetouchinterest(
				t.Character.HumanoidRootPart,
				game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection,
				1
			)
		else
			toTarget(game:GetService("Workspace").Map.DarkbeardArena.Summoner.Detection.CFrame)
		end
	else
		local g = GetNearestChest()
		if g then
			local R
			repeat
				SoulWait()
				if not g or not g.Parent then break end
				if
					(game.Players.LocalPlayer.Character.HumanoidRootPart.Position - g.Position).Magnitude <= 5
				then
					if not R then
						R = (tick())
					elseif tick() - R >= 5 then
						Instance.new("IntValue", g).Name = "Ignored"
						SoulWait(0.5)
					end
					game:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, game)
					SoulWait()
					game:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, game)
					TweenManager.CancelCurrent()
				end
				toTarget(g.CFrame, true)
			until not g
				or not g.Parent
				or not Settings["Auto Soul Guitar"]
				or (t.Character:FindFirstChild("Fist of Darkness"))
				or (t.Backpack:FindFirstChild("Fist of Darkness"))
				or (g:GetAttribute("IsDisabled"))
				or (g:FindFirstChild("Ignored"))
				or not g:FindFirstChild("TouchInterest")
		else
			local g = PathFindChest()
			if g then
				toTarget(g.Part.CFrame)
				if
					(g.Part.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
					or (GetNearestChest())
				then
					Instance.new("IntValue", g).Name = "Ignored"
				end
			else
				print("delete")
				for g, g in pairs(game:GetService("Workspace")._WorldOrigin.PlayerSpawns.Pirates:GetChildren()) do
					if g:FindFirstChild("Ignored") then
						g:FindFirstChild("Ignored"):Destroy()
					end
				end
			end
		end
	end
else
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelDressrosa")
end
else
SoulSetStatus("Farm Ectoplasm / Bones")
local g, R, m = DetectRequestSoulGuitar()
if game.PlaceId == R then
	local R = DetectMob(g)
	if R then
		repeat
			SoulWait()
			if not IsMobAlive(R) then break end
			sizepart(R)
			BringMob(R)
			UsedualFlock()
			ClickM1(R)
			if Settings["Select Weapon"] == "Blox Fruit" then
				toTarget(R.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
			else
				toTarget(R.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
			end
		until not IsMobAlive(R) or not Settings["Auto Soul Guitar"]
	elseif typeof(g) == "table" then
		if #SoulSpawnVisited >= #g then
			SoulSpawnVisited = {}
			return
		end
		local R = DetectPartSpawnMob(SoulNextSpawnName(g))
		if R then
			table.insert(SoulSpawnVisited, SoulNextSpawnName(g))
			repeat
				SoulWait()
				toTarget(R.CFrame * CFrame.new(0, 60, 0))
			until (R.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
				or (DetectMob(g))
				or not Settings["Auto Soul Guitar"]
			SoulWait(1)
		end
	else
		local R = DetectPartSpawnMob(g, true)
		if R then
			Instance.new("IntValue", R).Name = "Ignored"
			repeat
				SoulWait()
				toTarget(R.CFrame * CFrame.new(0, 60, 0))
			until (R.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
				or (DetectMob(g))
				or not Settings["Auto Soul Guitar"]
			SoulWait(1)
		else
			DeleteIgnoredMobSpawn()
		end
	end
else
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(m)
end
end
end

function SetSoulGuitarEnabled(enabled)
    enabled = enabled == true
    if enabled and SoulGuitarRunning() then return end
    SaveSettings("Auto Soul Guitar", enabled)
    SoulRun.generation += 1
    local generation = SoulRun.generation
    SoulReleaseInput()
    if not enabled then
        SoulRun.status = "Off"
        StopTween()
        return
    end
    SoulRun.running = generation
    SoulRun.status = "Äang kiá»m tra nguyÃªn liá»u / quest"
    SoulSpawnVisited = {}
    task.spawn(function()
        local thread = coroutine.running()
        local context = {generation = generation}
        SoulContexts[thread] = context
        while Settings["Auto Soul Guitar"] and generation == SoulRun.generation do
            if SoulContextValid(context) then
                local ok, err = pcall(AutoSoulGuitar)
                if not ok and err ~= SoulCancelled and generation == SoulRun.generation then
                    SoulSetStatus("Äang thá»­ láº¡i â xem console náº¿u lá»i láº·p láº¡i")
                    if not SoulRun.lastError or os.clock() - SoulRun.lastError > 5 then
                        SoulRun.lastError = os.clock()
                        warn("[SkiTaKi Soul Guitar]", err)
                    end
                    SoulReleaseInput()
                    task.wait(1)
                end
            else
                SoulSetStatus("Chá» nhÃ¢n váº­t há»i sinh")
            end
            task.wait(0.1)
        end
        SoulContexts[thread] = nil
        if SoulRun.running == generation then SoulRun.running = nil end
    end)
end
function MountSoulGuitarUI(tab)
    if SoulUI then return end
    SoulUI = tab:AddParagraph({Title = "Soul Guitar Quest", Content = SoulRun.status})
    tab:AddToggle({
        Name = "Auto Soul Guitar", Flag = "Q_47",
        Description = "Tá»± láº¥y nguyÃªn liá»u vÃ  lÃ m puzzle (cáº§n sáºµn 5000 Fragments)",
        Default = Settings["Auto Soul Guitar"] == true,
        Callback = SetSoulGuitarEnabled,
    })
    task.spawn(function()
        while task.wait(0.5) do
            pcall(function() SoulUI:SetDesc(SoulRun.status) end)
        end
    end)
    if Settings["Auto Soul Guitar"] then SetSoulGuitarEnabled(true) end
end

-- Sword workers: source quest routines, with cancellable waits and single-worker ownership.
local SwordRuns = {}
local SwordContexts = setmetatable({}, {__mode = "k"})
local SwordCancelled = {}
local ReceivingSwordDamage = nil
local function SwordContextValid(context)
    if not context then return true end
    local run = SwordRuns[context.key]
    if not run or run.token ~= context.token or not Settings[context.key] then return false end
    local char = t.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    return hum ~= nil and hum.Health > 0 and char:FindFirstChild("HumanoidRootPart") ~= nil
end
local function SwordWait(seconds)
    local context = SwordContexts[coroutine.running()]
    if not SwordContextValid(context) then error(SwordCancelled, 0) end
    local duration = math.max(tonumber(seconds) or 0, 0)
    if duration == 0 then
        task.wait()
    else
        local deadline = os.clock() + duration
        repeat
            task.wait(math.min(0.1, math.max(0, deadline - os.clock())))
            if not SwordContextValid(context) then error(SwordCancelled, 0) end
        until os.clock() >= deadline
    end
    if not SwordContextValid(context) then error(SwordCancelled, 0) end
end
SwordTaskWait = function(seconds)
    SwordWait(seconds)
    return tonumber(seconds) or 0.03
end
local function SwordReceiveDamage(enabled)
    local context = SwordContexts[coroutine.running()]
    if enabled then
        ReceivingSwordDamage = context
        getgenv().ReceivingCDKDamage = true
    elseif ReceivingSwordDamage == context then
        ReceivingSwordDamage = nil
        getgenv().ReceivingCDKDamage = false
    end
end
local function SwordNearDimension(name, radius)
    local origin = workspace:FindFirstChild("_WorldOrigin")
    local locations = origin and origin:FindFirstChild("Locations")
    local dimension = locations and locations:FindFirstChild(name)
    local root = t.Character and t.Character:FindFirstChild("HumanoidRootPart")
    return dimension ~= nil and root ~= nil and (dimension.Position - root.Position).Magnitude < radius
end
local function RunSwordFeature(key, enabled, action)
    local run = SwordRuns[key]
    if not run then run = {token = 0}; SwordRuns[key] = run end
    enabled = enabled == true
    if enabled and Settings[key] and run.running == run.token then return end
    SaveSettings(key, enabled)
    run.token += 1
    local token = run.token
    if not enabled then
        if ReceivingSwordDamage and ReceivingSwordDamage.key == key then
            ReceivingSwordDamage = nil
            getgenv().ReceivingCDKDamage = false
        end
        StopTween()
        return
    end
    if game.PlaceId ~= getgenv().CheckPlaceId then
        SaveSettings(key, false)
        A.CreateNoti({Title = "SkiTaKi", Desc = key .. ": requires Third Sea", ShowTime = 5})
        return
    end
    run.running = token
    task.spawn(function()
        local context = {key = key, token = token}
        SwordContexts[coroutine.running()] = context
        local lastErrorAt = -math.huge
        while Settings[key] and run.token == token do
            if SwordContextValid(context) then
                Settings["Select Weapon"] = HostGlobal.ChooseWP or Settings["Select Weapon"] or "Melee"
                local ok, err = pcall(action)
                SwordReceiveDamage(false)
                if not ok and err ~= SwordCancelled and os.clock() - lastErrorAt >= 5 then
                    lastErrorAt = os.clock()
                    warn("[SkiTaKi Merge] " .. key .. ": " .. tostring(err))
                end
            end
            task.wait(0.15)
        end
        SwordReceiveDamage(false)
        SwordContexts[coroutine.running()] = nil
        if run.running == token then run.running = nil end
    end)
end

StartGood = true

function QuestGood3()
AllNPCS = {}
for g, g in pairs(game:GetService("Workspace").NPCs:GetChildren()) do
table.insert(AllNPCS, g)
end
for g, g in pairs(game:GetService("ReplicatedStorage").NPCs:GetChildren()) do
table.insert(AllNPCS, g)
end
for g, g in pairs(AllNPCS) do
if g.Name:match("Luxury Boat Dealer") then
	t.Character.HumanoidRootPart.CFrame = g.HumanoidRootPart.CFrame
	game:GetService("ReplicatedStorage").Remotes.CommF_
		:InvokeServer(unpack({ [1] = "CDKQuest", [2] = "BoatQuest", [3] = g }))
end
end
end

function QuestGood4()
if
(game.Players.LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(
	-5543.5327148438,
	313.80062866211,
	-2964.2585449219
)).magnitude > 1000
then
toTarget(CFrame.new(-5543.5327148438, 313.80062866211, -2964.2585449219))
else
local g = GetPirateRaid() or (GetPirateRaid(true))
if g then
	repeat
		SwordWait()
		equiptool(NameWeapon("Sword"))
		sizepart(g)
		ClickM1(g)
		if Settings["Select Weapon"] == "Blox Fruit" then
			toTarget(g.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
		else
			toTarget(g.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
		end
	until not IsMobAlive(g)
else
	if
		(Settings["Select Method Hop CDK1"] or {})["Hop Raid Castle [ Delay 20s Hop Because check Raids Castle ]"]
	then
		A.CreateNoti({
			Title = "Sus Hub",
			Desc = "Waiting 20s for check raid castle if dont have will Server",
			ShowTime = 5,
		})
		local g = tick()
		repeat
			SwordWait()
		until GetPirateRaid() or (GetPirateRaid(true)) or tick() - g >= 20
		if not (GetPirateRaid() or (GetPirateRaid(true))) then
			SpecialHop("Raid Castle")
		end
	else
		A.CreateNoti({ Title = "Sus Hub", Desc = "Waint Raid Castle", ShowTime = 5 })
	end
	SwordWait(5)
end
end
end

function TourchGood5()
return (function() if game:GetService("Workspace").Map.HeavenlyDimension.Torch1.ProximityPrompt.Enabled then return "1" else return (function() if game:GetService("Workspace").Map.HeavenlyDimension.Torch2.ProximityPrompt.Enabled then return "2" else return (function() if game:GetService("Workspace").Map.HeavenlyDimension.Torch3.ProximityPrompt.Enabled then return "3" else return nil end end)() end end)() end end)()
end

function DetectMobCDK()
for g, g in pairs(game.Workspace.Enemies:GetChildren()) do
if
	g:IsA("Model")
	and (g:FindFirstChild("Humanoid"))
	and g.Humanoid.Health > 0
	and t:DistanceFromCharacter(g.HumanoidRootPart.Position) < 300
then
	return g
end
end
end

function DetectMobHell()
local g, R, m = next, game.Workspace.Enemies:GetChildren()
for l, l in g, R, m do
if
	l:IsA("Model")
	and (l:FindFirstChild("Humanoid"))
	and l.Humanoid.Health > 0
	and t:DistanceFromCharacter(l.HumanoidRootPart.Position) < 300
then
	return l
end
end
end

function Questgood5()
if
SwordNearDimension("Heavenly Dimension", 1000)
then
if game:GetService("Workspace").Map.HeavenlyDimension.Exit.BrickColor == BrickColor.new("Cloudy grey") then
	game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame =
		game:GetService("Workspace").Map.HeavenlyDimension.Exit.CFrame
	toTarget(game:GetService("Workspace").Map.HeavenlyDimension.Exit.CFrame)
	return
end
if DetectMobCDK() then
	repeat
		SwordWait()
		local g = DetectMobHell()
		sizepart(g)
		equiptool(NameWeapon("Sword"))
		toTarget(g.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
		getgenv().ClickM1(g)
	until not DetectMobCDK()
else
	local g = TourchGood5()
	if g then
		repeat
			SwordWait()
			if
				(
					t.Character.HumanoidRootPart.Position
					- game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. g].Position
				).Magnitude > 5
			then
				toTarget(game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. g].CFrame)
			else
				fireproximityprompt(
					game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. g].ProximityPrompt,
					0
				)
				fireproximityprompt(
					game:GetService("Workspace").Map.HeavenlyDimension["Torch" .. g].ProximityPrompt,
					1
				)
			end
		until DetectMobCDK()
		t.Character.HumanoidRootPart.CFrame = t.Character.HumanoidRootPart.CFrame * CFrame.new(0, 50, 0)
	end
end
elseif CheckNameBoss("Cake Queen") then
local g = CheckNameBoss("Cake Queen")
repeat
	SwordWait()
	sizepart(g)
	equiptool(NameWeapon("Sword"))
	ClickM1(g)
	if Settings["Select Weapon"] == "Blox Fruit" then
		toTarget(g.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
	else
		toTarget(g.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
	end
until not IsMobAlive(g) or not Settings["Auto CDK"]
StopTween(); TweenManager.CancelCurrent()
else
if Settings["Select Method Hop CDK1"] and Settings["Select Method Hop CDK1"]["Find Cake Queen"] then
	A.CreateNoti({ Title = "Sus Hub", Desc = 'Hop Server Find Cake Queen"', ShowTime = 5 })
	HopServer()
else
	A.CreateNoti({ Title = "Sus Hub", Desc = 'Wating Cake Queen"', ShowTime = 5 })
end
SwordWait(5)
end
end

function QuestEvil3()
local g, R, m = next, game.workspace.Enemies:GetChildren()
local l
for S, S in g, R, m do
l = (function() if S:IsA("Model")
		and S.Name == "Marine Commodore"
		and (S:FindFirstChild("HumanoidRootPart"))
		and S.Humanoid.Health > 0 then return S else return l end end)()
end
if not l then
GetPart = DetectPartSpawnMob("Marine Commodore")
if GetPart then toTarget(GetPart.CFrame * CFrame.new(0, 60, 0)) end
else
SwordReceiveDamage(true)
repeat
	SwordWait()
	toTarget(l.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
until t.Character.Humanoid.Health <= 0
SwordReceiveDamage(false)
end
end

function DetectMobPhaze()
local g, R, m = next, game.workspace.Enemies:GetChildren()
local l
for S, S in g, R, m do
l = (function() if S:IsA("Model")
		and (S:FindFirstChild("HumanoidRootPart"))
		and (S:FindFirstChild("HazeESP"))
		and (S:FindFirstChild("Humanoid"))
		and S.Humanoid.Health > 0 then return S else return l end end)()
end
return l
end

function checknearstpartmobspawn()
local haze = t:FindFirstChild("QuestHaze")
if not haze then return nil end
local g, R, m = next, haze:GetChildren()
for l, l in g, R, m do
if l.Value > 0 then
	return l.Name
end
end
end

function QuestEvil4()
if not checknearstpartmobspawn() then return end
if DetectMob(checknearstpartmobspawn()) then
local g = DetectMob(checknearstpartmobspawn())
repeat
	SwordWait()
	sizepart(g)
	BringMob(g)
	equiptool(NameWeapon("Sword"))
	ClickM1(g)
	if Settings["Select Weapon"] == "Blox Fruit" then
		toTarget(g.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
	else
		toTarget(g.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
	end
until not g or not g.Parent or g.Humanoid.Health == 0
else
GetPart = DetectPartSpawnMob(checknearstpartmobspawn())
if GetPart then toTarget(GetPart.CFrame * CFrame.new(0, 15, 0)) end
end
end

function TourchEvil5()
return (function() if game:GetService("Workspace").Map.HellDimension.Torch1.ProximityPrompt.Enabled then return "1" else return (function() if game:GetService("Workspace").Map.HellDimension.Torch2.ProximityPrompt.Enabled then return "2" else return (function() if game:GetService("Workspace").Map.HellDimension.Torch3.ProximityPrompt.Enabled then return "3" else return nil end end)() end end)() end end)()
end

function QuestEvil5()
if
not SwordNearDimension("Hell Dimension", 1000)
then
if not CheckNameBoss("Soul Reaper") then
	if not t.Character:FindFirstChild("Hallow Essence") and not t.Backpack:FindFirstChild("Hallow Essence") then
		local g = DetectMob(e)
		if g then
			repeat
				SwordWait()
				sizepart(g)
				BringMob(g)
				equiptool(NameWeapon("Sword"))
				ClickM1(g)
				if Settings["Select Weapon"] == "Blox Fruit" then
					toTarget(g.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
				else
					toTarget(g.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
				end
			until not IsMobAlive(g) or not Settings["Auto CDK"]
		elseif typeof(e) == "table" then
			if #N >= #e then
				N = {}
				return
			end
			local g = DetectPartSpawnMob(DetectNameTablePart(e))
			if g then
				table.insert(N, DetectNameTablePart(e))
				repeat
					SwordWait()
					toTarget(g.CFrame * CFrame.new(0, 60, 0))
				until (g.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
					or (DetectMob(e))
					or not Settings["Auto CDK"]
				SwordWait(1)
			end
		else
			local g = DetectPartSpawnMob(e, true)
			if g then
				Instance.new("IntValue", g).Name = "Ignored"
				repeat
					SwordWait()
					toTarget(g.CFrame * CFrame.new(0, 60, 0))
				until (g.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
					or (DetectMob(e))
					or not Settings["Auto CDK"]
				SwordWait(1)
			else
				DeleteIgnoredMobSpawn()
			end
		end
	elseif
		(
			t.Character.HumanoidRootPart.Position
			- game:GetService("Workspace").Map["Haunted Castle"].Summoner.Detection.Position
		).Magnitude > 8
	then
		toTarget(game:GetService("Workspace").Map["Haunted Castle"].Summoner.Detection.CFrame)
	else
		equiptool("Hallow Essence", true)
	end
else
	local g = CheckNameBoss("Soul Reaper")
	SwordReceiveDamage(true)
	repeat
		SwordWait()
		toTarget(g.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
	until t.Character.Humanoid.Health <= 0
		or SwordNearDimension("Hell Dimension", 1000)
	SwordReceiveDamage(false)
StopTween(); TweenManager.CancelCurrent()
	g = tick()
	repeat
		SwordWait()
	until tick() - g >= 5
		or SwordNearDimension("Hell Dimension", 1000)
end
else
if game:GetService("Workspace").Map.HellDimension.Exit.BrickColor == BrickColor.new("Olivine") then
	game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame =
		game:GetService("Workspace").Map.HellDimension.Exit.CFrame
	toTarget(game:GetService("Workspace").Map.HellDimension.Exit.CFrame)
	return
end
if DetectMobCDK() then
	repeat
		SwordWait()
		local g = DetectMobHell()
		sizepart(g)
		toTarget(g.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
		equiptool(NameWeapon("Sword"))
		getgenv().ClickM1(g)
	until not DetectMobCDK()
else
	local g = TourchEvil5()
	if g then
		repeat
			SwordWait()
			if
				(
					t.Character.HumanoidRootPart.Position
					- game:GetService("Workspace").Map.HellDimension["Torch" .. g].Position
				).Magnitude > 5
			then
				toTarget(game:GetService("Workspace").Map.HellDimension["Torch" .. g].CFrame)
			else
				fireproximityprompt(
					game:GetService("Workspace").Map.HellDimension["Torch" .. g].ProximityPrompt,
					0
				)
				fireproximityprompt(
					game:GetService("Workspace").Map.HellDimension["Torch" .. g].ProximityPrompt,
					1
				)
			end
		until DetectMobCDK()
		t.Character.HumanoidRootPart.CFrame = t.Character.HumanoidRootPart.CFrame * CFrame.new(0, 50, 0)
	end
end
end
end

function CheckMasterSword(g, R)
local m, l, S = next, B()
for I, I in m, l, S do
if I.Type == "Sword" and I.Name == g and I.Mastery >= R then
	return true
end
end
return false
end

function GetCDK()
if not CheckItemInventory("Tushita") or not CheckItemInventory("Yama") then
A.CreateNoti({ Title = "Sus Hub", Desc = "Get Tushita and Yama", ShowTime = 5 })
SwordWait(5)
return
end
if CheckItemInventory("Tushita") and (CheckItemInventory("Yama")) then
if not CheckMasterSword("Yama", 350) or not CheckMasterSword("Tushita", 350) then
	A.CreateNoti({ Title = "Sus Hub", Desc = "Mastery >= 350", ShowTime = 5 })
	SwordWait(5)
	return
end
if
	not t.Character:FindFirstChild("Tushita")
	and not t.Backpack:FindFirstChild("Tushita")
	and not t.Character:FindFirstChild("Yama")
	and not t.Backpack:FindFirstChild("Yama")
then
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadItem", "Tushita")
	return
end
getgenv().Good = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CDKQuest", "Progress", "Good").Good
getgenv().Evil = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CDKQuest", "Progress", "Good").Evil
local g = (function() if getgenv().Good == 4 and getgenv().Evil == 3 then return "Pedestal2" else return (function() if getgenv().Good == 3 and getgenv().Evil == 4 then return "Pedestal1" else return nil end end)() end end)()
if g then
	if
		(game:GetService("Workspace").Map.Turtle.Cursed[g].Position - t.Character.HumanoidRootPart.Position).Magnitude
		< 10
	then
		fireproximityprompt(game:GetService("Workspace").Map.Turtle.Cursed[g].ProximityPrompt)
	else
		toTarget(game:GetService("Workspace").Map.Turtle.Cursed[g].CFrame)
	end
end
if t.PlayerGui.Main.Dialogue.Visible then
	game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
	game:GetService("VirtualUser"):Button1Down(Vector2.new(0, 0))
end
if getgenv().Good == 4 and getgenv().Evil == 4 then
	if
		(
			game:GetService("Workspace").Map.Turtle.Cursed.Pedestal3.Position
			- t.Character.HumanoidRootPart.Position
		).Magnitude > 10
	then
		toTarget(game:GetService("Workspace").Map.Turtle.Cursed.Pedestal3.CFrame)
	elseif game:GetService("Workspace").Map.Turtle.Cursed.PlacedGem.Transparency == 0 then
		if not game.Workspace.Enemies:FindFirstChild("Cursed Skeleton Boss") then
			toTarget(CFrame.new(-12341.66796875, 603.3455810546875, -6550.6064453125))
		else
			local g, R, m = next, game.Workspace.Enemies:GetChildren()
			for l, l in g, R, m do
				if l:IsA("Model") and l.Name == "Cursed Skeleton Boss" and l.Humanoid.Health > 0 then
					repeat
						SwordWait()
						sizepart(l)
						equiptool(NameWeapon("Sword"))
						ClickM1(l)
						if Settings["Select Weapon"] == "Blox Fruit" then
							toTarget(l.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
						else
							toTarget(l.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
						end
					until not l or not l.Parent or l.Humanoid.Health <= 0
				end
			end
		end
	else
		fireproximityprompt(game:GetService("Workspace").Map.Turtle.Cursed.Pedestal3.ProximityPrompt)
	end
end
if getgenv().Good ~= 4 and getgenv().Good ~= -2 then
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Good")
	if getgenv().Good == -3 then
		QuestGood3()
	elseif getgenv().Good == -4 then
		QuestGood4()
	elseif getgenv().Good == -5 then
		Questgood5()
	end
else
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Evil")
	if getgenv().Evil == -3 then
		QuestEvil3()
	elseif getgenv().Evil == -4 then
		QuestEvil4()
	elseif getgenv().Evil == -5 then
		spawn(function()
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
		end)
		QuestEvil5()
	end
end
end
end

MethodHopCDk = { ["Find Cake Queen"] = false, ["Hop Raid Castle [ Delay 20s Hop Because check Raids Castle ]"] = false }

GetItemsSection.CreateDropdown(
{
Title = "Select Method Hop CDK",
List = PrepareMultiSelectList(MethodHopCDk, Settings["Select Method Hop CDK1"]),
Search = true,
Selected = true,
Default = Settings["Select Method Hop CDK1"] or nil,
},
function(g, R)
SaveSettings("Select Method Hop CDK1", g, R)
end
)

GetItemsSection.CreateToggle(
    {Title = "Auto CDK", Desc = "Third Sea", Default = Settings["Auto CDK"] or false},
    function(enabled) RunSwordFeature("Auto CDK", enabled, GetCDK) end
)

local function HasEliteQuest()
-- UI má»i: TrackedQuestFrame (game update má»i)
local ok = false
pcall(function()
local tf = t.PlayerGui:FindFirstChild("TrackedQuestFrame")
local ab = tf and tf:FindFirstChild("Frame") and tf.Frame:FindFirstChild("header") and tf.Frame.header:FindFirstChild("abandonQuestButton")
ok = (ab and ab.Visible == true) or false
end)
if ok then return true end
-- UI cÅ©: Main.Quest
pcall(function()
local q = t.PlayerGui.Main:FindFirstChild("Quest")
ok = (q and q.Visible) or false
end)
return ok
end

function GetYama()
if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("EliteHunter", "Progress") < 30 then
local g = DetectEliteHunter()
if not g then return end
if not HasEliteQuest() then
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AbandonQuest")
	SwordWait(0.5)
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter")
	SwordWait(0.5)
else
	repeat
		SwordWait()
		sizepart(g)
		local root = t.Character and t.Character:FindFirstChild("HumanoidRootPart")
		if root and g.HumanoidRootPart then
			local offset = Settings["Select Weapon"] == "Blox Fruit"
				and CFrame.new(-7, 20, 0)
				or CFrame.new(7, 20, 0)
			local targetCF = g.HumanoidRootPart.CFrame * offset
			local dist = (targetCF.Position - root.Position).Magnitude
			if dist > 20 then
				toTarget(targetCF)
			end
		end
		UsedualFlock()
		ClickM1(g)
	until not IsMobAlive(g) or not Settings["Auto Yama"]
end
else
if
	not game.Workspace.Map:FindFirstChild("Waterfall")
	or not game.Workspace.Map.Waterfall:FindFirstChild("SealedKatana")
then
	toTarget((CFrame.new(5251.900390625, 17.18115234375, 453.6025390625)))
	return
end
if
	(game.Workspace.Map.Waterfall.SealedKatana.WorldPivot.Position - t.Character.HumanoidRootPart.Position).Magnitude
	> 50
then
	toTarget(game.Workspace.Map.Waterfall.SealedKatana.WorldPivot)
elseif game.Workspace.Enemies:FindFirstChild("Ghost") then
	local g = DetectMob("Ghost")
	if g then
		repeat
			SwordWait()
			sizepart(g)
			BringMob(g)
			UsedualFlock()
			ClickM1(g)
			if Settings["Select Weapon"] == "Blox Fruit" then
				toTarget(g.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
			else
				toTarget(g.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
			end
		until not IsMobAlive(g) or not Settings["Auto Yama"]
	end
else
	fireclickdetector(workspace.Map.Waterfall.SealedKatana.Hitbox.ClickDetector)
end
end
end

GetItemsSection.CreateToggle(
    {Title = "Auto Get Yama", Desc = "Third Sea", Default = Settings["Auto Yama"] or false},
    function(enabled) RunSwordFeature("Auto Yama", enabled, GetYama) end
)

function checkTorch()
local g, R, m, l =
(function() if not game:GetService("Workspace").Map.Turtle.QuestTorches.Torch1.Particles.Main.Enabled then return "1" else return (function() if not game:GetService("Workspace").Map.Turtle.QuestTorches.Torch2.Particles.Main.Enabled then return "2" else return (function() if not game:GetService("Workspace").Map.Turtle.QuestTorches.Torch3.Particles.Main.Enabled then return "3" else return (function() if not game:GetService("Workspace").Map.Turtle.QuestTorches.Torch4.Particles.Main.Enabled then return "4" else return (function() if not game:GetService("Workspace").Map.Turtle.QuestTorches.Torch5.Particles.Main.Enabled then return "5" else return nil end end)() end end)() end end)() end end)() end end)(),
next,
game:GetService("Workspace").Map.Turtle.QuestTorches:GetChildren()
if not g then return nil end
for S, S in R, m, l do
if S:IsA("MeshPart") and (string.find(S.Name, g)) and not S.Particles.Main.Enabled then
	return S
end
end
end

function GetHitBoxTouch()
local g = workspace.Map:FindFirstChild("Waterfall")
and (game.Workspace.Map.Waterfall:FindFirstChild("IslandModel"))
and (workspace.Map.Waterfall.IslandModel:FindFirstChild("Hitbox", true))
if g then
return g
end
local g, R, m = next, getnilinstances()
for l, l in g, R, m do
if l.Name == "Hitbox" then
	if (l.Position - Vector3.new(5713.53759765625, 38.38311767578125, 255.2017059326172)).Magnitude == 0 then
		return l
	end
end
end
end

function GetTushita()
local g = game.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")
local progress = g:InvokeServer("TushitaProgress")
if type(progress) ~= "table" then return end
if progress.OpenedDoor then
if CheckNameBoss("Longma") then
	local R = CheckNameBoss("Longma")
	if R then
		repeat
			SwordWait()
			sizepart(R)
			if Settings["Select Weapon"] == "Blox Fruit" then
				toTarget(R.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
			else
				toTarget(R.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
			end
			UsedualFlock()
			ClickM1(R)
		until not IsMobAlive(R) or not Settings["Auto Tushita"]
	end
end
else
local R = GetHitBoxTouch()
if not R then
	toTarget((CFrame.new(5677.541015625, 28.533447265625, 357.9483642578125)))
	return
end
if R:FindFirstChild("TouchInterest") then
	if not t.Character:FindFirstChild("Holy Torch") and not t.Backpack:FindFirstChild("Holy Torch") then
		toTarget(R.CFrame)
	else
		equiptool("Holy Torch")
		if checkTorch() then
			for R = 1, 5 do
				g:InvokeServer("TushitaProgress", "Torch", R)
			end
			SwordWait(2)
		end
	end
else
	A.CreateNoti({ Title = "Sus Hub", Desc = "Rip Indra Dont Spawn", ShowTime = 5 })
	SwordWait(5)
end
end
end

GetItemsSection.CreateToggle(
    {Title = "Auto Get Tushita", Desc = "Third Sea", Default = Settings["Auto Tushita"] or false},
    function(enabled) RunSwordFeature("Auto Tushita", enabled, GetTushita) end
)

VolcanoTab = Main.CreatePage({ Page_Name = "Volcano Event", Page_Title = "Volcano Event Tab" })

SettingsVolcanoSection = VolcanoTab.CreateSection("Settings Volcano")

SettingsVolcanoSection.CreateDropdown(
{
Title = "Select Weapon Kill Golem",
List = { "Melee", "Sword", "Blox Fruit" },
Search = true,
Selected = false,
Default = Settings["Select Weapon Kill Golem"] or nil,
},
function(g)
SaveSettings("Select Weapon Kill Golem", g)
end
)

SettingsVolcanoSection.CreateDropdown(
{
Title = "Select Weapons Fix Lava",
List = PrepareMultiSelectList(E, Settings["Select Weapons Fix Lava"]),
Search = true,
Selected = true,
Default = Settings["Select Weapons Fix Lava"] or nil,
},
function(g, f)
SaveSettings("Select Weapons Fix Lava", g, f)
end
)

SettingsVolcanoSection.CreateDropdown(
{
Title = "Select Method Kill Golem",
List = { "Click M1", "Instant Kill [ Risk and can bug no die mob ]" },
Search = true,
Selected = false,
Default = Settings["Select Method Kill Golem"] or nil,
},
function(g)
SaveSettings("Select Method Kill Golem", g)
end
)

FarmingVolcanoSection = VolcanoTab.CreateSection("Farming Volcano")

function AutoCraftinMagnetVol()
if not CheckItemInventory("Volcanic Magnet") then
if not CheckCountItem("Scrap Metal", 10) then
	local g = { "Jungle Pirate" }
	local f = DetectMob(g)
	if not f then
		if typeof(g) == "table" then
			if #N >= #g then
				N = {}
				return
			end
			local R = DetectPartSpawnMob(DetectNameTablePart(g))
			if R then
				table.insert(N, DetectNameTablePart(g))
				repeat
					wait()
					toTarget(R.CFrame * CFrame.new(0, 60, 0))
				until (R.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
					or (DetectMob(g))
					or not Settings["Auto Crafting Volcanic Magnet"]
				wait(1)
			end
		end
	else
		repeat
			task.wait()
			sizepart(f)
			BringMob(f)
			UsedualFlock()
			ClickM1(f)
			if Settings["Select Weapon"] == "Blox Fruit" then
				toTarget(f.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
			else
				toTarget(f.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
			end
		until not IsMobAlive(f) or not Settings["Auto Crafting Volcanic Magnet"]
	end
	return
elseif not CheckCountItem("Blaze Ember", 15) then
	local g = workspace.NPCs:FindFirstChild("Dragon Hunter")
		or (game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Hunter"))
		or getgenv().DragonHunterFromManager() -- [FIX DRAGON] fallback nil-safe
	if not getgenv().QuestHunterDragon then
		-- [FIX DRAGON] Guard: NPC chua load (streaming) -> bo qua tick nay,
		-- khong de loi nil lam pcall nuot -> tween doi bay bi huy (giat lui).
		if not (g and g:FindFirstChild("HumanoidRootPart")) then
			return
		elseif t:DistanceFromCharacter(g.HumanoidRootPart.Position) > 8 then
			toTarget(g.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
		else
			-- [FIX DRAGON] Giu hover sat NPC trong luc cho quest (giu lastTPTime tuoi
			-- de TweenMonitor khong huy hold -> khong bi roi khoi cay than),
			-- va chi Check/RequestQuest toi da 1 lan/giay (het spam InvokeServer
			-- moi 0.1s -> server khong bi cham -> het canh bay bi giat lui).
			toTarget(g.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
			if tick() - (getgenv().LastDragonHunterRequest or 0) >= 1 then
				getgenv().LastDragonHunterRequest = tick()
				local DragonHunterRF = game:GetService("ReplicatedStorage")
					:WaitForChild("Modules")
					:WaitForChild("Net")
					:WaitForChild("RF/DragonHunter")
				local q = DragonHunterRF:InvokeServer(unpack({ [1] = { Context = "Check" } }))
				if q and q.Text then
					getgenv().QuestHunterDragon = q.Text
				else
					local ok, res = pcall(function()
						return DragonHunterRF:InvokeServer(unpack({ [1] = { Context = "RequestQuest" } }))
					end)
					if ok and type(res) == "table" and res.Text then
						getgenv().QuestHunterDragon = res.Text
					end
				end
			end
		end
	else
		local g = DetectEmberTemplate()
		if g then
			Instance.new("IntValue", g).Name = "Ignored"
			repeat
				wait()
				toTarget(g.Part.CFrame)
			until not g or not g.Parent
			return
		end
		if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
			local f = DetectMob("Hydra Enforcer")
			if not f then
				local R = DetectPartSpawnMob("Hydra Enforcer", true)
				if R then
					Instance.new("IntValue", R).Name = "Ignored"
					repeat
						wait()
						toTarget(R.CFrame * CFrame.new(0, 60, 0))
					until (R.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
						or (DetectMob("Hydra Enforcer"))
						or not Settings["Auto Quest Dragon Hunter"]
						or g
					wait(1)
				else
					DeleteIgnoredMobSpawn()
				end
			else
				repeat
					task.wait()
					sizepart(f)
					BringMob(f)
					UsedualFlock()
					ClickM1(f)
					if Settings["Select Weapon"] == "Blox Fruit" then
						toTarget(f.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
					else
						toTarget(f.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					end
				until not IsMobAlive(f) or not Settings["Auto Crafting Volcanic Magnet"] or g
			end
		elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
			local f = DetectMob("Venomous Assailant")
			if not f then
				local R = DetectPartSpawnMob("Venomous Assailant", true)
				if R then
					Instance.new("IntValue", R).Name = "Ignored"
					repeat
						wait()
						toTarget(R.CFrame * CFrame.new(0, 60, 0))
					until (R.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
						or (DetectMob("Venomous Assailant"))
						or not Settings["Auto Crafting Volcanic Magnet"]
						or g
					wait(1)
				else
					DeleteIgnoredMobSpawn()
				end
			else
				repeat
					task.wait()
					sizepart(f)
					BringMob(f)
					UsedualFlock()
					ClickM1(f)
					if Settings["Select Weapon"] == "Blox Fruit" then
						toTarget(f.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
					else
						toTarget(f.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					end
				until not IsMobAlive(f) or not Settings["Auto Crafting Volcanic Magnet"] or g
			end
		elseif string.find(getgenv().QuestHunterDragon, "trees") then
			local f, R = DetectTree(), workspace.CurrentCamera
			if f then
				Instance.new("IntValue", f).Name = "Ignored"
				local m = tick()
				repeat
					wait()
					local E = f.WorldPivot.Position
					if t:DistanceFromCharacter(E) < 50 then
						AutoAllSkill()
					end
					if f:FindFirstChild("Meshes/plant1_Icosphere", true) then
						toTarget(f.WorldPivot)
						getgenv().AimPos = f.WorldPivot
						G.Hit = CFrame.new(R.CFrame.Position, E)
						G.Target = f
					else
						local E, l =
							(f.WorldPivot * CFrame.new(5, -20, 0)).Position,
							(f.WorldPivot * CFrame.new(0, -20, 0)).Position
						toTarget(CFrame.new(E))
						getgenv().AimPos = CFrame.new(l)
						G.Hit = CFrame.new(R.CFrame.Position, l)
						G.Target = f
					end
				until not f
					or not f.Parent
					or not Settings["Auto Crafting Volcanic Magnet"]
					or g
					or (f:GetAttribute("AlreadyDestroyedClient"))
					or tick() - m >= 15
			end
		end
	end
	return
end
if CheckCountItem("Scrap Metal", 10) and (CheckCountItem("Blaze Ember", 15)) then
	game:GetService("ReplicatedStorage").Modules.Net
		:FindFirstChild("RF/Craft")
		:InvokeServer(unpack({ [1] = "Craft", [2] = "Volcanic Magnet", [3] = 1, [4] = {} }))
	wait(2)
end
else
A.CreateNoti({ Title = "Sus Hub", Desc = "Done Craft Volcanic Magnet", ShowTime = 5 })
ToggleAutoCraftingVolcanicMagnet:SetStage(false)
end
end

ToggleAutoCraftingVolcanicMagnet = FarmingVolcanoSection.CreateToggle(
{ Title = "Auto Crafting Volcanic Magnet", Desc = nil, Default = Settings["Auto Crafting Volcanic Magnet"] or false },
function(g)
if g then
	spawn(function()
		while Settings["Auto Crafting Volcanic Magnet"] and (wait(0.1)) do
			pcall(function()
				AutoCraftinMagnetVol()
			end)
		end
	end)
end
SaveSettings("Auto Crafting Volcanic Magnet", g)
end
)

function AutoFindPrehistoric()
if
not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
then
getgenv().RespawnVolcano = true
local g = checkboat()
if not g or g and t:DistanceFromCharacter(g.VehicleSeat.Position) >= 4000 then
	local f = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
	if (f.Position - t.Character.HumanoidRootPart.Position).Magnitude > 8 then
		if (f.Position - t.Character.HumanoidRootPart.Position).Magnitude > 1000 then
			if game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki" then
				t.Character.Humanoid.Health = 0
				return
			end
		end
		toTarget(f)
	else
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
		wait(3)
	end
elseif t.Character.Humanoid.Sit then
	local f, R, m =
		CFrame.new(-118834.515625, 160, -78.9505844116211) * CFrame.new(0, 0, 99999999),
		CFrame.new(-32975.9921875, 160, 25963.7109375),
		(function() if Settings["Will Back When over 10km"] then return (function() if DistanceFindLeviathan() >= 12000 then return true else return (function() if DistanceFindLeviathan() <= 4800 then return false else return false end end)() end end)() else return false end end)()
	repeat
		task.wait(0.5)
		NoclipBoat(g)
		if Settings["Will Back When over 10km"] then
			m = (function() if DistanceFindLeviathan() >= 10000 then return true else return (function() if DistanceFindLeviathan() <= 4800 then return false else return m end end)() end end)()
			if m then
				manageTween(g.VehicleSeat, R, 350, "TweenBoatBack")
			end
		end
		if not m or not Settings["Will Back When over 10km"] then
			manageTween(g.VehicleSeat, f, 350, "TweenBoat")
		end
	until not Settings["Auto Find Prehistoric Island"]
		or not t.Character.Humanoid.Sit
		or (game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland"))
	if getgenv().TweenBoat then
		getgenv().TweenBoat:Pause()
		getgenv().TweenBoat:Cancel()
	end
	if getgenv().TweenBoatBack then
		getgenv().TweenBoatBack:Pause()
		getgenv().TweenBoatBack:Cancel()
	end
else
	if getgenv().TweenBoat then
		getgenv().TweenBoat:Pause()
		getgenv().TweenBoat:Cancel()
	end
	if getgenv().TweenBoatBack then
		getgenv().TweenBoatBack:Pause()
		getgenv().TweenBoatBack:Cancel()
	end
	toTarget(g.VehicleSeat.CFrame)
end
else
if getgenv().TweenBoat then
	getgenv().TweenBoat:Pause()
	getgenv().TweenBoat:Cancel()
end
A.CreateNoti({ Title = "Sus Hub", Desc = "Prehistoric Island Spawned", ShowTime = 5 })
ToggleAutoFindPrehistoricIsland:SetStage(false)
wait(5)
end
end

ToggleAutoFindPrehistoricIsland = FarmingVolcanoSection.CreateToggle(
{ Title = "Auto Find Prehistoric Island", Desc = nil, Default = Settings["Auto Find Prehistoric Island"] or false },
function(g)
if g then
	spawn(function()
		while Settings["Auto Find Prehistoric Island"] and (wait(0.1)) do
			pcall(function()
				AutoFindPrehistoric()
			end)
		end
	end)
end
SaveSettings("Auto Find Prehistoric Island", g)
end
)

function AutoAttackVolcano()
if game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
if not t:GetAttribute("CurrentLocation") or t:GetAttribute("CurrentLocation") ~= "Prehistoric Island" then
	local g = DetectNpc("Fossil Expert")
	if g then
		toTarget(g.HumanoidRootPart.CFrame)
		return
	end
end
if DetectLava() then
	local g, f, R = next, workspace.Map.PrehistoricIsland:GetDescendants()
	for m, m in g, f, R do
		if m.Name == "TouchInterest" and m.Parent.Name ~= "TrialTeleport" then
			m:Destroy()
		end
	end
end
if #workspace.Map.PrehistoricIsland.Core.InteriorLava:GetChildren() > 0 then
	DeleteLava()
end
if
	not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
	and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
then
	if
		workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt")
		and (workspace.Map.PrehistoricIsland.Core.ActivationPrompt:FindFirstChild("ProximityPrompt"))
	then
		toTarget(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.CFrame)
		if t:DistanceFromCharacter(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.Position) < 8 then
			fireproximityprompt(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.ProximityPrompt, 1)
			wait(3)
		end
		return
	elseif
		not workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt")
		and not workspace.Map.PrehistoricIsland.Core:FindFirstChild("FossilExpertSpawn")
	then
		local g = DetectNpc("Fossil Expert")
		if g then
			toTarget(g.HumanoidRootPart.CFrame)
			return
		end
	end
else
	if b then
		local g = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull
		repeat
			task.wait()
			toTarget(g.CFrame)
		until t:DistanceFromCharacter(g.Position) <= 200 or (DetectGolem()) or (DetectRockVolcano())
		b = false
		return
	end
	local g = DetectGolem()
	if g then
		repeat
			task.wait()
			toTarget(g.HumanoidRootPart.CFrame * CFrame.new(0, 20, 7))
			if Settings["Select Method Kill Golem"] == "Instant Kill [ Risk and can bug no die mob ]" then
				if t:DistanceFromCharacter(g.HumanoidRootPart.Position) < 50 then
					KillRaidEnemy()
				end
			else
				equiptool(NameWeapon(Settings["Select Weapon Kill Golem"] or "Melee"))
				getgenv().ClickM1Volcano(g)
			end
			if not getgenv().KillMobRaid and Settings["Kill Aura Only Raid And Volcano"] then
				getgenv().KillMobRaid = true
				local f = Settings["Time Delay Kill"] or 5
				g.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
				delay(f, function()
					getgenv().KillMobRaid = false
				end)
			end
		until not IsMobAlive(g) or not Settings["Auto Event Prehistoric Island"]
	end
	g = DetectRockVolcano()
	if g then
		if Settings["Fix Volcano Safe"] then
			local f = DetectPositionVolcano()
			local R, R = CheckPosnearRock(f, t.Character.HumanoidRootPart)
			if t:DistanceFromCharacter((CheckPosnearRock(f, g.WorldPivot))) >= 400 then
				s = R + 1
				if R >= 7 then
					s = 1
				end
				local R = f[s]
				toTarget(CFrame.new(R))
			else
				local f = X[math.floor(g.WorldPivot.Position.Y)]
				repeat
					task.wait()
					if t:DistanceFromCharacter((g.WorldPivot * f).Position) > 8 then
						toTarget(g.WorldPivot * f)
					end
					if t:DistanceFromCharacter(g.WorldPivot.Position) < 100 then
						AutoUseSkillFixLava()
					end
					getgenv().AimPos = g.WorldPivot
					local R = workspace.CurrentCamera
					G.Hit = g.WorldPivot
					G.Target = g
				until not g
					or not g.Parent
					or not Settings["Auto Event Prehistoric Island"]
					or not g.VFXLayer.Specs.Enabled
					or (DetectGolem())
				f = DetectGolem()
				if not f then
					b = true
				end
				wait(1)
			end
		else
			local f = X[math.floor(g.WorldPivot.Position.Y)]
			repeat
				task.wait()
				if t:DistanceFromCharacter((g.WorldPivot * f).Position) > 8 then
					toTarget(g.WorldPivot * f)
				end
				if t:DistanceFromCharacter(g.WorldPivot.Position) < 100 then
					AutoUseSkillFixLava()
				end
				getgenv().AimPos = g.WorldPivot
				local R = workspace.CurrentCamera
				G.Hit = g.WorldPivot
				G.Target = g
			until not g
				or not g.Parent
				or not Settings["Auto Event Prehistoric Island"]
				or not g.VFXLayer.Specs.Enabled
				or (DetectGolem())
			f = DetectGolem()
			if not f then
				b = true
			end
		end
	end
end
end
end

FarmingVolcanoSection.CreateToggle(
{
Title = "Auto Event Prehistoric Island",
Desc = "auto Start Event and Auto kill golem, Auto Fix Volcano",
Default = Settings["Auto Event Prehistoric Island"] or false,
},
function(g)
if g then
	spawn(function()
		while Settings["Auto Event Prehistoric Island"] and (wait(0.1)) do
			local f, f = pcall(function()
				AutoAttackVolcano()
			end)
			if f then
				print(f)
			end
		end
	end)
end
SaveSettings("Auto Event Prehistoric Island", g)
end
)

function DetectBone()
for g, g in game.workspace:GetChildren() do
if g.Name == "DinoBone" then
	return g
end
end
end

FarmingVolcanoSection.CreateToggle(
{ Title = "Auto Collect Bone", Desc = nil, Default = Settings["Auto Collect Bone"] or false },
function(g)
if g then
	spawn(function()
		while Settings["Auto Collect Bone"] and (wait()) do
			pcall(function()
				local f = DetectBone()
				if
					f
					and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
					and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
				then
					toTarget(f.CFrame)
				end
			end)
		end
	end)
end
SaveSettings("Auto Collect Bone", g)
end
)

function DetectDragonEggs()
if #workspace.Map.PrehistoricIsland.Core.SpawnedDragonEggs:GetChildren() > 0 then
for g, g in workspace.Map.PrehistoricIsland.Core.SpawnedDragonEggs:GetChildren() do
	if
		g.Name == "DragonEgg"
		and (g:FindFirstChild("Molten"))
		and (g.Molten:FindFirstChild("ProximityPrompt"))
	then
		return g
	end
end
end
end

FarmingVolcanoSection.CreateToggle(
{ Title = "Auto Collect Egg", Desc = nil, Default = Settings["Auto Collect Egg"] or false },
function(g)
if g then
	spawn(function()
		while Settings["Auto Collect Egg"] and (wait()) do
			pcall(function()
				local f = DetectDragonEggs()
				if f then
					if DetectBone() and Settings["Auto Collect Bone"] then
						return
					end
					toTarget(f.Molten.CFrame)
					if t:DistanceFromCharacter(f.Molten.Position) < 8 then
						fireproximityprompt(f.Molten.ProximityPrompt)
					end
				end
			end)
		end
	end)
end
SaveSettings("Auto Collect Egg", g)
end
)

function FullyEventVolcano()
if not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
getgenv().RespawnVolcano = true
getgenv().turnoffnoclipBoatt = true
if not CheckItemInventory("Volcanic Magnet") and not Settings["Ignore Craft Volcanic Magnet"] then
	if getgenv().dacoMagnet then
		local g = tick()
		repeat
			wait()
		until tick() - g >= 5 or (game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland"))
		getgenv().dacoMagnet = false
		return
	end
	if not CheckCountItem("Scrap Metal", 10) then
		local g = { "Jungle Pirate", "Musketeer Pirate" }
		local f = DetectMob(g)
		if not f then
			if typeof(g) == "table" then
				if #N >= #g then
					N = {}
					return
				end
				local R = DetectPartSpawnMob(DetectNameTablePart(g))
				if R then
					table.insert(N, DetectNameTablePart(g))
					repeat
						wait()
						toTarget(R.CFrame * CFrame.new(0, 60, 0))
					until (R.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
						or (DetectMob(g))
						or not Settings["Fully Event Prehistoric Island"]
					wait(1)
				end
			end
		else
			repeat
				task.wait()
				sizepart(f)
				BringMob(f)
				UsedualFlock()
				ClickM1(f)
				toTarget(f.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
			until not IsMobAlive(f) or not Settings["Fully Event Prehistoric Island"]
		end
		return
	elseif not CheckCountItem("Blaze Ember", 15) then
		local g = workspace.NPCs:FindFirstChild("Dragon Hunter")
			or (game:GetService("ReplicatedStorage").NPCs:FindFirstChild("Dragon Hunter"))
			or getgenv().DragonHunterFromManager() -- [FIX DRAGON] fallback nil-safe
		if not getgenv().QuestHunterDragon then
			-- [FIX DRAGON] Guard: NPC chua load (streaming) -> bo qua tick nay,
			-- khong de loi nil lam pcall nuot -> tween doi bay bi huy (giat lui).
			if not (g and g:FindFirstChild("HumanoidRootPart")) then
				return
			elseif t:DistanceFromCharacter(g.HumanoidRootPart.Position) > 8 then
				toTarget(g.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
			else
				-- [FIX DRAGON] Giu hover sat NPC trong luc cho quest (giu lastTPTime tuoi
				-- de TweenMonitor khong huy hold -> khong bi roi khoi cay than),
				-- va chi Check/RequestQuest toi da 1 lan/giay (het spam InvokeServer
				-- moi 0.1s -> server khong bi cham -> het canh bay bi giat lui).
				toTarget(g.HumanoidRootPart.CFrame * CFrame.new(0, 4, 4))
				if tick() - (getgenv().LastDragonHunterRequest or 0) >= 1 then
					getgenv().LastDragonHunterRequest = tick()
					local DragonHunterRF = game:GetService("ReplicatedStorage")
						:WaitForChild("Modules")
						:WaitForChild("Net")
						:WaitForChild("RF/DragonHunter")
					local q = DragonHunterRF:InvokeServer(unpack({ [1] = { Context = "Check" } }))
					if q and q.Text then
						getgenv().QuestHunterDragon = q.Text
					else
						local ok, res = pcall(function()
							return DragonHunterRF:InvokeServer(unpack({ [1] = { Context = "RequestQuest" } }))
						end)
						if ok and type(res) == "table" and res.Text then
							getgenv().QuestHunterDragon = res.Text
						end
					end
				end
			end
		else
			local g = DetectEmberTemplate()
			if g then
				Instance.new("IntValue", g).Name = "Ignored"
				repeat
					wait()
					toTarget(g.Part.CFrame)
				until not g or not g.Parent
				return
			end
			if string.find(getgenv().QuestHunterDragon, "Hydra Enforcers") then
				local f = DetectMob("Hydra Enforcer")
				if not f then
					local R = DetectPartSpawnMob("Hydra Enforcer", true)
					if R then
						Instance.new("IntValue", R).Name = "Ignored"
						repeat
							wait()
							toTarget(R.CFrame * CFrame.new(0, 60, 0))
						until (R.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
							or (DetectMob("Hydra Enforcer"))
							or not Settings["Fully Event Prehistoric Island"]
							or g
						wait(1)
					else
						DeleteIgnoredMobSpawn()
					end
				else
					repeat
						task.wait()
						sizepart(f)
						BringMob(f)
						UsedualFlock()
						ClickM1(f)
						if Settings["Select Weapon"] == "Blox Fruit" then
							toTarget(f.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
						else
							toTarget(f.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
						end
					until not IsMobAlive(f) or not Settings["Fully Event Prehistoric Island"] or g
				end
			elseif string.find(getgenv().QuestHunterDragon, "Venomous Assailants") then
				local f = DetectMob("Venomous Assailant")
				if not f then
					local R = DetectPartSpawnMob("Venomous Assailant", true)
					if R then
						Instance.new("IntValue", R).Name = "Ignored"
						repeat
							wait()
							toTarget(R.CFrame * CFrame.new(0, 60, 0))
						until (R.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
							or (DetectMob("Venomous Assailant"))
							or not Settings["Fully Event Prehistoric Island"]
							or g
						wait(1)
					else
						DeleteIgnoredMobSpawn()
					end
				else
					repeat
						task.wait()
						sizepart(f)
						BringMob(f)
						UsedualFlock()
						ClickM1(f)
						toTarget(f.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
					until not IsMobAlive(f) or not Settings["Fully Event Prehistoric Island"] or g
				end
			elseif string.find(getgenv().QuestHunterDragon, "trees") then
				local f, R = workspace.CurrentCamera, DetectTree()
				if R then
					Instance.new("IntValue", R).Name = "Ignored"
					local m = tick()
					repeat
						wait()
						local E = R.WorldPivot.Position
						if t:DistanceFromCharacter(E) < 50 then
							AutoAllSkill()
						end
						if R:FindFirstChild("Meshes/plant1_Icosphere", true) then
							toTarget(R.WorldPivot)
							getgenv().AimPos = R.WorldPivot
							G.Hit = CFrame.new(f.CFrame.Position, E)
							G.Target = R
						else
							local E, l =
								(R.WorldPivot * CFrame.new(5, -20, 0)).Position,
								(R.WorldPivot * CFrame.new(0, -20, 0)).Position
							toTarget(CFrame.new(E))
							getgenv().AimPos = CFrame.new(l)
							G.Hit = CFrame.new(f.CFrame.Position, l)
							G.Target = R
						end
					until not R
						or not R.Parent
						or not Settings["Fully Event Prehistoric Island"]
						or g
						or (R:GetAttribute("AlreadyDestroyedClient"))
						or tick() - m >= 15
				end
			end
		end
		return
	end
	if CheckCountItem("Scrap Metal", 10) and (CheckCountItem("Blaze Ember", 15)) then
		game:GetService("ReplicatedStorage").Modules.Net
			:FindFirstChild("RF/Craft")
			:InvokeServer(unpack({ [1] = "Craft", [2] = "Volcanic Magnet", [3] = 1, [4] = {} }))
		wait(2)
	end
else
	getgenv().dacoMagnet = true
	if
		not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland")
		and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
		and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
	then
		local g = checkboat()
		if not g or g and t:DistanceFromCharacter(g.VehicleSeat.Position) >= 4000 then
			local f = CFrame.new(-16204.0810546875, 9.0863618850708, 479.2259521484375)
			if (f.Position - t.Character.HumanoidRootPart.Position).Magnitude > 8 then
				if (f.Position - t.Character.HumanoidRootPart.Position).Magnitude > 1000 then
					if
						not t:GetAttribute("CurrentLocation")
						or t:GetAttribute("CurrentLocation") ~= "Tiki Outpost"
					then
						if
							game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki"
							or game:GetService("Players").LocalPlayer.Data.LastSpawnPoint.Value == "Tiki2"
						then
							t.Character.Humanoid.Health = 0
							return
						end
					end
				end
				toTarget(f)
			else
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyBoat", "PirateBrigade")
				wait(3)
			end
		elseif t.Character.Humanoid.Sit then
			task.spawn(function()
				NoclipBoat(g)
			end)
			local f = CFrame.new(-118834.515625, g.WorldPivot.Y, -78.9505844116211) * CFrame.new(0, 0, 99999999)
			manageTween(g.VehicleSeat, f, 350, "TweenBoat")
		else
			if getgenv().TweenBoat then
				getgenv().TweenBoat:Pause()
				getgenv().TweenBoat:Cancel()
			end
			toTarget(g.VehicleSeat.CFrame)
		end
	end
end
else
if getgenv().turnoffnoclipBoatt then
	getgenv().turnoffnoclipBoatt = false
	local g = checkboat()
	if g then
		TurnOffNoclipBoat(g)
	end
end
if getgenv().TweenBoat then
	getgenv().TweenBoat:Pause()
	getgenv().TweenBoat:Cancel()
end
if not t:GetAttribute("CurrentLocation") or t:GetAttribute("CurrentLocation") ~= "Prehistoric Island" then
	local g = DetectNpc("Fossil Expert")
	if g then
		toTarget(g.HumanoidRootPart.CFrame)
		return
	end
end
local g = DetectDragonEggs()
if g then
	toTarget(g.Molten.CFrame)
	if t:DistanceFromCharacter(g.Molten.Position) < 8 then
		fireproximityprompt(g.Molten.ProximityPrompt)
	end
	return
end
if not Settings["Ignore Collect Bone"] then
	g = DetectBone()
	if
		g
		and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
		and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
	then
		toTarget(g.CFrame)
		return
	end
end
if
	t:GetAttribute("CurrentLocation") == "Prehistoric Island"
	and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
	and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
	and getgenv().CanReset
then
	g = tick()
	repeat
		wait()
	until tick() - g >= 10
		or not Settings["Fully Event Prehistoric Island"]
		or DetectBone() and not Settings["Ignore Collect Bone"]
		or (DetectDragonEggs())
	if
		Settings["Fully Event Prehistoric Island"]
		and not DetectDragonEggs()
		and (not DetectBone() and not Settings["Ignore Collect Bone"] or Settings["Ignore Collect Bone"])
	then
		t.Character.Humanoid.Health = 0
		getgenv().CanReset = false
	end
end
if DetectLava() then
	local f, R, m = next, workspace.Map.PrehistoricIsland:GetDescendants()
	for E, E in f, R, m do
		if E.Name == "TouchInterest" and E.Parent.Name ~= "TrialTeleport" then
			E:Destroy()
		end
	end
end
if #workspace.Map.PrehistoricIsland.Core.InteriorLava:GetChildren() > 0 then
	DeleteLava()
end
if
	not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.PrehistoricRaidTimer.Visible
	and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
then
	if
		workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt")
		and (workspace.Map.PrehistoricIsland.Core.ActivationPrompt:FindFirstChild("ProximityPrompt"))
	then
		toTarget(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.CFrame)
		if t:DistanceFromCharacter(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.Position) < 8 then
			fireproximityprompt(workspace.Map.PrehistoricIsland.Core.ActivationPrompt.ProximityPrompt, 1)
			wait(3)
		end
		return
	elseif
		not workspace.Map.PrehistoricIsland.Core:FindFirstChild("ActivationPrompt")
		and not workspace.Map.PrehistoricIsland.Core:FindFirstChild("FossilExpertSpawn")
	then
		g = DetectNpc("Fossil Expert")
		if g then
			toTarget(g.HumanoidRootPart.CFrame)
			return
		end
	end
else
	getgenv().CanReset = true
	if b then
		local g = workspace.Map.PrehistoricIsland.Core.PrehistoricRelic.Skull
		repeat
			task.wait()
			toTarget(g.CFrame)
		until t:DistanceFromCharacter(g.Position) <= 200 or (DetectGolem()) or (DetectRockVolcano())
		b = false
		return
	end
	local g = DetectGolem()
	if g then
		repeat
			task.wait()
			toTarget(g.HumanoidRootPart.CFrame * CFrame.new(0, 20, 7))
			if Settings["Select Method Kill Golem"] == "Instant Kill [ Risk and can bug no die mob ]" then
				if t:DistanceFromCharacter(g.HumanoidRootPart.Position) < 50 then
					KillRaidEnemy()
				end
			else
				equiptool(NameWeapon(Settings["Select Weapon Kill Golem"] or "Melee"))
				getgenv().ClickM1Volcano(g)
			end
			if not getgenv().KillMobRaid and Settings["Kill Aura Only Raid And Volcano"] then
				getgenv().KillMobRaid = true
				local f = Settings["Time Delay Kill"] or 5
				g.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
				delay(f, function()
					getgenv().KillMobRaid = false
				end)
			end
		until not IsMobAlive(g) or not Settings["Fully Event Prehistoric Island"]
	end
	g = DetectRockVolcano()
	if g then
		if Settings["Fix Volcano Safe"] then
			local f = DetectPositionVolcano()
			local R, R = CheckPosnearRock(f, t.Character.HumanoidRootPart)
			if t:DistanceFromCharacter((CheckPosnearRock(f, g.WorldPivot))) >= 400 then
				s = R + 1
				if R >= 7 then
					s = 1
				end
				local R = f[s]
				toTarget(CFrame.new(R))
			else
				local s = X[math.floor(g.WorldPivot.Position.Y)]
				repeat
					task.wait()
					if t:DistanceFromCharacter((g.WorldPivot * s).Position) > 8 then
						toTarget(g.WorldPivot * s)
					end
					if t:DistanceFromCharacter(g.WorldPivot.Position) < 100 then
						AutoUseSkillFixLava()
					end
					getgenv().AimPos = g.WorldPivot
					local f = workspace.CurrentCamera
					G.Hit = g.WorldPivot
					G.Target = g
				until not g
					or not g.Parent
					or not Settings["Fully Event Prehistoric Island"]
					or not g.VFXLayer.Specs.Enabled
					or (DetectGolem())
				s = DetectGolem()
				if not s then
					b = true
				end
				wait(1)
			end
		else
			local s = X[math.floor(g.WorldPivot.Position.Y)]
			repeat
				task.wait()
				if t:DistanceFromCharacter((g.WorldPivot * s).Position) > 8 then
					toTarget(g.WorldPivot * s)
				end
				if t:DistanceFromCharacter(g.WorldPivot.Position) < 100 then
					AutoUseSkillFixLava()
				end
				getgenv().AimPos = g.WorldPivot
				local X = workspace.CurrentCamera
				G.Hit = g.WorldPivot
				G.Target = g
			until not g
				or not g.Parent
				or not Settings["Fully Event Prehistoric Island"]
				or not g.VFXLayer.Specs.Enabled
				or (DetectGolem())
			s = DetectGolem()
			if not s then
				b = true
			end
		end
	end
end
end
end

FullyVolcanoSection = VolcanoTab.CreateSection("Fully Volcano")

FullyVolcanoSection.CreateToggle(
{
Title = "Ignore Craft Volcanic Magnet [ Fully ]",
Desc = nil,
Default = Settings["Ignore Craft Volcanic Magnet"] or false,
},
function(b)
SaveSettings("Ignore Craft Volcanic Magnet", b)
end
)

FullyVolcanoSection.CreateToggle(
{ Title = "Ignore Collect Bone [ Fully ]", Desc = nil, Default = Settings["Ignore Collect Bone"] or false },
function(b)
SaveSettings("Ignore Collect Bone", b)
end
)

FullyVolcanoSection.CreateToggle(
{
Title = "Fully Event Prehistoric Island",
Desc = nil,
Default = Settings["Fully Event Prehistoric Island"] or false,
},
function(b)
if b then
	spawn(function()
		while Settings["Fully Event Prehistoric Island"] and (task.wait()) do
			local s, s = pcall(function()
				FullyEventVolcano()
			end)
			if s then
				print(s)
			end
		end
	end)
end
SaveSettings("Fully Event Prehistoric Island", b)
end
)

PvpTab = Main.CreatePage({ Page_Name = "PVP", Page_Title = "PVP Tab" })

SettingsAimbotSection = PvpTab.CreateSection("PVP")

local b = SettingsAimbotSection.CreateDropdown(
{
Title = "Select Player PVP",
List = DetectNamePlayer(),
Search = true,
Selected = false,
Default = Settings["Select Player PVP"] or nil,
},
function(s)
SaveSettings("Select Player PVP", s)
end
)

SettingsAimbotSection.CreateDropdown(
{
Title = "Select Method Aimbot",
List = { "Select Player", "Target nearest Player" },
Search = true,
Selected = false,
Default = Settings["Select Method Aimbot"] or nil,
},
function(s)
SaveSettings("Select Method Aimbot", s)
end
)

SettingsAimbotSection.CreateButton({ Title = "Refresh Player" }, function()
b:GetNewList(DetectNamePlayer())
end)

function TeleportPlayer()
for b, b in pairs(game:GetService("Players"):GetChildren()) do
if b.Name == Settings["Select Player PVP"] then
	return b
end
end
end

SettingsAimbotSection.CreateToggle(
{ Title = "Teleport Player", Desc = nil, Default = Settings["Teleport Player"] or false },
function(b)
if b then
	spawn(function()
		while Settings["Teleport Player"] and (wait()) do
			pcall(function()
				toTarget(TeleportPlayer().Character.HumanoidRootPart.CFrame)
			end)
		end
	end)
end
SaveSettings("Teleport Player", b)
end
)

function ClosestPartaimbot()
local b, s = 1 / 0
for X, g in pairs(game.Workspace.Characters:GetChildren()) do
if g:IsA("Model") then
	if
		g.Name ~= t.Name
		and (
			game.Players.LocalPlayer.Team == game.Teams.Marines
				and game.Players[g.Name].Team ~= game.Teams.Marines
			or game.Players.LocalPlayer.Team ~= game.Teams.Marines
		)
	then
		X = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - g.HumanoidRootPart.Position).Magnitude
		if X < b then
			b, s = X, g
		end
	end
end
end
return s
end

SettingsAimbotSection.CreateToggle(
{ Title = "Auto Aimbot", Desc = nil, Default = Settings["Auto Aimbot"] or false },
function(b)
if b then
	spawn(function()
		while Settings["Auto Aimbot"] and (task.wait()) do
			pcall(function()
				if Settings["Select Method Aimbot"] == "Select Player" then
					local s, s =
						workspace.CurrentCamera, game.Workspace.Characters[Settings["Select Player PVP"]]
					G.Hit = s.HumanoidRootPart.CFrame
					G.Target = s
					getgenv().AimPos = CFrame.new(
						s.HumanoidRootPart.CFrame.p,
						s.HumanoidRootPart.Position + s.HumanoidRootPart.Velocity / 0.5
					)
				else
					local s, s = workspace.CurrentCamera, ClosestPartaimbot()
					G.Hit = s.HumanoidRootPart.CFrame
					G.Target = s
					getgenv().AimPos = CFrame.new(
						s.HumanoidRootPart.CFrame.p,
						s.HumanoidRootPart.Position + s.HumanoidRootPart.Velocity / 0.5
					)
				end
			end)
		end
	end)
end
SaveSettings("Auto Aimbot", b)
end
)

SettingsAimbotSection.CreateToggle(
{ Title = "Auto Aimbot Gun", Desc = nil, Default = Settings["Auto Aimbot Gun"] or false },
function(b)
SaveSettings("Auto Aimbot Gun", b)
end
)

local b = require(game:GetService("ReplicatedStorage").Modules.CombatUtil).GetTargetPosition

require(game:GetService("ReplicatedStorage").Modules.CombatUtil).GetTargetPosition = function(s, X, g, f, R)
if Settings["Auto Aimbot Gun"] then
local m = (function() if Settings["Select Method Aimbot"] == "Select Player" then return game.Workspace.Characters[Settings["Select Player PVP"]] else return (ClosestPartaimbot()) end end)()
if m and (m:FindFirstChild("HumanoidRootPart")) then
	return m.HumanoidRootPart.Position
end
end
return b(s, X, g, f, R)
end

-- PvP speed lifecycle + horizontal physics assist; no CFrame teleport.
    local trackedHumanoid
    local originalSpeed
    local boostedRoot
    local function speedValue()
        local value = tonumber(Settings["Input WalkSpeed"])
        if not value or value ~= value then value = 200 end
        return math.clamp(value, 0, 500)
    local function releaseVelocity()
        if boostedRoot and boostedRoot.Parent then
            local hum = boostedRoot.Parent:FindFirstChildOfClass("Humanoid")
            if hum and not hum.Sit and not hum.PlatformStand and not boostedRoot.Anchored
                and not boostedRoot:FindFirstChild("BodyClip") and not boostedRoot:FindFirstChild("FloatForce") then
                local velocity = boostedRoot.AssemblyLinearVelocity
                boostedRoot.AssemblyLinearVelocity = Vector3.new(0, velocity.Y, 0)
            end
        end
        boostedRoot = nil
    end
    local function restore()
        if trackedHumanoid and trackedHumanoid.Parent and originalSpeed then
            trackedHumanoid.WalkSpeed = originalSpeed
        end
        trackedHumanoid, originalSpeed = nil, nil
        releaseVelocity()
    end
    local function suspended(character, humanoid)
        if humanoid.Sit or humanoid.PlatformStand then return true end
        local stun = character:FindFirstChild("Stun")
        return stun ~= nil and (stun:IsA("NumberValue") or stun:IsA("IntValue")) and stun.Value > 0
    end
    local function applySpeed(physics)
        local character = t.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not Settings["Change WalkSpeed"] or not humanoid or humanoid.Health <= 0 then
            restore()
            return
        end
        if trackedHumanoid ~= humanoid then
            restore()
            trackedHumanoid = humanoid
            originalSpeed = humanoid.WalkSpeed
        end
        if suspended(character, humanoid) then
            if humanoid.WalkSpeed ~= originalSpeed then humanoid.WalkSpeed = originalSpeed end
            -- Do not write a seated vehicle's assembly velocity.
            boostedRoot = nil
            return
        end
        local desired = speedValue()
        if humanoid.WalkSpeed ~= desired then humanoid.WalkSpeed = desired end
        if not physics then return end
        local root = character:FindFirstChild("HumanoidRootPart")
        if not root or root.Anchored or root:FindFirstChild("BodyClip") or root:FindFirstChild("FloatForce")
            or HostGlobal.Level or (type(ToggleNoclip) == "function" and ToggleNoclip()) then
            boostedRoot = nil
            return
        end
        local state = humanoid:GetState()
        if state ~= Enum.HumanoidStateType.Running and state ~= Enum.HumanoidStateType.RunningNoPhysics then
            boostedRoot = nil
            return
        end
        local move = humanoid.MoveDirection
        local direction = Vector3.new(move.X, 0, move.Z)
        if direction.Magnitude <= 0.01 then
            releaseVelocity()
            return
        end
        -- Set target horizontal speed, never stack extra speed every frame.
        local velocity = root.AssemblyLinearVelocity
        local horizontal = direction.Unit * desired
        root.AssemblyLinearVelocity = Vector3.new(horizontal.X, velocity.Y, horizontal.Z)
        boostedRoot = root
    end
    function RefreshPvpWalkSpeed()
        applySpeed(false)
    end
    local runService = game:GetService("RunService")
    local binding = "SkiTaKi_PvPWalkSpeed"
    -- Avoid two copies of this controller after a script reload.
    if type(HostGlobal.SkiTaKiPvpSpeedCleanup) == "function" then
        pcall(HostGlobal.SkiTaKiPvpSpeedCleanup)
    end
    local physicsConnection = runService.PreSimulation:Connect(function() applySpeed(true) end)
    runService:BindToRenderStep(binding, Enum.RenderPriority.Last.Value + 1, function() applySpeed(false) end)
    HostGlobal.SkiTaKiPvpSpeedCleanup = function()
        physicsConnection:Disconnect()
        runService:UnbindFromRenderStep(binding)
        restore()
    end
end

MISCPVPSection = PvpTab.CreateSection("MISC PVP")

MISCPVPSection.CreateSlider(
{ Title = "Input WalkSpeed", Min = 0, Max = 500, Default = Settings["Input WalkSpeed"] or 200, Precise = true },
function(b)
SaveSettings("Input WalkSpeed", b)
        RefreshPvpWalkSpeed()
end
)

MISCPVPSection.CreateSlider(
{ Title = "Input JumpPower", Min = 0, Max = 500, Default = Settings["Input JumpPower"] or 200, Precise = true },
function(b)
SaveSettings("Input JumpPower", b)
end
)

MISCPVPSection.CreateToggle(
{ Title = "Change JumpPower", Desc = nil, Default = Settings["Change JumpPower"] or false },
function(b)
SaveSettings("Change JumpPower", b)
end
)

MISCPVPSection.CreateToggle(
{ Title = "Change WalkSpeed", Desc = nil, Default = Settings["Change WalkSpeed"] or false },
function(b)
SaveSettings("Change WalkSpeed", b)
        RefreshPvpWalkSpeed()
end
)

MISCPVPSection.CreateToggle(
{ Title = "Walk On Water", Desc = nil, Default = Settings["Walk On Water "] or true },
function(b)
if b then
	if not game.Workspace:FindFirstChild("WaterWalk") then
		platform = Instance.new("Part")
		platform.Name = "WaterWalk"
		platform.Size = Vector3.new(1 / 0, 1, 1 / 0)
		platform.Transparency = 1
		platform.Anchored = true
		platform.Parent = game.workspace
	end
	spawn(function()
		while Settings["Walk On Water "] and (task.wait()) do
			pcall(function()
				if t.Character.Humanoid.Sit then
					platform.CanCollide = false
					return
				end
				if
					(Vector3.new(
						0,
						game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart").Position.Y,
						0
					) - Vector3.new(0, -60, 0)).Magnitude > 60
				then
					platform.CanCollide = false
					return
				end
				platform.CanCollide = true
				platform.Position = Vector3.new(
					game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position.X,
					game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position.Y * 0 - 5,
					game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position.Z
				)
			end)
		end
	end)
end
SaveSettings("Walk On Water ", b)
end
)
-- Imported label maintenance, without importing the donor's unrelated status/UI loop.
task.spawn(function()
    while task.wait(2) do
        if getgenv().StatusGearDraco and game.PlaceId == getgenv().CheckPlaceId then
            pcall(function()
                getgenv().StatusGearDraco.SetText("Draco: " .. CheckAcientOneDracoStatus())
            end)
        end
    end
end)

    local CakeNames = {"Baking Staff", "Head Baker", "Cake Guard", "Cookie Crafter"}
    local spawnIndex = 1
    local lastSummon = -math.huge
    local function enabled()
        return HostGlobal.Auto_Cake_Prince == true and not HostGlobal.AutoRaidCastle
    local function bossTarget()
        -- Prefer the live world model; donor CheckNameBoss also finds streamed-out models.
        return DetectMob("Cake Prince") or CheckNameBoss("Cake Prince")
    end
    function ImportedFarmCakePrince()
        if not enabled() then return "Äang táº¯t / nhÆ°á»ng Auto Raid Castle" end
        if game.PlaceId ~= getgenv().CheckPlaceId then return "Cake Prince cáº§n Sea 3" end
        local character = t.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not humanoid or humanoid.Health <= 0 or not character:FindFirstChild("HumanoidRootPart") then
            return "Chá» nhÃ¢n váº­t há»i sinh"
        end
        Settings["Select Weapon"] = HostGlobal.ChooseWP or Settings["Select Weapon"] or "Melee"
        local V = bossTarget()
        if IsMobAlive(V) then
            -- Boss combat is the donor's Katakuri branch, not generic BringMob/Attack.Kill2.
            sizepart(V)
            local _dist = t:DistanceFromCharacter(V.HumanoidRootPart.Position)
            if _dist > 25 then
                if CheckTransformationHUDVisible()
                    and (Settings["Auto Finish Train Quest"] or Settings["Auto Finish Train Draco Quest"]) then
                    toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                elseif Settings["Select Weapon"] == "Blox Fruit" then
                    toTarget(V.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
                else
                    toTarget(V.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                end
            end
            if not enabled() or t.Character ~= character or not IsMobAlive(V) then return "ÄÃ£ dá»«ng" end
            UsedualFlock()
            ClickM1(V)
            return "Æ¯u tiÃªn ÄÃ¡nh Cake Prince"
        end
        -- Source status loop opens the portal with this two-step dialogue.
        if os.clock() - lastSummon >= 2 then
            lastSummon = os.clock()
            local response = CommF:InvokeServer("CakePrinceSpawner", true)
            if not enabled() then return "ÄÃ£ dá»«ng" end
            if type(response) == "string" and response:find("open the portal now", 1, true) then
                CommF:InvokeServer("CakePrinceSpawner")
                return "Äang triá»u há»i Cake Prince"
            end
            if bossTarget() then return "Boss ÄÃ£ xuáº¥t hiá»n â chuyá»n má»¥c tiÃªu" end
        end
        -- Adapt donor CakeQuest2/2 to the host's existing AutoQuestAll control.
        -- Boss detection always takes precedence over accepting a normal mob quest.
        if HostGlobal.AutoQuestAll and t.Data.Level.Value >= 2275 and not HasQuest() then
            QuestBoneAndkatakuri("CakeQuest2", 2)
            return "Nháº­n quest CakeQuest2"
        end
        local mob = DetectMob(CakeNames)
        if IsMobAlive(mob) then
            if bossTarget() or not enabled() then return "Chuyá»n sang boss / ÄÃ£ dá»«ng" end
            sizepart(mob)
            BringMob(mob)
            -- FarmMastery deliberately omitted: user removed that feature earlier.
            UsedualFlock()
            ClickM1(mob)
            if CheckTransformationHUDVisible()
                and (Settings["Auto Finish Train Quest"] or Settings["Auto Finish Train Draco Quest"]) then
                toTarget(mob.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
            elseif Settings["Select Weapon"] == "Blox Fruit" then
                toTarget(mob.HumanoidRootPart.CFrame * CFrame.new(-7, tonumber(getgenv().YPosFruit) or 20, 0))
            else
                toTarget(mob.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
            end
            return "Farm quÃ¡i bÃ¡nh Äá» triá»u há»i boss"
        end
        -- Same source spawn lookup/offset; own index avoids the shared global N.
        local name = CakeNames[spawnIndex]
        local spawnPart = DetectPartSpawnMob(name)
        if spawnPart then
            toTarget(spawnPart.CFrame * CFrame.new(0, 60, 0))
            if (spawnPart.Position - character.HumanoidRootPart.Position).Magnitude <= 100 then
                spawnIndex = spawnIndex % #CakeNames + 1
            end
        else
            spawnIndex = spawnIndex % #CakeNames + 1
        end
        return "TÃ¬m quÃ¡i: " .. name
    end
end

-- Shared integration for the two imported groups; settings remain in the host store.
local ActualSettings, ActualSave = Settings, SaveSettings
local NativeTask = task
local scopes = {}
local function NewDonorFeatureScope()
    local contexts = setmetatable({}, {__mode = "k"})
    local runs, handles, cleanup = {}, {}, {}
    local cancelled = {}
    local function valid(context)
        return not context or (runs[context.key] == context.token and ActualSettings[context.key] == true)
    local function waitFor(seconds)
        local context = contexts[coroutine.running()]
        if not valid(context) then error(cancelled, 0) end
        local deadline = os.clock() + math.max(0, tonumber(seconds) or 0)
        repeat
            NativeTask.wait(math.min(0.1, math.max(0, deadline - os.clock())))
            if not valid(context) then error(cancelled, 0) end
        until os.clock() >= deadline
        return tonumber(seconds) or 0.03
    end
    local function spawnFor(fn, ...)
        local context = contexts[coroutine.running()]
        local args = table.pack(...)
        return NativeTask.spawn(function()
            local thread = coroutine.running()
            contexts[thread] = context
            local ok, err = pcall(function() if valid(context) then fn(table.unpack(args, 1, args.n)) end end)
            contexts[thread] = nil
            if not ok and err ~= cancelled then warn("[Sus donor feature]", err) end
        end)
    end
    local proxy = setmetatable({}, {
        __index = function(_, key)
            local context = contexts[coroutine.running()]
            if context and key == context.key and not valid(context) then return false end
            return ActualSettings[key]
        end,
        __newindex = function(_, key, value) ActualSettings[key] = value end,
    })
    local function save(...)
        if valid(contexts[coroutine.running()]) then ActualSave(...) end
    end
    local function wrapSection(section)
        local wrapped = setmetatable({}, {__index = section})
        wrapped.CreateToggle = function(config, callback)
            local key = config.Title
            local function apply(value)
                value = value == true
                if value and ActualSettings[key] and runs[key] then return end
                if value and (key == "Farm Observation" or key == "Auto UP Observation V2") then
                    local other = key == "Farm Observation" and "Auto UP Observation V2" or "Farm Observation"
                    if ActualSettings[other] then
                        if handles[other] then handles[other]:SetStage(false)
                        else ActualSave(other, false) end
                    end
                end
                runs[key] = (runs[key] or 0) + 1
                ActualSave(key, value)
                if not value and cleanup[key] then pcall(cleanup[key]) end
                if key == "Farm Observation" or key == "Auto UP Observation V2" then
                    if not value then
                        if key == "Auto UP Observation V2" then getgenv().ObservationV2Dodging = false end
                        StopTween()
                    end
                    getgenv().ObservationDodgeActive = ActualSettings["Farm Observation"] == true or getgenv().ObservationV2Dodging == true
                end
                local thread = coroutine.running()
                local previous = contexts[thread]
                contexts[thread] = value and {key = key, token = runs[key]} or nil
                local ok, err = pcall(callback, value)
                contexts[thread] = previous
                if not ok then warn("[Sus donor toggle]", key, err) end
            end
            -- Start saved toggles ourselves after control creation, avoiding initialization races.
            local saved = ActualSettings[key] == true
            local cfg = table.clone(config); cfg.Default = false
            local handle = section.CreateToggle(cfg, apply)
            handles[key] = handle
            if saved then handle:SetStage(true) end
            return handle
        end
        return wrapped
    end
    local function eventFor(key, callback)
        return function(...)
            if not ActualSettings[key] then return end
            local thread = coroutine.running()
            local previous = contexts[thread]
            contexts[thread] = {key = key, token = runs[key]}
            local ok, err = pcall(callback, ...)
            contexts[thread] = previous
            if not ok and err ~= cancelled then warn("[Sus donor event]", key, err) end
        end
    end
    return {Settings = proxy, Task = setmetatable({wait = waitFor, spawn = spawnFor}, {__index = NativeTask}),
        Spawn = spawnFor, Wait = waitFor, Save = save, Section = wrapSection, Event = eventFor, Cleanup = cleanup}
end
local function ObservationEnabled()
    -- Only the game's Blur object; never mistake RedzLiquidGlassBlur for Instinct.
    local blur = game:GetService("Lighting"):FindFirstChild("Blur")
    return blur ~= nil and blur:IsA("BlurEffect") and blur.Enabled == true
end
local function SetObservationDodging(value)
    getgenv().ObservationV2Dodging = value == true
    getgenv().ObservationDodgeActive = ActualSettings["Farm Observation"] == true or value == true
end
local function ObservationQuestTitle()
    local ok, title = pcall(function() return GetQuestTitle() end)
    return ok and tostring(title or "") or ""
end
local FishMounted = false
function MountImportedFishing()
    if FishMounted then return end
    -- Preflight before creating controls: unavailable modules must not break the hub.
    local ok, err = pcall(function()
        local fish = game:GetService("ReplicatedStorage"):FindFirstChild("FishReplicated")
        assert(fish and fish:FindFirstChild("FishingRequest"), "FishReplicated/FishingRequest chÆ°a táº£i")
        require(fish.BaitData)
        require(fish.FishingClient.Config)
        require(game.ReplicatedStorage.JobsReplicated)
        require(game.ReplicatedStorage.Util.GetWaterHeightAtLocation)
        require(game.ReplicatedStorage.Modules.Asset.RarityUtil.RarityData)
        require(game.ReplicatedStorage.Modules.Net):RemoteEvent("FishingRemote", true)
        require(fish.FishingClient.Components)
        require(fish.FishingClient.Components.CatchingMinigame)
    end)
    if not ok then error("Fishing donor chÆ°a khá»i táº¡o: " .. tostring(err)) end
    FishMounted = true
    local scope = NewDonorFeatureScope()
    local Settings, task, spawn, wait, SaveSettings = scope.Settings, scope.Task, scope.Spawn, scope.Wait, scope.Save
    local _, R, I, a, X
    local FishingSection, LocalPositionPlantSeed, StatusFishingLabel
    local DetectRod, CheckChestplr, GetGoldenVortex, DetectQuestFishing
FishingSection = scope.Section(Main.CreatePage({Page_Name = "Fishing Imported"}).CreateSection("Fishing â licgadonglanh"))
FishingSection.CreateToggle(
{ Title = "Change Size Reel", Desc = nil, Default = Settings["Change Size Reel"] or false },
function(V)
if V then
	spawn(function()
		while Settings["Change Size Reel"] and (task.wait()) do
			pcall(function()
				if game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Fishing_Reeling") then
					game:GetService("Players").LocalPlayer.PlayerGui.Fishing_Reeling.Minigame.Container.ReelZone.Size =
						UDim2.new(0.98, 0, 0.13, 0)
				end
			end)
		end
	end)
end
SaveSettings("Change Size Reel", V)
end
)
    local remoteConnection, beatConnection, hookedRemote
    local function clearBeat()
        if beatConnection then beatConnection:Disconnect(); beatConnection = nil end
    scope.Cleanup["Auto Slap Battle"] = function()
        clearBeat()
        if remoteConnection then remoteConnection:Disconnect(); remoteConnection = nil end
        hookedRemote = nil
    end
    FishingSection.CreateToggle({Title = "Auto Slap Battle", Desc = "Timing theo donor; váº«n cÃ³ thá» báº¥m lá»ch", Default = Settings["Auto Slap Battle"] or false}, function(on)
        if on then spawn(function()
            while Settings["Auto Slap Battle"] and task.wait(0.2) do
                local remote = t:FindFirstChild("RemoteEvent")
                if remote and remote ~= hookedRemote then
                    scope.Cleanup["Auto Slap Battle"]()
                    hookedRemote = remote
                    remoteConnection = remote.OnClientEvent:Connect(function(kind, startTime, period, player, unused1, unused2, special)
                        if not Settings["Auto Slap Battle"] then return end
                        if kind == "killBar" then clearBeat(); return end
                        if kind ~= "startBar" or player ~= t or type(period) ~= "number" or period <= 0 or type(startTime) ~= "number" then return end
                        clearBeat()
                        beatConnection = game:GetService("RunService").Heartbeat:Connect(function()
                            if not Settings["Auto Slap Battle"] then clearBeat(); return end
                            local elapsed = workspace:GetServerTimeNow() - startTime
                            local pointer = 0.02 + elapsed % period * (0.96 / (period * 0.5))
                            if pointer >= 0.98 then pointer = 0.98 - (pointer - 0.98) end
                            local target = 0.5
                            if not special then
                                target = 0.4 + elapsed % (period * 3) * (0.2 / (period * 1.5))
                                if target >= 0.6 then target = 0.6 - (target - 0.6) end
                            end
                            if math.abs(pointer - target) < 0.03 then remote:FireServer("Jump", workspace:GetServerTimeNow()) end
                        end)
                    end)
                end
            end
        end) end
        SaveSettings("Auto Slap Battle", on)
    end)
end

_, R = Settings["Save Position Fishing"], "Position : "
if type(_) == "table" and _.posX and _.posY and _.posZ and _.rx and _.ry and _.rz then
I = Vector3.new(_.posX, _.posY, _.posZ)
R = (
string.format(
	"Position : %.2f, %.2f, %.2f | Angle(deg) : %.1f, %.1f, %.1f",
	I.X,
	I.Y,
	I.Z,
	math.deg(_.rx),
	math.deg(_.ry),
	math.deg(_.rz)
)
)
end
LocalPositionPlantSeed = FishingSection.CreateLabel({ Title = R })
FishingSection.CreateButton({ Title = "Save Position Fishing" }, function()
local _ = t.Character and (t.Character:FindFirstChild("HumanoidRootPart"))
if not _ then
return
end
local V = _.CFrame
local _, y, P, Y = V.Position, V:ToOrientation()
LocalPositionPlantSeed.SetText(
string.format(
	"Position : %.2f, %.2f, %.2f | Angle(deg) : %.1f, %.1f, %.1f",
	_.X,
	_.Y,
	_.Z,
	math.deg(y),
	math.deg(P),
	math.deg(Y)
)
)
SaveSettings("Save Position Fishing", { posX = _.X, posY = _.Y, posZ = _.Z, rx = y, ry = P, rz = Y })
end)
a = {}
for _, V in next, require(game:GetService("ReplicatedStorage").FishReplicated.BaitData).Types, nil do
table.insert(a, _)
end
FishingSection.CreateDropdown(
{ Title = "Select Bait", List = a, Search = true, Selected = false, Default = Settings["Select Bait"] or nil },
function(_)
SaveSettings("Select Bait", _)
end
)
local _, V, y, P, Y, H =
game.ReplicatedStorage.FishReplicated.FishingRequest,
require(game.ReplicatedStorage.Modules.Net):RemoteEvent("FishingRemote", true),
require(game.ReplicatedStorage.Util.GetWaterHeightAtLocation),
game:GetService("CollectionService"),
require(game.ReplicatedStorage.FishReplicated.FishingClient.Config).WATER_BODY_TAG,
require(game.ReplicatedStorage.FishReplicated.FishingClient.Config).Rod
require(game:GetService("ReplicatedStorage").FishReplicated.FishingClient.Components)
local function C(J, F, q)
    if not J.Parent or not J.Parent:FindFirstChild("Head") then return end
local c, D, r =
y(J.Position),
J.Parent.Head.Position,
J.CFrame.LookVector * (F:GetAttribute("MaxLaunchDistance") or H.MaxLaunchDistance) * (0.5 + q / 201)
q, F = workspace:FindPartOnRayWithIgnoreList(Ray.new(D, r), { J.Parent, workspace.Characters, workspace.Enemies })
    if not F then return end
D, r = workspace:FindPartOnRayWithIgnoreList(
Ray.new(F + Vector3.new(0, 3, 0), Vector3.new(0, -500, 0)),
{ J.Parent, workspace.Characters, workspace.Enemies }
)
if not r then
return
end
J = Vector3.new(F.X, math.max(r.Y, c), F.Z)
return J, D and (P:HasTag(D, Y)) or J.Y <= c
end
function DetectRod()
if not t then
return nil
end
local character = t.Character
    if not character then return nil end
    local y = character:FindFirstChild("FishingRodData", true)
if y then
return y.Parent
end
for y, y in ipairs(t.Backpack:GetChildren()) do
if y:FindFirstChild("FishingRodData") then
	return y
end
end
return nil
end
require(game:GetService("ReplicatedStorage").FishReplicated.FishingClient.Components.CatchingMinigame)
local function y()
local P = t.Character
local Y, H = P and (P:FindFirstChild("HumanoidRootPart")), DetectRod()
if not Y or not H then
return
end
if H.Parent == t.Backpack then
equiptool(H.Name)
task.wait(0.5)
return
end
P = H:GetAttribute("ServerState")
if P then
StatusFishingLabel.SetText("Status Fishing : " .. P)
end
if (tonumber(H:GetAttribute("SkillChargeAlpha")) or 0) >= 1 then
game:GetService("ReplicatedStorage").Modules.Net
	:FindFirstChild("RF/JobToolAbilities")
	:InvokeServer(unpack({ "Z", true }))
end
if not P or P == "ReeledIn" then
getgenv().delaytimeBiting = nil
if not getgenv().LoadFishingRemote then
	V.OnClientEvent:Connect(scope.Event("Auto Fishing", function(V, Y, ...)
		if Settings["Auto Fishing"] then
			if V ~= t then
				return
			end
			if Y == "SpawnFishOnBob" then
				task.wait(0.2)
				_:InvokeServer("Catching", true, { fastBite = true })
				task.wait(2)
				game.ReplicatedStorage.FishReplicated.FishingRequest:InvokeServer("Catch", 1, 1, 1)
				game.ReplicatedStorage.FishReplicated.FishingRequest:InvokeServer("Catch", 1, 0, 1)
			end
		end
	end))
	getgenv().LoadFishingRemote = true
end
_:InvokeServer("StartCasting")
task.wait(0.7)
local J, F = C(Y, H, 98)
if not J then
	return
end
if not _:InvokeServer("CastLineAtLocation", J, 98, F) then
	equiptool(NameWeapon("Melee"))
	return
end
elseif P == "Biting" then
if not getgenv().delaytimeBiting then
	getgenv().delaytimeBiting = tick()
end
if tick() - (getgenv().delaytimeBiting or 0) >= 5 then
	equiptool(NameWeapon("Melee"))
	task.wait(1)
end
else
getgenv().delaytimeBiting = nil
end
end
local function _(V, P)
local Y, H = 1 / 0
for C, J in ipairs((P or (workspace:WaitForChild("Map"))):GetDescendants()) do
if J:IsA("BasePart") and J.CanCollide then
	if J.Position.Y + J.Size.Y / 2 > V.Y then
		C = (J.Position - V).Magnitude
		if C < Y then
			Y, H = C, J
		end
	end
end
end
if H then
return Vector3.new(H.Position.X, H.Position.Y + H.Size.Y / 2, H.Position.Z), H
end
return nil
end
local function V(P, Y)
local H = (Vector3.new(Y.X, P.Position.Y, Y.Z) - P.Position).Unit
P.CFrame = CFrame.new(P.Position, P.Position + H)
end
function GetGoldenVortex()
local spots = workspace:FindFirstChild("ActiveFishingSpots")
    if not spots then return nil end
    local X, P, Y = next, spots:GetChildren()
local H, C = 1 / 0
for J, F in X, P, Y do
if F.Name == "GoldenVortex" then
	J = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - F.Position).Magnitude
	if J < H then
		H, C = J, F
	end
end
end
return C
end
StatusFishingLabel = FishingSection.CreateLabel({ Title = "Status Fishing :" })
FishingSection.CreateToggle(
{
Title = "Auto Tween To Event Fishing Spot",
Desc = nil,
Default = Settings["Auto Tween To Event Fishing Spot"] or false,
},
function(X)
SaveSettings("Auto Tween To Event Fishing Spot", X)
end
)
function CheckChestplr()
local X
for P, P in pairs(t.Backpack:GetChildren()) do
X = (function() if P:IsA("Tool") and string.find(P.Name, "Chest") and P:FindFirstChild("RemoteEvent") then return P else return X end end)()
end
for P, P in pairs(t.Character:GetChildren()) do
X = (function() if P:IsA("Tool") and string.find(P.Name, "Chest") and P:FindFirstChild("RemoteEvent") then return P else return X end end)()
end
return X
end
FishingSection.CreateToggle(
{ Title = "Auto Fishing", Desc = nil, Default = Settings["Auto Fishing"] or false },
function(X)
if X then
	spawn(function()
		while Settings["Auto Fishing"] and (task.wait()) do
			local P, P = pcall(function()
				if not StackFarmOther then
					return
				end
				if Settings["Auto Celestial Soldier"] and getgenv().AttackOniSoldier then
					return
				end
				if Settings["Auto Rip Commander"] and getgenv().AttackBossRedCommander then
					return
				end
				if
					game:GetService("Players").LocalPlayer.Data.FishingData:GetAttribute("SelectedBait")
					and game:GetService("Players").LocalPlayer.Data.FishingData:GetAttribute("SelectedBait")
						~= "None"
				then
					local Y = t.Character and (t.Character:FindFirstChild("HumanoidRootPart"))
					if Settings["Auto Tween To Event Fishing Spot"] and (GetGoldenVortex()) then
						if not getgenv().Vortex or not getgenv().Vortex.Parent then
							getgenv().Vortex = GetGoldenVortex()
							task.wait(1)
							local H = getgenv()
							H.higherPos, getgenv().partHigher =
								_(getgenv().Vortex.Position, workspace:WaitForChild("Map"))
							return
						end
						if getgenv().Vortex then
							local vortex = GetGoldenVortex()
                                if not vortex or not getgenv().higherPos then getgenv().Vortex = nil; return end
                                local _ = vortex.Position
							if not ((Y.CFrame.Position - getgenv().higherPos).Magnitude <= 5) then
								toTarget(CFrame.new(getgenv().higherPos))
							else
								if t:DistanceFromCharacter(_) > 100 then
									getgenv().Vortex = nil
									return
								end
								V(Y, _)
								y()
							end
							return
						end
					end
					if not Settings["Save Position Fishing"] then
                                StatusFishingLabel.SetText("Fishing: hÃ£y Save Position Fishing trÆ°á»c")
						return
					end
					local V = Vector3.new(_.posX, _.posY, _.posZ)
					local H = CFrame.new(V) * CFrame.fromOrientation(_.rx, _.ry, _.rz)
					if Y then
						_ = Y.CFrame
						if not ((_.Position - V).Magnitude <= 10 and _.LookVector:Dot(H.LookVector) > 0.99) then
							toTarget(H)
						else
							y()
						end
					end
				else
					local _ = Settings["Select Bait"] or "Basic Bait"
					if CheckItemInventory(_) then
						game:GetService("ReplicatedStorage").Remotes.CommF_
							:InvokeServer(unpack({ [1] = "LoadItem", [2] = _, [3] = { [1] = "Usables" } }))
					else
						game:GetService("ReplicatedStorage").Modules.Net
							:FindFirstChild("RF/Craft")
							:InvokeServer(unpack({ [1] = "Craft", [2] = _, [3] = 1, [4] = {} }))
					end
				end
			end)
			if P then
				print(P)
			end
		end
	end)
end
SaveSettings("Auto Fishing", X)
end
)
local X = require(game.ReplicatedStorage.JobsReplicated)
FishingSection.CreateToggle(
{ Title = "Auto Sell Fishing", Desc = nil, Default = Settings["Auto Sell Fishing"] or false },
function(_)
if _ then
	spawn(function()
		while Settings["Auto Sell Fishing"] and (task.wait(0.2)) do
			local V, V = pcall(function()
				X.InvokeServer("FishingNPC", "SellFish")
			end)
			if V then
				print(V)
			end
		end
	end)
end
SaveSettings("Auto Sell Fishing", _)
end
)
FishingSection.CreateToggle(
{ Title = "Auto Open Chest", Desc = nil, Default = Settings["Auto Open Chest"] or false },
function(_)
if _ then
	spawn(function()
		while Settings["Auto Open Chest"] and (task.wait(0.2)) do
			local V, V = pcall(function()
				local y = CheckChestplr()
				if y and y:FindFirstChild("RemoteEvent") then
					y:FindFirstChild("RemoteEvent"):FireServer("Visual")
					task.wait(0.1)
					y:FindFirstChild("RemoteEvent"):FireServer("Open")
				end
			end)
			if V then
				print(V)
			end
		end
	end)
end
SaveSettings("Auto Open Chest", _)
end
)
local _ = {}
for V, V in next, require(game:GetService("ReplicatedStorage").Modules.Asset.RarityUtil.RarityData), nil do
_[V.Name] = false
end
function DetectQuestFishing()
local V = GetNameDoubleQuest()
if not V then
return false
end
local y
for P, Y in pairs(_) do
if string.find(V, P) then
	y = P
	break
end
end
if y and Settings["Select Quest Fishing"] then
for y, P in next, Settings["Select Quest Fishing"], nil do
	if P and string.find(V, y, 1, true) then
		return true
	end
end
return false
end
return true
end
FishingSection.CreateDropdown(
{
Title = "Select Quest Fishing",
List = PrepareMultiSelectList(_, Settings["Select Quest Fishing"]),
Search = true,
Selected = true,
Default = Settings["Select Quest Fishing"] or nil,
},
function(_, V)
SaveSettings("Select Quest Fishing", _, V)
end
)
FishingSection.CreateToggle(
{ Title = "Auto Accept Quest Fishing", Desc = nil, Default = Settings["Auto Accept Quest Fishing"] or false },
function(_)
if _ then
	spawn(function()
		while Settings["Auto Accept Quest Fishing"] and (task.wait()) do
			local V, V = pcall(function()
				if Settings["Auto Event Pain"] and getgenv().AttackEventLightning then
					return
				end
				if Settings["Auto Celestial Soldier"] and getgenv().AttackOniSoldier then
					return
				end
				if Settings["Auto Rip Commander"] and getgenv().AttackBossRedCommander then
					return
				end
				if not StackFarmOther then
					return
				end
				X.InvokeServer("FishingNPC", "Angler", "CheckQuest")
				local y = X.InvokeServer("FishingNPC", "Angler", "Speak")
				if type(y) ~= "table" then return end
                        if y.canAccept then
					X.InvokeServer("FishingNPC", "Angler", "AskQuest")
				elseif y.FailedAnglerQuest or not DetectQuestFishing() then
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AbandonQuest")
				end
				task.wait(2)
			end)
			if V then
				print(V)
			end
		end
	end)
end
SaveSettings("Auto Accept Quest Fishing", _)
end
)
end

local ObservationMounted = false
function MountImportedObservation()
    if ObservationMounted then return end
    ObservationMounted = true
    local scope = NewDonorFeatureScope()
    local Settings, task, spawn, wait, SaveSettings = scope.Settings, scope.Task, scope.Spawn, scope.Wait, scope.Save
    local FarmObservation, ObservationV2
    local N, GetPart = {}, nil
    -- Donor server browser hop with this feature's cancellable waits.
    local function HopServer()
        local job = game.JobId
        while Settings["Farm Observation"] and Settings["Farm Observation [ Hop Server ]"] and game.JobId == job do
            local browser = game:GetService("ReplicatedStorage"):FindFirstChild("__ServerBrowser")
            if not browser then wait(3); return end
            for page = 1, 100 do
                wait(0.1)
                if not Settings["Farm Observation [ Hop Server ]"] then return end
                local servers = browser:InvokeServer(page)
                if type(servers) ~= "table" or next(servers) == nil then break end
                for id in pairs(servers) do
                    if type(id) == "string" and id ~= job then
                        wait()
                        if not Settings["Farm Observation [ Hop Server ]"] then return end
                        browser:InvokeServer("teleport", id)
                        wait(4)
                        if game.JobId ~= job then return end
                    end
                end
            end
            wait(3)
        end
    end
local FarmObservationSection = scope.Section(Main.CreatePage({Page_Name = "Observation Imported"}).CreateSection("Instinct / Observation â licgadonglanh"))
function FarmObservation()
    local char = t.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    getgenv().ObservationDodgeActive = true
local y = game.PlaceId == getgenv().CheckPlaceId2 and "Marine Captain" or game.PlaceId == getgenv().CheckPlaceId and "Marine Commodore" or "Galley Captain"
local P = DetectMob(y)
if not ObservationEnabled() then
game:GetService("VirtualInputManager"):SendKeyEvent(true, "E", false, game)
game:GetService("VirtualInputManager"):SendKeyEvent(false, "E", false, game)
task.wait()
local Y, H =
	P and P.HumanoidRootPart or (DetectPartSpawnMob(y)), P and (CFrame.new(0, 0, 50)) or (CFrame.new(0, 60, 0))
if Y then toTarget(Y.CFrame * H) end
task.wait(3)
if not ObservationEnabled() and Settings["Farm Observation [ Hop Server ]"] then
	HopServer()
end
else
local Y, H =
	P and P.HumanoidRootPart or (DetectPartSpawnMob(y)), P and (CFrame.new(0, 0, 3)) or (CFrame.new(0, 60, 0))
if P then
	repeat
		task.wait()
		if Y then toTarget(Y.CFrame * H) end
	until not Settings["Farm Observation"] or not ObservationEnabled() or not IsMobAlive(P)
else
	if Y then toTarget(Y.CFrame * H) end
end
end
end
function ObservationV2()
    SetObservationDodging(false)
    if game.PlaceId ~= getgenv().CheckPlaceId then CommF:InvokeServer("TravelZou"); wait(2); return end
    local char = t.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
if game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 0 then
if
	string.find(ObservationQuestTitle(), "Forest Pirate")
	and (string.find(ObservationQuestTitle(), "50"))
	and HasQuest()
then
	local y = DetectMob("Forest Pirate")
	if not y then
		local P = "Forest Pirate"
		if typeof(P) == "table" then
			if #N >= 13 then
				N = {}
				return
			end
			local Y = DetectPartSpawnMob(DetectNameTablePart(P))
			if Y then
				table.insert(N, DetectNameTablePart(P))
				repeat
					wait()
					toTarget(Y.CFrame * CFrame.new(0, 60, 0))
				until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
					or (DetectMob(P))
					or not Settings["Auto UP Observation V2"]
				wait(1)
			end
		else
			local Y = DetectPartSpawnMob(P, true)
			if Y then
				Instance.new("IntValue", Y).Name = "Ignored"
				repeat
					wait()
					toTarget(Y.CFrame * CFrame.new(0, 60, 0))
				until (Y.Position - t.Character.HumanoidRootPart.Position).Magnitude <= 100
					or (DetectMob(P))
					or not Settings["Auto UP Observation V2"]
				wait(1)
			else
				DeleteIgnoredMobSpawn()
			end
		end
	else
		repeat
			task.wait()
			if not IsMobAlive(y) then break end
			sizepart(y)
			BringMob(y)
			UsedualFlock()
			ClickM1(y)
			if Settings["Select Weapon"] == "Blox Fruit" then
				toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
			else
				toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
			end
		until not IsMobAlive(y) or not Settings["Auto UP Observation V2"]
	end
elseif t:DistanceFromCharacter(Vector3.new(-12441.5908203125, 331.4884948730469, -7676.197265625)) < 10 then
	game:GetService("ReplicatedStorage").Remotes.CommF_
		:InvokeServer(unpack({ [1] = "StartQuest", [2] = "CitizenQuest", [3] = 1 }))
else
	toTarget(CFrame.new(-12441.5908203125, 331.4884948730469, -7676.197265625))
end
elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 1 then
if
	string.find(
		ObservationQuestTitle(),
		"Captain Elephant"
	)
	and (string.find(ObservationQuestTitle(), "1"))
	and HasQuest()
then
	local y = CheckNameBoss("Captain Elephant")
	if y then
		repeat
			wait()
			if not IsMobAlive(y) then break end
			sizepart(y)
			if Settings["Select Weapon"] == "Blox Fruit" then
				toTarget(y.HumanoidRootPart.CFrame * CFrame.new(-7, 20, 0))
			else
				toTarget(y.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
			end
			ClickM1(y)
			equiptool(NameWeapon(Settings["Select Weapon"]))
		until not IsMobAlive(y) or not Settings["Auto UP Observation V2"]
	else
		A.CreateNoti({ Title = "Sus Hub", Desc = "Waiting Boss Captain Elephant", ShowTime = 5 })
		wait(5)
	end
elseif t:DistanceFromCharacter(Vector3.new(-12441.5908203125, 331.4884948730469, -7676.197265625)) < 10 then
	game:GetService("ReplicatedStorage").Remotes.CommF_
		:InvokeServer(unpack({ [1] = "StartQuest", [2] = "CitizenQuest", [3] = 1 }))
else
	toTarget(CFrame.new(-12441.5908203125, 331.4884948730469, -7676.197265625))
end
elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 2 then
toTarget(CFrame.new(-12513.8, 336.167, -9872.91))
elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 3 then
if
	(tonumber((string.gsub(tostring(game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk", "Status") or ""), "%D", ""))) or 0)
	>= 5000
then
	game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk2", "Start")
	if
		t.Data.Beli.Value >= 5000000
                    and ((DetectItemPlr("Pineapple") and DetectItemPlr("Apple") and DetectItemPlr("Banana"))
                        or DetectItemPlr("Fruit Bowl"))
	then
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
		game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk2", "Buy")
	else
		local y = { "PineappleSpawner", "BananaSpawner", "AppleSpawner" }
		for P, P in pairs(y) do
			if game:GetService("Workspace"):FindFirstChild(P) then
				if game:GetService("Workspace"):FindFirstChild(P):FindFirstChildOfClass("Tool") then
					firetouchinterest(
						t.Character.HumanoidRootPart,
						game:GetService("Workspace"):FindFirstChild(P):FindFirstChildOfClass("Tool").Handle,
						0
					)
                            firetouchinterest(t.Character.HumanoidRootPart, game:GetService("Workspace"):FindFirstChild(P):FindFirstChildOfClass("Tool").Handle, 1)
				else
					A.CreateNoti({ Title = "Sus Hub", Desc = "Wating Fruit", ShowTime = 5 })
					wait(3)
				end
			end
		end
	end
else
	SetObservationDodging(true)
            local y, P, Y = next, game.workspace.Enemies:GetChildren()
	local H
	for C, C in y, P, Y do
		H = (function() if C:IsA("Model")
				and C.Name == "Marine Commodore"
				and (C:FindFirstChild("HumanoidRootPart"))
				and C.Humanoid.Health > 0 then return C else return H end end)()
	end
	if not ObservationEnabled() then
		if H then
			toTarget(H.HumanoidRootPart.CFrame * CFrame.new(0, 0, 50))
		end
		game:GetService("VirtualInputManager"):SendKeyEvent(true, "E", false, game)
		game:GetService("VirtualInputManager"):SendKeyEvent(false, "E", false, game)
		wait(2)
	elseif not H then
		GetPart = DetectPartSpawnMob("Marine Commodore")
		if GetPart then toTarget(GetPart.CFrame * CFrame.new(0, 60, 0)) end
	else
		repeat
			task.wait()
			toTarget(H.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
		until not Settings["Auto UP Observation V2"] or not ObservationEnabled() or not IsMobAlive(H)
	end
end
end
end
FarmObservationSection.CreateToggle(
{ Title = "Auto UP Observation V2", Desc = nil, Default = Settings["Auto UP Observation V2"] or false },
function(y)
if y then
	spawn(function()
		while Settings["Auto UP Observation V2"] and (wait(0.1)) do
			pcall(function()
				ObservationV2()
			end)
		end
	end)
end
SaveSettings("Auto UP Observation V2", y)
end
)
FarmObservationSection.CreateToggle(
{ Title = "Farm Observation", Desc = nil, Default = Settings["Farm Observation"] or false },
function(y)
if y then
	spawn(function()
		while Settings["Farm Observation"] and (wait(0.1)) do
			pcall(function()
				FarmObservation()
			end)
		end
	end)
end
SaveSettings("Farm Observation", y)
end
)
FarmObservationSection.CreateToggle(
{
Title = "Farm Observation [ Hop Server ]",
Desc = nil,
Default = Settings["Farm Observation [ Hop Server ]"] or false,
},
function(y)
if y and not Settings["Farm Observation"] then
	A.CreateNoti({ Title = "Sus Hub", Desc = "Turn On Farm Observation plz", ShowTime = 5 })
end
SaveSettings("Farm Observation [ Hop Server ]", y)
end
)
end
end -- isolated Fishing / Observation integration

-- Compatibility API: callers elsewhere in SkiTaKi keep using Attack.Kill.
function ImportedKill(model, enabled)
    if not enabled or getgenv().ReceivingCDKDamage or not IsMobAlive(model) then return end
    local char = t.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    Settings["Select Weapon"] = HostGlobal.ChooseWP or Settings["Select Weapon"] or "Melee"
    sizepart(model)
    BringMob(model)
    UsedualFlock()
    if HostGlobal.Seriality ~= false then ClickM1(model) end
    local xOffset = Settings["Select Weapon"] == "Blox Fruit" and -7 or 7
    toTarget(model.HumanoidRootPart.CFrame * CFrame.new(xOffset, 20, 0))
end

function ImportedBringEnemy(mobOrPos, nameFilter)
    if not Settings["Bring Mob"] then return end
    local target
    if typeof(mobOrPos) == "Instance" and mobOrPos:IsA("Model") then
        target = mobOrPos
    else
        local char = t.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local pos = typeof(mobOrPos) == "CFrame" and mobOrPos.Position
            or typeof(mobOrPos) == "Vector3" and mobOrPos or root.Position
        local best = math.huge
        for _, mob in ipairs(workspace.Enemies:GetChildren()) do
            if IsMobAlive(mob) and (not nameFilter or mob.Name == nameFilter) then
                local dist = (mob.HumanoidRootPart.Position - pos).Magnitude
                if dist < best then target, best = mob, dist end
            end
        end
    end
    if target then BringMob(target) end
end

-- One donor FastHit worker replaces the three host FastAttack workers.
-- Other retained SkiTaKi routines equip/teleport directly instead of calling Attack.Kill.
task.spawn(function()
    while task.wait(BananaFastHit.Rate) do
        if HostGlobal.Seriality ~= false and not ImportedAttackBlocked() and not SoulGuitarRunning() then
            pcall(function() BananaFastHit:Fast() end)
        end
    end
end)

-- These controls are driven by the donor's shared main loop rather than page callbacks.
-- Keep only workers relevant to the imported pages, not unrelated farming/shop workers.
task.spawn(function()
    while task.wait(0.5) do
        if Settings["Buy Blox Fruit Sniper Shop"] then pcall(BuyFruitShop) end
        if Settings["Auto Awake Fruit"] then
            pcall(function()
                CommF:InvokeServer("Awakener", "Check")
                CommF:InvokeServer("Awakener", "Awaken")
            end)
        end
    end
end)
game:GetService("RunService").Stepped:Connect(function()
    local char = t.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    -- WalkSpeed is owned by the PvP speed controller above.
    if Settings["Change JumpPower"] then hum.JumpPower = Settings["Input JumpPower"] or 200 end
    if not SecretQuestPhysicsPaused() and (ToggleNoclip() or Settings.Noclip) then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then part.CanCollide = false end
        end
    end
end)

function SecretQuestPhysicsPaused()
    local runtime = getgenv().SecretQuestRuntime
    return runtime ~= nil and runtime.PhysicsPaused() == true
end

local okSQ, errSQ = pcall(function()
--[[

  
      _G.SecretQuest   = cá» chÃ­nh  (giá»ng _G.Level)
      secretRunning    = cá» cháº¡y   (giá»ng farmRunning)
      SecretQuestLoop  = vÃ²ng láº·p  (giá»ng FarmLoop, chia BÆ¯á»C 1/2/3...)
      Tabs.Quests:AddToggle({Name, Flag, Description, Default, Callback})

  
]]

local _gg = getgenv and getgenv()
if _gg and _gg.AutoSecretQuestLoaded then
    warn("[Auto Secret Quest] ÄÃ£ cháº¡y rá»i, bá» qua láº§n cháº¡y thá»© 2")
    return
if _gg then _gg.AutoSecretQuestLoaded = true end

if not game:IsLoaded() then game.Loaded:Wait() end

--==============================================================================
-- [1] Cáº¤U HÃNH + BIáº¾N TOÃN Cá»¤C
--==============================================================================
local SQ_Config = {
    HopDeadHour    = true,                   -- toggle "Hop Server For Secret Quest"
    Bait           = nil,                    -- má»i cÃ¢u cho Chef's Kiss (nil = láº¥y cá»§a hub / "Basic Bait")
    Weapon         = "Melee",                -- vÅ© khÃ­ máº·c Äá»nh khi hub khÃ´ng cÃ³ _G.SelectWeapon
    ReloadFile     = "SusHub_SecretQuest_Full.lua",  -- lÆ°u FULL hub vÃ o workspace executor vá»i tÃªn nÃ y (hoáº·c .txt) Äá» tá»± cháº¡y láº¡i sau khi hop
    InstallAimHook = false,                  -- hub ÄÃ£ cÃ³ hook riÃªng (Äá»c Settings["Auto Secret Quest"]); báº­t true náº¿u cháº¡y riÃªng
    TabName        = "Quests",               -- tab cá»§a hub Äá» gáº¯n UI (Tabs.Quests)
}

_G.SecretQuest = false   -- giá»ng _G.Level

--==============================================================================
-- [2] Cáº¦U Ná»I Vá»I HUB
--     Muá»n Äá»i cÃ¡ch di chuyá»n / ÄÃ¡nh quÃ¡i: sá»­a cÃ¡c hÃ m Bridge.* vÃ  Host.* á» ÄÃ¢y.
--==============================================================================
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")

repeat task.wait() until localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")

local HostEnv = getfenv()
local RealGetGenv = getgenv

-- Láº¥y biáº¿n toÃ n cá»¥c cá»§a hub (Tabs, _tp, ClickM1, Settings...)
local function HostGet(name)
    local v
    if RealGetGenv then
        local ok, g = pcall(RealGetGenv)
        if ok and type(g) == "table" then v = g[name] end
    end
    if v == nil then v = _G[name] end
    if v == nil then v = HostEnv[name] end
    return v
end

local function HostSettings()
    local s = HostGet("Settings")
    return type(s) == "table" and s or nil
end

-- Di chuyá»n dá»± phÃ²ng (chá» dÃ¹ng khi hub khÃ´ng cÃ³ _tp)
local FallbackTween, FallbackTarget
local function FallbackStop()
    if FallbackTween then pcall(function() FallbackTween:Cancel() end) end
    FallbackTween, FallbackTarget = nil, nil
end
local function FallbackMove(target)
    local char = localPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local cf = typeof(target) == "CFrame" and target or CFrame.new(target)
    local dist = (cf.Position - root.Position).Magnitude
    if dist < 60 then FallbackStop(); root.CFrame = cf; return end
    if FallbackTween and FallbackTarget and (FallbackTarget.Position - cf.Position).Magnitude < 5 then return end
    FallbackStop()
    FallbackTarget = cf
    FallbackTween = game:GetService("TweenService"):Create(root, TweenInfo.new(dist / 300, Enum.EasingStyle.Linear), {CFrame = cf})
    FallbackTween:Play()
end
game:GetService("RunService").Stepped:Connect(function()
    if FallbackTween and FallbackTween.PlaybackState == Enum.PlaybackState.Playing and localPlayer.Character then
        for _, part in ipairs(localPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)

local Bridge = {}

Bridge.Move = function(target)                       -- bay/tween tá»i target (CFrame hoáº·c Vector3)
    local tp = HostGet("_tp")
    if type(tp) == "function" then return tp(target, {BuyMeleeSafe = true}) end
    return FallbackMove(target)
end

Bridge.Stop = function()                             -- huá»· tween Äang cháº¡y
    local stop = HostGet("StopTween")
    if type(stop) == "function" then pcall(stop) end
    local tm = HostGet("TweenManager")
    if type(tm) == "table" and type(tm.CancelTweenOnly) == "function" then pcall(tm.CancelTweenOnly) end
    FallbackStop()
end

Bridge.CanRun = function()                           -- false = hub Äang cháº¡y tÃ­nh nÄng khÃ¡c cáº§n nhÆ°á»ng
    return HostGet("StackFarmOther") ~= false
end

Bridge.OtherNoclip = function()                      -- cÃ³ tÃ­nh nÄng khÃ¡c cá»§a hub Äang cáº§n noclip khÃ´ng
    local hs = HostSettings()
    local previous = hs and hs["Auto Secret Quest"]
    if hs then hs["Auto Secret Quest"] = false end
    local fn = HostGet("ToggleNoclip")
    local ok, value = false, false
    if type(fn) == "function" then ok, value = pcall(fn) end
    if hs then hs["Auto Secret Quest"] = previous end
    local g = HostGet("HostGlobal") or HostGet("_G")
    return (ok and value == true) or (hs ~= nil and hs.Noclip == true) or (type(g) == "table" and g.Level == true)
end

Bridge.Notify = function(message, duration)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Auto Secret Quest", Text = tostring(message):sub(1, 200), Duration = duration or 5,
        })
    end)
end

Bridge.Queue = queue_on_teleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport)

Bridge.ReloadSource = function()
    local custom = HostGet("SusHubReloadSource")
    if type(custom) == "string" and custom ~= "" then return custom end
    if type(readfile) == "function" then
        for _, path in ipairs({SQ_Config.ReloadFile, (SQ_Config.ReloadFile:gsub("%.lua$", ".txt"))}) do
            local ok, value = pcall(readfile, path)
            if ok and type(value) == "string" and value ~= "" then return value end
        end
    end
end

-- CÃ¡c hÃ m chiáº¿n Äáº¥u cá»§a hub. Hub khÃ´ng cÃ³ thÃ¬ dÃ¹ng báº£n dá»± phÃ²ng ÄÆ¡n giáº£n.
local Host = {}
Host.ClickM1 = function(target, ...)
    local fn = HostGet("ClickM1")
    if type(fn) == "function" then return fn(target, ...) end
    local model = typeof(target) == "Instance" and target or nil
    local part = model and (model:FindFirstChild("Head") or model:FindFirstChild("HumanoidRootPart"))
    if not part then return end
    local net = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("Net")
    local attack = net and net:FindFirstChild("RE/RegisterAttack")
    local hit = net and net:FindFirstChild("RE/RegisterHit")
    if attack and hit then
        attack:FireServer(0.3)
        hit:FireServer(part, {{model, part}})
    end
end
Host.BringMob   = function(...) local f = HostGet("BringMob");    if type(f) == "function" then return f(...) end end
Host.UsedualFlock = function(...) local f = HostGet("UsedualFlock"); if type(f) == "function" then return f(...) end end
Host.SizePart   = function(...) local f = HostGet("sizepart");    if type(f) == "function" then return f(...) end end
Host.NameWeapon = function(kind, ...)
    local f = HostGet("NameWeapon")
    if type(f) == "function" then return f(kind, ...) end
    local function scan(container)
        for _, tool in ipairs(container and container:GetChildren() or {}) do
            if tool:IsA("Tool") and tool.ToolTip == kind then return tool.Name end
        end
    end
    return scan(localPlayer.Character) or scan(localPlayer:FindFirstChild("Backpack"))
end

-- UI: dÃ¹ng Tabs cá»§a hub, náº¿u khÃ´ng cÃ³ thÃ¬ tá»± táº¡o cá»­a sá» redzlib
local SQ_Tab
    local tabs = HostGet("Tabs")
    if type(tabs) == "table" and tabs[SQ_Config.TabName] then
        SQ_Tab = tabs[SQ_Config.TabName]
    else
        local redzlib = loadstring(game:HttpGet("https://pastefy.app/E6mn4Atl/raw"))()
        local window = redzlib:MakeWindow({Title = "Auto Secret Quest", SubTitle = "Blox Fruits", SaveFolder = "AutoSecretQuest.lua"})
        SQ_Tab = window:MakeTab({Title = "Secret Quest", Icon = "rbxassetid://13075622619"})
end

-- Aim hook: Äá»i hÆ°á»ng skill/sÃºng vá» AimPos khi Äang lÃ m quest (copy tá»« hub, gáº¯n vá»i SecretOn())
local AimStore
local SQ_SecretOn = function() return false end   -- ÄÆ°á»£c thay tháº­t á» [3]
local function InstallAimHook()
    if not SQ_Config.InstallAimHook then return end
    if type(getrawmetatable) ~= "function" or type(newcclosure) ~= "function" or type(setreadonly) ~= "function" then return end
    if _gg and _gg.SQ_AimHookInstalled then return end
    local ok, err = pcall(function()
        local mt = getrawmetatable(game)
        local previous = mt.__namecall
        setreadonly(mt, false)
        mt.__namecall = newcclosure(function(self, ...)
            local args = {...}
            if getnamecallmethod() == "FireServer" and self.Name == "RemoteEvent"
                and AimStore and tostring(AimStore.X) ~= "nan" and SQ_SecretOn() then
                if #args == 1 and typeof(args[1]) == "Vector3" then args[1] = AimStore.Position end
                if #args == 1 and typeof(args[1]) == "CFrame" then args[1] = AimStore end
            end
            return previous(self, unpack(args))
        end)
        setreadonly(mt, true)
        if _gg then _gg.SQ_AimHookInstalled = true end
    end)
    if not ok then warn("[Auto Secret Quest] Aim hook:", err) end
end

-- MÃ´i trÆ°á»ng riÃªng cho pháº§n Secret Quest: biáº¿n toÃ n cá»¥c cá»§a module khÃ´ng ÄÃ¨ lÃªn hub
local SQ_ENV
SQ_ENV = setmetatable({
    localPlayer = localPlayer,
    ReplicatedStorage = ReplicatedStorage,
    VirtualInputManager = game:GetService("VirtualInputManager"),
    CommF = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_"),
    Bridge = Bridge, Host = Host, SQ_Config = SQ_Config, SQ_Tab = SQ_Tab, debug = debug,
    NameWeapon = Host.NameWeapon, BringMob = Host.BringMob, UsedualFlock = Host.UsedualFlock,
    SizePart = Host.SizePart, ClickM1 = Host.ClickM1,
    getgenv = function() return SQ_ENV end,
}, {
    __index = function(_, key)
        if key == "AimPos" then return AimStore end
        return HostGet(key)
    end,
    __newindex = function(tbl, key, value)
        if key == "AimPos" then
            AimStore = value
            if RealGetGenv then pcall(function() RealGetGenv().AimPos = value end) end
            pcall(function() HostEnv.AimPos = value end)
        else
            rawset(tbl, key, value)
        end
    end,
})

local function SecretQuestModule()
--==========================================================================
-- [3] RUNTIME: cháº¡y/dá»«ng an toÃ n, dá»n dáº¹p khi táº¯t toggle
--     Khi táº¯t toggle (hoáº·c báº­t láº¡i) má»i thread/káº¿t ná»i cÅ© tá»± dá»«ng ngay.
--==========================================================================
secretRunning = false                       -- giá»ng farmRunning

local NativeTask, NativePcall, NativeVIM = task, pcall, VirtualInputManager
local contexts = setmetatable({}, {__mode = "k"})   -- thread -> token (Äá»i cháº¡y)
local generation = 0                                 -- tÄng má»i láº§n báº­t/táº¯t => thread cÅ© tá»± cháº¿t
local cancelled = {}                                 -- error Äáº·c biá»t dÃ¹ng Äá» huá»· thread
local connections, pressed, touches = {}, {}, {}
local collisionSnapshot = setmetatable({}, {__mode = "k"})

-- Cá» "Äang cháº¡y" duy nháº¥t cho toÃ n module (giá»ng: farmRunning and _G.Level)
function SecretOn()
return secretRunning == true and _G.SecretQuest == true
end
SQ_SecretOn = SecretOn

local function valid(token)
return token == nil or (SecretOn() and generation == token)
end
local function check()
if not valid(contexts[coroutine.running()]) then error(cancelled, 0) end
end
local function withoutContext(fn, ...)
local thread = coroutine.running()
local old = contexts[thread]
contexts[thread] = nil
local result = table.pack(NativePcall(fn, ...))
contexts[thread] = old
return table.unpack(result, 1, result.n)
end
local function runFor(token, fn, ...)
local thread = coroutine.running()
local old = contexts[thread]
contexts[thread] = token
local result = table.pack(NativePcall(function(...)
	check()
	return fn(...)
end, ...))
contexts[thread] = old
if not result[1] and result[2] ~= cancelled then warn("[Auto Secret Quest]", result[2]) end
return table.unpack(result, 1, result.n)
end

-- pcall/task báº£n "cÃ³ kiá»m tra huá»·" (chá» cÃ³ hiá»u lá»±c trong module nÃ y)
pcall = function(fn, ...)
check()
local result = table.pack(NativePcall(fn, ...))
if not result[1] and result[2] == cancelled then error(cancelled, 0) end
check()
return table.unpack(result, 1, result.n)
end

-- Settings: chá» cÃ²n vÃ i khÃ³a Äá»c tá»« hub/cáº¥u hÃ¬nh (khÃ´ng cÃ²n "Auto Secret Quest")
Settings = setmetatable({}, {
__index = function(_, key)
	local hs = HostSettings()
	if key == "Select Weapon" then
		return (hs and hs["Select Weapon"]) or SQ_Config.Weapon
	elseif key == "Select Bait" then
		return SQ_Config.Bait or (hs and hs["Select Bait"])
	end
	return hs and hs[key]
end,
__newindex = function(_, key, value) check(); SQ_Config[key] = value end,
})

local function waitFor(seconds)
check()
local deadline = os.clock() + math.max(0, tonumber(seconds) or 0)
local elapsed = 0
repeat
	elapsed += NativeTask.wait(math.min(0.1, math.max(0, deadline - os.clock())))
	check()
until os.clock() >= deadline
return elapsed
end
local function spawnFor(fn, ...)
local token = contexts[coroutine.running()]
local args = table.pack(...)
return NativeTask.spawn(function() runFor(token, fn, table.unpack(args, 1, args.n)) end)
end
task = setmetatable({wait = waitFor, spawn = spawnFor,
defer = function(fn, ...)
	local token, args = contexts[coroutine.running()], table.pack(...)
	return NativeTask.defer(function() runFor(token, fn, table.unpack(args, 1, args.n)) end)
end,
}, {__index = NativeTask})

SecretInvoke = function(remote, ...)
check()
local result = table.pack(remote:InvokeServer(...))
check()
return table.unpack(result, 1, result.n)
end
SecretFire = function(remote, ...) check(); return remote:FireServer(...) end
SecretConnect = function(signal, fn)
check()
local token = contexts[coroutine.running()] or generation
local connection = signal:Connect(function(...)
	if not valid(token) then return end
	runFor(token, fn, ...)
end)
connections[#connections + 1] = connection
return connection
end

-- Input/touch/prompt: ghi nhá» Äá» nháº£ ra khi táº¯t
VirtualInputManager = {
SendKeyEvent = function(_, down, key, repeated, target)
	check()
	if down then pressed[key] = true else pressed[key] = nil end
	return NativeVIM:SendKeyEvent(down, key, repeated, target)
end,
SendMouseButtonEvent = function(_, x, y, button, down, target, extra)
	check()
	pressed.mouse = down and {x, y, button, target, extra} or nil
	return NativeVIM:SendMouseButtonEvent(x, y, button, down, target, extra)
end,
}
local nativeTouch = firetouchinterest
firetouchinterest = function(a, b, state)
check()
if type(nativeTouch) ~= "function" then error("Executor does not support firetouchinterest", 0) end
if state == 0 then touches[b] = a else touches[b] = nil end
return nativeTouch(a, b, state)
end
local nativePrompt = fireproximityprompt
fireproximityprompt = function(...) check(); return nativePrompt(...) end

-- Di chuyá»n
ToTarget = function(target)
check()
if not SecretOn() then return end
return Bridge.Move(target)
end
StopTweenNow = Bridge.Stop
TweenManager = {CancelCurrent = Bridge.Stop, CancelTweenOnly = Bridge.Stop}
NoclipChanged = setmetatable({}, {__mode = "k"})
tbl3 = {LastCall = 0}
TweenHoldUntil = 0

-- Äi bá» (dÃ¹ng cho cÃ¡c quest cáº§n Äi bá» tháº­t thay vÃ¬ tween)
SecretBeginWalking = function(force, maxForce)
    check()
    HiddenEvent.walking = true
    walkingForce, walkingMaxForce = force, maxForce
    Bridge.Stop()
    local char = localPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root then
        local clip = root:FindFirstChild("BodyClip")
        if clip then clip:Destroy() end
    end
    if char then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                local original = collisionSnapshot[part]
                if original ~= nil then part.CanCollide = original
                else part.CanCollide = part.Name == "Torso" or part.Name == "UpperTorso" end
            end
        end
    end
end
SecretEndWalking = function()
    if walkingForce and walkingForce.Parent and walkingMaxForce then walkingForce.MaxForce = walkingMaxForce end
    walkingForce, walkingMaxForce = nil, nil
    if HiddenEvent then HiddenEvent.walking = false end
end
local function captureCharacter(char)
    if not char or capturedCharacter == char then return end
    capturedCharacter = char
    local function record(part)
        if part:IsA("BasePart") and collisionSnapshot[part] == nil then collisionSnapshot[part] = part.CanCollide end
    end
    for _, part in ipairs(char:GetDescendants()) do record(part) end
    if char.DescendantAdded then SecretConnect(char.DescendantAdded, record) end
end
local function cleanup()
    if not HiddenEvent then return end
    withoutContext(function()
        Bridge.Stop()
        for _, c in ipairs(connections) do NativePcall(function() c:Disconnect() end) end
        table.clear(connections)
        for key, value in pairs(pressed) do
            if key == "mouse" then NativePcall(function() NativeVIM:SendMouseButtonEvent(value[1], value[2], value[3], false, value[4], value[5]) end)
            else NativePcall(function() NativeVIM:SendKeyEvent(false, key, false, game) end) end
        end
        table.clear(pressed)
        for b, a in pairs(touches) do NativePcall(function() nativeTouch(a, b, 1) end) end
        table.clear(touches)
        NativePcall(SecretEndWalking)
        NativePcall(LeaveHiddenCannon)
        NativePcall(HiddenRelease)
        NativePcall(StopHiddenDodge)
        NativePcall(ResetSecretFishing)
        NativePcall(function() require(ReplicatedStorage.DialogueController).close() end)
        HiddenDodge.watching = false
        HiddenEvent.running, HiddenEvent.watching, HiddenEvent.raidChat = false, false, false
        HiddenEvent.current, HiddenEvent.fighting, HiddenEvent.farmHeight = nil, nil, nil
        HiddenEvent.cannonLoop, HiddenEvent.cannonTarget, HiddenEvent.cannonState = nil, nil, nil
        HiddenEvent.states, HiddenEvent.handlers = {}, {}
        HiddenEvent.walking = false
        capturedCharacter = nil
        getgenv().AimPos = nil
        HiddenEvent.step = "Idle"
        if not Bridge.OtherNoclip() then
            for part, original in pairs(collisionSnapshot) do if part.Parent then part.CanCollide = original end end
            local char = localPlayer.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if root then
                root.Anchored = false
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
                for _, name in ipairs({"BodyClip", "FloatForce"}) do
                    local force = root:FindFirstChild(name)
                    if force then force:Destroy() end
                end
            end
            if hum then hum.PlatformStand = false end
        end
    end)
end

SaveSettings = function(key, value) check(); SQ_Config[key] = value end   -- chá» lÆ°u vÃ o SQ_Config

--==========================================================================
-- [4] HÃM DÃNG CHUNG
--     Sea, inventory, equip, cÃ¢u cÃ¡, thÃ´ng bÃ¡o, hop-reload
--==========================================================================
local itemService, itemConfig
GetInventoryItems = function()
    if not itemService then
        local serviceModule = ReplicatedStorage:FindFirstChild("ItemReplicationService")
        local configModule = ReplicatedStorage:FindFirstChild("ItemConfig")
        if not serviceModule or not configModule then error("Inventory modules are not loaded", 0) end
        itemService, itemConfig = require(serviceModule), require(configModule)
    end
    SecretRuntime.Check()
    local items, keys = {}, itemService.KEYS
    for _, item in itemService:GetItems(keys.QUANTITY) do
        if item.Value and item.Value > 0 then
            local ok, config = pcall(function() return itemConfig.match(item.ItemId):unwrap() end)
            if ok and config and config.Display then
                local category, storage = config.Display.Category, config.Index and config.Index.StorageKey
                local name = category == "Blox Fruit" and (storage or config.Display.Name or "ItemId_" .. item.ItemId)
                    or (config.Display.Name or storage or "ItemId_" .. item.ItemId)
                table.insert(items, {Name = name, Type = category, Count = item.Value,
                    Mastery = itemService:ReadItem(keys.MASTERY, item.ItemId, item.NetworkedUID) or 0,
                    ItemId = item.ItemId, UID = item.NetworkedUID})
            end
        end
    end
    return items
end
TakeFruitInventory = function(highValue)
    local prices = getgenv().tablefruitausea3 or {}
    local best, cost = nil, math.huge
    for _, item in ipairs(GetInventoryItems()) do
        if item.Type == "Blox Fruit" then
            local price = tonumber(prices[item.Name])
            if highValue and price == nil then return item.Name end
            if not highValue and price and price < cost then best, cost = item.Name, price end
        end
    end
    return best
end
Place_Id = {}
local function currentSea()
    local map = workspace:GetAttribute("MAP") or game:GetService("Lighting"):GetAttribute("MAP")
    if map == "Sea1" then return 1 elseif map == "Sea2" then return 2 elseif map == "Sea3" then return 3 end
    if game.PlaceId == 2753915549 or game.PlaceId == 85211729168715 then return 1 end
    if game.PlaceId == 4442272183 or game.PlaceId == 79091703265657 then return 2 end
    if game.PlaceId == 7449423635 or game.PlaceId == 100117331123089 then return 3 end
    return 0
end
for sea = 1, 3 do local number = sea; Place_Id["sea" .. sea] = function() return currentSea() == number end end
SeaOnly = function(label, title, allowed)
    local sea = currentSea()
    if table.find(allowed, sea) then return true end
    label.SetText(title .. " : Only works in Sea 1 (current: " .. (sea > 0 and "Sea " .. sea or "Unknown") .. ")")
    return false
end
EnforceGate = function(handle, key, allowed, message)
    if allowed then return true end
    SaveSettings(key, false)
    if handle and handle.SetStage then handle:SetStage(false) end
    VxezeNotify(key, message, "warning")
    return false
end
VxezeLog = function(_, message) print("[Auto Secret Quest]", message) end
VxezeNotify = function(_, message, _, config)
    config = config or {}
    Bridge.Notify(tostring(message) .. (config.SubContent and ("\n" .. tostring(config.SubContent)) or ""), config.Duration or 5)
end
FormatMagnetTime = function(seconds)
    local n = math.max(0, math.floor(tonumber(seconds) or 0))
    return string.format("%02d:%02d", math.floor(n / 60), n % 60)
end
travelFunctions = {
    GetSpawnPosition = function(name)
        local origin = workspace:FindFirstChild("_WorldOrigin")
        local spawns = origin and origin:FindFirstChild("PlayerSpawns")
        local team = spawns and localPlayer.Team and spawns:FindFirstChild(localPlayer.Team.Name)
        local spawn = team and team:FindFirstChild(name)
        return spawn and spawn:GetPivot().Position
    end,
}
ReleaseTweenPhysics = function() if not Bridge.OtherNoclip() then Bridge.Stop() end end
QueueSecretReload = function()
    SecretRuntime.Check()
    local queue = Bridge.Queue
    if type(queue) ~= "function" then return false end
    local source = Bridge.ReloadSource()
    if type(source) ~= "string" or source == "" then
        HiddenNotify("For auto reload after hopping, save this full script as " .. tostring(SQ_Config.ReloadFile) .. " in your executor workspace", "reloadmissing", "warning", {Duration = 9})
        return false
    end
    local reload = "task.spawn(function() repeat task.wait(1) until game:IsLoaded(); local p=game:GetService('Players').LocalPlayer; while not p do task.wait(0.5); p=game:GetService('Players').LocalPlayer end; p:WaitForChild('PlayerGui'); local c=p.Character or p.CharacterAdded:Wait(); c:WaitForChild('HumanoidRootPart',60); task.wait(3); local f,e=loadstring(" .. string.format("%q", source) .. "); if f then f() else warn(e) end end)"
    local ok = pcall(queue, reload)
    return ok
end

local fishingResources, fishingConnection
local function fishingSetup()
    SecretRuntime.Check()
    if fishingResources then return fishingResources end
    local root = ReplicatedStorage:FindFirstChild("FishReplicated")
    local util, modules = ReplicatedStorage:FindFirstChild("Util"), ReplicatedStorage:FindFirstChild("Modules")
    local client = root and root:FindFirstChild("FishingClient")
    local config = client and client:FindFirstChild("Config")
    local request = root and root:FindFirstChild("FishingRequest")
    local net = modules and modules:FindFirstChild("Net")
    local water = util and util:FindFirstChild("GetWaterHeightAtLocation")
    if not request or not config or not net or not water then return nil end
    local data = require(config)
    fishingResources = {Request = request, Remote = require(net):RemoteEvent("FishingRemote", true),
        WaterHeight = require(water), WaterTag = data.WATER_BODY_TAG, Rod = data.Rod,
        Collection = game:GetService("CollectionService")}
    local components = client:FindFirstChild("Components")
    if components then
        pcall(require, components)
        local minigame = components:FindFirstChild("CatchingMinigame")
        if minigame then pcall(require, minigame) end
    end
    return fishingResources
end
EquipTool = function(name)
    SecretRuntime.Check()
    local char, backpack = localPlayer.Character, localPlayer:FindFirstChild("Backpack")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local tool = backpack and name and backpack:FindFirstChild(name)
    if hum and tool and not hum.Sit then hum:EquipTool(tool) end
end
DetectRod = function()
    local char = localPlayer.Character
    local data = char and char:FindFirstChild("FishingRodData", true)
    if data then return data.Parent end
    local backpack = localPlayer:FindFirstChild("Backpack")
    if backpack then
        for _, tool in ipairs(backpack:GetChildren()) do
            if tool:IsA("Tool") and tool:FindFirstChild("FishingRodData") then return tool end
        end
    end
    return nil
end
CalculateFishingCastTarget = function(root, tool, charge)
    local resources = fishingSetup()
    local head = root and root.Parent and root.Parent:FindFirstChild("Head")
    if not resources or not head or not tool then return nil end
    local waterHeight = tonumber(resources.WaterHeight(root.Position))
    if not waterHeight then return nil end
    local ignored = {root.Parent}
    for _, name in ipairs({"Characters", "Enemies"}) do
        local folder = workspace:FindFirstChild(name)
        if folder then ignored[#ignored + 1] = folder end
    end
    local distance = tonumber(tool:GetAttribute("MaxLaunchDistance")) or tonumber(resources.Rod.MaxLaunchDistance)
    if not distance then return nil end
    local _, hitPosition = workspace:FindPartOnRayWithIgnoreList(Ray.new(head.Position, root.CFrame.LookVector * distance * (0.5 + charge / 201)), ignored)
    if not hitPosition then return nil end
    local floor, floorPosition = workspace:FindPartOnRayWithIgnoreList(Ray.new(hitPosition + Vector3.new(0, 3, 0), Vector3.new(0, -500, 0)), ignored)
    if not floorPosition then return nil end
    local position = Vector3.new(hitPosition.X, math.max(floorPosition.Y, waterHeight), hitPosition.Z)
    return position, (floor and resources.Collection:HasTag(floor, resources.WaterTag)) or position.Y <= waterHeight
end
ResetSecretFishing = function()
    if fishingConnection then fishingConnection:Disconnect(); fishingConnection = nil end
    getgenv().delaytimeBiting = nil
end
RunFishingCycle = function()
    if Settings["Auto Fishing"] then return end
    local resources = fishingSetup()
    local char = localPlayer.Character
    local root, tool = char and char:FindFirstChild("HumanoidRootPart"), DetectRod()
    if not resources or not root or not tool then return end
    if tool.Parent == localPlayer.Backpack then EquipTool(tool.Name); task.wait(0.5); return end
    if not fishingConnection or not fishingConnection.Connected then
        fishingConnection = SecretConnect(resources.Remote.OnClientEvent, function(player, event)
            if player ~= localPlayer or event ~= "SpawnFishOnBob" or Settings["Auto Fishing"]
                or HiddenEvent.current ~= "Chef's Kiss" then return end
            task.wait(0.2)
            SecretInvoke(resources.Request, "Catching", true, {fastBite = true})
            task.wait(2)
            SecretInvoke(resources.Request, "Catch", 1, 1, 1)
            SecretInvoke(resources.Request, "Catch", 1, 0, 1)
        end)
    end
    local state = tool:GetAttribute("ServerState")
    HiddenEvent.fishingStatus = state or "None"
    local charge = tonumber(tool:GetAttribute("SkillChargeAlpha"))
    if charge and charge >= 1 then
        local ability = ReplicatedStorage.Modules.Net:FindFirstChild("RF/JobToolAbilities")
        if ability then SecretInvoke(ability, "Z", true) end
    end
    if not state or state == "ReeledIn" then
        getgenv().delaytimeBiting = nil
        SecretInvoke(resources.Request, "StartCasting")
        task.wait(0.7)
        local position, isWater = CalculateFishingCastTarget(root, tool, 98)
        if not position then return end
        if not SecretInvoke(resources.Request, "CastLineAtLocation", position, 98, isWater) then EquipTool(NameWeapon("Melee")); return end
    elseif state == "Biting" then
        getgenv().delaytimeBiting = getgenv().delaytimeBiting or tick()
        if tick() - getgenv().delaytimeBiting >= 5 then EquipTool(NameWeapon("Melee")); task.wait(1) end
    else
        getgenv().delaytimeBiting = nil
    end
end

--==========================================================================
-- [5] HÃM Há» TRá»¢ QUEST
--     Tráº¡ng thÃ¡i HiddenEvent, di chuyá»n, há»i thoáº¡i NPC, ÄÃ¡nh quÃ¡i, boss, cannon, ...
--==========================================================================
HiddenEvent = {
progress = {},
checked = 0,
current = nil,
step = "Idle",
handlers = {},
skipped = {},
lastNotify = {},
}

GetHiddenProgress = function(arg)
local flag

if arg then
	flag = arg
else
	local checked = HiddenEvent.checked
	flag = os.clock() - checked > 15
end

if flag then
	HiddenEvent.checked = os.clock()

	local ok, result = pcall(function()
		return SecretInvoke(ReplicatedStorage.Modules.Net["RF/RequestBonusMomentReplication"], { Type = "GetMomentProgress" })
	end)

	if ok and type(result) == "table" and type(result.Data) == "table" then
		local normalized = {}
                for key, value in pairs(result.Data) do
                    normalized[key] = value == true or (type(value) == "table" and value.Completed == true)
                end
                ReportHiddenDone(HiddenEvent.progress, normalized)
                HiddenEvent.progress = normalized
                HiddenEvent.progressReady = true
	end
end

return HiddenEvent.progress
end

ReportHiddenDone = function(arg, arg2)
local done = 0

for k, v6 in pairs(arg2) do
	if v6 == true or (type(v6) == "table" and v6.Completed) then
		done += 1
		local flag = type(arg) == "table" and arg[k]

		if flag ~= nil and flag ~= true and not (type(flag) == "table" and flag.Completed) then
			HiddenNotify((tostring(k):match("([^/]+)$") or tostring(k)) .. " completed", "done" .. tostring(k), "reward", { SubContent = done .. "/39 secret quests", Duration = 8 })
		end
	end
end

HiddenEvent.done = done
end

HiddenNotify = function(arg, key, arg2, arg3)
key = key or arg
if os.clock() - (HiddenEvent.lastNotify[key] or 0) < 20 then
	return
end
HiddenEvent.lastNotify[key] = os.clock()
local tbl9 = arg3 or {}
tbl9.Key = key
VxezeNotify("Hidden Event", arg, arg2 or "info", tbl9)
end

SetHiddenStep = function(step)
if step ~= HiddenEvent.step then
	local stepShape = tostring(step):gsub("%d+", "#")

	if stepShape ~= HiddenEvent.stepShape then
		HiddenEvent.stepShape = stepShape
		VxezeLog("Hidden", step)
	end
end

HiddenEvent.step = step
end

HiddenModules = setmetatable({}, { __index = function(arg, arg2)
local handlers = {
	Controller = function()
		return require(ReplicatedStorage.Controllers.BonusMomentsController)
	end,
	Guide = function()
		return require(ReplicatedStorage.BonusMomentsGuide)
	end,
	Map = function()
		return require(ReplicatedStorage.Definitions.Map)
	end,
	NpcList = function()
		return require(ReplicatedStorage.NPCManager.NPCList)
	end,
	Dialogues = function()
		return require(ReplicatedStorage.DialoguesList)
	end,
	RegisterAttack = function()
		return ReplicatedStorage.Modules.Net:WaitForChild("RE/RegisterAttack", 10)
	end,
	RegisterHit = function()
		return require(ReplicatedStorage.Modules.Net):RemoteEvent("RegisterHit", true)
	end,
}

local v6 = handlers[arg2] and handlers[arg2]()
rawset(arg, arg2, v6)
return v6
end })

GetHiddenIsland = function(arg)
HiddenEvent.islands = HiddenEvent.islands or {}

if HiddenEvent.islands[arg] == nil then
	local v6 = HiddenModules.Map.findCurrentMap()
	local v7 = pairs
	local islands = v6 and v6.Islands or {}

	for _, island in v7(islands) do
		if island.Index.Key == arg then
			HiddenEvent.islands[arg] = island
		end
	end
end

return HiddenEvent.islands[arg]
end

GetHiddenMoment = function(arg)
return HiddenModules.Controller:GetLoadedMoments()[arg]
end

HiddenRelease = function()
local anchored = HiddenEvent.anchored

if anchored and anchored.Parent then
	anchored.Anchored = false
end

HiddenEvent.anchored = nil
end

HiddenMove = function(arg)
HiddenRelease()

if SecretOn() then
	ToTarget(arg)
end
end

HiddenGoTo = function(arg, arg2)
if localPlayer:DistanceFromCharacter(arg) <= (arg2 or 8) then
	return true
end
HiddenMove(CFrame.new(arg))
return false
end

HiddenGoToIsland = function(arg)
local v6 = GetHiddenIsland(arg)
if not v6 then
	return
end
SetHiddenStep("Travel to " .. arg)
local position = v6.TeleportPoints[1].Position
local v7 = nil

for _, child in ipairs(workspace._WorldOrigin.Locations:GetChildren()) do
	if child.Name == v6.Reference.Location then
		local magnitude = (child.Position - v6.World.Position).Magnitude

		if not v7 or magnitude < v7 then
			position = child.Position
			v7 = magnitude
		end
	end
end

return HiddenGoTo(position + Vector3.new(0, 30, 0), 150)
end

HiddenHold = function(arg)
local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
if not humanoidRootPart then
	return
end

if (humanoidRootPart.Position - arg.Position).Magnitude > 3 then
	HiddenMove(arg)
	return
end

if HiddenEvent.anchored ~= humanoidRootPart then
	humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
	humanoidRootPart.Anchored = true
	HiddenEvent.anchored = humanoidRootPart
end

HiddenEvent.holdTime = tick()
TweenHoldUntil = tick() + 1
end

SweepHiddenTrigger = function(arg, arg2, arg3)
HiddenRelease()
local character = localPlayer.Character
local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
character = character and character:FindFirstChildOfClass("Humanoid")
if not humanoidRootPart or not character then
	return
end
HiddenEvent.walking = true
local floatForce = humanoidRootPart:FindFirstChild("FloatForce")
local maxForce = floatForce and floatForce.MaxForce

if floatForce then
	floatForce.MaxForce = Vector3.zero
end

SecretBeginWalking(floatForce, maxForce)
humanoidRootPart.CFrame = CFrame.new(arg2)
humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
task.wait(0.4)
character:MoveTo(arg3)
local now = tick()

repeat
	task.wait(0.1)
	tbl3.LastCall = tick()
	TweenHoldUntil = tick() + 1
until (humanoidRootPart.Position - arg3).Magnitude < 6 or tick() - now > 6 or not humanoidRootPart.Parent

if floatForce and floatForce.Parent then
	floatForce.MaxForce = maxForce
end

SecretEndWalking()
end

HiddenDialoguePriority = {
"not this time",
"help hasan",
"return the hat",
"you're welcome",
"hand over",
"claim",
"reward",
"i'll get it",
"accept",
"let's go",
"start",
"yes",
"sure",
"okay",
"go on",
"continue",
"so go get it back",
}

HiddenDialogueAvoid = {
"walk away",
"leave",
"nevermind",
"never mind",
"not now",
"maybe later",
"no thanks",
"no, ",
"cancel",
"skip",
"bye",
"goodbye",
"forget it",
"i'll pass",
"decline",
"quit",
"exit",
"stop",
}

PickHiddenDialogue = function(arg)
local DialogueController = require(ReplicatedStorage.DialogueController)
if not DialogueController.Active then
	return false
end
local ok, result = pcall(DialogueController.getActiveDialogue)
ok = ok and result and result._pageStack and result._pageStack[#result._pageStack]
if not ok then
	return false
end
local options2 = ok._options or {}
if #options2 == 0 then
	pcall(DialogueController.advance)
	return false
end
local v6 = ipairs
arg = arg or {}

for _, v7 in v6(arg) do
	for _, v8 in ipairs(options2) do
		if string.find(string.lower(type(v8._text) == "table" and table.concat(v8._text, " ") or tostring(v8._text)), string.lower(v7), 1, true) then
			pcall(DialogueController.select, v8)
			return true
		end
	end
end

return false
end

AutoHiddenDialogue = function()
if tick() < (HiddenEvent.talking or 0) then
	HiddenEvent.strayDialogue = nil
	return
end

if PickHiddenDialogue(HiddenDialoguePriority) then
	HiddenEvent.strayDialogue = nil
	return
end
local DialogueController = require(ReplicatedStorage.DialogueController)
local ok, result = pcall(DialogueController.getActiveDialogue)
local pageStack = DialogueController.Active and ok and result and result._pageStack and result._pageStack[#result._pageStack]

if pageStack then
	pageStack = #(pageStack._options or {}) > 0
end

if pageStack then
	pageStack = tick() > (HiddenEvent.dialogueBusy or 0)
end

if pageStack then
	HiddenEvent.strayDialogue = HiddenEvent.strayDialogue or tick()
	local strayDialogue = HiddenEvent.strayDialogue

	if tick() - strayDialogue > 1.5 then
		HiddenEvent.strayDialogue = nil
		pcall(DialogueController.close)
	end
else
	HiddenEvent.strayDialogue = nil
end
end

HiddenDialogueLoop = function()
while SecretOn() do
	pcall(AutoHiddenDialogue)
	task.wait(0.4)
end
end

HiddenMaterialMobs = {
["Yeti Fur"] = { mobs = { "Snow Bandit", "Snowman" }, center = Vector3.new(1350, 60, -1300) },
Leather = { mobs = { "Brute", "Pirate" }, center = Vector3.new(-1436, 28, 4357) },
["Scrap Metal"] = { mobs = { "Brute", "Pirate" }, center = Vector3.new(-1436, 28, 4357) },
["Magma Ore"] = { mobs = { "Military Soldier", "Military Spy" }, center = Vector3.new(-5300, 20, 8500) },
["Angel Wings"] = { mobs = { "Royal Soldier", "Royal Squad" }, center = Vector3.new(-7030, 5545, 1120) },
["Fish Tail"] = { mobs = { "Fishman Warrior", "Fishman Commando" }, center = Vector3.new(61000, 23, 1300) },
}

CountHiddenMaterial = function(arg)
local v6, v7, v8 = ipairs(GetInventoryItems() or {})
local n = 0

for _, v9 in v6, v7, v8 do
	if tostring(v9.Name) == arg then
		n = tonumber(v9.Count) or tonumber(v9.Amount) or 1
	end
end

return n
end

FarmHiddenMaterial = function(arg, arg2)
local v6 = HiddenMaterialMobs[arg]
if not v6 then
	return
end
arg2 = arg2 or 1
local now = tick()
local now2 = tick()
local str2

while true do
	local v7 = FindHiddenEnemy(v6.mobs, v6.center, 1500)

	if not v7 then
		HiddenGoTo(v6.center, 120)
		str2 = "Look for " .. v6.mobs[1] .. " to farm " .. arg
		task.wait(0.2)
	else
		str2 = "Farm " .. arg .. " from " .. v7.Name
		HiddenEvent.stallGrace = tick() + 20
		SizePart(v7)
		BringMob(v7)
		UsedualFlock()
		HiddenMove(GetHiddenFarmCFrame(v7))
		getgenv().ClickM1(v7, true)
		task.wait()
	end

	local flag

	if tick() - now2 > 4 then
		local now3 = tick()

		if not (arg2 <= CountHiddenMaterial(arg)) then
			now2 = now3
			flag = tick() - now > 45 or not SecretOn()

			if flag then
				break
			else
				continue
			end
		end
	else
		flag = tick() - now > 45 or not SecretOn()

		if flag then
			break
		else
			continue
		end
	end

	break
end

return str2
end

FindHiddenWaterSpot = function()
local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
if not humanoidRootPart then
	return
end
local GetWaterHeightAtLocation = require(ReplicatedStorage.Util.GetWaterHeightAtLocation)
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
raycastParams.FilterDescendantsInstances = { localPlayer.Character, workspace.Characters, workspace.Enemies }

local function fn(arg)
	local ok, result = pcall(GetWaterHeightAtLocation, arg)
	return ok and tonumber(result)
end

local function fn2(arg, arg2)
	local hit = workspace:Raycast(Vector3.new(arg.X, arg2 + 200, arg.Z), Vector3.new(0, -500, 0), raycastParams)
	return hit and hit.Position or nil
end

for i_ = 15, 400, 15 do
	for i_2 = 0, 11 do
		local v6 = math.rad(i_2 * 30)
		local sin = math.sin
		local vector = Vector3.new(math.cos(v6), 0, sin(v6))
		local n = humanoidRootPart.Position + vector * i_
		local v7 = fn(n)

		if v7 then
			local v8 = fn2(n, v7)

			if v8 and v8.Y >= v7 - 1 then
				local n3 = n + vector * 14
				local v9 = fn(n3)
				local v10 = v9 and fn2(n3, v9)
				if v9 and (not v10 or v10.Y < v9 - 2) then
					return Vector3.new(v8.X, v8.Y + 3, v8.Z), Vector3.new(n3.X, v9, n3.Z)
				end
			end
		end
	end
end
end

TalkFishermanDialogue = function(arg, arg2, arg3)
local DialogueController = require(ReplicatedStorage.DialogueController)
HiddenEvent.dialogueBusy = tick() + (arg3 or 20) + 4
pcall(DialogueController.close)
task.wait(0.4)
local fisherman = HiddenModules.NpcList.List.Fisherman
if not fisherman then
	return false
end
local ok, result = pcall(fisherman.DialogueCallback)
if not ok or not result then
	return false
end
task.spawn(pcall, DialogueController.start, result)
local now = tick()
local n = 1

repeat
	task.wait(0.4)
	local ok2, result2 = pcall(DialogueController.getActiveDialogue)
	local pageStack = ok2 and result2 and result2._pageStack and result2._pageStack[#result2._pageStack]
	if pageStack then
		local options2 = pageStack._options or {}
		if #options2 == 0 then
			pcall(DialogueController.advance)
		else
			local v6 = nil
			for _, v7 in ipairs(options2) do
				local v8 = string.lower(type(v7._text) == "table" and table.concat(v7._text, " ") or tostring(v7._text))
				local v9 = ipairs
				local tbl9 = arg or {}
				for _, v10 in v9(tbl9) do
					if not v6 and string.find(v8, string.lower(v10), 1, true) then
						v6 = v7
					end
				end
			end
			pcall(DialogueController.select, v6 or options2[1])
			n += 1
		end
	end
	local flag = arg2 and arg2() or n > 6
	if not flag then
		flag = tick() - now > (arg3 or 15)
	end
until flag

task.wait(0.5)
pcall(DialogueController.close)
return arg2 and arg2() or true
end

GoToFisherman = function()
local fisherman = workspace.NPCs:FindFirstChild("Fisherman")
fisherman = fisherman and fisherman:GetPivot().Position or Vector3.new(1065, 6, -1083)
if localPlayer:DistanceFromCharacter(fisherman) <= 12 then
	return true
end

if SecretOn() then
	return HiddenSettle(fisherman + Vector3.new(0, 1.5, 4), 10)
end
ToTarget(CFrame.new(fisherman + Vector3.new(0, 1.5, 4)))
return false
end

CountFishingBait = function(arg)
local v6 = ipairs
local tbl9 = GetInventoryItems() or {}

for _, v7 in v6(tbl9) do
	if tostring(v7.Name) == arg then
		return tonumber(v7.Count) or tonumber(v7.Amount) or 1
	end
end

return 0
end

BuyHiddenFishingGear = function(arg)
local selectBait = arg or Settings["Select Bait"] or "Basic Bait"
if DetectRod() and CountFishingBait(selectBait) > 0 then
	return true
end

if not GoToFisherman() then
	return false
end

if tick() - (HiddenEvent.rodAsked or 0) < 20 then
	return DetectRod() ~= nil
end
HiddenEvent.rodAsked = tick()

if not DetectRod() then
	TalkFishermanDialogue({ "Thanks" }, function()
		return DetectRod() ~= nil
	end, 15)
end

if DetectRod() and CountFishingBait(selectBait) <= 0 then
	local v6 = CountFishingBait(selectBait)

	TalkFishermanDialogue({ "Bait", selectBait, "Craft", "Buy", "Confirm", "Yes" }, function()
		return CountFishingBait(selectBait) > v6
	end, 20)
end

return DetectRod() ~= nil
end

RunHiddenFishing = function()
        if Settings["Auto Fishing"] then return "Turn off Auto Fishing while doing Chef's Kiss" end
if not DetectRod() then
	if not BuyHiddenFishingGear() then
		HiddenNotify("Getting a Fishing Rod from the Fisherman for Chef's Kiss", "chefrod", "start")
		return "Get a Fishing Rod from the Fisherman"
	end
	DetectRod()
end

local selectBait = Settings["Select Bait"] or "Basic Bait"
local fishingData = localPlayer.Data:FindFirstChild("FishingData")
fishingData = fishingData and fishingData:GetAttribute("SelectedBait")

if not fishingData or fishingData == "None" then
	if CountFishingBait(selectBait) > 0 then
		SecretInvoke(CommF, "LoadItem", selectBait, { "Usables" })
		task.wait(0.5)
	elseif not BuyHiddenFishingGear(selectBait) then
		return "Buy fishing bait from the Fisherman"
	end
end

local fishSpot = HiddenEvent.fishSpot

if fishSpot then
	fishSpot = tick() - (HiddenEvent.fishSpotAt or 0) > 120
end

if fishSpot then
	HiddenEvent.fishSpot = nil
end

if not HiddenEvent.fishSpot then
	local v6 = HiddenEvent
	local v7 = HiddenEvent
	local v8, v9 = FindHiddenWaterSpot()
	v6.fishSpot = v8
	v7.fishWater = v9
	HiddenEvent.fishSpotAt = tick()
end

local fishSpot2 = HiddenEvent.fishSpot
if not fishSpot2 then
	return "Looking for a shore to fish from"
end

if localPlayer:DistanceFromCharacter(fishSpot2) > 10 then
	HiddenMove(CFrame.new(fishSpot2, HiddenEvent.fishWater or fishSpot2 + Vector3.new(0, 0, 5)))
	return "Go to the shore to fish"
end
HiddenHold(CFrame.new(fishSpot2, HiddenEvent.fishWater or fishSpot2 + Vector3.new(0, 0, 5)))
pcall(RunFishingCycle)
task.wait(0.4)
return "Fishing at the shore for Chef's Kiss"
end

GetHiddenFishCount = function()
local tbl9 = {}

for _, child in ipairs(ReplicatedStorage.FishReplicated.FishData:GetChildren()) do
	tbl9[child.Name] = true
end

local v6, v7, v8 = ipairs(GetInventoryItems() or {})
local n = 0

for _, v9 in v6, v7, v8 do
	if tbl9[tostring(v9.Name)] then
		n += tonumber(v9.Count) or 1
	end
end

return n
end

PrepareHiddenChef = function(arg)
if arg["Sea1/Pirate Village/Chef's Kiss"] == true then
	return
end

if CountHiddenMaterial("Yeti Fur") < 1 then
	HiddenEvent.current = "Chef's Kiss"
	HiddenEvent.prepUntil = tick() + 60
	SetHiddenStep(FarmHiddenMaterial("Yeti Fur", 1) or "Farm Yeti Fur for Chef's Kiss")
	return true
end

if GetHiddenFishCount() < 1 then
	HiddenEvent.current = "Chef's Kiss"
	HiddenEvent.prepUntil = tick() + 60
	SetHiddenStep(RunHiddenFishing() or "Fishing for Chef's Kiss")
	return true
end

HiddenEvent.prepUntil = nil
end

GatherChefIngredients = function()
local text = HiddenEvent.chefMissing and HiddenEvent.chefMissing.text or ""
local v6 = string.lower(text)

for k in pairs(HiddenMaterialMobs) do
	if string.find(text, k, 1, true) and CountHiddenMaterial(k) < 1 then
		local v7 = FarmHiddenMaterial(k)
		if v7 then
			return v7
		end
	end
end

local flag = string.find(v6, "fish", 1, true) ~= nil

if not flag then
	for _, child in ipairs(ReplicatedStorage.FishReplicated.FishData:GetChildren()) do
		if string.find(text, child.Name, 1, true) then
			flag = true
			break
		end
	end
end

if flag then
	local v7 = RunHiddenFishing()
	if v7 then
		return v7
	end
end

if string.find(v6, "material", 1, true) or string.find(v6, "ingredient", 1, true) then
	for k in pairs(HiddenMaterialMobs) do
		if CountHiddenMaterial(k) > 0 then
			return
		end
	end

	local v7 = FarmHiddenMaterial("Yeti Fur", 1)
	if v7 then
		return v7
	end
end
end

ResetHiddenMomentFlag = function(arg, arg2, arg3)
for _, v6 in pairs(getgc()) do
	if type(v6) == "function" and islclosure(v6) and debug.info(v6, "n") == arg2 and string.find(tostring(debug.info(v6, "s")), arg, 1, true) then
		local ok, result = pcall(debug.getupvalues, v6)

		if ok and type(result[arg3]) == "boolean" then
			pcall(debug.setupvalue, v6, arg3, false)
		end
	end
end
end

TalkHiddenQuestNpc = function(arg, arg2)
pcall(function()
	local v6 = HiddenModules.NpcList.List[arg].DialogueCallback()

	if type(v6) == "table" and type(v6.Get) == "function" then
		v6:Get()
	end
end)

task.wait(0.6)
local v6 = GetHiddenDialogueKey(arg)

if v6 then
	pcall(HiddenModules.Guide.interactQuestGiver, v6)
end

return RunHiddenDialogue(arg2, 10)
end

RunHiddenDialogue = function(arg, arg2)
local DialogueController = require(ReplicatedStorage.DialogueController)
local now = tick()
HiddenEvent.dialogueBusy = tick() + (arg2 or 12) + 2
local flag = false

repeat
	task.wait(0.3)
	HiddenEvent.stallGrace = tick() + 20
	if PickHiddenDialogue(arg) then
		flag = true
	end
	local flag2 = flag and not DialogueController.Active
	if not flag2 then
		flag2 = tick() - now > (arg2 or 12)
	end
until flag2

if flag and DialogueController.Active then
	task.wait(1)
	pcall(DialogueController.close)
end

return flag
end

HiddenSettle = function(arg, arg2)
if not HiddenGoTo(arg, arg2) then
	HiddenEvent.arrived = nil
	return false
end
HiddenHold(CFrame.new(arg))
HiddenEvent.arrived = HiddenEvent.arrived or tick()

if not game:GetService("CollectionService"):HasTag(localPlayer, "Teleporting") then
	HiddenEvent.teleportTag = nil
else
	HiddenEvent.teleportTag = HiddenEvent.teleportTag or tick()
end

local arrived = HiddenEvent.arrived
local flag = tick() - arrived > 1.5

if flag then
	flag = not HiddenEvent.teleportTag

	if not flag then
		local teleportTag = HiddenEvent.teleportTag
		flag = tick() - teleportTag > 6
	end
end

return flag
end

ListenHiddenMoment = function(arg, arg2)
return SecretConnect(ReplicatedStorage.Remotes.BonusMomentsRemoteEvent.OnClientEvent, function(arg3, arg4, ...)
	if arg3 == arg then
		arg2(arg4, ...)
	end
end)
end

HitHiddenPart = function(arg)
if localPlayer:DistanceFromCharacter(arg.Position) > 12 then
	HiddenMove(arg.CFrame * CFrame.new(0, 0, 6))
	return
end
HiddenHold(localPlayer.Character.HumanoidRootPart.CFrame)
EquipHiddenWeapon("Melee")

if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
	HiddenEvent.lastHit = os.clock()
	SecretFire(HiddenModules.RegisterAttack, 0.3)
	SecretFire(HiddenModules.RegisterHit, arg)
end
end

IsHiddenEnemyMine = function(arg)
local attribute = arg:GetAttribute("LocalEnemy")
if attribute and attribute ~= localPlayer.Name then
	return false
end
local num = tonumber(arg:GetAttribute("BossEngagedWith"))
if num and num ~= localPlayer.UserId and not arg:GetAttribute("BossIndicatorAwakened") then
	return false
end
return true
end

IsHiddenTarget = function(arg)
local humanoid = arg and arg.Parent and arg:FindFirstChildWhichIsA("Humanoid")
return humanoid ~= nil and humanoid.Health > 0 and arg:FindFirstChild("HumanoidRootPart") ~= nil and IsHiddenEnemyMine(arg)
end

FindHiddenEnemyNear = function(arg, arg2)
local huge = math.huge
local v6 = nil

for _, child in ipairs(workspace.Enemies:GetChildren()) do
	if IsHiddenTarget(child) and (child:GetPivot().Position - arg).Magnitude <= arg2 then
		local v7 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)

		if v7 < huge then
			huge = v7
			v6 = child
		end
	end
end

return v6
end

FindHiddenEnemy = function(arg, arg2, arg3)
local huge = math.huge
local v6 = nil

for _, child in ipairs(workspace.Enemies:GetChildren()) do
	if table.find(arg, child.Name) and IsHiddenTarget(child) and (child:GetPivot().Position - arg2).Magnitude <= arg3 then
		local v7 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)

		if v7 < huge then
			huge = v7
			v6 = child
		end
	end
end

return v6
end

HiddenDodge = { untilTime = 0, target = nil, animations = {}, connection = nil, watching = false }
IsHiddenDodging = function()return HiddenDodge.target~=nil and tick()<HiddenDodge.untilTime;end
TriggerHiddenDodge = function(c)if HiddenDodge.target then HiddenDodge.untilTime=math.max(HiddenDodge.untilTime,tick()+math.clamp(c,0.3,8));end;end

IsHiddenBoss = function(arg)
if arg:GetAttribute("BossIndicatorAwakened") then
	return true
end
local v6 = ipairs
local tbl9 = HiddenQuests or {}

for _, v7 in v6(tbl9) do
	if v7.BossNames and table.find(v7.BossNames, arg.Name) then
		return true
	end
end

return false
end

OnHiddenEnemyAnimation = function(c)if c.Looped then return;end;local n,L=c.Animation and c.Animation.AnimationId or"",tick();local U=HiddenDodge.animations[n];if not U or L-U.since>20 then U={count=0,since=L};HiddenDodge.animations[n]=U;end;U.count=U.count+1;if U.count>4 then return;end;task.wait(0.05);if c.IsPlaying and c.Length>=0.9 then TriggerHiddenDodge(c.Length/math.max(c.Speed,0.1)+0.3);end;end
OnHiddenEnemySkill = function(n)if not HiddenDodge.target then return;end;if not n:IsA("BodyGyro")and not n:IsA("BodyPosition")and not string.find(n.Name,"KiBlast",1,true)then return;end;local L=n.Parent;while L and L.Parent~=workspace.Enemies do L=L.Parent;end;local U=L and(L:FindFirstChild("HumanoidRootPart"));if not U or L~=HiddenDodge.target and  localPlayer :DistanceFromCharacter(U.Position)>70 then return;end;L=tick();TriggerHiddenDodge(1);while n.Parent and HiddenDodge.target and tick()-L<8 do TriggerHiddenDodge(0.5);task.wait(0.2);end;end

WatchHiddenEnemy = function(target)
if HiddenDodge.target == target then
	return
end
StopHiddenDodge()
HiddenDodge.target = target
local humanoid = target:FindFirstChildOfClass("Humanoid")

if humanoid then
	humanoid = humanoid:FindFirstChildOfClass("Animator") or humanoid
end

if humanoid then
	HiddenDodge.connection = SecretConnect(humanoid.AnimationPlayed, OnHiddenEnemyAnimation)
end

if not HiddenDodge.watching then
	HiddenDodge.watching = true
	SecretConnect(workspace.Enemies.DescendantAdded, OnHiddenEnemySkill)
end
end

StopHiddenDodge = function()
if HiddenDodge.connection then
	HiddenDodge.connection:Disconnect()
	HiddenDodge.connection = nil
end

table.clear(HiddenDodge.animations)
HiddenDodge.target = nil
HiddenDodge.untilTime = 0
end

GetHiddenFarmCFrame = function(c)local n,L=c.HumanoidRootPart,Settings["Select Weapon"]=="Blox Fruit";local U=HiddenEvent.farmHeight or L and(getgenv().YPosFruit or 20)or 20;return n.CFrame*CFrame.new(L and-7 or 7,if IsHiddenDodging()then U+(IsHiddenBoss(c)and 40 or 25)else U,0);end

KillHiddenEnemy = function(fighting)
local now = tick()
local v6 = IsHiddenBoss(fighting)
local n = v6 and 180 or 45
HiddenEvent.fighting = fighting
WatchHiddenEnemy(fighting)

while true do
	task.wait()

	if not fighting:FindFirstChild("HumanoidRootPart") then
		break
	else
		SizePart(fighting)

		if not v6 then
			BringMob(fighting)
		end

		UsedualFlock()
		local humanoidRootPart = fighting:FindFirstChild("HumanoidRootPart")

		if humanoidRootPart then
			local cFrame = humanoidRootPart.CFrame
			getgenv().AimPos = cFrame
		end

		HiddenMove(GetHiddenFarmCFrame(fighting))
		getgenv().ClickM1(fighting, true)
		if not (not IsHiddenTarget(fighting) or not SecretOn() or tick() - now > n) then
			continue
		end
		break
	end
end

HiddenEvent.fighting = nil
StopHiddenDodge()
end

GetHiddenDialogueKey = function(arg)
local v6 = HiddenModules.NpcList.List[arg]
local tbl9 = {}
local fn = nil

fn = function(arg2, arg3)
	if type(arg2) ~= "function" or tbl9[arg2] or arg3 > 3 then
		return nil
	end
	tbl9[arg2] = true
	local ok, result = pcall(debug.getconstants, arg2)
	local v7 = ipairs
	local tbl10 = ok and result or {}

	for _, v8 in v7(tbl10) do
		if type(v8) == "string" and rawget(HiddenModules.Dialogues, v8) ~= nil then
			return v8
		end
	end

	local ok2, result2 = pcall(debug.getupvalues, arg2)
	local v8 = pairs
	result2 = ok2 and result2 or {}

	for _, v9 in v8(result2) do
		local flag = fn(v9, arg3 + 1) or type(v9) == "table" and fn(rawget(v9, "original"), arg3 + 1)
		if flag then
			return flag
		end
	end
end

return fn(v6 and v6.DialogueCallback, 0)
end

FindHiddenNpc = function(arg, arg2)
for _, v6 in ipairs({ workspace.NPCs, ReplicatedStorage.NPCs }) do
	for _, child in ipairs(v6:GetChildren()) do
		if child:IsA("Model") and (child:GetPivot().Position - arg).Magnitude <= arg2 then
			return child
		end
	end
end
end

ClaimHiddenReward = function()
local v6 = HiddenModules.Guide.getRewardTracker()
local target = v6 and v6.Options and v6.Options.Target
HiddenEvent.rewardSeen = HiddenEvent.rewardSeen or {}

if typeof(target) == "Vector3" then
	HiddenEvent.rewardSeen[tostring(target)] = { position = target, time = tick() }
end

local rewardLock = HiddenEvent.rewardLock
local v7 = rewardLock and HiddenEvent.rewardSeen[tostring(rewardLock)]
local flag = not v7
local flag2

if flag then
	flag2 = flag
else
	local time_ = v7.time
	flag2 = tick() - time_ > 8
end

if not flag2 then
	flag2 = tick() < (HiddenEvent.skipped["Reward:" .. tostring(rewardLock)] or 0)
end

if flag2 then
	local v8 = nil
	rewardLock = nil

	for k, v9 in pairs(HiddenEvent.rewardSeen) do
		local v10 = localPlayer:DistanceFromCharacter(v9.position)
		local time_ = v9.time
		local flag3 = tick() - time_ <= 8

		if flag3 then
			flag3 = tick() >= (HiddenEvent.skipped["Reward:" .. k] or 0)
		end

		if flag3 and (not v8 or v10 < v8) then
			rewardLock = v9.position
			v8 = v10
		end
	end

	HiddenEvent.rewardLock = rewardLock
end

if typeof(rewardLock) ~= "Vector3" then
	return false
end
local reward = tostring(rewardLock)
local v8 = FindHiddenNpc(rewardLock, 15)
HiddenEvent.current = "Claim Reward"
SetHiddenStep("Talk to " .. (v8 and v8.Name or "the quest giver") .. " for reward")
if not v8 then
	HiddenGoTo(rewardLock + Vector3.new(0, 5, 0), 20)
	return true
end

if HiddenSettle(rewardLock + Vector3.new(0, 1.5, 4), 10) then
	HiddenEvent.dialogueBusy = tick() + 12

	pcall(function()
		local v9 = HiddenModules.NpcList.List[v8.Name].DialogueCallback()

		if type(v9) == "table" and type(v9.Get) == "function" then
			v9:Get()
		end
	end)

	task.wait(1)
	local v9 = HiddenModules.Guide.getRewardTracker()
	local v10 = GetHiddenDialogueKey(v8.Name)

	if v10 and v9 and v9.Options and v9.Options.Target == rewardLock then
		HiddenModules.Guide.interactQuestGiver(v10)
	end

	HiddenEvent.checked = 0
	HiddenEvent.rewardSeen[tostring(rewardLock)] = nil
	HiddenEvent.rewardLock = nil
	local flag3 = false

	for i_ = 1, 8 do
		task.wait(0.5)
		local v11 = HiddenModules.Guide.getRewardTracker()
		flag3 = flag3 or v11 and v11.Options and v11.Options.Target == rewardLock
	end

	if flag3 then
		HiddenEvent.skipped["Reward:" .. reward] = tick() + 300
		HiddenNotify("Could not claim the reward from " .. v8.Name .. ", retry later", nil, "warning")
	else
		HiddenNotify("Claimed reward from " .. v8.Name, nil, "reward")
	end
end

return true
end

EquipHiddenWeapon = function(arg)
local character = localPlayer.Character
local v6 = NameWeapon(arg, true)
local flag = not v6

if flag then
	flag = os.clock() - (HiddenEvent.loadedWeapon or 0) > 5
end

if flag then
	HiddenEvent.loadedWeapon = os.clock()

	for _, v7 in ipairs(GetInventoryItems()) do
		if v7.Type == arg then
			SecretInvoke(CommF, "LoadItem", v7.Name)
			task.wait(0.5)
			v6 = NameWeapon(arg, true)
			break
		end
	end
end

local flag2 = not v6 and arg == "Gun"

if flag2 then
	flag2 = os.clock() - (HiddenEvent.boughtGun or 0) > 30
end

if flag2 then
	HiddenEvent.boughtGun = os.clock()
	VxezeNotify("Hidden Event", "No gun in backpack or inventory, buying a Slingshot for the quest", "info", { Key = "hiddenbuygun" })

	pcall(function()
		SecretInvoke(CommF, "BuyItem", "Slingshot")
	end)

	task.wait(1)

	for _, v7 in ipairs(GetInventoryItems()) do
		if v7.Type == "Gun" then
			SecretInvoke(CommF, "LoadItem", v7.Name)
			task.wait(0.5)
			break
		end
	end

	v6 = NameWeapon(arg, true)
end

if v6 and v6.Parent ~= character then
	character.Humanoid:EquipTool(v6)
end

return v6
end

GetHiddenState = function(arg, arg2)
HiddenEvent.states = HiddenEvent.states or {}
local tbl9 = HiddenEvent.states[arg]

if not tbl9 then
	tbl9 = {}
	HiddenEvent.states[arg] = tbl9

	ListenHiddenMoment(arg, function(arg3, ...)
		local v6 = tbl9
		local v7 = table.pack(...)
		local v8 = arg2
		v7.n = 3 + v7.n - 1
		table.move(v7, 1, v7.n, 3, v7)
		v7[1] = v6
		v7[2] = arg3
		v8(table.unpack(v7, 1, v7.n))
	end)
end

return tbl9
end

FindTaggedPartNear = function(arg, arg2)
for _, v6 in ipairs(game:GetService("CollectionService"):GetTagged("M1HitRegistry")) do
	if (v6.Position - arg).Magnitude <= arg2 then
		return v6
	end
end
end

GetPrisonLocation = function(arg)
local bonusMomentLocations = workspace.Map.Prison:FindFirstChild("BonusMoment_Locations", true)
bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild(arg, true)
return bonusMomentLocations and bonusMomentLocations:GetPivot().Position
end

FindHiddenEnemyMatch = function(arg, arg2, arg3)
local huge = math.huge
local v6 = nil

for _, child in ipairs(workspace.Enemies:GetChildren()) do
	if IsHiddenTarget(child) and (child:GetPivot().Position - arg2).Magnitude <= arg3 then
		for _, v7 in ipairs(arg) do
			if string.find(child.Name, v7, 1, true) then
				local v8 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)

				if v8 < huge then
					huge = v8
					v6 = child
				end

				break
			end
		end
	end
end

return v6
end

FindHiddenPromptNear = function(arg, arg2, arg3)
local v6, v7, v8 = ipairs(arg)
local v9 = nil
local v10 = nil

for _, v11 in v6, v7, v8 do
	for _, descendant in ipairs(v11:GetDescendants()) do
		if descendant:IsA("ProximityPrompt") and descendant.Enabled then
			local parent = descendant.Parent
			local worldPosition = parent:IsA("Attachment") and parent.WorldPosition or parent:IsA("BasePart") and parent.Position or parent:IsA("Model") and parent:GetPivot().Position
			local magnitude = worldPosition and (worldPosition - arg2).Magnitude

			if magnitude and magnitude <= arg3 and (not v9 or magnitude < v9) then
				v9 = magnitude
				v10 = descendant
			end
		end
	end
end

return v10
end

HoldHiddenPrompt = function(arg)
if not pcall(function()
	arg:InputHoldBegin()
	task.wait(arg.HoldDuration + 0.35)
	arg:InputHoldEnd()
end) and fireproximityprompt then
	pcall(fireproximityprompt, arg, arg.HoldDuration + 0.35)
end
end

FindTaggedPartIn = function(arg)
if not arg then
	return nil
end
local v6 = nil
local v7 = nil

for _, v8 in ipairs(game:GetService("CollectionService"):GetTagged("M1HitRegistry")) do
	if v8:IsDescendantOf(arg) then
		local v9 = localPlayer:DistanceFromCharacter(v8.Position)

		if not v6 or v9 < v6 then
			v6 = v9
			v7 = v8
		end
	end
end

return v7
end

GetNpcPosition = function(arg)
local v6 = workspace.NPCs:FindFirstChild(arg) or ReplicatedStorage.NPCs:FindFirstChild(arg)
if v6 then
	return v6:GetPivot().Position
end
local v7 = require(ReplicatedStorage.NPCManager).getNPCsByName(arg)[1]
local instance = v7 and v7._modelState and v7._modelState._instance
return instance and instance:GetPivot().Position
end

HoistHiddenFlag = function(arg, arg2)
local humanoidRootPart = localPlayer.Character.HumanoidRootPart
local tbl9 = {}
local flag = false

local v6 = ListenHiddenMoment("Fortress Flagpole", function(arg3, arg4, arg5, arg6)
	if arg3 == "Shell" and typeof(arg4) == "Vector3" then
		table.insert(tbl9, { position = arg4, time = tick() + (arg5 or 1.4), radius = arg6 or 9 })
	elseif arg3 == "Completed" then
		flag = true
	end
end)

SecretFire(arg, "Hoist")
local now = tick()
local v7 = arg2

while SecretOn() and not flag and tick() - now < 100 and humanoidRootPart.Parent do
	task.wait(0.05)
	local flag2 = false

	for _, v8 in ipairs(tbl9) do
		local vector = Vector3.new(v7.X - v8.position.X, 0, v7.Z - v8.position.Z)

		if not flag2 then
			local n = v8.time + 0.5
			flag2 = tick() < n and vector.Magnitude < v8.radius + 4
		end
	end

	if flag2 then
		local v8 = nil

		for i_ = 0, 330, 30 do
			for _, v9 in ipairs({ 2, 7, 12, 15 }) do
				local n = arg2 + Vector3.new(math.cos(math.rad(i_)) * v9, 0, math.sin(math.rad(i_)) * v9)
				local v10, v11, v12 = ipairs(tbl9)
				local huge = math.huge

				for _, v13 in v10, v11, v12 do
					local n3 = v13.time + 0.5

					if tick() < n3 then
						local radius = v13.radius
						huge = math.min(huge, Vector3.new(n.X - v13.position.X, 0, n.Z - v13.position.Z).Magnitude - radius)
					end
				end

				if not v8 or huge > v8 then
					v8 = huge
					v7 = n
				end
			end
		end
	end

	if (humanoidRootPart.Position - v7).Magnitude > 1.5 then
		humanoidRootPart.CFrame = CFrame.new(v7)
	end

	humanoidRootPart.AssemblyLinearVelocity = Vector3.zero

	for i_ = #tbl9, 1, -1 do
		if tbl9[i_].time + 1.5 < tick() then
			table.remove(tbl9, i_)
		end
	end
end

v6:Disconnect()
HiddenEvent.checked = 0
end

TalkHiddenNpc = function(arg, arg2)
local DialogueController = require(ReplicatedStorage.DialogueController)
HiddenEvent.talking = tick() + 25

local function fn()
	local v6 = DialogueController.getActiveDialogue()
	return v6 and v6._pageStack[#v6._pageStack]
end

pcall(DialogueController.close)
task.wait(0.3)
task.spawn(pcall, DialogueController.start, HiddenModules.NpcList.List[arg].DialogueCallback())
local now = tick()
local n = 0

while true do
	if tick() - now < 20 and n < #arg2 then
		task.wait(0.4)
		local v6 = fn()

		if v6 then
			local options2 = v6._options or {}

			if #options2 == 0 then
				pcall(DialogueController.advance)
				continue
			else
				local v7 = nil

				for _, v8 in ipairs(options2) do
					if table.concat(v8._text or {}, " ") == arg2[n + 1] then
						v7 = v8
					end
				end

				if v7 then
					n += 1
					DialogueController.select(v7)
					task.wait(1)
					continue
				end
			end
		else
			continue
		end
	end

	break
end

task.wait(1)
pcall(DialogueController.close)
return n == #arg2
end

RunHiddenTempleIntel = function(arg)
local v6 = GetHiddenState("Temple Intel", function(arg2, arg3, arg4, arg5)
	if arg3 == "Reveal" then
		arg2.revealed = tick()
		arg2.solved = arg5 == true
	elseif arg3 == "Storm" then
		arg2.storm = arg4 == true
	elseif arg3 == "Clear" or arg3 == "Dropped" then
		arg2.storm = false
		arg2.solved = false
		arg2.carrying = false
	end
end)

if not rawget(arg, "HiddenGuard") then
	local fireServer = arg.FireServer
	arg.HiddenGuard = true

	arg.FireServer = function(arg2, arg3, ...)
		if arg3 == "Struck" then
			return
		end
		local v7 = table.pack(...)
		local v8 = fireServer
		v7.n = 3 + v7.n - 1
		table.move(v7, 1, v7.n, 3, v7)
		v7[1] = arg2
		v7[2] = arg3
		return v8(table.unpack(v7, 1, v7.n))
	end
end

if v6.carrying or v6.storm then
	local v7 = GetNpcPosition("Sky Quest Giver 2")

	if v7 and HiddenSettle(v7 + Vector3.new(0, 1.5, 4), 10) then
		TalkHiddenNpc("Sky Quest Giver 2", { "The old temple", "Hand over the Intel" })
		HiddenEvent.checked = 0
		v6.carrying = false
	end

	return "Bring the Intel back to Sky Quest Giver 2"
end

local flag = not v6.revealed

if not flag then
	local revealed = v6.revealed
	flag = tick() - revealed > 6
end

if flag then
	if HiddenSettle(Vector3.new(-7389.5, 5599, 339) + Vector3.new(0, 6, 0), 10) then
		local arrived = HiddenEvent.arrived

		if tick() - arrived > 9 then
			HiddenEvent.arrived = nil
			local v7 = GetNpcPosition("Sky Quest Giver 2")
			local now = tick()

			while SecretOn() and tick() - now < 60 do
				task.wait(0.3)
				if v7 and HiddenSettle(v7 + Vector3.new(0, 1.5, 4), 10) then
					TalkHiddenNpc("Sky Quest Giver 2", { "The old temple", "I'll get it" })
					return "Accept The old temple quest"
				end
			end

			return "Accept The old temple quest"
		end
	end

	return "Enter the old temple"
end

if not HiddenSettle(Vector3.new(-7389.5, 5599, 339) + Vector3.new(0, 6, 0), 10) then
	HiddenEvent.stallGrace = tick() + 5
	return "Go back into the old temple"
end

if not v6.solved then
	SecretFire(arg, "Solved")
	task.wait(2)
	return "Turn the coils"
end

if SecretInvoke(arg, "TakeIntel") == true then
	v6.carrying = true
	HiddenNotify("Took the Intel, running back", nil, "found")
end

return "Take the Intel"
end

RunHiddenLookout = function(arg)
local response = SecretInvoke(arg, "StartAttempt")
if type(response) ~= "table" or type(response.Token) ~= "string" or type(response.Manifest) ~= "table" then
	return "Captain is not ready for lookout duty", true
end
local response2

while SecretOn() do
	local str2 = "/4: watching " .. #response.Manifest .. " ships"
	SetHiddenStep("Lookout round " .. tostring(response.Round) .. str2)
	local now = tick()

	while true do
		response2 = SecretInvoke(arg, "ObservationFinished", response.Token)
		local v6 = nil

		if type(response2) ~= "table" then
			response2 = v6
			break
		else
			if response2.Ready == false then
				task.wait(math.clamp(tonumber(response2.RetryAfter) or 1, 0.2, 5))
				response2 = nil
				if not (tick() - now > 120) then
					continue
				end
			end

			break
		end
	end

	if not response2 then
		SecretInvoke(arg, "AbortAttempt", response.Token)
		return "Lookout observation failed, retrying", true
	end
	local n = 0

	for _, v6 in ipairs(response.Manifest) do
		if v6.Boat == response2.TargetBoat and v6.FlagColor == response2.TargetFlagColor then
			n += 1
		end
	end

	local response3 = SecretInvoke(arg, "SubmitAnswer", response.Token, n)
	if type(response3) ~= "table" then
		return "Lookout answer was rejected", true
	end

	if response3.Correct ~= true then
		if type(response3.FinaleToken) == "string" then
			SecretInvoke(arg, "FinishFinale", response3.FinaleToken)
		end

		HiddenNotify("Lookout miscounted (" .. n .. " " .. tostring(response2.TargetFlagColor) .. " " .. tostring(response2.TargetBoat) .. "), retrying", nil, "warning")
		return "Lookout miscount, retrying"
	end

	if type(response3.NextRound) == "table" and type(response3.NextRound.Token) == "string" then
		response = response3.NextRound
		task.wait(1.25)
		continue
	end

	if type(response3.FinaleToken) == "string" then
		SecretInvoke(arg, "FinishFinale", response3.FinaleToken)
	end

	HiddenModules.Guide.interactQuestGiver("TravelDressrosa")
	HiddenEvent.checked = 0
	HiddenNotify("Lookout duty complete", nil, "success")
	return "Lookout duty complete"
end

return "Lookout stopped"
end

BuildHiddenSnowman = function(arg)
if not HiddenSettle(Vector3.new(1300, 60, -1450), 40) then
	return "Go to the Frozen Village square"
end
local tbl9 = {}
local flag = false

local Snowman = ListenHiddenMoment("Snowman", function(arg2, arg3)
	if arg2 == "Setup" and type(arg3) == "table" then
		for k, v6 in pairs(arg3) do
			tbl9[k] = v6
		end
	elseif arg2 == "Alive" then
		flag = true
	end
end)

SecretFire(arg, "Init")
task.wait(3)
if not next(tbl9) then
	Snowman:Disconnect()
	return "Waiting for snow piles on Frozen Village", true
end
local humanoidRootPart = localPlayer.Character.HumanoidRootPart
local snowmanBallRemote = ReplicatedStorage.Remotes.SnowmanBallRemote
local snowmanStackRemote = ReplicatedStorage.Remotes.SnowmanStackRemote
local tbl10 = {}
local tbl11 = {}
HiddenEvent.snowSequence = (HiddenEvent.snowSequence or 0) + 1000

local function fn()
	local v6 = HiddenEvent
	v6.snowSequence = v6.snowSequence + 1
	local tbl12 = {}

	for _, v7 in ipairs(tbl10) do
		table.insert(tbl12, { i = v7.i, c = v7.c, d = v7.d })
	end

	SecretFire(snowmanBallRemote, HiddenEvent.snowSequence, tbl12)
end

local function fn2(arg2)
	local now = tick()
	HiddenEvent.arrived = nil

	while SecretOn() and tick() - now < 60 do
		task.wait(0.1)
		fn()
		if HiddenSettle(arg2, 8) then
			return true
		end
	end
end

local n = 0
local cframe = nil

for k, v6 in pairs(tbl9) do
	if not (not SecretOn() or not fn2(v6.Position + Vector3.new(0, 3, 0))) then
		SetHiddenStep("Roll snowball " .. n + 1 .. "/3")
		SecretFire(arg, "GrabSnowball", k)
		n += 1
		local tbl12 = { i = n, c = humanoidRootPart.CFrame, d = 5 }
		table.insert(tbl10, tbl12)
		local n3 = humanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1)
		local vector = n3.Magnitude < 0.1 and Vector3.new(0, 0, -1) or n3.Unit

		for i_ = 3.5, 315, 3.5 do
			task.wait(0.066666666666666666)
			tbl12.d = math.clamp(i_ / 300, 0, 1) * 10 + 5
			tbl12.c = CFrame.new(humanoidRootPart.Position + vector * (tbl12.d / 2 + 2.5))
			fn()
		end

		if not cframe then
			cframe = CFrame.new(tbl12.c.Position - Vector3.new(0, tbl12.d / 2, 0))
		else
			SetHiddenStep("Stack snowball " .. n .. "/3")
			fn2(cframe.Position + Vector3.new(0, 3, 12))
			tbl12.c = CFrame.new(cframe.Position + Vector3.new(0, 7.5, 0))
			fn()
			task.wait(0.2)
			table.insert(tbl11, 15)

			if #tbl11 == 1 then
				table.insert(tbl11, 15)
			end

			tbl10 = {}
			fn()
			SecretFire(snowmanStackRemote, tbl11, cframe)
		end

		task.wait(1)
		continue
	end

	break
end

local now = tick()

repeat
	task.wait(0.5)
until flag or tick() - now > 8

Snowman:Disconnect()

if flag then
	task.wait(2)
	SecretFire(arg, "Finished")
	HiddenEvent.checked = 0
	HiddenNotify("Snowman is alive again", nil, "found")
	return "Snowman built"
end

tbl10 = {}
fn()
return "Snowman failed, retrying", true
end

FaceHiddenTarget = function(arg)
local humanoidRootPart = localPlayer.Character.HumanoidRootPart
humanoidRootPart.CFrame = CFrame.lookAt(humanoidRootPart.Position, Vector3.new(arg.X, humanoidRootPart.Position.Y, arg.Z))
workspace.CurrentCamera.CFrame = CFrame.lookAt(humanoidRootPart.Position + Vector3.new(0, 2, 0), arg)
end

GetHiddenFruitM1 = function()
local v6 = NameWeapon("Blox Fruit")
local character = localPlayer.Character

if v6 then
	v6 = character and character:FindFirstChild(v6) or localPlayer.Backpack:FindFirstChild(v6)
end

return v6
end

NotifyHiddenFruitM1 = function(arg)
if os.clock() - (HiddenEvent.fruitNotified or -300) < 300 then
	return
end
HiddenEvent.fruitNotified = os.clock()
local value = localPlayer.Data.DevilFruit.Value
VxezeNotify("Hidden Event", (value == "" and "You have no Blox Fruit" or value .. " has no M1 attack") .. ", please eat a Blox Fruit that has M1 (left click) for " .. arg, "warning", { Duration = 10 })
end

FindHiddenFruitTool = function()
for _, v6 in ipairs({ localPlayer.Backpack, localPlayer.Character }) do
	for _, child in ipairs(v6:GetChildren()) do
		if child:IsA("Tool") and child:FindFirstChild("EatRemote") then
			return child
		end
	end
end
end

EnsureHiddenFruit = function(arg)
if GetHiddenFruitM1() then
	return true
end

if localPlayer.Data.DevilFruit.Value ~= "" then
	return false, "your eaten fruit has no M1 attack"
end
local v6 = FindHiddenFruitTool()

if not v6 then
	local v7 = TakeFruitInventory()
	if not v7 then
		return false, "no Blox Fruit in backpack or inventory, skipping this quest"
	end
	VxezeNotify("Hidden Event", "Loading " .. v7 .. " from inventory to eat for " .. tostring(arg), "info", { Key = "hiddenloadfruit" })
	SecretInvoke(game:GetService("ReplicatedStorage").Remotes.CommF_, "LoadFruit", v7)
	local now = tick()

	repeat
		task.wait(0.3)
		v6 = FindHiddenFruitTool()
	until v6 or tick() - now > 4

	if not v6 then
		return false, "could not load a Blox Fruit from inventory, skipping this quest"
	end
end

pcall(function()
	localPlayer.Character.Humanoid:EquipTool(v6)
end)

task.wait(0.4)
local eatRemote = v6:FindFirstChild("EatRemote")

if eatRemote then
	pcall(function()
		SecretInvoke(eatRemote, "Eat")
	end)
end

local now = tick()

repeat
	task.wait(0.3)
until localPlayer.Data.DevilFruit.Value ~= "" or tick() - now > 4

if localPlayer.Data.DevilFruit.Value == "" then
	return false, "could not eat the Blox Fruit, skipping this quest"
end
VxezeNotify("Hidden Event", "Ate " .. tostring(localPlayer.Data.DevilFruit.Value) .. " for " .. tostring(arg), "success", { Key = "hiddenatefruit" })
task.wait(1.5)
if not GetHiddenFruitM1() then
	return false, "the eaten fruit has no M1 attack"
end
return true
end

UseHiddenSkillAt = function(arg)
if not EquipHiddenWeapon("Blox Fruit") then
	return false
end
local skills = localPlayer.PlayerGui.Main:FindFirstChild("Skills")
skills = skills and skills:FindFirstChild(localPlayer.Data.DevilFruit.Value)
local v6 = nil

for _, v7 in ipairs({ "Z", "X", "C", "V", "F" }) do
	local v8 = skills and skills:FindFirstChild(v7)
	local title = v8 and v8:FindFirstChild("Title")
	local cooldown = v8 and v8:FindFirstChild("Cooldown")
	if v8 and (not title or not title:IsA("TextLabel") or title.TextColor3.R > 0.9) and (not cooldown or cooldown.Size.X.Scale <= 0) then
		v6 = v7
		break
	end
end

if not skills then
	HiddenEvent.skillIndex = (HiddenEvent.skillIndex or 0) % 4 + 1
	v6 = ({ "Z", "X", "C", "V" })[HiddenEvent.skillIndex]
end

if not v6 then
	task.wait(0.5)
	return true
end
FaceHiddenTarget(arg.Position)

pcall(function()
	VirtualInputManager:SendKeyEvent(true, v6, false, game)
end)

task.wait(0.1)

pcall(function()
	VirtualInputManager:SendKeyEvent(false, v6, false, game)
end)

task.wait(1.5)
return true
end

ShootHiddenGunAt = function(arg)
local Gun = EquipHiddenWeapon("Gun")
local flag = not Gun
local flag2

if flag then
	flag2 = os.clock() - (HiddenEvent.boughtGun or 0) > 30
else
	flag2 = flag
end

if flag2 then
	HiddenEvent.boughtGun = os.clock()
	SecretInvoke(CommF, "BuyItem", "Slingshot")
	return false
end

if flag then
	return false
end
FaceHiddenTarget(arg.Position)
task.wait(0.1)
local v6 = workspace.CurrentCamera:WorldToViewportPoint(arg.Position)
local v7 = getupvalues(require(ReplicatedStorage.Controllers.CombatController).Attack)[9]

if type(v7) == "function" and debug.info(v7, "n") == "shootGun" and Gun.Parent == localPlayer.Character then
	local guiInset = game:GetService("GuiService"):GetGuiInset()

	pcall(v7, Gun, {
		UserInputType = Enum.UserInputType.Touch,
		Position = Vector3.new(v6.X - guiInset.X, v6.Y - guiInset.Y, 0),
	})
else
	pcall(function()
		VirtualInputManager:SendMouseButtonEvent(v6.X, v6.Y, 0, true, game, 0)
	end)

	task.wait(0.05)

	pcall(function()
		VirtualInputManager:SendMouseButtonEvent(v6.X, v6.Y, 0, false, game, 0)
	end)
end

task.wait(1.2)
return true
end

GetHiddenRaidHint = function()
local flag = not HiddenEvent.hint

if not flag then
	local time_ = HiddenEvent.hint.time
	flag = tick() - time_ > 20
end

if flag then
	local ok, result = pcall(function()
		return SecretInvoke(ReplicatedStorage.Modules.Net["RF/RequestNextRaidHint"])
	end)

	HiddenEvent.hint = { time = tick(), data = ok and type(result) == "table" and result or {} }

	if HiddenEvent.hint.data.Island and tonumber(HiddenEvent.hint.data.Seconds) then
		HiddenEvent.expectedBoss = {
			key = os.date("!%Y%m%d%H", os.time() + tonumber(HiddenEvent.hint.data.Seconds) + 5),
			hint = HiddenEvent.hint.data,
		}
	end
end

local expectedBoss = HiddenEvent.expectedBoss
if not HiddenEvent.hint.data.Island and expectedBoss and expectedBoss.key == os.date("!%Y%m%d%H") and os.date("!*t").min < 8 then
	return { Island = expectedBoss.hint.Island, Boss = expectedBoss.hint.Boss, State = "Triggered", Seconds = 0 }
end
return HiddenEvent.hint.data
end

FindHiddenBoss = function(arg, arg2)
for _, child in ipairs(workspace.Enemies:GetChildren()) do
	local position = child:GetPivot().Position

	if IsHiddenTarget(child) and ((position - arg2).Magnitude < 1500 or localPlayer:DistanceFromCharacter(position) < 1500) then
		for _, v6 in ipairs(arg) do
			if string.find(child.Name, v6, 1, true) then
				return child
			end
		end
	end
end
end

GetChargedClouds = function()
return GetHiddenState("Electric Fighting Teacher", function(arg, arg2, arg3, arg4)
	if arg2 == "Charge" and typeof(arg3) == "Instance" then
		arg[arg3] = arg[arg3] or {}

		if typeof(arg4) == "Instance" and not table.find(arg[arg3], arg4) then
			table.insert(arg[arg3], arg4)
		end
	elseif arg2 == "Split" and typeof(arg3) == "Instance" and type(arg4) == "table" then
		arg[arg3] = arg[arg3] or {}

		for _, v6 in ipairs(arg4) do
			table.insert(arg[arg3], v6)
		end
	elseif arg2 == "Break" and typeof(arg3) == "Instance" then
		arg[arg3] = nil
	end
end)
end

HitChargedCloud = function()
for k, v6 in pairs(GetChargedClouds()) do
	local M1HitRegistry = nil

	for _, v7 in ipairs(v6) do
		if v7.Parent and v7:HasTag("M1HitRegistry") then
			M1HitRegistry = v7
			break
		else
			M1HitRegistry = nil
		end
	end

	M1HitRegistry = M1HitRegistry or k.Parent and k:HasTag("M1HitRegistry") and k
	if M1HitRegistry then
		HitHiddenPart(M1HitRegistry)
		return true
	end
	GetChargedClouds()[k] = nil
end
end

PlayHiddenBellTune = function(arg, arg2)
for i_, note in ipairs(arg.notes) do
	local str2 = tostring(note)
	local n = arg.start + (i_ - 1) * arg.beat
	local v6 = workspace
	local n3 = n + arg.good

	if v6:GetServerTimeNow() <= n3 then
		if str2 == "Fruit" and not GetHiddenFruitM1() then
			pcall(EnsureHiddenFruit, "Echoes Through the Clouds")
		end

		local v7 = EquipHiddenWeapon(str2 == "Fruit" and "Blox Fruit" or str2)

		repeat
			task.wait()
			if v7 and v7.Parent ~= localPlayer.Character then
				pcall(localPlayer.Character.Humanoid.EquipTool, localPlayer.Character.Humanoid, v7)
			end
		until workspace:GetServerTimeNow() >= n - 0.08 or not SecretOn()

		FaceHiddenTarget(arg2.Position)

		if str2 == "Gun" and v7 then
			local v8 = workspace.CurrentCamera:WorldToViewportPoint(arg2.Position)
			local v9 = getupvalues(require(ReplicatedStorage.Controllers.CombatController).Attack)[9]

			if type(v9) == "function" and v7.Parent == localPlayer.Character then
				local guiInset = game:GetService("GuiService"):GetGuiInset()

				pcall(v9, v7, {
					UserInputType = Enum.UserInputType.Touch,
					Position = Vector3.new(v8.X - guiInset.X, v8.Y - guiInset.Y, 0),
				})
			else
				pcall(function()
					VirtualInputManager:SendMouseButtonEvent(v8.X, v8.Y, 0, true, game, 0)
				end)

				pcall(function()
					VirtualInputManager:SendMouseButtonEvent(v8.X, v8.Y, 0, false, game, 0)
				end)
			end
		elseif str2 == "Fruit" and v7 then
			pcall(function()
				VirtualInputManager:SendKeyEvent(true, "Z", false, game)
			end)

			pcall(function()
				VirtualInputManager:SendKeyEvent(false, "Z", false, game)
			end)
		elseif str2 == "Fruit" then
			NotifyHiddenFruitM1("Echoes Through the Clouds")
		end

		if str2 ~= "Gun" then
			SecretFire(HiddenModules.RegisterAttack, 0.3)
			SecretFire(HiddenModules.RegisterHit, arg2)
		end
	end
end

HiddenEvent.bellQuiet = tick() + 6
task.wait(1)
end

FindHiddenRaidShip = function(arg)
local v6 = nil
local v7

local function fn(arg2)
	for _, child in ipairs(arg2:GetChildren()) do
		if child:IsA("Model") and child ~= workspace.Map then
			local v8 = string.lower(child.Name)

			if string.find(v8, "ship", 1, true) or string.find(v8, "brigade", 1, true) or string.find(v8, "galleon", 1, true) or string.find(v8, "boat", 1, true) then
				local ok, result = pcall(function()
					return child:GetPivot().Position
				end)

				if ok then
					local magnitude = (result - arg).Magnitude

					if magnitude < 2500 and (not v7 or magnitude < v7) then
						v6 = child
						v7 = magnitude
					end
				end
			end
		end
	end
end

fn(workspace)
fn(workspace.Map)
fn(workspace.Enemies)
return v6
end

ListHiddenRaidShips = function(arg)
local tbl9 = {}

local function fn(arg2)
	for _, child in ipairs(arg2:GetChildren()) do
		if child:IsA("Model") and child ~= workspace.Map then
			local v6 = string.lower(child.Name)

			if string.find(v6, "brigade", 1, true) or string.find(v6, "ship", 1, true) or string.find(v6, "galleon", 1, true) then
				local ok, result = pcall(function()
					return child:GetPivot().Position
				end)

				if ok and (result - arg).Magnitude < 3000 then
					table.insert(tbl9, { model = child, pos = result, dist = (result - arg).Magnitude })
				end
			end
		end
	end
end

fn(workspace.Enemies)
fn(workspace)
fn(workspace.Map)

table.sort(tbl9, function(arg2, arg3)
	return arg2.dist < arg3.dist
end)

return tbl9
end

ListenHiddenRaidChat = function()
if HiddenEvent.raidChat then
	return
end
local tbl9 = {}

for _, descendant in ipairs(ReplicatedStorage:GetDescendants()) do
	if (descendant:IsA("RemoteEvent") or descendant:IsA("UnreliableRemoteEvent")) and string.find(descendant.Name, "Chat", 1, true) then
		table.insert(tbl9, descendant)
	end
end

if #tbl9 == 0 then
	return
end
HiddenEvent.raidChat = true

local function fn(...)
	local str2 = ""

	local function fn2(arg)
		if type(arg) == "string" then
			str2 ..= " " .. arg
		elseif type(arg) == "table" then
			for _, v6 in pairs(arg) do
				if type(v6) == "string" then
					str2 ..= " " .. v6
				end
			end
		end
	end

	for _, v6 in ipairs({ ... }) do
		fn2(v6)
	end

	str2 = string.lower(str2)

	if string.find(str2, "pirate sails", 1, true) or string.find(str2, "fleet will be", 1, true) or string.find(str2, "lookouts have spotted", 1, true) then
		HiddenEvent.raidWarn = tick()
		HiddenNotify("Pirate fleet spotted, manning the fortress cannons", "raidwarn" .. math.floor(tick() / 60), "found")
	end
end

for _, v6 in ipairs(tbl9) do
	SecretConnect(v6.OnClientEvent, fn)
end
end

GetCannonAimState = function(arg)
if HiddenEvent.cannonState and HiddenEvent.cannonState.seat == arg then
	return HiddenEvent.cannonState
end

if tick() - (HiddenEvent.cannonScanAt or 0) < 3 then
	return nil
end
HiddenEvent.cannonScanAt = tick()

for _, v6 in pairs(getgc(true)) do
	if type(v6) == "table" and rawget(v6, "targetYaw") ~= nil and rawget(v6, "seat") == arg then
		HiddenEvent.cannonState = v6
		return v6
	end
end
end

SetCannonAim = function(arg, arg2)
local center = arg.center
local position = arg.seat.Position
local vector = Vector3.new(arg2.X - center.X, 0, arg2.Z - center.Z)
if vector.Magnitude < 40 then
	return
end
local vector2 = Vector3.new(arg2.X - position.X, 0, arg2.Z - position.Z)
local restForward = vector2.Magnitude <= 0.01 and arg.restForward or vector2.Unit
local n = math.clamp(arg2.Y - position.Y, -300, 60)
local n3 = position + restForward * math.clamp(vector2.Magnitude, 8, 700) + Vector3.new(0, n, 0)
local restForward2 = arg.restForward
local targetYaw = (math.atan2(vector.Unit.X, vector.Unit.Z) - math.atan2(restForward2.X, restForward2.Z) + 3.1415926535897931) % 6.2831853071795862 - 3.1415926535897931
local n4 = math.max(Vector3.new(n3.X - position.X, 0, n3.Z - position.Z).Magnitude, 8) / 180
local targetPitch = math.clamp(math.atan2((n3.Y - position.Y + 2.25 + 0.5 * workspace.Gravity * n4 * n4) / n4, 180), 0, 1.1344640137963142)
arg.targetYaw = targetYaw
arg.targetPitch = targetPitch
arg.yaw = targetYaw
arg.pitch = targetPitch
arg.yawVel = 0
local model = arg.model
local parent

if model then
	parent = model
else
	parent = arg.seat and arg.seat.Parent
end

local remotes = ReplicatedStorage:FindFirstChild("Remotes")
remotes = remotes and remotes:FindFirstChild("MarineBusterAim")
local flag = parent and remotes

if flag then
	flag = tick() - (HiddenEvent.cannonRelay or 0) > 0.05
end

if flag then
	HiddenEvent.cannonRelay = tick()

	pcall(function()
		SecretFire(remotes, parent, targetYaw, targetPitch)
	end)
end
end

AimHiddenCannon = function(cannonTarget)
local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")
local seatPart = humanoid and humanoid.SeatPart

if not seatPart or seatPart.Parent.Name ~= "MarineBusterCannon" then
	local v6 = ipairs
	bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
	local v7 = nil
	seatPart = nil

	for _, bonusMomentLocation in v6(bonusMomentLocations) do
		local seat = bonusMomentLocation.Name == "MarineBusterCannon" and bonusMomentLocation:FindFirstChild("Seat")
		local flag

		if seat then
			flag = not seat.Occupant or seat.Occupant.Parent == localPlayer.Character
		else
			flag = seat
		end

		if flag then
			local magnitude = (seat.Position - cannonTarget).Magnitude

			if not v7 or magnitude < v7 then
				v7 = magnitude
				seatPart = seat
			end
		end
	end

	if not seatPart then
		return false
	end

	if localPlayer:DistanceFromCharacter(seatPart.Position) > 10 then
		HiddenMove(seatPart.CFrame * CFrame.new(0, 4, 0))
		return true
	end
	HiddenRelease()
	TweenManager.CancelTweenOnly()
	localPlayer.Character.HumanoidRootPart.CFrame = seatPart.CFrame * CFrame.new(0, 2, 0)
	task.wait(0.2)
	seatPart:Sit(humanoid)
	task.wait(0.6)
	HiddenEvent.cannonState = nil
end

local v6 = GetCannonAimState(seatPart)
if not v6 then
	return false
end
HiddenEvent.cannonTarget = cannonTarget

if not HiddenEvent.cannonLoop then
	HiddenEvent.cannonLoop = SecretConnect(game:GetService("RunService").RenderStepped, function(...) end)
end

pcall(SetCannonAim, v6, cannonTarget)
task.wait(0.2)
return true
end

FireHiddenCannon = function(arg)
local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
local v6 = ipairs
bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
local v7 = nil
local v8 = nil

for _, bonusMomentLocation in v6(bonusMomentLocations) do
	local seat = bonusMomentLocation.Name == "MarineBusterCannon" and bonusMomentLocation:FindFirstChild("Seat")

	if seat and (not seat.Occupant or seat.Occupant.Parent == localPlayer.Character) then
		local magnitude = (seat.Position - arg).Magnitude

		if not v7 or magnitude < v7 then
			v7 = magnitude
			v8 = seat
		end
	end
end

if not v8 then
	return false
end
local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")

if humanoid.SeatPart ~= v8 then
	if localPlayer:DistanceFromCharacter(v8.Position) > 8 then
		HiddenMove(v8.CFrame * CFrame.new(0, 3, 0))
		return true
	end
	HiddenRelease()
	TweenManager.CancelTweenOnly()
	localPlayer.Character.HumanoidRootPart.CFrame = v8.CFrame * CFrame.new(0, 2, 0)
	task.wait(0.2)
	v8:Sit(humanoid)
	task.wait(0.5)
end

local currentCamera = workspace.CurrentCamera
currentCamera.CFrame = CFrame.lookAt(v8.Position + Vector3.new(0, 12, 0) + (v8.Position - arg).Unit * 10, arg)
task.wait(0.1)
local v9, v10 = currentCamera:WorldToViewportPoint(arg)

if v10 then
	pcall(function()
		VirtualInputManager:SendMouseButtonEvent(v9.X, v9.Y, 0, true, game, 0)
	end)

	task.wait(0.05)

	pcall(function()
		VirtualInputManager:SendMouseButtonEvent(v9.X, v9.Y, 0, false, game, 0)
	end)
end

task.wait(0.6)
return true
end

ShootHiddenCannon = function(arg)
local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
humanoid = humanoid and humanoid.SeatPart
if not humanoid or humanoid.Parent.Name ~= "MarineBusterCannon" then
	return false
end

if tick() - (HiddenEvent.cannonShot or 0) < 1.2 then
	return true
end
local currentCamera = workspace.CurrentCamera
local v6, v7 = currentCamera:WorldToViewportPoint(arg)

if not v7 then
	currentCamera.CFrame = CFrame.lookAt(humanoid.Position + Vector3.new(0, 10, 0) + (humanoid.Position - arg).Unit * 8, arg)
	task.wait(0.12)
	v6, v7 = currentCamera:WorldToViewportPoint(arg)
end

if not v7 then
	return false
end
HiddenEvent.cannonShot = tick()

pcall(function()
	VirtualInputManager:SendMouseButtonEvent(v6.X, v6.Y, 0, true, game, 0)
end)

task.wait(0.06)

pcall(function()
	VirtualInputManager:SendMouseButtonEvent(v6.X, v6.Y, 0, false, game, 0)
end)

return true
end

LeaveHiddenCannon = function()
local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")

if humanoid and humanoid.SeatPart and humanoid.SeatPart.Parent.Name == "MarineBusterCannon" then
	humanoid.Sit = false
	humanoid.Jump = true
end
end

AttackHiddenSpot = function(arg)
if localPlayer:DistanceFromCharacter(arg.Position) > 10 then
	HiddenMove(arg.CFrame * CFrame.new(0, 4, 4))
	return
end
HiddenHold(arg.CFrame * CFrame.new(0, 4, 4))
EquipHiddenWeapon("Melee")

if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
	HiddenEvent.lastHit = os.clock()
	SecretFire(HiddenModules.RegisterAttack, 0.3)
	SecretFire(HiddenModules.RegisterHit, arg)
end
end

RunMagmaOreCave = function()
local magmaCave = workspace.Map:FindFirstChild("MagmaCave")
local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
if not magmaCave or not humanoidRootPart then
	return
end
local bonusMomentLocations = magmaCave:FindFirstChild("BonusMoment_Locations")
bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChildWhichIsA("BasePart")
if not bonusMomentLocations or (humanoidRootPart.Position - bonusMomentLocations.Position).Magnitude > 1500 then
	return
end

for _, child in ipairs(workspace.Enemies:GetChildren()) do
	if child.Name == "Magma Drill" and IsHiddenTarget(child) then
		KillHiddenEnemy(child)
		HiddenEvent.checked = 0
		return "Destroy the Magma Drill"
	end
end
end

FindAwakenedBoss = function(arg, arg2)
for _, child in ipairs(workspace.Enemies:GetChildren()) do
	if child:GetAttribute("BossIndicatorAwakened") and IsHiddenTarget(child) then
		local flag = true

		if arg2 then
			flag = false

			for _, v6 in ipairs(arg2) do
				if string.find(child.Name, v6, 1, true) then
					flag = true
				end
			end
		end

		if flag and (not arg or (child:GetPivot().Position - arg).Magnitude < 3000) then
			return child
		end
	end
end
end

HitHiddenTriggers = function(arg, arg2)
local v6 = nil
local v7 = nil

for _, v8 in ipairs(arg) do
	local descendants = v8 and v8:GetDescendants() or {}
	table.insert(descendants, v8)

	for _, descendant in ipairs(descendants) do
		if descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") and (arg2 or descendant.Transparency < 1) then
			local v9 = localPlayer:DistanceFromCharacter(descendant.Position)

			if not v6 or v9 < v6 then
				v6 = v9
				v7 = descendant
			end
		end
	end
end

if v7 then
	HitHiddenPart(v7)
	return true
end
end

GetHiddenBossHour = function()
local v6 = os.date("!%Y%m%d%H")

if not HiddenEvent.bossHour or HiddenEvent.bossHour.key ~= v6 then
	HiddenEvent.bossHour = { key = v6, checked = {}, active = nil }
	local expectedBoss = HiddenEvent.expectedBoss

	if expectedBoss and expectedBoss.key == v6 then
		for _, v7 in ipairs(HiddenQuests) do
			if v7.BossNames and not IsHiddenBossHinted(expectedBoss.hint, v7.HintIsland, v7.BossNames) then
				HiddenEvent.bossHour.checked[v7.Name] = true
			end
		end
	end
end

return HiddenEvent.bossHour
end

IsHiddenBossHinted = function(arg, arg2, arg3)
if not arg.Island then
	return false
end

if table.find(arg3, arg.Boss) then
	return true
end

for _, v6 in ipairs(HiddenQuests) do
	if v6.BossNames and table.find(v6.BossNames, arg.Boss) then
		return false
	end
end

return arg.Island == arg2
end

IsHiddenHourUseful = function(arg)
local v6 = GetHiddenRaidHint()
if not v6 or not v6.Island or not v6.Boss then
	return true
end

for _, v7 in ipairs(HiddenQuests) do
	if arg["Sea1/" .. v7.Island .. "/" .. v7.Name] ~= true then
		if v7.BossNames then
			if IsHiddenBossHinted(v6, v7.HintIsland or v7.Island, v7.BossNames) then
				return true
			end
			continue
		end

		if v6.Island == (v7.HintIsland or v7.Island) then
			return true
		end
	end
end

return false
end

ListHiddenServers = function()
local tbl9 = {}

local ok, result = pcall(function()
	return SecretInvoke(ReplicatedStorage.__ServerBrowser, 1)
end)

if ok and type(result) == "table" then
	for k in pairs(result) do
		if type(k) == "string" then
			tbl9[k] = true
		end
	end
end

return tbl9
end

QueueHiddenReload = QueueSecretReload

HopHiddenServer = function()
HiddenEvent.hopped = HiddenEvent.hopped or {}
QueueHiddenReload()
local v6 = ListHiddenServers()

for i_ = 1, 2 do
	for k in pairs(v6) do
		if k ~= game.JobId and not HiddenEvent.hopped[k] then
			HiddenEvent.hopped[k] = true
			HiddenNotify("Dead boss hour, switching server", "hop" .. k, "travel")

			local function fn()
				SecretInvoke(ReplicatedStorage.__ServerBrowser, "teleport", k)
			end

			pcall(fn)
			return true
		end
	end

	HiddenEvent.hopped = {}
end

return false
end

RunChefsKiss = function(arg)
local chefMissing = HiddenEvent.chefMissing
local flag

if chefMissing then
	local time_ = HiddenEvent.chefMissing.time
	flag = tick() - time_ < 300
else
	flag = chefMissing
end

if flag then
	local v6 = GatherChefIngredients(arg)
	if v6 then
		return v6
	end
	HiddenEvent.chefMissing = nil
	HiddenEvent.cooked = 0
end

local cauldronMoment = workspace.Map.Pirate:FindFirstChild("Cauldron_Moment")

if cauldronMoment then
	cauldronMoment = cauldronMoment:FindFirstChild("Cauldron") or cauldronMoment:FindFirstChildWhichIsA("BasePart", true)
end

local flag2 = not cauldronMoment

if not flag2 then
	flag2 = tick() - (HiddenEvent.cooked or 0) <= 15
end

if flag2 then
	return
end

if not HiddenSettle(cauldronMoment:GetPivot().Position + Vector3.new(0, 3, 6), 10) then
	return "Go to the tavern cauldron"
end
HiddenEvent.cooked = tick()
local response = SecretInvoke(arg, "OpenCauldron")
if type(response) ~= "table" then
	return "Waiting for the cauldron to open"
end
local tbl9 = {}
local v6 = ipairs
local slots = response.Slots or {}

for _, slot in v6(slots) do
	if not response.Placed[slot] then
		local v7 = pairs
		local owned = response.Owned and response.Owned[slot] or {}
		local flag3 = nil

		for k, v8 in v7(owned) do
			if not (v8 > 0) then
				flag3 = nil
			else
				local response2 = SecretInvoke(arg, "Insert", k)

				if type(response2) == "table" then
					flag3 = true
					response = response2
					break
				else
					flag3 = nil
				end
			end
		end

		if not flag3 then
			table.insert(tbl9, tostring(response.Examples and response.Examples[slot] and response.Examples[slot][1] or slot))
		end
	end
end

if #tbl9 > 0 then
	SecretFire(arg, "CloseCauldron")
	HiddenNotify("Chef's Kiss needs: " .. table.concat(tbl9, ", "), "chefmissing", "warning")
	HiddenEvent.chefMissing = { time = tick(), text = "Chef's Kiss needs " .. table.concat(tbl9, ", "), needs = response.Slots }
	return HiddenEvent.chefMissing.text, true
end

local response2 = SecretInvoke(arg, "Cook")
SecretFire(arg, "CloseCauldron")
HiddenEvent.awakened = HiddenEvent.awakened or {}

if response2 == "Cooked" then
	HiddenEvent.awakened["Chef's Kiss"] = tick()
	HiddenNotify("Chef's Kiss: recipe cooked, the Chef is awakening", "chefcooked", "success")
end

return "Cook the Chef's recipe"
end

--==========================================================================
-- [6] DANH SÃCH 39 QUEST + CHá»N QUEST + CHá»NG Káº¸T
--     Má»i quest lÃ  1 báº£ng {Island, Name, Run}. ThÃªm/sá»­a quest á» ÄÃ¢y. AutoHiddenEvent chá»n quest, CheckHiddenStall bá» quest bá» káº¹t.
--==========================================================================
CreateBossQuest = function(arg, active, arg2, arg3, arg4, arg5)
return {
	Island = arg,
	Name = active,
	HintIsland = arg2,
	BossNames = arg3,
	RetryDelay = 300,
	Precheck = function(arg6)
		local v6 = GetHiddenBossHour()
		local flag = IsHiddenBossHinted(arg6, arg2, arg3) or v6.active == active
		local flag2

		if flag then
			flag2 = flag
		else
			flag2 = tick() - ((HiddenEvent.announced or {})[active] or 0) < 400
		end

		if flag2 then
			return true
		end

		if v6.active then
			return false, "awakened boss is on " .. tostring(v6.active) .. " this hour"
		end
		return false, "waiting for the XX:50 boss hint"
	end,
	Run = function(arg6)
		local v6 = GetHiddenIsland(arg)
		local position = v6 and v6.World.Position or localPlayer.Character:GetPivot().Position
		FindHiddenBoss(arg3, position)
		HiddenEvent.awakened = HiddenEvent.awakened or {}
		local v7 = FindAwakenedBoss(position, arg3)

		if v7 then
			GetHiddenBossHour().active = active
			HiddenEvent.bossFight = { quest = active, time = tick() }
			KillHiddenEnemy(v7)
			HiddenEvent.checked = 0
			return "Defeat the awakened " .. v7.Name
		end

		local v8 = GetHiddenBossHour()
		local v9 = GetHiddenRaidHint()
		local v10 = IsHiddenBossHinted(v9, arg2, arg3)

		if arg6.Active and not v10 and os.date("!*t").min >= 12 then
			v8.checked[active] = true
			v8.active = nil
			return arg3[1] .. " window passed this hour, wait for XX:50 hint", true
		end

		if arg6.Active then
			v8.active = active

			if arg4 then
				local v11, v12 = arg4(arg6)
				if v11 then
					return v11, v12
				end
			end

			return "Waiting for " .. arg3[1] .. " to awaken"
		end

		if v8.active == active then
			v8.active = nil
		end

		if v10 then
			local num = tonumber(v9.Seconds)
			local flag = arg5

			if arg5 then
				flag = v9.State == "Triggered"

				if not flag then
					flag = (num or math.huge) <= 0
				end
			end

			if flag then
				local v11, v12 = arg5(arg6)
				if v11 then
					return v11, v12
				end
			end

			return arg3[1] .. " stirs on " .. arg .. (num and " in ~" .. FormatMagnetTime(num) or " soon"), (num or 0) > 180
		end

		v8.checked[active] = true
		return "No awakened " .. arg3[1] .. " this hour", true
	end,
}
end

do
local tbl9 = {}

local Jungle = CreateBossQuest("Jungle", "Banana Tree", "Jungle", { "Gorilla King" }, function()
	local v6 = GetHiddenState("Banana Tree", function(arg, arg2, arg3)
		if arg2 == "Availability" then
			arg.tree = typeof(arg3) == "Instance" and arg3 or nil
		elseif arg2 == "Reset" or arg2 == "Finale" then
			arg.tree = nil
		end
	end)

	if HitHiddenTriggers({ v6.tree and v6.tree.Parent and v6.tree or workspace.Map.Jungle:FindFirstChild("BananaTrees") }) then
		return "Shake the banana tree"
	end
end)

local v6 = CreateBossQuest("Frozen Village", "Frozen Defense", "Frozen Village", { "Yeti" }, function()
	local bonusMomentLocations = workspace.Map.Ice:FindFirstChild("BonusMoment_Locations")
	local v6 = ipairs
	local descendants = bonusMomentLocations and bonusMomentLocations:GetDescendants() or {}
	local v7 = nil
	local v8 = nil

	for _, descendant in v6(descendants) do
		local attribute = descendant:GetAttribute("FrozenDefenseRockPresent")
		local isBasePart = descendant:IsA("BasePart") and descendant or descendant:IsA("Model") and (descendant.PrimaryPart or descendant:FindFirstChildWhichIsA("BasePart", true))

		if attribute ~= nil and attribute ~= false and isBasePart then
			local v9 = localPlayer:DistanceFromCharacter(isBasePart.Position)

			if not v7 or v9 < v7 then
				v7 = v9
				v8 = isBasePart
			end
		end
	end

	if v8 then
		AttackHiddenSpot(v8)
		return "Break the cursed ice rocks"
	end

	if HitHiddenTriggers({ bonusMomentLocations }) then
		return "Break the cursed ice rocks"
	end
	local bossFight = HiddenEvent.bossFight
	local flag = bossFight and bossFight.quest == "Frozen Defense"

	if flag then
		local time_ = bossFight.time
		flag = tick() - time_ < 240
	end

	if flag then
		local position = GetHiddenIsland("Frozen Village")
		position = position and position.World.Position

		for _, child in ipairs(workspace.NPCs:GetChildren()) do
			if string.find(string.lower(child.Name), "villager", 1, true) and position and (child:GetPivot().Position - position).Magnitude < 900 then
				if not HiddenSettle(child:GetPivot().Position + Vector3.new(0, 2, 4), 8) then
					return "Go to " .. child.Name
				end
				TalkHiddenQuestNpc(child.Name, { "Yeti", "thank", "reward", "done" })
				HiddenEvent.bossFight = nil
				return "Report the Yeti to " .. child.Name
			end
		end
	end
end)

local v7 = CreateBossQuest("Magma Village", "One Last Eruption", "Magma Village", { "Magma Admiral", "Magma General" }, function(arg)
	local v7 = GetHiddenState("One Last Eruption", function(arg2, arg3, spots)
		if arg3 == "Setup" and type(spots) == "table" then
			arg2.spots = spots
			arg2.destroyed = {}
		elseif arg3 == "Destroyed" and arg2.destroyed then
			arg2.destroyed[spots] = true
		end
	end)

	if not v7.spots then
		if tick() - (v7.asked or 0) > 5 then
			v7.asked = tick()
			SecretFire(arg, "Init")
		end

		return "Waiting for the lava fissures"
	end

	local bonusMomentLocations = workspace.Map.Magma:FindFirstChild("BonusMoment_Locations")
	local v8 = nil
	local v9 = nil

	for k, spot in pairs(v7.spots) do
		if not v7.destroyed[k] then
			local v10 = localPlayer:DistanceFromCharacter(spot.Position)

			if not v8 or v10 < v8 then
				v8 = v10
				v9 = spot
			end
		end
	end

	if not v9 then
		return
	end

	if v8 > 10 then
		HiddenMove(v9 * CFrame.new(0, 4, 3))
		return "Go to the next lava fissure"
	end
	local v10 = ipairs
	bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
	local v11 = nil
	local v12 = nil

	for _, bonusMomentLocation in v10(bonusMomentLocations) do
		if bonusMomentLocation.Name == "Volcano Fissure" and bonusMomentLocation:IsA("BasePart") then
			local magnitude = (bonusMomentLocation.Position - v9.Position).Magnitude

			if not v11 or magnitude < v11 then
				v11 = magnitude
				v12 = bonusMomentLocation
			end
		end
	end

	HiddenHold(v9 * CFrame.new(0, 4, 3))
	EquipHiddenWeapon("Melee")
	SecretFire(HiddenModules.RegisterAttack, 0.3)
	local v13 = nil
	local v14 = nil

	for _, child in ipairs(workspace:GetChildren()) do
		if child.Name == "MagmaFissure" and child:IsA("Model") then
			local ok, result = pcall(child.GetPivot, child)
			ok = ok and (result.Position - v9.Position).Magnitude

			if ok and (not v13 or ok < v13) then
				v13 = ok
				v14 = child
			end
		end
	end

	if v14 and v13 < 25 then
		local flag = false

		for _, descendant in ipairs(v14:GetDescendants()) do
			if descendant:IsA("BasePart") then
				SecretFire(HiddenModules.RegisterHit, descendant)
				flag = true
			end
		end

		if not flag then
			SecretFire(HiddenModules.RegisterHit, v14)
		end
	elseif v12 then
		SecretFire(HiddenModules.RegisterHit, v12)
	end

	pcall(getgenv().ClickM1)
	task.wait(0.35)
	return "Break the lava fissures"
end)

local Fountain = CreateBossQuest("Fountain", "Fountain Wire Repair", "Fountain City", { "Cyborg" }, function()
	if HitHiddenTriggers({ workspace._WorldOrigin:FindFirstChild("FountainWireNodes") }, true) then
		return "Repair the sparking wires"
	end
end)

local v8 = CreateBossQuest("Marine Fortress", "Fortress Under Fire", "Marine Fortress", { "Vice Admiral" }, function()
	local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
	bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("MainBase")
	if not bonusMomentLocations then
		return
	end
	local y = nil
	local v8 = nil

	for _, descendant in ipairs(bonusMomentLocations:GetDescendants()) do
		if descendant:IsA("BasePart") and descendant.Transparency < 1 and (descendant:HasTag("M1HitRegistry") or descendant.Name:find("Target")) then
			if not y or descendant.Position.Y > y then
				y = descendant.Position.Y
				v8 = descendant
			end
		end
	end

	local boundingBox, v9 = bonusMomentLocations:GetBoundingBox()
	if FireHiddenCannon(v8 and v8.Position or boundingBox.Position + Vector3.new(0, v9.Y / 4, 0)) then
		return "Shell the fortress building with the cannon"
	end
end)

local SkyArea2 = CreateBossQuest("SkyArea2", "The Tyrant Awakens", "Upper Skylands", { "Wysper", "Sky Warlord", "Tyrant" }, function()
	local skyArea2 = workspace.Map:FindFirstChild("SkyArea2")
	local v9 = HitHiddenTriggers
	local tbl10 = {}
	local tyrantClouds = skyArea2 and skyArea2:FindFirstChild("TyrantClouds")
	skyArea2 = skyArea2 and skyArea2:FindFirstChild("BonusMoment_Locations")
	tbl10[1] = tyrantClouds
	tbl10[2] = skyArea2
	if v9(tbl10) then
		return "Break the dark clouds"
	end
end)

local SkyArea22 = CreateBossQuest("SkyArea2", "Echoes Through the Clouds", "Upper Skylands", { "Thunder God", "Lightning God" }, function()
	local v9 = GetHiddenState("Echoes Through the Clouds", function(arg, arg2, arg3, arg4, arg5, arg6, arg7)
		if arg2 == "Listen" and type(arg3) == "table" and type(arg4) == "number" and type(arg5) == "number" then
			arg.round = { notes = arg3, start = arg4, beat = arg5, good = tonumber(arg7) or 0.7 }
			arg.listen = tick()
		elseif arg2 == "Finale" or arg2 == "Witness" or arg2 == "SetActive" then
			arg.round = nil
		end
	end)

	local goldenBell = workspace.Map:FindFirstChild("SkyArea2") and workspace.Map.SkyArea2:FindFirstChild("Golden Bell")

	if goldenBell then
		goldenBell = goldenBell:FindFirstChild("Bell", true) or goldenBell:FindFirstChildWhichIsA("BasePart", true)
	end

	if not goldenBell then
		return
	end

	if not HiddenSettle(goldenBell.Position + Vector3.new(0, 2, 7), 10) then
		return "Go to the Golden Bell"
	end
	local round = v9.round
	local flag

	if round then
		local n = round.start + #round.notes * round.beat
		flag = workspace:GetServerTimeNow() < n
	else
		flag = round
	end

	if flag then
		v9.round = nil
		PlayHiddenBellTune(round, goldenBell)
		return "Play the bell tune (" .. #round.notes .. " notes)"
	end

	local flag2 = tick() < (HiddenEvent.bellQuiet or 0)

	if not flag2 then
		flag2 = tick() - (v9.listen or 0) < 12
	end

	if flag2 then
		return "Listen to the bell"
	end
	EquipHiddenWeapon("Melee")
	SecretFire(HiddenModules.RegisterAttack, 0.3)
	SecretFire(HiddenModules.RegisterHit, goldenBell)
	task.wait(1)
	return "Ring the Golden Bell"
end)

local v9 = CreateBossQuest("Underwater City", "Pearl of the Deep", "Underwater City", { "Fishman Lord" }, function(arg)
	if not HiddenEvent.clamListener then
		HiddenEvent.clamListener = ListenHiddenMoment("Pearl of the Deep", function(arg2, arg3)
			if arg2 == "ClamRespawned" and HiddenEvent.openedClams then
				HiddenEvent.openedClams[arg3] = nil
			elseif arg2 == "SetActive" or arg2 == "Loaded" then
				HiddenEvent.openedClams = {}
			end
		end)
	end

	HiddenEvent.openedClams = HiddenEvent.openedClams or {}
	if os.date("!*t").min >= 45 then
		return "Saving the clams for the XX:00 Fishman Lord window", true
	end
	local position = localPlayer.Character:GetPivot().Position

	for _, child in ipairs(workspace.Enemies:GetChildren()) do
		if IsHiddenTarget(child) and string.find(child.Name, "Mimic") and (child:GetPivot().Position - position).Magnitude < 300 then
			KillHiddenEnemy(child)
			return "Defeat the mimic clam"
		end
	end

	local v9 = nil
	local v10 = nil

	for _, v11 in ipairs(game:GetService("CollectionService"):GetTagged("PearlClam")) do
		local isBasePart = v11:IsA("BasePart") and v11 or v11:FindFirstChildWhichIsA("BasePart", true)

		if isBasePart and v11:IsDescendantOf(workspace) and not HiddenEvent.openedClams[v11] then
			local v12 = localPlayer:DistanceFromCharacter(isBasePart.Position)

			if not v9 or v12 < v9 then
				v9 = v12
				v10 = v11
			end
		end
	end

	if not v10 then
		local v11 = FindHiddenBoss({ "Fishman Lord" }, position)
		if v11 then
			KillHiddenEnemy(v11)
			return "Defeat Fishman Lord while the clams refill"
		end
		return "Waiting for the clams to reappear", true
	end

	if HiddenSettle((v10:IsA("BasePart") and v10 or v10:FindFirstChildWhichIsA("BasePart", true)).CFrame * Vector3.new(0, 0, -3.5) + Vector3.new(0, 2, 0), 9) then
		local response = SecretInvoke(arg, "OpenClam", v10)
		HiddenEvent.openedClams[v10] = tick()
		HiddenEvent.arrived = nil

		if response == "Black" then
			task.wait(1.5)

			for i_ = 1, 5 do
				if SecretInvoke(arg, "ClaimPearl") == true then
					HiddenEvent.awakened["Pearl of the Deep"] = tick()
					HiddenNotify("Found the black pearl, the Fishman Lord awakens", nil, "found")
					break
				else
					task.wait(1)
				end
			end
		end
	end

	return "Search the clams for the black pearl"
end)

local v10 = CreateBossQuest("Pirate Village", "Chef's Kiss", "Pirate Village", { "Chef" }, RunChefsKiss, RunChefsKiss)

local Prison = CreateBossQuest("Prison", "Lever Jailbreak", "Prison", { "Warden" }, function(arg)
	local bonusMomentLocations = workspace.Map.Prison:FindFirstChild("BonusMoment_Locations", true)
	bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("Levers")
	if not bonusMomentLocations then
		return
	end
	local tbl10 = {}

	for _, child in ipairs(bonusMomentLocations:GetChildren()) do
		local lever = child:FindFirstChild("Lever")

		if lever then
			table.insert(tbl10, lever)
		end
	end

	table.sort(tbl10, function(arg2, arg3)
		if math.abs(arg2.Position.X - arg3.Position.X) <= 0.001 then
			return arg2.Position.Z < arg3.Position.Z
		end
		return arg2.Position.X < arg3.Position.X
	end)

	local leverPuzzle = HiddenEvent.leverPuzzle or { known = {}, pulled = 0, wrong = {} }
	HiddenEvent.leverPuzzle = leverPuzzle
	local v11

	if leverPuzzle.pulled < #leverPuzzle.known then
		v11 = leverPuzzle.known[leverPuzzle.pulled + 1]
	else
		local tbl11 = { 2, 3, 4, 1 }

		for i_ = 1, #tbl10 do
			if not table.find(tbl11, i_) then
				table.insert(tbl11, i_)
			end
		end

		v11 = tbl11[#leverPuzzle.known + 1]
		local flag = v11 and v11 <= #tbl10 and not table.find(leverPuzzle.known, v11) and not leverPuzzle.wrong[#leverPuzzle.known + 1 .. ":" .. v11]
		local v12 = nil

		if not flag then
			v11 = v12
		end

		for _, v13 in ipairs(tbl11) do
			if not v11 then
				if v13 <= #tbl10 and not table.find(leverPuzzle.known, v13) and not leverPuzzle.wrong[#leverPuzzle.known + 1 .. ":" .. v13] then
					v11 = v13
				end

				continue
			end

			break
		end
	end

	if not v11 then
		HiddenEvent.leverPuzzle = nil
		return
	end
	local vector = Vector3.zero

	for _, v12 in ipairs(tbl10) do
		vector += v12.Position / #tbl10
	end

	HiddenEvent.stallGrace = tick() + 5

	if HiddenSettle(vector + Vector3.new(0, 3, 8), 12) then
		local response = SecretInvoke(arg, "Pull", v11)
		local result = type(response) == "table" and response.Result or response

		if result == "Accepted" then
			if leverPuzzle.pulled == #leverPuzzle.known then
				table.insert(leverPuzzle.known, v11)
			end

			leverPuzzle.pulled = leverPuzzle.pulled + 1
		elseif result == "Solved" then
			HiddenEvent.leverPuzzle = nil
		elseif result == "Reset" then
			if leverPuzzle.pulled == #leverPuzzle.known then
				leverPuzzle.wrong[#leverPuzzle.known + 1 .. ":" .. v11] = true
			end

			leverPuzzle.pulled = 0
		end

		task.wait(0.4)
	end

	return "Solve the lever puzzle (" .. #leverPuzzle.known .. "/" .. #tbl10 .. ")"
end)

tbl9[1] = Jungle
tbl9[2] = v6
tbl9[3] = v7
tbl9[4] = Fountain
tbl9[5] = v8
tbl9[6] = SkyArea2
tbl9[7] = SkyArea22
tbl9[8] = v9
tbl9[9] = v10
tbl9[10] = Prison

tbl9[11] = {
	Island = "Prison",
	Name = "Escape from Alcatraz",
	Run = function(arg)
		local prisoners = arg.MiscData and arg.MiscData.Prisoners
		prisoners = type(prisoners) == "table" and prisoners or {}
		local prisonerKey = HiddenEvent.prisonerKey
		local v11 = prisonerKey and prisoners[prisonerKey]

		if not v11 or typeof(v11.Model) ~= "Instance" or not v11.Model.Parent then
			local v12 = nil
			prisonerKey = nil
			v11 = nil

			for k, prisoner in pairs(prisoners) do
				local model = prisoner.Model

				if typeof(model) == "Instance" and model.Parent then
					local v13 = localPlayer:DistanceFromCharacter(model:GetPivot().Position)

					if not v12 or v13 < v12 then
						v12 = v13
						prisonerKey = k
						v11 = prisoner
					end
				end
			end

			HiddenEvent.prisonerKey = prisonerKey
		end

		if not v11 then
			return "Waiting for prisoners to escape", true
		end
		local model = v11.Model
		local flag = HiddenEvent.provoked == model

		if flag then
			flag = tick() - (HiddenEvent.provokedAt or 0) > 25
		end

		if flag then
			HiddenEvent.provoked = nil
		end

		if HiddenEvent.provoked ~= model then
			local n = model:GetPivot() * CFrame.new(0, 1.5, 6)

			if localPlayer:DistanceFromCharacter(model:GetPivot().Position) > 12 then
				HiddenMove(n)
			else
				HiddenHold(n)
				HiddenEvent.provokeTry = HiddenEvent.provokeTry or {}

				if tick() - (HiddenEvent.provokeTry[prisonerKey] or 0) > 1.5 then
					HiddenEvent.provokeTry[prisonerKey] = tick()
					SecretInvoke(arg, "Provoke", prisonerKey)
					local v12 = HiddenEvent
					local v13 = HiddenEvent
					local now = tick()
					v12.provoked = model
					v13.provokedAt = now
				end
			end

			return "Confront the escaping prisoner (" .. tostring(prisonerKey) .. ")"
		end

		HiddenEvent.stallGrace = tick() + 5
		local humanoidRootPart = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart

		if humanoidRootPart then
			HitHiddenPart(humanoidRootPart)

			if model:FindFirstChildOfClass("Humanoid") then
				SizePart(model)
				pcall(BringMob, model)
				UsedualFlock()
				local cFrame = humanoidRootPart.CFrame
				getgenv().AimPos = cFrame
				HiddenMove(GetHiddenFarmCFrame(model))
				getgenv().ClickM1(model, true)
			end
		end

		return "Catch the prisoner (" .. tostring(prisonerKey) .. ")"
	end,
}

tbl9[12] = {
	Island = "Prison",
	Name = "Don Megalo",
	Run = function(arg)
		local v11 = GetHiddenState("Don Megalo", function(arg2, arg3, stage)
			if arg3 == "Stage" then
				arg2.stage = stage
			elseif arg3 == "GateUnlocked" then
				arg2.gateOpen = true
			end
		end)

		if tick() - (v11.initialized or 0) > 30 then
			v11.initialized = tick()
			SecretFire(arg, "Init")
			task.wait(1)
		end

		local v12 = FindHiddenEnemyMatch({ "Megalo Guard", "Bouncer" }, Vector3.new(5277, 5, 743), 900)
		if v12 then
			KillHiddenEnemy(v12)
			return "Defeat " .. v12.Name
		end
		local SharkCape = GetPrisonLocation("SharkCape")

		if SharkCape and v11.gateOpen then
			if HiddenSettle(SharkCape + Vector3.new(0, 1.5, 3), 8) then
				SecretFire(arg, "BouncerReady")
				local v13 = FindHiddenPromptNear({ workspace.Map.Prison, workspace._WorldOrigin }, SharkCape, 25)

				if v13 then
					HoldHiddenPrompt(v13)
				end

				if SecretInvoke(arg, "TakeCape") == true then
					SecretInvoke(arg, "ClaimCape")
					HiddenEvent.checked = 0
				end

				task.wait(1)
			end

			return "Hold to steal Don Megalo's coat"
		end

		local MegaloGate = GetPrisonLocation("MegaloGate")

		if MegaloGate and not v11.gateOpen then
			local Key = GetPrisonLocation("Key")

			if Key and not v11.hasKey then
				if HiddenSettle(Key + Vector3.new(0, 3, 3), 8) then
					v11.hasKey = SecretInvoke(arg, "TakeKey") == true
					task.wait(1)
				end

				return "Find the cell key"
			end

			if HiddenSettle(MegaloGate + Vector3.new(0, 3, 4), 8) then
				v11.gateOpen = SecretInvoke(arg, "Unlock") == true
				task.wait(1)
			end

			return "Unlock the tower gate"
		end

		return "Waiting for Don Megalo's tower", true
	end,
}

tbl9[13] = {
	Island = "Magma Village",
	Name = "Magma Ore Extraction",
	RetryDelay = 600,
	NoMoment = function()
		return RunMagmaOreCave()
	end,
	Run = function(arg)
		local v11 = RunMagmaOreCave()
		if v11 then
			return v11
		end
		local magmaOreExtraction = HiddenEvent.announced and HiddenEvent.announced["Magma Ore Extraction"]
		local flag = not arg.Active

		if flag then
			flag = not (magmaOreExtraction and tick() - magmaOreExtraction < 900)
		end

		if flag then
			return "Waiting for the drilling at Magma Village", true
		end
		local backArea = workspace.Map.Magma:FindFirstChild("BackArea")
		backArea = backArea and backArea:FindFirstChild("Elevator")
		backArea = backArea and backArea:FindFirstChild("Part")
		if not backArea then
			return "Waiting for the drilling at Magma Village", true
		end
		local humanoidRootPart = localPlayer.Character.HumanoidRootPart

		if HiddenGoTo(backArea.Position + Vector3.new(0, 4, 0), 6) then
			HiddenHold(CFrame.new(backArea.Position + Vector3.new(0, 4, 0)))
			pcall(firetouchinterest, humanoidRootPart, backArea, 0)
			task.wait(0.2)
			pcall(firetouchinterest, humanoidRootPart, backArea, 1)
			task.wait(3)
		end

		return "Take the mine elevator"
	end,
}

tbl9[14] = {
	Island = "Frozen Village",
	Name = "Snowman",
	Run = function(arg)
		return BuildHiddenSnowman(arg)
	end,
}

tbl9[15] = {
	Island = "Marine Fortress",
	Name = "Battle Plans",
	RetryDelay = 300,
	Run = function(arg)
		ListenHiddenRaidChat()

		local v11 = GetHiddenState("Battle Plans", function(arg2, arg3)
			if arg3 == "RaidStart" then
				arg2.raid = tick()
				arg2.failed = nil
			elseif arg3 == "Failed" then
				arg2.raid = nil
				arg2.failed = tick()
			end
		end)

		local position = workspace.Map.MarineBase:GetPivot().Position
		local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
		bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("PirateShip_Spawn")
		bonusMomentLocations = bonusMomentLocations and bonusMomentLocations.Position or position
		local v12 = ListHiddenRaidShips(bonusMomentLocations)
		local battlePlans = (HiddenEvent.announced or {})["Battle Plans"]
		local raidWarn = HiddenEvent.raidWarn

		if raidWarn then
			local raidWarn2 = HiddenEvent.raidWarn
			raidWarn = tick() - raidWarn2 < 900
		end

		raidWarn = raidWarn or battlePlans and tick() - battlePlans < 900
		local raid = v11.raid

		if raid then
			local raid2 = v11.raid
			raid = tick() - raid2 < 900
		end

		if not arg.Active and not raid and not raidWarn and #v12 == 0 then
			LeaveHiddenCannon()
			return "Waiting for pirates to raid the Marine Fortress", true
		end
		HiddenEvent.stallGrace = tick() + 60
		local v13 = v12[1]

		if v13 and v13.model.Parent then
			local model = v13.model
			if not AimHiddenCannon(v13.pos) then
				return "Boarding the fortress cannon"
			end

			if ShootHiddenCannon(v13.pos) then
				return "Shelling " .. model.Name .. " (" .. #v12 .. " ships left)"
			end
			return "Aiming the cannon at " .. model.Name
		end

		if AimHiddenCannon(bonusMomentLocations + Vector3.new(0, 20, 0)) then
			return "Manning the cannon, waiting for the pirate fleet"
		end
		return "Go to the fortress cannon"
	end,
}

tbl9[16] = {
	Island = "Colosseum",
	Name = "Crowd Favorite",
	RetryDelay = 600,
	Run = function()
		local v11 = GetHiddenState("Crowd Favorite", function(arg, arg2, target, fill)
			if arg2 == "ShowTarget" then
				arg.target = target
			elseif arg2 == "Hit" then
				arg.fill = fill
			elseif arg2 == "SetActive" then
				arg.active = target == true
			end
		end)

		local target = v11.target or workspace:FindFirstChild("Ring")
		local v12 = ipairs
		local descendants = target and target.Parent and target:GetDescendants() or {}
		local v13 = nil

		for _, descendant in v12(descendants) do
			if descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") then
				v13 = descendant
				break
			else
				v13 = nil
			end
		end

		if not v13 then
			return "Waiting for a Colosseum target", true
		end
		HitHiddenPart(v13)
		if v11.active then
			return "Crowd show: " .. math.floor((tonumber(v11.fill) or 0) * 100) .. "%"
		end
		return "Hit the ring to start the show"
	end,
}

tbl9[17] = {
	Island = "SkyArea2",
	Name = "Temple Intel",
	Run = function(arg)
		return RunHiddenTempleIntel(arg)
	end,
}

tbl9[18] = {
	Island = "Pirate Village",
	Name = "Tavern Brawl",
	RetryDelay = 600,
	Run = function(arg)
		local v11 = GetHiddenState("Tavern Brawl", function(arg2, arg3, arg4)
			if arg3 == "SetAvailable" then
				arg2.available = arg4 == true
			elseif arg3 == "BreachStart" then
				arg2.stage = "breach"
			elseif arg3 == "DoorsBurst" then
				arg2.stage = "inside"
			elseif arg3 == "FightStart" then
				arg2.stage = "fight"
			elseif arg3 == "GangUpStart" then
				arg2.stage = "gang"
			elseif arg3 == "BrawlersDefeated" then
				arg2.stage = "defeated"
			elseif arg3 == "ResetProgress" then
				arg2.stage = nil
				arg2.sent = {}
			end
		end)

		local tavernNEW = workspace.Map.Pirate:FindFirstChild("TavernNEW", true)
		tavernNEW = tavernNEW and tavernNEW:FindFirstChild("TavernDoor", true)
		local position = tavernNEW and tavernNEW:GetPivot().Position or Vector3.new(-1121, 14, 4121)

		if v11.stage == "defeated" then
			local tavernOwner = workspace.Terrain:FindFirstChild("Tavern Owner")

			if HiddenSettle(tavernOwner and (tavernOwner:GetPivot() * CFrame.new(0, 0, -4)).Position or position, 6) then
				SecretFire(arg, "ClaimReward")
				SecretFire(arg, "ExitTavern")
				HiddenEvent.checked = 0
				task.wait(1.5)
			end

			return "Take the brew from the Bartender"
		end

		v11.sent = v11.sent or {}

		if v11.stage and not v11.sent[v11.stage] then
			v11.sent[v11.stage] = true

			if v11.stage == "gang" then
				SecretFire(arg, "BeginGangUp")
			elseif v11.stage == "fight" or v11.stage == "inside" then
				SecretFire(arg, "BeginFight")
			elseif v11.stage == "breach" then
				SecretFire(arg, "TakeBreachSpot")
				task.wait(0.6)
				SecretFire(arg, "DoorsKicked")
			end

			task.wait(1)
			return "Start the tavern brawl (" .. v11.stage .. ")"
		end

		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 120 and string.find(child.Name, "Tavern") then
				KillHiddenEnemy(child)
				return "Beat up the tavern punks"
			end
		end

		if v11.stage == "gang" or v11.stage == "fight" or v11.stage == "inside" or v11.stage == "breach" then
			if tick() - (v11.resent or 0) > 15 then
				v11.resent = tick()
				v11.sent[v11.stage] = nil
			end

			return "Waiting for the brawlers"
		end

		if not v11.available and not arg.Active then
			return "Waiting for the tavern brawl (strange winds)", true
		end

		if HiddenSettle(position + Vector3.new(0, 3, 6), 10) then
			SecretFire(arg, "Breach")
			task.wait(2)
		end

		return "Breach the shaking tavern door"
	end,
}

tbl9[19] = {
	Island = "Fountain",
	Name = "Sewer Gangs",
	RetryDelay = 600,
	Precheck = function()
		local clockTime = game:GetService("Lighting").ClockTime
		if clockTime >= 18 or clockTime < 6 then
			return true
		end
		return false, "waiting for night time"
	end,
	Run = function(arg)
		local v11 = GetHiddenState("Sewer Gangs", function(arg2, arg3, arg4)
			if arg3 == "TreasureReady" and typeof(arg4) == "CFrame" then
				arg2.chest = arg4.Position
			end
		end)

		if v11.chest then
			if HiddenSettle(v11.chest + Vector3.new(0, 3, 0), 5) then
				if SecretInvoke(arg, "ClaimTreasure") == true then
					v11.chest = nil
					HiddenEvent.checked = 0
				end

				task.wait(1)
			end

			return "Claim the gang's treasure"
		end

		local sewerSystem = workspace.Map:FindFirstChild("SewerSystem")

		if sewerSystem and (localPlayer:GetAttribute("CurrentLocation") == "Sewers" or localPlayer.Character:GetPivot().Position.Y < -300) then
			local position = localPlayer.Character:GetPivot().Position

			for _, child in ipairs(workspace.Enemies:GetChildren()) do
				if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 700 then
					KillHiddenEnemy(child)
					return "Fight Megalo's sewer gang"
				end
			end

			if HitHiddenTriggers({ sewerSystem:FindFirstChild("BreakableWalls", true) }) then
				return "Break through the sewer walls"
			end
			local sewerEnemyRooms = sewerSystem:FindFirstChild("SewerEnemyRooms", true)
			HiddenEvent.sewerRoom = (HiddenEvent.sewerRoom or 0) % math.max(#(sewerEnemyRooms and sewerEnemyRooms:GetChildren() or {}), 1) + 1
			local v12

			if sewerEnemyRooms then
				local sewerRoom = HiddenEvent.sewerRoom
				v12 = sewerEnemyRooms:GetChildren()[sewerRoom]
			else
				v12 = sewerEnemyRooms
			end

			if v12 then
				HiddenGoTo(v12:GetPivot().Position + Vector3.new(0, 5, 0), 20)
				task.wait(2)
			end

			return "Search the sewers"
		end

		local cranes = workspace.Map.Fountain:FindFirstChild("Cranes")
		local sewerEntrancePrompt = cranes and cranes:FindFirstChild("SewerEntrancePrompt", true)
		cranes = cranes and cranes:FindFirstChild("CraneBonus")
		local sewerEntrance = workspace.Map.Fountain:FindFirstChild("SewerEntrance")

		if cranes and sewerEntrance and cranes:GetAttribute("SewerEntranceLifted") then
			HiddenMove(CFrame.new(sewerEntrance.Position + Vector3.new(0, 1, 0)))
			local humanoidRootPart = localPlayer.Character.HumanoidRootPart

			pcall(function()
				firetouchinterest(humanoidRootPart, sewerEntrance, 0)
				firetouchinterest(humanoidRootPart, sewerEntrance, 1)
			end)

			task.wait(8)
			return "Drop into the sewer entrance"
		end

		if sewerEntrancePrompt and sewerEntrancePrompt.Enabled then
			if HiddenSettle(sewerEntrancePrompt.Parent.WorldPosition + Vector3.new(0, 3, 0), 6) then
				HoldHiddenPrompt(sewerEntrancePrompt)
				local now = tick()

				repeat
					task.wait(0.3)
				until cranes and cranes:GetAttribute("SewerEntranceLifted") or tick() - now > 5

				task.wait(2.6)
			end

			return "Lift the crane over the sewer"
		end

		return "The sewers only open at night", true
	end,
}

tbl9[20] = {
	Island = "Jungle",
	Name = "The Thieving Monkey",
	RetryDelay = 600,
	Run = function(arg)
		local v11 = GetHiddenState("The Thieving Monkey", function(arg2, arg3, footprints, arg4)
			if arg3 == "Footprints" then
				footprints = type(footprints) == "table" and footprints or nil
				arg2.footprints = footprints
			elseif arg3 == "HatState" then
				arg2.ownsHat = footprints == true

				if arg2.ownsHat then
					arg2.pickup = nil
				end
			elseif arg3 == "HatDropped" then
				local position = typeof(footprints) == "CFrame" and footprints.Position
				local flag

				if position then
					flag = position
				else
					flag = typeof(footprints) == "Vector3" and footprints
				end

				arg2.pickup = flag or typeof(arg4) == "CFrame" and arg4.Position or typeof(arg4) == "Vector3" and arg4 or nil
				arg2.dropped = tick()
			elseif arg3 == "ClearHatPickup" then
				arg2.pickup = nil
			elseif arg3 == "MonkeyFalling" then
				arg2.monkey = typeof(footprints) == "Instance" and footprints or arg2.monkey
				arg2.landed = tick()
			elseif arg3 == "MonkeyLanded" then
				arg2.landed = tick()
			elseif arg3 == "MonkeyRetreat" or arg3 == "MonkeyDefeated" then
				arg2.landed = nil
			end
		end)

		local flag = not v11.landed and not v11.pickup

		if flag then
			flag = tick() - (v11.initialized or 0) > 30
		end

		if flag then
			v11.initialized = tick()
			SecretFire(arg, "Initialize")
			task.wait(1)
		end

		if v11.ownsHat or localPlayer.Backpack:FindFirstChild("Adventurer's Hat") or localPlayer.Character:FindFirstChild("Adventurer's Hat") then
			v11.pickup = nil

			if HiddenSettle((GetNpcPosition("Adventurer") or Vector3.new(-1680, 48, 175)) + Vector3.new(0, 1.5, 4), 8) then
				SecretFire(arg, "ReturnHat")
				task.wait(1)

				if not arg.Completed then
					pcall(TalkHiddenNpc, "Adventurer", { "Return the hat", "You're welcome." })
				end

				HiddenEvent.checked = 0
				task.wait(1.5)
			end

			return "Return the hat to the Adventurer"
		end

		local adventurerSHat = workspace._WorldOrigin:FindFirstChild("Adventurer's Hat")
		local handle = adventurerSHat and adventurerSHat:FindFirstChild("Handle")

		if handle then
			v11.pickup = v11.pickup or handle.Position
		end

		if v11.pickup then
			local position = handle and handle.Position or v11.pickup

			if HiddenGoTo(position + Vector3.new(0, 2, 0), 8) then
				HiddenHold(CFrame.new(position + Vector3.new(0, 2, 0)))
				handle = handle and handle:FindFirstChildOfClass("ProximityPrompt")

				if handle and handle.Enabled then
					pcall(fireproximityprompt, handle)
				else
					SecretFire(arg, "ClaimHat")
				end

				task.wait(1)
			end

			local flag2 = not adventurerSHat

			if flag2 then
				flag2 = tick() - (v11.dropped or 0) > 20
			end

			if flag2 then
				v11.pickup = nil
			end

			return "Pick up the Adventurer's Hat"
		end

		local v12 = nil

		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			local flag2 = child.Name == "Monkey"

			if flag2 then
				local name_ = localPlayer.Name
				flag2 = child:GetAttribute("LocalEnemy") == name_
			end

			if flag2 then
				v12 = child
				break
			else
				v12 = nil
			end
		end

		local humanoidRootPart = v12 and v12:FindFirstChild("HumanoidRootPart")

		if humanoidRootPart and v11.landed then
			HiddenEvent.stallGrace = tick() + 5

			if HiddenGoTo(humanoidRootPart.Position + Vector3.new(0, 2, 4), 12) then
				HiddenHold(humanoidRootPart.CFrame * CFrame.new(0, 2, 4))
				EquipHiddenWeapon("Melee")

				if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
					HiddenEvent.lastHit = os.clock()
					SecretFire(HiddenModules.RegisterAttack, 0.3)
					SecretFire(HiddenModules.RegisterHit, humanoidRootPart, { { v12, humanoidRootPart } })
				end
			end

			return "Catch the thieving monkey"
		end

		if not v11.footprints then
			return "Waiting for the monkey to steal the hat", true
		end
		local vector = Vector3.zero
		local n = 0

		for _, footprint in pairs(v11.footprints) do
			if typeof(footprint) == "CFrame" then
				vector += footprint.Position
				n += 1
			end
		end

		local position = n > 0 and vector / n or localPlayer.Character:GetPivot().Position
		local v13 = nil
		local v14 = nil

		for _, v15 in ipairs(game:GetService("CollectionService"):GetTagged("ValidMonkeyTree")) do
			local magnitude = (v15:GetPivot().Position - position).Magnitude

			if not v13 or magnitude < v13 then
				v13 = magnitude
				v14 = v15
			end
		end

		local v15 = ipairs
		local descendants = v14 and v14:GetDescendants() or {}
		local v16 = nil

		for _, descendant in v15(descendants) do
			if descendant.Name == "Leaves" and descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") then
				if not v16 or (descendant.Position - position).Magnitude < (v16.Position - position).Magnitude then
					v16 = descendant
				end
			end
		end

		if v16 then
			if HiddenGoTo(v16.Position + Vector3.new(0, 0, 6), 10) then
				HiddenHold(CFrame.new(v16.Position + Vector3.new(0, 0, 6)))
				HitHiddenPart(v16)
			end

			return "Follow the footprints and shake the tree"
		end

		if v14 and HitHiddenTriggers({ v14 }) then
			return "Follow the footprints and shake the tree"
		end
		return "Follow the monkey footprints", true
	end,
}

tbl9[21] = {
	Island = "Underwater City",
	Name = "Fishman Karate",
	Run = function(arg)
		if SecretInvoke(arg, "Initialize") == true then
			SecretInvoke(arg, "Complete")
			HiddenEvent.checked = 0
			task.wait(2)
			return "Bend the light for the Water Kung Fu Teacher"
		end

		return "Waiting for the sealed door", true
	end,
}

tbl9[22] = {
	Island = "Underwater City",
	Name = "Beyond the Bubble",
	Run = function(arg)
		local v11 = FindHiddenEnemy({ "Evil Wraith" }, Vector3.new(61696, 532, -1420), 400)
		if v11 then
			KillHiddenEnemy(v11)
			return "Clear the evil from the cavern"
		end
		local v12 = game:GetService("CollectionService"):GetTagged("CursedChest")[1]

		if v12 then
			local isBasePart = v12:IsA("BasePart") and v12 or v12:FindFirstChildWhichIsA("BasePart", true)

			if isBasePart and HiddenSettle(isBasePart.Position + Vector3.new(0, 3, 0), 9) then
				SecretInvoke(arg, "OpenChest")
				HiddenEvent.checked = 0
				task.wait(2)
			end

			return "Open the cursed chest"
		end

		HiddenGoTo(Vector3.new(61696, 532, -1420), 30)
		return "Ride the bubble to the cavern", localPlayer:DistanceFromCharacter(Vector3.new(61696, 532, -1420)) < 40
	end,
}

tbl9[23] = {
	Island = "Magma Village",
	Name = "Evil Slimes",
	Run = function()
		local bonusMomentLocations = workspace.Map.Magma:FindFirstChild("BonusMoment_Locations")
		bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("SlimeGeyser")
		if not bonusMomentLocations then
			return "Waiting for the slime geyser", true
		end
		local position = bonusMomentLocations:GetPivot().Position
		local v11 = nil

		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if string.find(child.Name, "Slime") and IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 400 then
				v11 = child
				break
			else
				v11 = nil
			end
		end

		if v11 then
			KillHiddenEnemy(v11)
			return "Defeat the Evil Slimes"
		end
		local tbl10 = {}

		for _, descendant in ipairs(bonusMomentLocations:GetDescendants()) do
			if descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") then
				table.insert(tbl10, descendant)
			end
		end

		if #tbl10 == 0 then
			return "Waiting for the slime geyser", true
		end

		table.sort(tbl10, function(arg, arg2)
			return localPlayer:DistanceFromCharacter(arg.Position) < localPlayer:DistanceFromCharacter(arg2.Position)
		end)

		HitHiddenPart(tbl10[1])
		return "Smash the strange geyser"
	end,
}

tbl9[24] = {
	Island = "Sky",
	Name = "Unexpected Guest",
	RetryDelay = 600,
	Run = function(arg)
		local v11 = GetHiddenState("Unexpected Guest", function(arg2, arg3)
			if arg3 == "Cleared" then
				arg2.cleared = true
			elseif arg3 == "VaultGuards" or arg3 == "ArchOpen" then
				arg2.guards = true
			elseif arg3 == "AmbushCleared" then
				arg2.ambushCleared = true
			elseif arg3 == "VaultOpened" then
				arg2.vaultOpened = true
			elseif arg3 == "DoorSealed" or arg3 == "Occupants" then
				arg2.cleared = nil
				arg2.guards = nil
				arg2.ambushCleared = nil
				arg2.vaultOpened = nil
			end
		end)

		local skyCastle = workspace.Map.Sky:FindFirstChild("SkyCastle")
		if not skyCastle or not arg.Active then
			return "Waiting for strangers at the castle", true
		end
		local skyInterior = skyCastle:FindFirstChild("SkyInterior")
		local vault = skyInterior and skyInterior:FindFirstChild("Vault")

		if v11.vaultOpened then
			local angelicVaultChest = workspace:FindFirstChild("AngelicVaultChest")
			angelicVaultChest = angelicVaultChest and angelicVaultChest:GetPivot().Position or vault and vault:GetPivot().Position

			if angelicVaultChest and HiddenSettle(angelicVaultChest + Vector3.new(0, 3, 5), 10) then
				SecretInvoke(arg, "TakeChest")
				HiddenEvent.checked = 0
				task.wait(1.5)
			end

			return "Take the vault treasure"
		end

		local position = skyCastle:GetPivot().Position

		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 350 then
				KillHiddenEnemy(child)
				return "Clear out the castle intruders"
			end
		end

		if v11.code and v11.ambushCleared and vault then
			if HiddenSettle(vault:GetPivot().Position + Vector3.new(0, 3, 6), 12) then
				SecretInvoke(arg, "VaultCodes")
				SecretInvoke(arg, "TryCode", v11.code)
				task.wait(1.5)
			end

			return "Open the Angelic Vault (" .. v11.code .. ")"
		end

		skyInterior = skyInterior and skyInterior:FindFirstChild("Letter")

		if skyInterior and not v11.code then
			if HiddenSettle(skyInterior.Position + Vector3.new(0, 3, 3), 8) then
				local response = SecretInvoke(arg, "ReadLetter")
				v11.code = type(response) == "string" and response or nil
				task.wait(1)
			end

			return "Read the crumpled letter"
		end

		if v11.code and not v11.guards then
			SecretFire(arg, "CutsceneDone")
			SecretFire(arg, "GuardsOut")
			task.wait(2)
			return "Wait for the vault guards"
		end

		local secretDoor = skyCastle:FindFirstChild("SecretDoor")

		if secretDoor and v11.cleared then
			local n = 0
			local v12 = nil

			for _, descendant in ipairs(secretDoor:GetDescendants()) do
				if descendant:IsA("BasePart") and descendant.Size.X * descendant.Size.Y * descendant.Size.Z > n then
					n = descendant.Size.X * descendant.Size.Y * descendant.Size.Z
					v12 = descendant
				end
			end

			if v12 and HiddenSettle(v12.Position + Vector3.new(0, 0, 4), 10) then
				SecretFire(arg, "BreakDoor")
				task.wait(1.5)
			end

			return "Break the secret door"
		end

		HiddenGoTo(position + Vector3.new(0, 20, 0), 60)
		return "Search the castle", true
	end,
}

tbl9[25] = {
	Island = "Sky",
	Name = "The Clown's Jewels",
	RetryDelay = 600,
	Run = function(arg)
		local v11 = GetHiddenState("The Clown's Jewels", function(arg2, arg3, arg4, arg5)
			if arg3 == "CloudStruck" then
				arg2.chest = typeof(arg5) == "CFrame" and arg5.Position or nil
				arg2.provoked = nil
				arg2.ready = nil
			elseif arg3 == "Restore" then
				arg2.chest = typeof(arg4) == "CFrame" and arg4.Position or arg2.chest
			elseif arg3 == "ChestReady" then
				arg2.ready = typeof(arg4) == "CFrame" and arg4.Position or nil
			elseif arg3 == "Reset" or arg3 == "Setup" then
				arg2.chest = nil
				arg2.ready = nil
				arg2.provoked = nil
			end
		end)

		if v11.ready then
			if HiddenGoTo(v11.ready + Vector3.new(0, 3, 0), 4) then
				SecretFire(arg, "Collect")
				v11.ready = nil
				HiddenEvent.checked = 0
				task.wait(1)
			end

			return "Collect the Skylands treasure"
		end

		for _, v12 in ipairs(game:GetService("CollectionService"):GetTagged("ClownJewelsGuard")) do
			local name_ = localPlayer.Name
			if v12:GetAttribute("LocalEnemy") == name_ and IsHiddenTarget(v12) then
				KillHiddenEnemy(v12)
				return "Defeat the Sky Bandits"
			end
		end

		if v11.chest and localPlayer:DistanceFromCharacter(v11.chest) <= 25 then
			if workspace:FindFirstChild("ClownJewelsLockedChest") or workspace:FindFirstChild("ClownJewelsChest") then
				v11.missing = nil
			else
				v11.missing = v11.missing or tick()
				local missing = v11.missing

				if tick() - missing > 8 then
					v11.chest = nil
					v11.missing = nil
					v11.provoked = nil
				end
			end
		end

		if v11.chest then
			local flag = HiddenSettle(v11.chest + Vector3.new(0, 3, 6), 12)

			if flag then
				flag = tick() - (v11.provoked or 0) > 15
			end

			if flag then
				v11.provoked = tick()
				SecretFire(arg, "Provoke")
				task.wait(1)
				SecretFire(arg, "BeginFight")
			end

			return "Claim the chained chest"
		end

		if not arg.Active then
			return "The treasure clouds are quiet", true
		end
		local persistentParts = workspace._WorldOrigin:FindFirstChild("PersistentParts")
		local v12 = FindTaggedPartIn(persistentParts and persistentParts:FindFirstChild("ClownJewelsClouds"))
		if v12 then
			HitHiddenPart(v12)
			return "Break the treasure cloud"
		end
		return "Waiting for the treasure cloud", true
	end,
}

tbl9[26] = {
	Island = "Sky",
	Name = "Electric Fighting Teacher",
	Run = function()
		local v11 = GetChargedClouds()
		local electro = HiddenEvent.electro
		local flag = not electro
		local flag2

		if flag then
			flag2 = flag
		else
			local time_ = electro.time
			flag2 = tick() - time_ > 5
		end

		if flag2 then
			electro = { time = tick(), state = SecretInvoke(CommF, "ElectroQuestState") }
			HiddenEvent.electro = electro
		end

		local vector = GetNpcPosition("Mad Scientist") or Vector3.new(-4628.9, 12, -355.7)

		if electro.state == 4 then
			if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
				if SecretInvoke(CommF, "DeliverLightningBolt") ~= 1 then
					SecretInvoke(CommF, "BuyElectro")
				end

				HiddenEvent.electro = nil
				HiddenEvent.checked = 0
				task.wait(1.5)
			end

			return "Bring the Lightning Bolt to the Mad Scientist"
		end

		if electro.state ~= 1 and electro.state ~= 2 then
			if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
				SecretInvoke(CommF, "AcceptElectroQuest")
				HiddenEvent.electro = nil
				task.wait(1)
			end

			return "Ask the Mad Scientist about Electric"
		end

		for k, v12 in pairs(v11) do
			local M1HitRegistry = nil

			for _, v13 in ipairs(v12) do
				if v13.Parent and v13:HasTag("M1HitRegistry") then
					M1HitRegistry = v13
					break
				else
					M1HitRegistry = nil
				end
			end

			M1HitRegistry = M1HitRegistry or k.Parent and k:HasTag("M1HitRegistry") and k

			if M1HitRegistry then
				HitHiddenPart(M1HitRegistry)
				HiddenEvent.electro.time = tick() - 4
				return "Strike the charged storm cloud"
			end

			v11[k] = nil
		end

		HiddenGoTo(Vector3.new(-5025, 820, -640), 200)
		return "Look for a charged storm cloud", true
	end,
}

tbl9[27] = {
	Island = "Fountain",
	Name = "Fountain Pipe Repair",
	Run = function(arg)
		local fountainPipeRepairState = arg.MiscData._fountainPipeRepairState
		local fountainPipeNodes = workspace._WorldOrigin:FindFirstChild("FountainPipeNodes")
		if not fountainPipeRepairState or not fountainPipeNodes or not fountainPipeRepairState.pipes then
			return "Waiting for the fountain pipes", true
		end

		if not fountainPipeRepairState.fullyRepaired then
			for _, child in ipairs(fountainPipeNodes:GetChildren()) do
				local attribute = child:GetAttribute("FountainPipeRepairId")
				local v11 = attribute and fountainPipeRepairState.pipes[attribute]
				if v11 and v11.currentSteps ~= 0 then
					HitHiddenPart(child)
					return "Rotate " .. attribute .. " (" .. fountainPipeRepairState.repairedCount .. "/" .. fountainPipeRepairState.totalPipes .. ")"
				end
			end

			return "Waiting for the water to flow", true
		end

		local boat = fountainPipeRepairState.boat
		boat = boat and boat:FindFirstChild("FakeVehicleSeat")

		if boat and HiddenSettle(boat.Position + Vector3.new(0, 3, 0), 5) then
			SecretInvoke(arg, "TurnIn")
			HiddenEvent.checked = 0
			task.wait(3)
		end

		return "Launch the stuck ship"
	end,
}

tbl9[28] = {
	Island = "Colosseum",
	Name = "King's Apprentice",
	Run = function(arg)
		local vector = GetNpcPosition("Colosseum Emperor") or Vector3.new(-1846.5, 90, -3333.6)
		local kingSApprentice = workspace:FindFirstChild("King's Apprentice")

		if arg.Progress == 1 then
			if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
				SecretFire(arg, "Report")
				task.wait(1.5)
				HiddenEvent.checked = 0
			end

			return "Report to the Emperor"
		end

		local v11 = kingSApprentice and FindHiddenEnemy({ "Gladiator", "Upgraded Gladiator", "Supreme Gladiator" }, kingSApprentice.StartMatchHitbox.Position, 250)
		if v11 then
			KillHiddenEnemy(v11)
			return "Defeat the gladiator waves"
		end

		if not arg.Active then
			if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
				SecretFire(arg, "Interact")
				task.wait(1.5)
			end

			return "Accept the Emperor's challenge"
		end

		if kingSApprentice and HiddenSettle(kingSApprentice.StartMatchHitbox.Position + Vector3.new(0, 3, 0), 6) then
			if tick() - (HiddenEvent.matchStarted or 0) > 20 then
				HiddenEvent.matchStarted = tick()
				SecretFire(arg, "StartMatch")
			end
		end

		return "Step into the arena"
	end,
}

tbl9[29] = {
	Island = "Colosseum",
	Name = "Legendary Creator Statues",
	RetryDelay = 1800,
	Precheck = function()
		if not GetHiddenFruitM1() then
			local v11, v12 = EnsureHiddenFruit("Legendary Creator Statues")
			if not v11 then
				NotifyHiddenFruitM1("Legendary Creator Statues")
				return false, v12 or "needs an eaten Blox Fruit with M1 for the Fruit statue"
			end
		end

		return true
	end,
	Run = function()
		local podiumModels = workspace.Map.Colosseum:FindFirstChild("PodiumModels")
		if not podiumModels then
			return "Waiting for the statues", true
		end

		local v11 = GetHiddenState("Legendary Creator Statues", function(arg, arg2, arg3)
			if typeof(arg3) == "Instance" then
				arg3 = arg3.Name
			end

			if arg2 == "PodiumLit" then
				arg[arg3] = true
			elseif arg2 == "PodiumHit" then
				arg.seen = arg.seen or {}
				arg.seen[arg3] = (arg.seen[arg3] or 0) + 1
			elseif arg2 == "PodiumWrong" or arg2 == "Loaded" or arg2 == "Completed" then
				for _, v11 in ipairs({ "Melee", "Sword", "Fruit", "Gun" }) do
					arg[v11] = nil
				end

				arg.seen = nil
				arg.tries = nil
			end
		end)

		for _, v12 in ipairs({ "Sword", "Fruit", "Melee", "Gun" }) do
			local podiumTouchBox = podiumModels:FindFirstChild(v12)
			podiumTouchBox = podiumTouchBox and podiumTouchBox:FindFirstChild("PodiumTouchBox")

			if podiumTouchBox and not v11[v12] then
				if localPlayer:DistanceFromCharacter(podiumTouchBox.Position) > 12 then
					HiddenMove(podiumTouchBox.CFrame * CFrame.new(0, 3, 9))
				else
					if not HiddenSettle((podiumTouchBox.CFrame * CFrame.new(0, 3, 6)).Position, 10) then
						return "Go to the " .. v12 .. " statue"
					end

					if v12 == "Fruit" then
						if not GetHiddenFruitM1() then
							EnsureHiddenFruit("the Fruit statue")
						end

						if not GetHiddenFruitM1() or not EquipHiddenWeapon("Blox Fruit") then
							NotifyHiddenFruitM1("the Fruit statue")
							HiddenEvent.skipped["Legendary Creator Statues"] = tick() + 1800
							return "Need a Blox Fruit with M1 for the Fruit statue", true
						end

						UseHiddenSkillAt(podiumTouchBox)
					elseif v12 == "Gun" then
						if not ShootHiddenGunAt(podiumTouchBox) then
							return "Getting a gun for the Gun statue"
						end
					else
						if not EquipHiddenWeapon(v12) then
							return "Need a " .. v12 .. " weapon", true
						end

						if os.clock() - (HiddenEvent.lastHit or 0) >= 0.6 then
							HiddenEvent.lastHit = os.clock()
							SecretFire(HiddenModules.RegisterAttack, 0.3)
							SecretFire(HiddenModules.RegisterHit, podiumTouchBox)
							v11.tries = v11.tries or {}
							v11.tries[v12] = (v11.tries[v12] or 0) + 1
							local flag = v11.tries[v12] >= 10

							if flag then
								flag = not (v11.seen and v11.seen[v12])
							end

							if flag then
								v11[v12] = true
							end
						end
					end
				end

				return "Power the " .. v12 .. " statue"
			end
		end

		HiddenEvent.checked = 0
		return "Waiting for the statues to answer", true
	end,
}

tbl9[30] = {
	Island = "Marine Fortress",
	Name = "Fortress Flagpole",
	Run = function(arg)
		local v11 = GetHiddenState("Fortress Flagpole", function(arg2, arg3, arg4, arg5, arg6, arg7)
			if arg3 == "Setup" then
				arg2.flag = typeof(arg4) == "CFrame" and arg4.Position or arg2.flag
				arg2.rope = typeof(arg5) == "CFrame" and arg5.Position or arg2.rope
				arg2.hasRope = arg7 == true
				arg2.time = tick()
			elseif arg3 == "Started" then
				arg2.rope = typeof(arg4) == "CFrame" and arg4.Position or arg2.rope
			elseif arg3 == "RopeTaken" then
				arg2.hasRope = true
			end
		end)

		local flag = not v11.time

		if not flag then
			local time_ = v11.time
			flag = tick() - time_ > 20
		end

		if flag then
			v11.time = tick()
			SecretFire(arg, "Init")
			task.wait(1.5)
			return "Check the flagpole"
		end

		if v11.hasRope and v11.flag then
			if HiddenSettle(v11.flag + Vector3.new(0, 3, 0), 3) then
				SetHiddenStep("Raise the flag and dodge the cannons")
				HoistHiddenFlag(arg, v11.flag + Vector3.new(0, 3, 0))
				v11.time = nil
			end

			return "Raise the flag and dodge the cannons"
		end

		if not arg.Active or not v11.rope then
			local Parlus = GetNpcPosition("Parlus")

			if Parlus and HiddenSettle(Parlus + Vector3.new(0, 1.5, 3), 8) then
				SecretFire(arg, "Start")
				task.wait(1.5)
			end

			return "Talk to Parlus"
		end

		if HiddenSettle(v11.rope + Vector3.new(0, 3, 0), 6) then
			SecretFire(arg, "TakeRope")
			task.wait(1.5)
			v11.time = nil
		end

		return "Take the hidden rope"
	end,
}

tbl9[31] = {
	Island = "Frozen Village",
	Name = "Breaking the Ice",
	Run = function()
		local iceberg = workspace:FindFirstChild("Iceberg")
		iceberg = iceberg and iceberg:FindFirstChild("IceRock")
		if not iceberg then
			return "Waiting for the frozen teacher", true
		end
		HitHiddenPart(iceberg)
		return "Break the ice around the Ability Teacher"
	end,
}

tbl9[32] = {
	Island = "Middle Town",
	Name = "Early Access",
	RetryDelay = 600,
	Run = function(arg)
		local earlyAccess = HiddenEvent.earlyAccess
		local flag = not earlyAccess

		if not flag then
			local time_ = earlyAccess.time
			flag = tick() - time_ > 8
		end

		if flag then
			earlyAccess = {
				time = tick(),
				available = SecretInvoke(arg, "IsAvailable") == true,
				stage = SecretInvoke(arg, "GetState"),
			}

			HiddenEvent.earlyAccess = earlyAccess
		end

		local n = tonumber(earlyAccess.stage) or 0

		local function fn(arg2, ...)
			if not HiddenSettle(arg2, 8) then
				return
			end

			for _, v11 in ipairs({ ... }) do
				local response, v12 = SecretInvoke(arg, v11)

				if type(v12) == "number" then
					earlyAccess.stage = v12
				end

				task.wait(0.5)
			end

			earlyAccess.time = 0
		end

		local robotmegaSuperfan = workspace.NPCs:FindFirstChild("robotmega superfan")
		robotmegaSuperfan = robotmegaSuperfan and robotmegaSuperfan:GetPivot().Position + Vector3.new(0, 1.5, 3) or Vector3.new(-1044.5, 26, 1683)

		if n == 0 then
			if not earlyAccess.available then
				return "DevBros are not visiting Middle Town now", true
			end
			fn(robotmegaSuperfan, "InteractQuestGiver", "AcceptQuest")
			return "Talk to robotmega superfan"
		end

		if n == 1 then
			local earlyAccessBonusMomentAssets = workspace._WorldOrigin:FindFirstChild("EarlyAccessBonusMomentAssets")
			earlyAccessBonusMomentAssets = earlyAccessBonusMomentAssets and earlyAccessBonusMomentAssets:FindFirstChild("KeySpot")
			fn(earlyAccessBonusMomentAssets and earlyAccessBonusMomentAssets.Position + Vector3.new(0, 3, 0) or Vector3.new(-1052, 13, 1781), "CollectKey")
			return "Find the Rear Door Key"
		end

		if n == 2 then
			fn(Vector3.new(-1091.8, 14, 1806), "InteractMansionDoor")
			return "Open the rear door"
		end

		if n == 3 then
			HiddenEvent.infiltration = HiddenEvent.infiltration or tick()
			local infiltration = HiddenEvent.infiltration

			if tick() - infiltration > 9 then
				HiddenEvent.infiltration = nil
				fn(localPlayer.Character:GetPivot().Position, "FinishInfiltration")
			end

			return "Sneak into the dev room"
		end

		if n == 4 then
			fn(robotmegaSuperfan, "InteractQuestGiver", "ClaimReward")
			return "Report to robotmega superfan"
		end
		return "Waiting for Early Access", true
	end,
}

tbl9[33] = {
	Island = "Middle Town",
	Name = "Lookout",
	RetryDelay = 1200,
	Run = function(arg)
		local lookout = HiddenEvent.lookout
		local flag = not lookout

		if not flag then
			local time_ = lookout.time
			flag = tick() - time_ > 10
		end

		if flag then
			local response = SecretInvoke(arg, "GetProgress")
			lookout = { time = tick(), progress = type(response) == "table" and response or nil }
			HiddenEvent.lookout = lookout
		end

		local progress = lookout.progress
		if not progress then
			return "Waiting for Experienced Captain", true
		end

		if progress.Unlocked then
			local experiencedCaptain = workspace.NPCs:FindFirstChild("Experienced Captain")
			if experiencedCaptain and HiddenSettle(experiencedCaptain:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
				HiddenEvent.lookout = nil
				return RunHiddenLookout(arg)
			end
			return "Go to the Experienced Captain for lookout duty"
		end

		if (progress.SecondsRemaining or 0) > 0 then
			local time_ = lookout.time
			local n = progress.SecondsRemaining - tick() - time_

			if n > 300 then
				HiddenEvent.retryOverride = HiddenEvent.retryOverride or {}
				HiddenEvent.retryOverride.Lookout = n - 60
			end

			return "Captain needs time (" .. FormatMagnetTime(math.max(0, n)) .. ")", n > 300
		end

		local experiencedCaptain = workspace.NPCs:FindFirstChild("Experienced Captain")

		if experiencedCaptain and HiddenSettle(experiencedCaptain:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
			SecretInvoke(arg, "AdvanceIntroduction")
			HiddenEvent.lookout = nil
			task.wait(1)
		end

		return "Talk to Experienced Captain (" .. (progress.IntroVisits or 0) .. "/3)"
	end,
}

tbl9[34] = {
	Island = "Middle Town",
	Name = "X Marks The Spot",
	Run = function(arg)
		local v11 = GetHiddenState("X Marks The Spot", function(arg2, arg3, stage, arg4, arg5, arg6, arg7)
			if arg3 == "State" then
				arg2.stage = stage
				arg2.target = typeof(arg4) == "CFrame" and arg4.Position or nil
				arg2.piece = typeof(arg7) == "CFrame" and arg7.Position or nil
			elseif arg3 == "Setup" or arg3 == "MapDropped" then
				stage = arg3 == "Setup" and stage or arg4
				arg2.pickup = typeof(stage) == "CFrame" and stage.Position or arg2.pickup
			end
		end)

		local flag = not v11.stage

		if not flag then
			flag = tick() - (v11.initialized or 0) > 60
		end

		if flag then
			v11.initialized = tick()
			SecretFire(arg, "Initialize")
			task.wait(1.5)
			return "Read treasure map state"
		end

		if v11.stage == "Tree" then
			local v12 = FindTaggedPartIn(workspace.Map:FindFirstChild("Town"))

			if v12 then
				HitHiddenPart(v12)
			end

			return "Shake the tree for the map"
		end

		if v11.stage == "Pickup" and v11.pickup then
			if HiddenSettle(v11.pickup + Vector3.new(0, 2, 0), 6) then
				SecretFire(arg, "PickupMap")
				task.wait(1.5)
			end

			return "Pick up Treasure Map"
		end

		if v11.stage == "Map" and v11.piece then
			if HiddenSettle(v11.piece + Vector3.new(0, 2, 0), 6) then
				SecretFire(arg, "CollectCheckpoint")
				task.wait(1.5)
			end

			return "Collect broken map piece"
		end

		if v11.stage == "Dig" and v11.target then
			local v12 = FindTaggedPartNear(v11.target, 4)

			if v12 then
				HitHiddenPart(v12)
			else
				HiddenGoTo(v11.target + Vector3.new(0, 3, 5), 6)
			end

			return "Dig at the X"
		end

		if v11.stage == "Chest" then
			local persistentParts = workspace._WorldOrigin:FindFirstChild("PersistentParts")
			persistentParts = persistentParts and persistentParts:FindFirstChild("Buried Treasure")
			local openPrompt = persistentParts and persistentParts:FindFirstChild("OpenPrompt", true)

			if openPrompt and HiddenSettle(openPrompt.Parent.Position + Vector3.new(0, 2, 3), 6) then
				fireproximityprompt(openPrompt)
				task.wait(1.5)
			end

			return "Open Buried Treasure"
		end

		if v11.stage == "Enemies" then
			local v12 = FindHiddenEnemy({ "Desert Skeleton" }, v11.target or localPlayer.Character:GetPivot().Position, 300)

			if v12 then
				KillHiddenEnemy(v12)
			end

			return "Defeat treasure guards"
		end

		return "Waiting for treasure", true
	end,
}

tbl9[35] = {
	Island = "Pirate Village",
	Name = "Windmill Maintenance",
	Run = function()
		local windmillRig = workspace.Map.Pirate:FindFirstChild("WindmillRig")
		windmillRig = windmillRig and windmillRig:FindFirstChild("Windmill_rig")
		if not windmillRig then
			return "Waiting for windmill", true
		end

		if not EquipHiddenWeapon("Sword") then
			return "Need a sword to cut the ropes", true
		end

		if not HiddenEvent.windmill then
			HiddenEvent.windmill = { cut = {} }

			HiddenEvent.windmill.connection = ListenHiddenMoment("Windmill Maintenance", function(arg, arg2)
				if arg == "RopeCut" then
					HiddenEvent.windmill.cut[arg2] = true
				end
			end)
		end

		for i_ = 1, 5 do
			local v11 = windmillRig:FindFirstChild("Rope" .. i_ .. "A")

			if v11 and not HiddenEvent.windmill.cut["Rope" .. i_] and v11.Transparency < 1 then
				if localPlayer:DistanceFromCharacter(v11.Position) > 12 then
					HiddenMove(v11.CFrame * CFrame.new(0, 0, 5))
				elseif os.clock() - (HiddenEvent.lastHit or 0) >= 0.6 then
					HiddenEvent.lastHit = os.clock()
					SecretFire(HiddenModules.RegisterAttack, 0.3)
					SecretFire(HiddenModules.RegisterHit, v11)
				end

				return "Cut windmill rope " .. i_ .. "/5"
			end
		end

		return "Waiting for windmill to spin", true
	end,
}

tbl9[36] = {
	Island = "Jungle",
	Name = "Zipline Repair",
	Run = function(arg)
		local zipline = HiddenEvent.zipline
		local flag = not zipline

		if not flag then
			local time_ = zipline.time
			flag = tick() - time_ > 30
		end

		if flag then
			local v11 = nil

			v11 = ListenHiddenMoment("Zipline Repair", function(arg2, arg3, arg4, arg5, arg6, arg7, arg8)
				if arg2 == "Setup" and typeof(arg3) == "CFrame" then
					HiddenEvent.zipline = { time = tick(), pickup = arg3.Position, target = arg7, source = arg8 }
					v11:Disconnect()
				end
			end)

			SecretFire(arg, "Initialize")
			task.wait(2)

			if v11.Connected then
				v11:Disconnect()
			end

			return "Locate grappling hook"
		end

		local character = localPlayer.Character
		local grapplingHook = character:FindFirstChild("Grappling Hook") or localPlayer.Backpack:FindFirstChild("Grappling Hook")

		if not grapplingHook then
			if HiddenSettle(zipline.pickup + Vector3.new(0, 2, 0), 6) then
				SecretFire(arg, "PickupTool")
				task.wait(1.5)
			end

			return "Pick up grappling hook"
		end

		if HiddenSettle(zipline.source + Vector3.new(0, 4, 0), 6) then
			if grapplingHook.Parent ~= character then
				character.Humanoid:EquipTool(grapplingHook)
				task.wait(0.5)
			end

			local position = character.HumanoidRootPart.Position
			local target = zipline.target
			local v11 = require(ReplicatedStorage.Util.Trajectory).getArcAim(position, target)
			SecretInvoke(arg, "Throw", "Grappling Hook", v11)
			HiddenEvent.checked = 0
			task.wait(2)
		end

		return "Throw hook to the zipline"
	end,
}

tbl9[37] = {
	Island = "Desert",
	Name = "Archaeologist's Tablet",
	Run = function()
		local archaeologistSTablet = workspace:FindFirstChild("Archaeologist's Tablet")
		if not archaeologistSTablet then
			return "Waiting for tablet", true
		end

		for _, child in ipairs(archaeologistSTablet.Pillars:GetChildren()) do
			local attribute = child:GetAttribute("NumHits") or 0
			if attribute < 3 then
				HitHiddenPart(child:FindFirstChild("SandLayer" .. attribute + 1) or child.SandLayer3)
				return "Clear sand " .. child.Name .. " (" .. attribute .. "/3)"
			end
		end

		return "Waiting for completion", true
	end,
}

tbl9[38] = {
	Island = "Desert",
	Name = "Rescue Hasan",
	RetryDelay = 600,
	Run = function(arg)
		local hasan = workspace.NPCs:FindFirstChild("Hasan")
		local position = hasan and hasan:GetPivot().Position or Vector3.new(1308, 23, 4492)

		if (arg.Progress or 0) >= 1 then
			hasan = hasan and HiddenSettle(position + Vector3.new(0, 1.5, 4), 10)

			if hasan then
				SecretFire(arg, "Interact")
				HiddenEvent.checked = 0
				task.wait(1.5)
			end

			return "Talk to Hasan"
		end

		local v11 = FindHiddenEnemy({ "Desert Skeleton" }, Vector3.new(1300, 15, 4460), 250)

		if v11 then
			HiddenEvent.farmHeight = 25
			KillHiddenEnemy(v11)
			HiddenEvent.farmHeight = nil
			HiddenEvent.hasanTries = 0
			HiddenEvent.waveStarted = tick()
			return "Kill Desert Skeleton"
		end

		local rescueHasan = workspace:FindFirstChild("Rescue Hasan")
		rescueHasan = rescueHasan and rescueHasan:FindFirstChild("CutsceneTrigger")
		if not rescueHasan then
			return "Waiting for the pyramid scene", true
		end

		if tick() - (HiddenEvent.hasanHelped or 0) < 90 then
			HiddenEvent.stallGrace = tick() + 20
			return "Waiting for Hasan's skeletons to come out of the coffins"
		end
		local flag = (HiddenEvent.hasanTries or 0) >= 2
		local flag2

		if flag then
			flag2 = (HiddenEvent.hasanTries or 0) < 4
		else
			flag2 = flag
		end

		if flag2 and hasan then
			if HiddenSettle(position + Vector3.new(0, 1.5, 4), 10) then
				SecretFire(arg, "Interact")
				HiddenEvent.checked = 0
				HiddenEvent.hasanTries = (HiddenEvent.hasanTries or 0) + 1
				task.wait(1.5)
			end

			return "Talk to Hasan to claim the reward"
		end

		if (HiddenEvent.hasanTries or 0) >= 4 then
			HiddenEvent.hasanTries = 0
			HiddenEvent.skipped["Rescue Hasan"] = tick() + 600
			HiddenEvent.waiting["Rescue Hasan"] = "Hasan's intro did not start"
			HiddenEvent.current = nil
			return "Hasan's intro did not start, trying again later", true
		end

		if not HiddenEvent.hasanEntering then
			if not HiddenSettle(rescueHasan.Position + Vector3.new(0, 5, 38), 8) then
				return "Go to the pyramid entrance"
			end
			HiddenRelease()
			StopTweenNow()
			task.wait(1.5)
			HiddenEvent.hasanEntering = tick()
			localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(rescueHasan.Position + Vector3.new(0, 4, 0))
		end

		HiddenEvent.stallGrace = tick() + 30
		local v12 = RunHiddenDialogue({ "Help Hasan" }, 14)
		HiddenEvent.hasanEntering = nil

		if v12 then
			HiddenEvent.hasanHelped = tick()
			HiddenEvent.hasanTries = 0
			return "Help Hasan"
		end

		HiddenEvent.hasanTries = (HiddenEvent.hasanTries or 0) + 1
		return "Walk into the pyramid again"
	end,
}

tbl9[39] = {
	Island = "Desert",
	Name = "Prickly Harvest",
	Requires = "Sea1/Desert/Rescue Hasan",
	RetryDelay = 900,
	Run = function(arg)
		local desertMerchant = workspace.NPCs:FindFirstChild("Desert Merchant")
		local flag = SecretInvoke(arg, "TurnInReady") == true

		if flag or not HiddenEvent.cactusStarted then
			if desertMerchant and HiddenSettle(desertMerchant:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
				local response = SecretInvoke(arg, "Interact")
				HiddenEvent.cactusStarted = response == "StartQuest" or response == "InProgress"
				if response == "Unavailable" then
					return "Cacti not blooming yet", true
				end
			end

			return flag and "Turn in Cactus Petals" or "Talk to Desert Merchant"
		end

		local huge = math.huge
		local v11 = nil

		for _, child in ipairs(workspace.Map.Desert.Cacti:GetChildren()) do
			local trunk = child:FindFirstChild("Trunk")

			if trunk and trunk:HasTag("M1HitRegistry") then
				local v12 = localPlayer:DistanceFromCharacter(trunk.Position)

				if v12 < huge then
					huge = v12
					v11 = trunk
				end
			end
		end

		if v11 then
			HitHiddenPart(v11)
			return "Harvest cactus"
		end
		return "Waiting for cacti", true
	end,
}

HiddenQuests = tbl9
end

HiddenAnnouncements = {
{ "pirate sails", "Battle Plans" },
{ "drilling", "Magma Ore Extraction" },
{ "bananas", "Banana Tree" },
{ "curious smell", "Chef's Kiss" },
{ "rumbling echoes", "One Last Eruption" },
{ "dark energy", "Frozen Defense" },
{ "alarm has sounded", "Fortress Under Fire" },
{ "bell shimmers", "Echoes Through the Clouds" },
{ "skyland castle", "Unexpected Guest" },
{ "sewer", "Sewer Gangs" },
{ "clouds", "The Clown's Jewels" },
{ "cell", "Lever Jailbreak" },
{ "tavern", "Tavern Brawl" },
{ "snow heavily", "Snowman" },
{ "stands are filling", "Crowd Favorite" },
{ "crowd wants a show", "Crowd Favorite" },
{ "storm brews", "The Tyrant Awakens" },
{ "invaded skylands", "Unexpected Guest" },
{ "water is stirring", "Pearl of the Deep" },
{ "fishman lord has risen", "Pearl of the Deep" },
{ "junkyard", "Fountain Wire Repair" },
{ "magnetized", "Fountain Wire Repair" },
{ "military weaponry", "Fortress Under Fire" },
{ "loud drilling", "Magma Ore Extraction" },
{ "overflowing with bananas", "Banana Tree" },
{ "pirate sails", "Battle Plans" },
{ "fleet will be", "Battle Plans" },
{ "lookouts have spotted", "Battle Plans" },
{ "roar of excitement", "Crowd Favorite" },
{ "light of a full moon", "Sewer Gangs" },
{ "secret cloud", "The Clown's Jewels" },
{ "skylands castle", "Unexpected Guest" },
}

HiddenAnnounceDriven = {}

for _, v6 in ipairs(HiddenAnnouncements) do
HiddenAnnounceDriven[v6[2]] = true
end

HiddenRemoteChecks = {
["Crowd Favorite"] = function()
	return workspace:FindFirstChild("Ring") ~= nil
end,
["Archaeologist's Tablet"] = function()
	return workspace:FindFirstChild("Archaeologist's Tablet") ~= nil
end,
["Breaking the Ice"] = function()
	local iceberg = workspace:FindFirstChild("Iceberg")
	return iceberg ~= nil and iceberg:FindFirstChild("IceRock") ~= nil
end,
["Rescue Hasan"] = function()
	local rescueHasan = workspace:FindFirstChild("Rescue Hasan")
	return rescueHasan ~= nil and rescueHasan:FindFirstChild("CutsceneTrigger") ~= nil
end,
["Battle Plans"] = function()
	local v6 = GetHiddenIsland("Marine Fortress")
	return v6 ~= nil and #ListHiddenRaidShips(v6.World.Position) > 0
end,
}

for _, v6 in ipairs(HiddenQuests) do
if v6.BossNames and not HiddenRemoteChecks[v6.Name] then
	local bossNames = v6.BossNames

	HiddenRemoteChecks[v6.Name] = function()
		return FindAwakenedBoss(nil, bossNames) ~= nil
	end
end
end

SweepHiddenRemote = function(arg)
if tick() - (HiddenEvent.remoteSweep or 0) < 5 then
	return
end
HiddenEvent.remoteSweep = tick()
HiddenEvent.remoteSeen = HiddenEvent.remoteSeen or {}

for _, v6 in ipairs(HiddenQuests) do
	local v7 = HiddenRemoteChecks[v6.Name]

	if v7 and arg["Sea1/" .. v6.Island .. "/" .. v6.Name] ~= true then
		local ok, result = pcall(v7)

		if ok and result then
			if not HiddenEvent.remoteSeen[v6.Name] then
				HiddenEvent.remoteSeen[v6.Name] = true
				HiddenEvent.skipped[v6.Name] = nil
				HiddenEvent.announced = HiddenEvent.announced or {}
				HiddenEvent.announced[v6.Name] = tick()
				HiddenNotify(v6.Name .. " is up (seen from afar), heading there", v6.Name .. "remote", "found")
			end
		else
			HiddenEvent.remoteSeen[v6.Name] = nil
		end
	end
end
end

HiddenPresenceQuests = {
["Battle Plans"] = "Marine Fortress",
["Magma Ore Extraction"] = "Magma Village",
["Crowd Favorite"] = "Colosseum",
["Unexpected Guest"] = "Sky",
["The Clown's Jewels"] = "Sky",
Snowman = "Frozen Village",
["Prickly Harvest"] = "Desert",
["The Thieving Monkey"] = "Jungle",
["Tavern Brawl"] = "Pirate Village",
["Sewer Gangs"] = "Fountain",
}

NearestHiddenSpawn = function(arg)
local playerSpawns = workspace._WorldOrigin:FindFirstChild("PlayerSpawns")
local v6, v7, v8 = ipairs(playerSpawns and playerSpawns:GetDescendants() or {})
local v9 = nil
local v10 = nil

for _, v11 in v6, v7, v8 do
	if v11:IsA("BasePart") then
		local magnitude = (v11.Position - arg).Magnitude

		if not v9 or magnitude < v9 then
			v9 = magnitude
			v10 = v11
		end
	end
end

return v10 and v10.Position + Vector3.new(0, 4, 0), v9
end

PickHiddenParkSpot = function(arg)
local tbl9 = {}

for _, v6 in ipairs(HiddenQuests) do
	local island = HiddenPresenceQuests[v6.Name] and v6.Island

	if island and arg["Sea1/" .. v6.Island .. "/" .. v6.Name] ~= true and (not v6.Requires or arg[v6.Requires] == true) and not table.find(tbl9, island) then
		table.insert(tbl9, island)
	end
end

local park = HiddenEvent.park
local flag

if park then
	flag = not table.find(tbl9, park.island)

	if not flag then
		local since = park.since
		flag = tick() - since > 900
	end
else
	flag = park
end

if flag then
	local n = (table.find(tbl9, park.island) or 0) % math.max(#tbl9, 1) + 1
	park = tbl9[n] and { island = tbl9[n], since = tick() } or nil
elseif not park and #tbl9 > 0 then
	park = { island = tbl9[1], since = tick() }
end

HiddenEvent.park = park

if park then
	local v6 = GetHiddenIsland(park.island)

	if v6 then
		local v7, v8 = NearestHiddenSpawn(v6.World.Position)
		if v7 and v8 < 2500 then
			return v7
		end
		return v6.TeleportPoints[1].Position + Vector3.new(0, 4, 0)
	end
end

return NearestHiddenSpawn(localPlayer.Character:GetPivot().Position) or Vector3.new(-826, 30, 1613)
end

HiddenSkipFile = "AutoSecretQuest/skip_" .. tostring(localPlayer.UserId) .. ".json"

SaveHiddenSkip = function()
if type(writefile) ~= "function" then
	return
end
local tbl9 = { user = localPlayer.UserId, skips = {} }

for k, v6 in pairs(HiddenEvent.skipped) do
	if type(k) == "string" and not k:find("^Reward:") and v6 > tick() then
		local floor = math.floor
		tbl9.skips[k] = os.time() + floor(v6 - tick())
	end
end

pcall(function()
	if type(makefolder) == "function" and (type(isfolder) ~= "function" or not isfolder("AutoSecretQuest")) then pcall(makefolder, "AutoSecretQuest") end
            writefile(HiddenSkipFile, game:GetService("HttpService"):JSONEncode(tbl9))
end)
end

LoadHiddenSkip = function()
if HiddenEvent.skipLoaded then
	return
end
HiddenEvent.skipLoaded = true

pcall(function()
	if type(isfile) == "function" and isfile(HiddenSkipFile) then
		local data = game:GetService("HttpService"):JSONDecode(readfile(HiddenSkipFile))

		if data.user == localPlayer.UserId then
			local v6 = pairs
			local skips = data.skips or {}

			for k, skip in v6(skips) do
				local n = skip - os.time()

				if n > 0 and not HiddenEvent.skipped[k] then
					HiddenEvent.skipped[k] = tick() + n
				end
			end
		end
	end
end)
end

HiddenRetryDelay = function(arg)
local retryOverride = HiddenEvent.retryOverride and HiddenEvent.retryOverride[arg.Name]
if retryOverride then
	HiddenEvent.retryOverride[arg.Name] = nil
	return math.max(retryOverride, 120)
end
local retryDelay = arg.RetryDelay or 420
if HiddenAnnounceDriven[arg.Name] then
	return math.max(retryDelay, 3600)
end
return retryDelay
end

OnHiddenAnnouncement = function(arg)
local v6 = string.lower(tostring(arg))

for _, v7 in ipairs(HiddenAnnouncements) do
	if string.find(v6, v7[1], 1, true) then
		HiddenEvent.announced = HiddenEvent.announced or {}
		HiddenEvent.announced[v7[2]] = tick()
		HiddenEvent.skipped[v7[2]] = nil
	end
end
end

WatchHiddenAnnouncements = function()
if HiddenEvent.watching then
	return
end
HiddenEvent.watching = true
HiddenEvent.momentEvent = {}

SecretConnect(ReplicatedStorage.Remotes.BonusMomentsRemoteEvent.OnClientEvent, function(arg)
	HiddenEvent.momentEvent[tostring(arg)] = tick()
end)

local notifications = localPlayer.PlayerGui:WaitForChild("Notifications", 10)

if notifications then
	SecretConnect(notifications.DescendantAdded, function(descendant)
		if descendant:IsA("TextLabel") then
			task.wait(0.1)
			OnHiddenAnnouncement(descendant.Text)
		end
	end)
end

pcall(function()
	SecretConnect(game:GetService("TextChatService").MessageReceived, function(arg)
		if not arg.TextSource then
			OnHiddenAnnouncement(arg.Text)
		end
	end)
end)
end

CheckHiddenStall = function()
local current = HiddenEvent.current
local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
if not current or not humanoidRootPart then
	HiddenEvent.stall = nil
	return
end
local stall = HiddenEvent.stall
local position = humanoidRootPart.Position
local parent = not stall or stall.quest ~= current or stall.step ~= HiddenEvent.step or (position - stall.position).Magnitude > 25 or HiddenEvent.fighting and HiddenEvent.fighting.Parent

if not parent then
	parent = tick() < (HiddenEvent.stallGrace or 0)
end

local flag

if parent then
	flag = parent
else
	flag = tick() - (HiddenEvent.momentEvent and HiddenEvent.momentEvent[current] or 0) < 20
end

local flag2

if flag then
	flag2 = flag
else
	flag2 = tick() - (HiddenEvent.announced and HiddenEvent.announced[current] or 0) < 420
end

if flag2 then
	HiddenEvent.stall = { quest = current, step = HiddenEvent.step, position = position, time = tick() }
	return
end

if os.date("!*t").min < 8 and string.find(tostring(HiddenEvent.step), "awaken", 1, true) then
	return
end
local time_ = stall.time
if tick() - time_ < 60 then
	return
end
HiddenEvent.stall = nil
HiddenEvent.skipped[current] = tick() + 120
HiddenEvent.current = nil
HiddenEvent.arrived = nil
HiddenEvent.islandArrived = nil
HiddenEvent.waitingSince = nil
LeaveHiddenCannon()
pcall(require(ReplicatedStorage.DialogueController).close)
HiddenNotify(current .. " got stuck on \"" .. tostring(stall.step) .. "\", trying another quest", current .. "stall", "warning")
end

AutoHiddenEvent = function()
WatchHiddenAnnouncements()
LoadHiddenSkip()
local v6 = GetHiddenProgress()
        if not HiddenEvent.progressReady then SetHiddenStep("Waiting for Secret Quest progress remote"); return end
        SweepHiddenRemote(v6)
if ClaimHiddenReward() then
	return
end
local v7 = GetHiddenRaidHint()
local flag = v7.State == "Arming" or v7.State == "Armed" or v7.State == "Triggered"

if not flag then
	flag = (tonumber(v7.Seconds) or math.huge) < 300
end

local flag2 = v7.State ~= "Triggered"

if flag2 then
	flag2 = (tonumber(v7.Seconds) or 0) > 180
end

local tbl9 = {}
local tbl10 = {}
local tbl11 = {}

for k, v8 in pairs(v6) do
	local flag3 = v8 == true and string.match(k, "^Sea1/([^/]+)/")

	if flag3 then
		tbl11[flag3] = (tbl11[flag3] or 0) + 1
	end
end

for _, v8 in ipairs(HiddenQuests) do
	local active = GetHiddenMoment(v8.Name)
	local flag3 = v8.Name == "Rescue Hasan" and active

	if flag3 then
		flag3 = tick() - (HiddenEvent.hasanHelped or 0) < 150
	end

	if flag3 then
		tbl10[v8] = -2
		HiddenEvent.skipped[v8.Name] = nil
	else
		local hintIsland = v8.HintIsland

		if hintIsland then
			active = active and active.Active

			if active then
				local name_ = v8.Name
				hintIsland = not GetHiddenBossHour().checked[name_]
			else
				hintIsland = active
			end

			hintIsland = hintIsland or flag and not flag2 and IsHiddenBossHinted(v7, v8.HintIsland, v8.BossNames)
		end

		if hintIsland then
			tbl10[v8] = -1
			HiddenEvent.skipped[v8.Name] = nil
		elseif tick() - ((HiddenEvent.announced or {})[v8.Name] or 0) < 600 then
			tbl10[v8] = -0.5
		elseif v8.Name == HiddenEvent.current then
			tbl10[v8] = 0
		else
			local n = GetHiddenIsland(v8.Island)
			n = n and localPlayer:DistanceFromCharacter(n.World.Position) or 1000000

			if v8.Island == HiddenEvent.currentIsland then
				n *= 0.0001
			end

			tbl10[v8] = 1 + math.max(n - (tbl11[v8.Island] or 0) * 4000, 0)
		end
	end

	table.insert(tbl9, v8)
end

table.sort(tbl9, function(arg, arg2)
	return tbl10[arg] < tbl10[arg2]
end)

HiddenEvent.waiting = HiddenEvent.waiting or {}
local n = 0

for _, v8 in ipairs(tbl9) do
	local str2 = "Sea1/" .. v8.Island .. "/" .. v8.Name

	if v6[str2] ~= true then
		n += 1
	end

	local flag3 = v6[str2] ~= true and (not v8.Requires or v6[v8.Requires] == true)

	if flag3 then
		flag3 = tick() >= (HiddenEvent.skipped[v8.Name] or 0)
	end

	if flag3 then
		flag3 = not (tick() < (HiddenEvent.prepUntil or 0) and tbl10[v8] >= 1)
	end

	if flag3 then
		local v9 = GetHiddenMoment(v8.Name)
		local v10 = HiddenRemoteChecks[v8.Name]
		local flag4 = v10 and HiddenPresenceQuests[v8.Name] and not v8.HintIsland and not v9

		if flag4 then
			flag4 = tick() - ((HiddenEvent.announced or {})[v8.Name] or 0) > 900
		end

		if flag4 then
			local flag5 = v8.Name == "Rescue Hasan"

			if flag5 then
				flag5 = tick() - (HiddenEvent.hasanHelped or 0) < 150
			end

			flag4 = not flag5
		end

		local flag5 = true
		local awakenedBossQuests = nil

		if flag4 then
			local ok, result = pcall(v10)
			ok = ok and not result
			awakenedBossQuests = nil

			if ok then
				flag5 = false
				awakenedBossQuests = "not up yet (checked from afar)"
			end
		end

		if flag5 and v8.Precheck and (not v9 or v8.HintIsland and not v9.Active) then
			flag5, awakenedBossQuests = v8.Precheck(v7)
		end

		if not flag5 then
			if HiddenEvent.waiting[v8.Name] ~= awakenedBossQuests then
				if v8.HintIsland then
					HiddenNotify("Awakened boss quests: " .. awakenedBossQuests, "bosshint", "found")
				else
					HiddenNotify(v8.Name .. ": " .. awakenedBossQuests, v8.Name .. awakenedBossQuests)
				end
			end

			HiddenEvent.waiting[v8.Name] = awakenedBossQuests
			HiddenEvent.skipped[v8.Name] = tick() + 30
			continue
		end

		if HiddenEvent.current ~= v8.Name then
			HiddenEvent.current = v8.Name
			HiddenEvent.currentIsland = v8.Island
			HiddenEvent.waitingSince = nil
			HiddenEvent.arrived = nil
			HiddenEvent.islandArrived = nil
			HiddenNotify("Start " .. v8.Name .. " (" .. v8.Island .. ")", v8.Name, "start")
		end

		HiddenEvent.idleSince = nil
		local flag6 = not v9

		if flag6 and v8.BossNames then
			for _, child in ipairs(workspace.Enemies:GetChildren()) do
				if child:GetAttribute("BossIndicatorAwakened") and IsHiddenTarget(child) then
					for _, bossName in ipairs(v8.BossNames) do
						if string.find(child.Name, bossName, 1, true) and localPlayer:DistanceFromCharacter(child:GetPivot().Position) < 2500 then
							SetHiddenStep("Defeat the awakened " .. child.Name)
							KillHiddenEnemy(child)
							HiddenEvent.checked = 0
							return
						end
					end
				end
			end
		end

		if flag6 and v8.NoMoment then
			local v11 = v8.NoMoment()
			if v11 then
				SetHiddenStep(v11)
				return
			end
		end

		if flag6 then
			if HiddenGoToIsland(v8.Island) then
				HiddenEvent.islandArrived = HiddenEvent.islandArrived or tick()
				local islandArrived = HiddenEvent.islandArrived

				if tick() - islandArrived > 8 then
					HiddenEvent.islandArrived = nil

					if v8.HintIsland then
						local name_ = v8.Name
						GetHiddenBossHour().checked[name_] = true
					end

					HiddenEvent.skipped[v8.Name] = math.max(HiddenEvent.skipped[v8.Name] or 0, tick() + HiddenRetryDelay(v8))
					SaveHiddenSkip()
					HiddenEvent.waiting[v8.Name] = v8.Name .. " is not happening on " .. v8.Island
					HiddenEvent.current = nil
					HiddenNotify(HiddenEvent.waiting[v8.Name] .. " yet, checking again later", v8.Name .. "notloaded", "warning")
				end
			else
				HiddenEvent.islandArrived = nil
			end

			return
		end

		HiddenEvent.islandArrived = nil
		local v11, v12 = v8.Run(v9)
		SetHiddenStep(v11 or "Working")

		if v12 then
			HiddenEvent.waitingSince = HiddenEvent.waitingSince or tick()
			local announced = HiddenEvent.announced and HiddenEvent.announced[v8.Name]
			local waitingSince = HiddenEvent.waitingSince
			local n3 = tick() - waitingSince
			announced = announced and tick() - announced < 420

			if announced then
				announced = v9 and v9.Active and 420 or 60
			end

			if (announced or 6) < n3 then
				HiddenEvent.waiting[v8.Name] = v11
				HiddenEvent.skipped[v8.Name] = math.max(HiddenEvent.skipped[v8.Name] or 0, tick() + HiddenRetryDelay(v8))
				SaveHiddenSkip()
				HiddenEvent.current = nil
				local name_ = v8.Name
				HiddenNotify(v8.Name .. ": " .. tostring(v11) .. ", switching to another quest", name_ .. tostring(v11), "warning")
			end
		else
			HiddenEvent.waiting[v8.Name] = nil
			HiddenEvent.waitingSince = nil
		end

		return
	end
end

HiddenEvent.current = nil

if n == 0 then
	SetHiddenStep("All 39 secrets are complete")
	SecretStop()   -- xong háº¿t 39 quest: gáº¡t toggle vá» OFF

	HiddenNotify("All 39 secret quests are done, turning off", "secretalldone", "success")
	return
end

HiddenEvent.idleSince = HiddenEvent.idleSince or tick()

if tick() - (HiddenEvent.idleNotified or 0) > 300 then
	HiddenEvent.idleNotified = tick()
	HiddenNotify("No secret quest is available right now (" .. n .. " left), checking again soon", "idle", "warning")
end

local tbl12 = {}

for k in pairs(HiddenEvent.waiting) do
	local str2 = nil

	for _, v8 in ipairs(HiddenQuests) do
		if v8.Name == k then
			str2 = "Sea1/" .. v8.Island .. "/" .. v8.Name
		end
	end

	if str2 and v6[str2] ~= true then
		table.insert(tbl12, k)
	end
end

local v8 = nil

for _, v9 in pairs(HiddenEvent.skipped) do
	if v9 > tick() and (not v8 or v9 < v8) then
		v8 = v9
	end
end

if PrepareHiddenChef(v6) then
	return
end
local min = os.date("!*t").min
local flag3 = SQ_Config.HopDeadHour ~= false and min >= 50 and min <= 58

if flag3 then
	flag3 = tick() - (HiddenEvent.hopAt or 0) > 100
end

if flag3 and not IsHiddenHourUseful(v6) then
	HiddenEvent.hopAt = tick()
	if HopHiddenServer() then
		SetHiddenStep("Next awakened boss is not needed here, switching server")
		return
	end
end

local park = HiddenEvent.park
local flag4 = SQ_Config.HopDeadHour ~= false and park
local flag5

if flag4 then
	flag5 = tick() - (HiddenEvent.idleSince or tick()) > 1200
else
	flag5 = flag4
end

flag5 = flag5 and min >= 5 and min < 45

if flag5 then
	flag5 = tick() - (HiddenEvent.hopAt or 0) > 1200
end

if flag5 then
	HiddenEvent.hopAt = tick()
	if HopHiddenServer() then
		SetHiddenStep("Nothing triggered on " .. park.island .. " for 20 min, switching server")
		return
	end
end

if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
	local v9 = PickHiddenParkSpot(v6)
	HiddenEvent.idlePark = v9

	if HiddenGoTo(v9, 60) then
		HiddenHold(CFrame.new(v9))
	end
end

SetHiddenStep("Waiting " .. n .. " quests" .. (v8 and " (next check in " .. math.ceil(v8 - tick()) .. "s)" or "") .. ": " .. table.concat(tbl12, ", "))
end

-- Cáº­p nháº­t nhÃ£n tráº¡ng thÃ¡i má»i giÃ¢y (nhÃ£n táº¡o á» [8])
task.spawn(function()
while task.wait(1) do
	pcall(function()
		if not SeaOnly(StatusHiddenQuest, "Title Quest", { 1 }) then
			SeaOnly(StatusHiddenStep, "Doing Quest", { 1 })
			SeaOnly(StatusHiddenBoss, "Title Awakened Boss", { 1 })
			return
		end

		local v6 = GetHiddenProgress()
		local doneCount = 0

		for _, v7 in pairs(v6) do
			0 += 1
			doneCount += v7 == true and 1 or 0
		end

		if HiddenEvent.doneCount ~= doneCount then
			HiddenEvent.doneCount = doneCount
			HiddenEvent.doneAt = tick()
		end

		StatusHiddenProgress.SetText(string.format("Secret Quest : %d/39 Quests", doneCount))
		StatusHiddenQuest.SetText("Title Quest : " .. (HiddenEvent.current or "None"))
		StatusHiddenStep.SetText("Doing Quest : " .. (SecretOn() and HiddenEvent.step or "None"))

		if Place_Id.sea1() then
			local v7 = GetHiddenRaidHint()
			local setText = StatusHiddenBoss.SetText
			local boss = v7.Boss

			if boss then
				boss = v7.Boss .. " on " .. tostring(v7.Island) .. " in " .. FormatMagnetTime(tonumber(v7.Seconds) or 0)
			end

			setText("Title Awakened Boss : " .. (boss or "None"))
		end
	end)
end
end)


function SecretQuestStart(token)
-- Cháº¡y 1 láº§n khi báº­t: mua Geppo + vÃ²ng láº·p xá»­ lÃ½ há»i thoáº¡i NPC (song song vá»i vÃ²ng láº·p chÃ­nh)
NativeTask.spawn(function()
	runFor(token, function() pcall(function() SecretInvoke(CommF, "BuyHaki", "Geppo") end) end)
end)
NativeTask.spawn(function() runFor(token, HiddenDialogueLoop) end)
end

function SecretQuestLoop()
while SecretOn() do
	task.wait(0.15)

	-- BÆ¯á»C 1: chá» cháº¡y á» Sea 1
	if not Place_Id.sea1() then SecretStop(); break end

	-- BÆ¯á»C 2: nhÃ¢n váº­t pháº£i cÃ²n sá»ng
	local char = localPlayer.Character
	captureCharacter(char)
	local root = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not root or not hum or hum.Health <= 0 then
		SetHiddenStep("Waiting for character")
		continue
	end

	-- BÆ¯á»C 3: lÃ m quest (pcall Äá» 1 lá»i khÃ´ng lÃ m sáº­p cáº£ vÃ²ng láº·p)
	local ok, err = pcall(function()
		if not Bridge.CanRun() then SetHiddenStep("Paused while another feature is running"); return end
		AutoHiddenEvent()      -- chá»n quest tiáº¿p theo + cháº¡y quest ÄÃ³      (xem [6])
		CheckHiddenStall()     -- káº¹t quÃ¡ lÃ¢u thÃ¬ bá» qua quest             (xem [6])
		if HiddenEvent.anchored and tick() - (HiddenEvent.holdTime or 0) > 0.6 then HiddenRelease() end
	end)
	if not ok and tick() - (HiddenEvent.errorAt or -math.huge) >= 5 then
		HiddenEvent.errorAt = tick()
		HiddenEvent.lastError = tostring(err)
		warn("[Auto Secret Quest]", err)
		HiddenNotify("Error: " .. tostring(err):sub(1, 120), "error", "error")
	end

	-- BÆ¯á»C 4: Äang chá»/Äá»©ng yÃªn thÃ¬ nghá» lÃ¢u hÆ¡n cho nháº¹ mÃ¡y
	local step = tostring(HiddenEvent.step or "")
	if step:find("^Waiting") or step:find(" stirs on ") or step == "Idle" then task.wait(0.6) end
end
end

-- Táº¯t háº³n (dÃ¹ng khi háº¿t quest / sai Sea / hop tháº¥t báº¡i...): gáº¡t toggle vá» OFF
function SecretStop()
if SQ_Toggle and SQ_Toggle.Set then pcall(function() SQ_Toggle:Set(false) end) end
if secretRunning or _G.SecretQuest then SecretQuestShutdown() end
end

-- Dá»n khi táº¯t: dá»«ng thread cÅ©, nháº£ phÃ­m, tráº£ va cháº¡m...
function SecretQuestShutdown()
generation += 1
_G.SecretQuest = false
secretRunning = false
local hs = HostSettings()
if hs then hs["Auto Secret Quest"] = false end   -- hub dÃ¹ng khÃ³a nÃ y Äá» báº­t noclip khi tween
cleanup()
end

-- Hub gá»i hÃ m nÃ y Äá» biáº¿t cÃ³ nÃªn táº¡m táº¯t noclip cá»§a hub khÃ´ng
SecretRuntime = {
Check = check,
Spawn = function(fn, ...) return spawnFor(fn, ...) end,
IsCurrent = function() return valid(contexts[coroutine.running()]) end,
PhysicsPaused = function()
	if not SecretOn() then return false end
	if HiddenEvent and HiddenEvent.walking then return true end
	local char = localPlayer.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local seat = hum and hum.SeatPart
	return seat ~= nil and seat.Parent ~= nil and seat.Parent.Name == "MarineBusterCannon"
end,
}
if RealGetGenv then pcall(function() RealGetGenv().SecretQuestRuntime = SecretRuntime end) end

SQ_Tab:AddSection({"Secret Quest"})

SQ_Toggle = SQ_Tab:AddToggle({
Name = "Auto Secret Quest",
Flag = "SecretQuest",
Description = "Auto complete Sea 1 secret quests",
Default = false,
Callback = function(Value)
	generation += 1                         -- thread/vÃ²ng láº·p cÅ© tá»± dá»«ng
	_G.SecretQuest = Value                  -- giá»ng: _G.Level = Value
	local hs = HostSettings()
	if hs then hs["Auto Secret Quest"] = Value end

	if Value == true then
		if not Place_Id.sea1() then
			_G.SecretQuest, secretRunning = false, false
			if hs then hs["Auto Secret Quest"] = false end
			VxezeNotify("Secret Quest", "Only works in Sea 1", "warning")
			if SQ_Toggle then pcall(function() SQ_Toggle:Set(false) end) end
			return
		end
		secretRunning = false               -- giá»ng: farmRunning = false
		cleanup()
		NativeTask.wait(0.1)
		secretRunning = true                -- giá»ng: farmRunning = true

		captureCharacter(localPlayer.Character)
		if localPlayer.CharacterAdded then SecretConnect(localPlayer.CharacterAdded, captureCharacter) end
		HiddenEvent.checked = -math.huge
		HiddenEvent.running = true

		local token = generation
		SecretQuestStart(token)
		NativeTask.spawn(function()         -- giá»ng: task.spawn(FarmLoop)
			runFor(token, SecretQuestLoop)
			if token == generation then SecretStop() end
		end)
	else
		secretRunning = false               -- giá»ng: farmRunning = false
		cleanup()
	end
end
})

SQ_Tab:AddToggle({
Name = "Hop Server For Secret Quest",
Flag = "SecretQuestHop",
Description = "Tá»± Äá»i server khi giá» boss khÃ´ng há»£p / Äá»©ng chá» quÃ¡ lÃ¢u",
Default = SQ_Config.HopDeadHour ~= false,
Callback = function(Value)
	SQ_Config.HopDeadHour = Value
end
})

-- NhÃ£n tráº¡ng thÃ¡i (giá»¯ nguyÃªn cÃ¡ch gá»i .SetText cá»§a code cÅ©)
local function MakeStatus(title)
local paragraph = SQ_Tab:AddParagraph({Title = title, Content = ""})
return {SetText = function(text) pcall(function() paragraph:SetTitle(text) end) end}
end
StatusHiddenProgress = MakeStatus("Secret Quest : 0/39 Quests")
StatusHiddenQuest    = MakeStatus("Title Quest : ...")
StatusHiddenStep     = MakeStatus("Doing Quest : None")
StatusHiddenBoss     = MakeStatus("Title Awakened Boss : None")

do  -- khÃ³a cá»§a hub cÃ³ thá» ÄÃ£ ÄÆ°á»£c lÆ°u = true tá»« láº§n trÆ°á»c: reset Äá» noclip cá»§a hub khÃ´ng bá» káº¹t
local hs = HostSettings()
if hs then hs["Auto Secret Quest"] = false end
end

InstallAimHook()

-- LÃ m sáº¡ch khi ngÆ°á»i dÃ¹ng táº¯t háº³n script / respawn lá»i
game:GetService("Players").PlayerRemoving:Connect(function(player)
if player == localPlayer then NativePcall(SecretQuestShutdown) end
end)
end

setfenv(SecretQuestModule, SQ_ENV)
local okMod, errMod = pcall(SecretQuestModule)
if not okMod then
if _gg then _gg.AutoSecretQuestLoaded = nil end
warn("[Auto Secret Quest] Lá»i khá»i táº¡o:", errMod)
end
end)
if not okSQ then warn("[Auto Secret Quest] Load failed:", errSQ) end
end

-- Skill aim integration.
if type(getrawmetatable) == "function" and type(newcclosure) == "function" and type(setreadonly) == "function" then
    local ok, err = pcall(function()
        local mt = getrawmetatable(game)
        local previous = mt.__namecall
        setreadonly(mt, false)
        mt.__namecall = newcclosure(function(self, ...)
            local args = {...}
            if getnamecallmethod() == "FireServer" and self.Name == "RemoteEvent"
                and AimPos and tostring(AimPos.X) ~= "nan"
                and (Settings["Auto Secret Quest"] or Settings["Auto Aimbot"] or Settings["Auto Sea Event"] or Settings["Auto Attack Leviathan"] or Settings["Auto Shipwright"] or Settings["Auto Quest Dragon Hunter"]
                    or Settings["Auto Quest Dojo Trainer"]
                    or Settings["Auto Event Prehistoric Island"] or Settings["Fully Event Prehistoric Island"]
                    or Settings["Fully Trial Draco"] or Settings["Kill players When complete Trial"]
                    or Settings["Auto Upgrade Race V2-V3"] or Settings["Auto Trial"]) then
                if #args == 1 and typeof(args[1]) == "Vector3" then args[1] = AimPos.Position end
                if #args == 1 and typeof(args[1]) == "CFrame" then args[1] = AimPos end
            end
            return previous(self, unpack(args))
        end)
        setreadonly(mt, true)
    end)
    if not ok then warn("[SkiTaKi Merge] Aim hook:", err) end
end

return {
    MountFishing = MountImportedFishing, MountObservation = MountImportedObservation,
    SecretQuestPhysicsPaused = SecretQuestPhysicsPaused,
    FarmCakePrince = ImportedFarmCakePrince,
    Kill = ImportedKill, BringMob = BringMob, BringMobRaid = BringMobRaid,
    BringMobNearst = BringMobNearst, BringEnemy = ImportedBringEnemy,
    ResetBring = ResetImportedBring, IsMobAlive = IsMobAlive,
    DetectMob = DetectMob, CheckNameBoss = CheckNameBoss,
    DeleteIgnoredMob = DeleteIgnoredMob, DetectPartMobBring = DetectPartMobBring,
    sizepart = sizepart, getcenter = getcenter,
    ToggleNoclip = function() return BuyMeleeActive() or ToggleNoclip() end,
    MountBuyMeleeUI = MountBuyMeleeUI,
    MountSoulGuitarUI = MountSoulGuitarUI, SetSoulGuitarEnabled = SetSoulGuitarEnabled,
    GetYama = GetYama, GetTushita = GetTushita, GetCDK = GetCDK,
    AutoQuestDojo = AutoQuestDojo, AutoDragonHunter = AutoDragonHunter,
    GetCyborg = GetCyborg, UpgradeRaceV2AndV3 = UpgradeRaceV2AndV3,
    FullyDraco = FullyDraco, AutoTrialV4 = AutoTrialV4, FullyEventVolcano = FullyEventVolcano,
}

]=], "@SkiTaKi/licgadonglanh-import"))

		local v88 = v87[1]
		assert(v88, v87[2])
		setfenv(v88, obj)
		local v89 = table.pack(pcall(v88))
		v86 = v89[2]

		if not v89[1] then
			warn("[SkiTaKi Merge] Import failed:", v86)
			error("licgadonglanh integration failed: " .. tostring(v86))
		end

		genv.SkiTaKiImported = v86
	end

	BringMob = v86.BringMob
	getfenv().BringMobRaid = v86.BringMobRaid
	getfenv().BringMobNearst = v86.BringMobNearst
	local fn17

	fn17 = function(autoFactory)
		_G.AutoFactory = autoFactory
	end

	getfenv().BringEnemy = v86.BringEnemy
	getfenv().IsMobAlive = v86.IsMobAlive
	getfenv().DetectMob = v86.DetectMob
	getfenv().CheckNameBoss = v86.CheckNameBoss
	getfenv().DeleteIgnoredMob = v86.DeleteIgnoredMob
	getfenv().DetectPartMobBring = v86.DetectPartMobBring
	getfenv().sizepart = v86.sizepart
	local getcenter = v86.getcenter
	getfenv().getcenter = getcenter
	print("[SkiTaKi Merge] Expanded modules loaded: combat, sea, fruits, swords, dragon, volcano and races (no mastery)")
	Tabs.Info:AddSection("ThÃ´ng Tin ChÃ­nh")

	Tabs.Info:AddDiscordInvite({
		Title = "Sus Hub | Community",
		Description = "A community for Sus Hub Users - official scripts, updates, and suport in one place.",
		Banner = "rbxassetid://92560098917679",
		Logo = "rbxassetid://92560098917679",
		Invite = "https://discord.gg/Gd5zupYXc",
		Members = 1181,
		Online = 67,
	})

	Tabs.Info:AddSection("Tráº¡ng ThÃ¡i MÃ¡y Chá»§")

	fn7 = function(farmy)
		_G.farmy = farmy
	end

	ScriptStatus = Tabs.Info:AddParagraph({ Title = "Release Date", Content = "4/7/2026" })
	Time = Tabs.Info:AddParagraph({ Title = "Timezone", Content = "" })

	UpdateOS = function()
		local v87 = os.date("*t")
		local n_9 = v87.hour % 24
		local str2 = string.format("%02i:%02i:%02i %s", (n_9 - 1) % 12 + 1, v87.min, v87.sec, n_9 < 12 and "SÃ¡ng" or "Tá»i")
		local str3 = string.format("%02d/%02d/%04d", v87.day, v87.month, v87.year)
		local LocalizationService = game:GetService("LocalizationService")
		local localPlayer3 = game:GetService("Players").LocalPlayer
		local countryRegionCode

		if not getgenv().countryRegionCode then
			local v88 = table.pack(pcall(function()
				return LocalizationService:GetCountryRegionForPlayerAsync(localPlayer3)
			end))

			countryRegionCode = v88[2]

			if v88[1] then
				getgenv().countryRegionCode = countryRegionCode
			else
				getgenv().countryRegionCode = "Unknown"
			end
		else
			countryRegionCode = getgenv().countryRegionCode
		end

		Time:SetDesc(str3 .. " - " .. str2 .. " [ " .. countryRegionCode .. " ]")
	end

	task.spawn(function()
		while true do
			UpdateOS()
			wait(1)
		end
	end)

	local n_9 = 25200

	do
		local n_10 = 14400

		local function fn18(arg)
			local flag14 = type(arg) == "number"
			local v87 = flag14

			if flag14 then
				local flag15 = arg == arg
				local flag16 = flag15

				if flag15 then
					local huge = math.huge
					flag16 = math.abs(arg) < huge
				end

				v87 = flag16
			end

			return v87
		end

		local v87 = fn18

		local function fn19()
			local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
			local locations = worldOrigin and worldOrigin:FindFirstChild("Locations")
			if not locations then
				return nil
			end
			local v88 = nil
			local v89 = ipairs

			for v92, v93 in v89(locations:GetChildren()) do
				local v94 = v93:GetAttribute("TimeIn")

				if v87(v94) and (not v88 or v94 < v88) then
					v88 = v94
				end
			end

			return v88
		end

		local function fn20(arg)
			local max = math.max
			local v88 = max(0, math.floor(arg))
			return string.format("%dh %dm %ds", math.floor(v88 / 3600), math.floor(v88 / 60) % 60, v88 % 60)
		end

		local v88 = fn19
		Tabs.Info:AddSection({ "Status" })
		local v89 = Tabs.Info:AddParagraph({ Title = "Timer: --", Text = "" })
		local v90 = Tabs.Info:AddParagraph({ Title = "Server Timer: --", Text = "" })

		fn8 = function(farmTyrant)
			getgenv().FarmTyrant = farmTyrant
		end

		local v91 = nil

		local function fn21()
			local distributedGameTime = workspace.DistributedGameTime
			local v92 = v89
			local str2 = "Timer: " .. (v87(distributedGameTime) and fn20(distributedGameTime) or "N/A")
			v92:SetTitle(str2)
			local v94 = v88()
			local v96 = v94 and tick() - n_9 - v94

			if not v87(v96) or v96 < 0 then
				v90:SetTitle("Server Timer: N/A")
				v91:SetTitle("Next Time Spawn Fist of Darkness or God's Chalice: N/A")
				return
			end

			v90:SetTitle("Server Timer: " .. fn20(v96))
			v91:SetTitle("Next Time Spawn Fist of Darkness or God's Chalice: " .. fn20(n_10 - v96 % n_10))
		end

		v91 = Tabs.Info:AddParagraph({ Title = "Next Time Spawn Fist of Darkness or God's Chalice: --", Text = "" })
		local v92 = fn21

		fn9 = function(praying)
			_G.Praying = praying
		end

		task.spawn(function()
			while true do
				if not pcall(v92) then
					pcall(function()
						v90:SetTitle("Server Timer: N/A")
						v91:SetTitle("Next Time Spawn Fist of Darkness or God's Chalice: N/A")
					end)
				end

				task.wait(0.25)
			end
		end)
	end

	Miragecheck = Tabs.Info:AddParagraph({ Title = "Mysterious Island", Content = "Status: " })
	getfenv().previousStatus = ""
	local fn18

	do
		local function fn19()
			pcall(function()
				while true do
					wait(1)
					local status = game.Workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") ~= nil and "âï¸" or "âï¸"

					if status ~= previousStatus then
						Miragecheck:SetDesc("Status: " .. status)
						previousStatus = status
					end
				end
			end)
		end

		fn18 = function(autoBerryH)
			_G.AutoBerryH = autoBerryH
		end

		task.spawn(fn19)
	end

	fn10 = function(autoFarmBone)
		_G.AutoFarm_Bone = autoFarmBone
	end

	Kitsunecheck = Tabs.Info:AddParagraph({ Title = "Fox Island", Content = "Status: " })

	task.spawn(function()
		local str2 = ""

		while task.wait(1) do
			local status = game:GetService("Workspace").Map:FindFirstChild("KitsuneIsland") and "âï¸" or "âï¸"

			if status ~= str2 then
				Kitsunecheck:SetDesc("Status: " .. status)
				str2 = status
			end
		end
	end)

	CPrehistoriccheck = Tabs.Info:AddParagraph({ Title = "Dragon Island", Desc = "Status: " })

	task.spawn(function()
		local str2 = ""

		while task.wait(1) do
			local status = game.Workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island") and "âï¸" or "âï¸"

			if status ~= str2 then
				CPrehistoriccheck:SetDesc("Status: " .. status)
				str2 = status
			end
		end
	end)

	getfenv().FrozenIsland = Tabs.Info:AddParagraph({ Title = "Leviathan Island", Content = "Status: " })

	task.spawn(function()
		local str2 = ""

		while task.wait(1) do
			local status = game.Workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") and "âï¸" or "âï¸"

			if status ~= str2 then
				FrozenIsland:SetDesc("Status: " .. status)
				str2 = status
			end
		end
	end)

	MobCakePrince = Tabs.Info:AddParagraph({ Title = "Dimension Killed", Content = "" })

	task.spawn(function()
		while task.wait(1) do
			local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CakePrinceSpawner")
			local str2 = "Cake Prince: âï¸"

			if string.len(response) >= 86 then
				str2 = "Kill: " .. string.sub(response, 39, 41)
			end

			MobCakePrince:SetDesc(str2)
		end
	end)

	fn11 = function(farmEliteH)
		_G.FarmEliteH = farmEliteH
	end

	CheckRip = Tabs.Info:AddParagraph({ Title = "Rip_Indra", Content = "Status: " })

	task.spawn(function()
		local str2 = ""

		while task.wait(1) do
			local ripIndraTrueForm = game:GetService("ReplicatedStorage"):FindFirstChild("rip_indra True Form") or game:GetService("Workspace").Enemies:FindFirstChild("rip_indra") and "âï¸" or "âï¸"

			if ripIndraTrueForm ~= str2 then
				CheckRip:SetDesc("Status: " .. ripIndraTrueForm)
				str2 = ripIndraTrueForm
			end
		end
	end)

	CheckDoughKing = Tabs.Info:AddParagraph({ Title = "Dough King", Content = "Status: " })

	task.spawn(function()
		local str2 = ""

		while task.wait(1) do
			local doughKing = game:GetService("ReplicatedStorage"):FindFirstChild("Dough King") or game:GetService("Workspace").Enemies:FindFirstChild("Dough King") and "âï¸" or "âï¸"

			if doughKing ~= str2 then
				CheckDoughKing:SetDesc("Status: " .. doughKing)
				str2 = doughKing
			end
		end
	end)

	local fn19

	fn19 = function(level)
		_G.Level = level

		if level == true then
			alreadyTeleported = false
			teleporting = false
			farmRunning = false
			task.wait(0.1)
			farmRunning = true

			task.spawn(function()
				FarmLoop()
			end)
		else
			farmRunning = false
			teleporting = false
		end
	end

	EliteHunter = Tabs.Info:AddParagraph({ Title = "Elite Hunter", Content = "Status: " })

	task.spawn(function()
		local str2 = ""

		while true do
			local wait_ = task.wait

			if wait_(1) then
				local str3 = (game:GetService("ReplicatedStorage"):FindFirstChild("Diablo") or game:GetService("ReplicatedStorage"):FindFirstChild("Deandre") or game:GetService("ReplicatedStorage"):FindFirstChild("Urban") or game:GetService("Workspace").Enemies:FindFirstChild("Diablo") or game:GetService("Workspace").Enemies:FindFirstChild("Deandre") or game:GetService("Workspace").Enemies:FindFirstChild("Urban")) and "âï¸" or "âï¸"
				local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter", "Progress")

				if str3 ~= str2 then
					EliteHunter:SetDesc("Status: " .. str3 .. " | Killed: " .. response)
					str2 = str3
				end
			else
				break
			end
		end
	end)

	local fn20

	fn20 = function(farmEliteHunt)
		_G.FarmEliteHunt = farmEliteHunt
	end

	FM = Tabs.Info:AddParagraph({ Title = "Full Moon", Content = "" })

	task.spawn(function()
		while task.wait(1) do
			local moonTextureId = game:GetService("Lighting").Sky.MoonTextureId
			local str2 = "Moon: 0/5"

			if moonTextureId == "http://www.roblox.com/asset/?id=9709149431" then
				str2 = "Moon: 5/5"
			elseif moonTextureId == "http://www.roblox.com/asset/?id=9709149052" then
				str2 = "Moon: 4/5"
			elseif moonTextureId == "http://www.roblox.com/asset/?id=9709143733" then
				str2 = "Moon: 3/5"
			elseif moonTextureId == "http://www.roblox.com/asset/?id=9709150401" then
				str2 = "Moon: 2/5"
			elseif moonTextureId == "http://www.roblox.com/asset/?id=9709149680" then
				str2 = "Moon: 1/5"
			end

			FM:SetDesc(str2)
		end
	end)

	LegendarySword = Tabs.Info:AddParagraph({ Title = "Legendary Sword", Content = "Status: " })

	task.spawn(function()
		while task.wait(1) do
			local str2 = "Not Found Legend Swords"

			if game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1") then
				str2 = "Shisui"
			elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LegendarySwordDealer", "2") then
				str2 = "Wando"
			elseif game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LegendarySwordDealer", "3") then
				str2 = "Saddi"
			end

			LegendarySword:SetDesc(str2)
		end
	end)

	StatusBone = Tabs.Info:AddParagraph({ Title = "Bone", Content = "" })

	task.spawn(function()
		while task.wait(1) do
			local v87 = StatusBone
			local v88 = tostring
			local setDesc = v87.SetDesc
			setDesc(v87, "You Have: " .. v88(game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")) .. " Bones")
		end
	end)

	Tabs.Main:AddSection({ "Farming" })

	do
		local function fn21()
			local v87 = table.pack(pcall(function()
				local playerGui = localPlayer2.PlayerGui
				local flag14 = false
				local flag15 = false

				local function fn22(arg)
					if not arg then
						return
					end
					local text = ipairs

					for v89, v90 in text(arg:GetDescendants()) do
						if v90:IsA("TextLabel") and v90.Visible and v90.Text ~= "" then
							text = v90.Text

							for v94, v95 in text:gmatch("(%d+)%s*/%s*(%d+)") do
								text = true
								flag14 = text

								if tonumber(v94) < tonumber(v95) then
									flag15 = true
								end
							end
						end
					end
				end

				fn22(playerGui:FindFirstChild("TrackedQuestFrame"))
				local main_ = playerGui:FindFirstChild("Main")
				local quest = main_ and main_:FindFirstChild("Quest")

				if quest and quest.Visible then
					fn22(quest)
				end

				if flag14 then
					return flag15, true
				end

				if HasActiveQuest() then
					return true, false
				end

				if quest and quest.Visible then
					return true, false
				end
				return false, false
			end))

			local v88 = v87[2]
			local v89 = v87[3]
			if not v87[1] then
				return false, false
			end
			return v88 == true, v89 == true
		end

		getfenv()._FL_QuestUiActive = fn21
		getfenv()._FL_lastLog = 0

		getfenv()._FL_KillsNeeded = function(arg, arg2, arg3)
			local v87 = nil
			local v88 = arg
			local v89 = arg2

			local function fn22()
				local v90 = require
				local v91 = v90(game:GetService("ReplicatedStorage"):WaitForChild("Quests", 3))
				local v93 = v91[v88] and v91[v88][v89] and v91[v88][v89].Task
				if not v93 then
					return nil
				end

				if v93[v87] then
					return v93[v87]
				end
				local n_10 = 0
				local flag14 = pairs

				for v96, v97 in flag14(v93) do
					flag14 = type(v97) == "number"

					if flag14 then
						flag14 = n_10 + v97
						n_10 = flag14
					end
				end

				return n_10 > 0 and n_10 or nil
			end

			v87 = arg3
			local v90 = pcall
			local v91 = table.pack(v90(fn22))
			local v92 = v91[1]
			local flag14 = v92
			local v93 = v91[2]

			if v92 then
				flag14 = type(v93) == "number" and v93 > 0
			end

			if flag14 then
				return v93
			end
			return 8
		end
	end

	_FL_DumpUi = function()
		pcall(function()
			local trackedQuestFrame = localPlayer2.PlayerGui:FindFirstChild("TrackedQuestFrame")
			print("[FarmLevel] TrackedQuestFrame:", trackedQuestFrame ~= nil)

			if trackedQuestFrame then
				local v87 = ipairs

				for v90, v91 in v87(trackedQuestFrame:GetDescendants()) do
					if v91:IsA("TextLabel") then
						local visible = v91.Visible
						local text = v91.Text
						print("  ", v91:GetFullName(), visible, text)
					end
				end
			end
		end)
	end

	_FL_Log = function(...)
		local v87 = table.pack(select(1, ...))
		local v88 = _FL_lastLog
		if tick() - v88 < 2 then
			return
		end
		_FL_lastLog = tick()
		print("[FarmLevel]", unpack(v87))
	end

	FarmLoop = function()
		local flag14 = false
		getfenv().alreadyTeleported = flag14
		getfenv().teleporting = false
		getfenv().FarmPos = nil
		getfenv().lastQuestAccept = 0
		local v87 = nil
		local v88 = nil
		local v89 = nil
		local v90 = nil
		local n_10 = 0
		local n_11 = 8
		local flag15 = false
		local now2 = nil
		local tbl4 = {}

		local function fn21(arg)
			local v91 = _FL_QuestUiActive
			local v92 = arg
			local v93 = table.pack(v91())
			local v94 = v93[2]

			if v93[1] then
				flag15 = true
				now2 = nil
				return true
			end

			if v94 or flag15 then
				local v98 = lastQuestAccept
				if tick() - v98 < 2.5 then
					return true
				end
				now2 = now2 or tick()
				return tick() - now2 < 0.7
			end

			if v90 == v92 then
				local v99 = lastQuestAccept
				return tick() - v99 < 4 or n_10 < n_11
			end
			return false
		end

		while true do
			local level = farmRunning and _G.Level

			if level then
				task.wait(Sec)

				local v93 = table.pack(pcall(function()
					local character = v87.Character
					if not character then
						return
					end
					local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
					if not humanoidRootPart then
						return
					end
					humanoidRootPart.Anchored = false
					local value = v87.Data.Level.Value
					local v93 = IsInSubmergedIsland()
					local v94 = IsInThirdSea()
					local v95 = tick
					local v96 = v95()

					if not v88 or v96 - v89 > 0.5 then
						v88 = QuestNeta()
						v95 = v96
						v89 = v95
					end

					local v97 = v95
					local flag18 = not v88[1] or not v88[4] or not v88[6]
					local v98 = v97
					if flag18 then
						_FL_Log("QuestCheck khong co du lieu cho level", value)
						return
					end
					local str7 = tostring(v88[3]) .. ":" .. tostring(v88[2])
					local v99 = v98
					local flag19 = v90 == str7 and v96 - lastQuestAccept < 4
					local v100 = v99
					local v101 = fn21(str7)
					local v102 = v101
					local v103 = v100

					if not v101 then
						v102 = flag19
					end

					local v105 = v103
					local flag20 = v102 and not flag19 and v90 ~= str7
					local v106 = v105

					if flag20 then
						local v107 = GetQuestTitle()
						local v108 = v106
						local str8 = tostring(v88[5] or v88[1] or "")
						local v110 = v108
						local flag21 = v107 ~= ""
						local v111 = flag21

						if flag21 then
							local flag22 = str8 ~= ""
							local v113 = flag22

							if flag22 then
								local flag23 = v96 - lastQuestAccept > QUEST_ACCEPT_GRACE
								local v115 = flag23

								if flag23 then
									local flag24 = not string.find(string.lower(v107), string.lower(str8), 1, true)
									local flag25 = flag24

									if flag24 then
										local find = string.find
										local v117 = string.lower(v107)
										local lower = string.lower
										flag25 = not find(v117, lower(str8:sub(1, math.max(#str8 - 1, 1))), 1, true)
									end

									v115 = flag25
								end

								v113 = v115
							end

							v111 = v113
						end

						v106 = v110

						if v111 then
							_FL_Log("Quest cu khong khop, huy:", v107, "|", str8)
							replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
							task.wait(0.5)
							v88 = nil
							v90 = nil
							return
						end
					end

					if v93 then
						alreadyTeleported = true
						teleporting = false
					end

					local v107 = v106
					local v108 = value >= 2600 and v94 and not v93 and not alreadyTeleported and not teleporting
					local v109 = v107

					if v108 then
						teleporting = true
						local cframe = CFrame.new(-16269.1016, 29.5177539, 1372.3204)

						repeat
							task.wait(Sec)

							if (humanoidRootPart.Position - cframe.Position).Magnitude > 5 then
								_tp(cframe)
							end
						until not farmRunning or not _G.Level or (humanoidRootPart.Position - cframe.Position).Magnitude <= 5

						if not farmRunning or not _G.Level then
							teleporting = false
							return
						end
						task.wait(0.5)

						if (humanoidRootPart.Position - cframe.Position).Magnitude <= 5 then
							pcall(function()
								Remotes.RFSubmarineWorkerSpeak:InvokeServer("TravelToSubmergedIsland")
							end)
						end

						local now3 = tick()

						repeat
							task.wait(Sec)
						until IsInSubmergedIsland() or tick() - now3 > 10 or not farmRunning or not _G.Level

						if IsInSubmergedIsland() then
							alreadyTeleported = true
						end

						teleporting = false
						return
					end

					if not v102 then
						if v90 == str7 then
							v90 = nil
						end

						local v110 = v88[6]
						if (humanoidRootPart.Position - v110.Position).Magnitude > 5 then
							_tp(v110)
							return
						end

						if pcall(function()
							replicated.Remotes.CommF_:InvokeServer("StartQuest", v88[3], v88[2])
						end) then
							lastQuestAccept = tick()
							v90 = str7
							n_10 = 0
							tbl4 = {}
							flag15 = false
							now2 = nil
							n_11 = _FL_KillsNeeded(v88[3], v88[2], v88[1])
							_FL_Log("Da nhan quest", v88[3], v88[2], "-> di farm", v88[1])
							task.delay(1.5, _FL_DumpUi)
						end

						return
					end

					if v88[1] ~= v87 then
						FarmPos = nil
						v87 = v88[1]
					end

					local v110 = v88[1]

					local function fn22()
						local v111 = pairs

						for v114, v115 in v111(workspace.Enemies:GetChildren()) do
							if Attack.Alive(v115) and v115.Name == v110 and v115:FindFirstChild("HumanoidRootPart") then
								return v115
							end
						end

						return nil
					end

					local v111 = fn22()

					if v111 then
						while true do
							task.wait(Sec)
							local v112 = v109
							local flag22 = not farmRunning or not _G.Level
							local v113 = v112

							if flag22 then
								break
							else
								local v114 = pairs

								for v117, v118 in v114(workspace.Enemies:GetChildren()) do
									local humanoidRootPart2 = v118:FindFirstChild("HumanoidRootPart")

									if humanoidRootPart2 and v118.Name == v110 and Attack.Alive(v118) and (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude < 100 then
										v110[v118] = true
									end
								end

								for v120 in pairs(v110) do
									local v121 = v120

									if not Attack.Alive(v121) then
										n_10 += 1
										v110[v121] = nil
									end
								end

								local n_12, v121, flag23, v122, flag24, flag25

								if not Attack.Alive(v111) then
									v111 = fn22()

									if not v111 then
										break
									else
										n_12 = v111.HumanoidRootPart.CFrame * CFrame.new(0, 10, 0)

										if (humanoidRootPart.Position - n_12.Position).Magnitude > 5 then
											_tp(n_12)
										end

										Attack.Kill(v111, _G.Level)
										v121 = v113
										flag23 = not farmRunning
										v122 = flag23

										if not flag23 then
											flag24 = not _G.Level
											flag25 = flag24 or not fn21(str7)
											v122 = flag25
										end

										v109 = v121
										if not v122 then
											continue
										end
									end
								else
									n_12 = v111.HumanoidRootPart.CFrame * CFrame.new(0, 10, 0)

									if (humanoidRootPart.Position - n_12.Position).Magnitude > 5 then
										_tp(n_12)
									end

									Attack.Kill(v111, _G.Level)
									v121 = v113
									flag23 = not farmRunning
									v122 = flag23

									if not flag23 then
										flag24 = not _G.Level
										flag25 = flag24 or not fn21(str7)
										v122 = flag25
									end

									v109 = v121
									if not v122 then
										continue
									end
								end
							end

							break
						end
					else
						local v112 = v88[4]

						if (humanoidRootPart.Position - v112.Position).Magnitude > 5 then
							_tp(v112)
						else
							_FL_Log("Dang cho quai spawn tai bai", v110)
						end
					end
				end))

				local v94 = v93[2]

				if not v93[1] then
					local v95 = warn
					v95("[FarmLevel] LOI:", tostring(v94))
				end

				continue
			end

			break
		end

		farmRunning = false
		getfenv().teleporting = false
		getfenv().FarmPos = nil
	end

	do
		local function fn21(autoFarmNear)
			_G.AutoFarmNear = autoFarmNear
		end

		FarmLevel = Tabs.Main:AddToggle({
			Name = "Auto Farm Level",
			Flag = "FarmLevel",
			Description = "",
			Default = false,
			Callback = fn19,
		})

		ClosetMons = Tabs.Main:AddToggle({
			Name = "Auto Farm Near",
			Flag = "ClosetMons",
			Description = "",
			Default = false,
			Callback = fn21,
		})
	end

	task.spawn(function()
		while task.wait(0.1) do
			pcall(function()
				if _G.AutoFarmNear then
					local v87 = pairs

					for v90, v91 in v87(workspace.Enemies:GetChildren()) do
						local humanoid = v91:FindFirstChild("Humanoid")
						local v92 = v91:FindFirstChild("HumanoidRootPart")

						if humanoid and v92 and humanoid.Health > 0 then
							repeat
								task.wait(0.1)
								local kill = Attack.Kill
								kill(v91, _G.AutoFarmNear)
							until not _G.AutoFarmNear or not v91.Parent or humanoid.Health <= 0
						end
					end
				end
			end)
		end
	end)

	FactoryRaids = Tabs.Main:AddToggle({
		Name = "Auto Factory Raid",
		Flag = "FactoryRaids",
		Description = "",
		Default = false,
		Callback = fn17,
	})

	task.spawn(function()
		while task.wait(Sec) do
			pcall(function()
				if _G.AutoFactory then
					local Core = GetConnectionEnemies("Core")

					if Core then
						repeat
							task.wait(0.15)
							EquipWeapon(_G.SelectWeapon)
							local v87 = _tp
							v87(CFrame.new(448.46756, 199.356781, -441.389252))
						until Core.Humanoid.Health <= 0 or _G.AutoFactory == false
					else
						local v87 = _tp
						v87(CFrame.new(448.46756, 199.356781, -441.389252))
					end
				end
			end)
		end
	end)

	_G.AutoRaidCastle = false
	local fn21

	do
		local tbl4 = {
			"Galley Pirate",
			"Galley Captain",
			"Raider",
			"Mercenary",
			"Vampire",
			"Zombie",
			"Snow Trooper",
			"Winter Warrior",
			"Lab Subordinate",
			"Horned Warrior",
			"Magma Ninja",
			"Lava Pirate",
			"Ship Deckhand",
			"Ship Engineer",
			"Ship Steward",
			"Ship Officer",
			"Arctic Warrior",
			"Snow Lurker",
			"Sea Soldier",
			"Water Fighter",
		}

		fn21 = function(autoBerry)
			_G.AutoBerry = autoBerry
		end

		local cframe = CFrame.new(-5496.17432, 313.768921, -2841.53027)

		local function fn22(autoFarmChest)
			_G.AutoFarmChest = autoFarmChest
		end

		local vector = Vector3.new(-5539.3115234375, 313.80053710938, -2972.3723144531)
		local flag14 = false

		fn12 = function(autoRandomBone)
			_G.Auto_Random_Bone = autoRandomBone
		end

		task.spawn(function()
			while task.wait(0.4) do
				while _G.AutoRaidCastle do
					if flag14 then
						break
					else
						pcall(function()
							local character = localPlayer2.Character
							if not character then
								return
							end
							local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
							local humanoid = character:FindFirstChildOfClass("Humanoid")
							local flag15 = not humanoidRootPart
							local v87 = humanoid
							if flag15 or not v87 or v87.Health <= 0 then
								return
							end
							local magnitude = (vector - humanoidRootPart.Position).Magnitude

							if magnitude > 500 then
								_tp(cframe)
								task.wait(1.5)
								return
							end

							local v89 = nil
							local enemies = workspace:FindFirstChild("Enemies")
							if not enemies then
								return
							end
							local v90 = ipairs

							for v93, v94 in v90(enemies:GetChildren()) do
								if table.find(tbl4, v94.Name) then
									local humanoidRootPart2 = v94:FindFirstChild("HumanoidRootPart")
									local v95 = humanoidRootPart2
									local v96 = v94:FindFirstChild("Humanoid")

									if humanoidRootPart2 then
										v95 = v96 and v96.Health > 0
									end

									if v95 then
										if (humanoidRootPart2.Position - vector).Magnitude <= 600 then
											v89 = v94
											break
										end
									end
								end
							end

							if v89 then
								flag14 = true

								task.spawn(function()
									local now2 = tick()
									local wait_ = v89
									local humanoidRootPart2 = wait_:FindFirstChild("HumanoidRootPart")

									if humanoidRootPart2 then
										wait_ = _tp
										wait_(humanoidRootPart2.CFrame * CFrame.new(0, 10, 0))
									end

									while _G.AutoRaidCastle and v89.Parent and v89:FindFirstChild("Humanoid") and v89.Humanoid.Health > 0 and tick() - now2 < 8 do
										local humanoidRootPart3 = localPlayer2.Character and localPlayer2.Character:FindFirstChild("HumanoidRootPart")
										local humanoidRootPart4 = v89:FindFirstChild("HumanoidRootPart")

										if humanoidRootPart4 and humanoidRootPart3 then
											if (humanoidRootPart3.Position - humanoidRootPart4.Position).Magnitude > 20 then
												_tp(humanoidRootPart4.CFrame * CFrame.new(0, 10, 0))
											end

											pcall(function()
												Attack.Kill(v89, _G.AutoRaidCastle)
											end)
										end

										wait_ = task.wait
										wait_(0.15)
									end

									flag14 = false
								end)
							elseif magnitude > 50 then
								_tp(cframe)
								task.wait(1)
							end
						end)

						if not true then
							continue
						end
					end

					break
				end
			end
		end)

		local function fn23(stopWhenChalice)
			_G.StopWhenChalice = stopWhenChalice
		end

		local function fn24(autoRaidCastle)
			_G.AutoRaidCastle = autoRaidCastle

			if not autoRaidCastle then
				task.wait(0.35)
				flag14 = false
			else
				flag14 = false
			end
		end

		fn13 = function(tryLucky)
			_G.TryLucky = tryLucky
		end

		local function fn25(autoEctoplasm)
			_G.AutoEctoplasm = autoEctoplasm
		end

		getfenv().CastleRaids = Tabs.Main:AddToggle({
			Name = "Auto Castle Raid",
			Flag = "CastleRaids",
			Description = "",
			Default = false,
			Callback = fn24,
		})

		fn14 = function(selectMaterial)
			getgenv().SelectMaterial = selectMaterial
		end

		getfenv().Ecto = Tabs.Main:AddToggle({
			Name = "Auto Farm Ectoplasm",
			Flag = "Ecto",
			Description = "",
			Default = false,
			Callback = fn25,
		})

		task.spawn(function()
			while task.wait(Sec) do
				pcall(function()
					if _G.AutoEctoplasm then
						local v87 = GetConnectionEnemies({ "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer", "Arctic Warrior" })

						if Attack.Alive(v87) then
							repeat
								task.wait(0.1)
								local kill = Attack.Kill
								kill(v87, _G.AutoEctoplasm)
							until not _G.AutoEctoplasm or not v87.Parent or v87.Humanoid.Health <= 0
						else
							local commF = replicated.Remotes.CommF_
							commF:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
						end
					end
				end)
			end
		end)

		Tabs.Main:AddSection({ "Collect Chest" })

		ChestTW = Tabs.Main:AddToggle({
			Name = "Auto Collect Chest",
			Flag = "ChestTW",
			Description = "",
			Default = false,
			Callback = fn22,
		})

		task.spawn(function()
			while task.wait() do
				if _G.AutoFarmChest then
					pcall(function()
						local CollectionService_ = game:GetService("CollectionService")
						local character = game:GetService("Players").LocalPlayer.Character
						if not character or not character:FindFirstChild("HumanoidRootPart") then
							return
						end
						local position = character.HumanoidRootPart.Position
						local v87 = math
						local tagged = CollectionService_:GetTagged("_ChestTagged")
						local huge = v87.huge
						local v88 = nil
						local magnitude = pairs

						for v91, v92 in magnitude(tagged) do
							if v92 and (v92:IsA("BasePart") or v92:IsA("Model")) then
								magnitude = (v92:GetPivot().Position - position).Magnitude
								local v94 = magnitude

								if not SelectedIsland or v92:IsDescendantOf(SelectedIsland) then
									if not v92:GetAttribute("IsDisabled") and v94 < huge then
										magnitude = v94
										huge = magnitude
										v88 = v92
									end
								end
							end
						end

						if v88 then
							local pivot = v88:GetPivot()
							_tp(pivot)
						end
					end)
				end
			end
		end)

		StopI = Tabs.Main:AddToggle({
			Name = "Stop When Item Obtained",
			Flag = "StopI",
			Description = "",
			Default = true,
			Callback = fn23,
		})
	end

	task.spawn(function()
		while true do
			local wait_ = task.wait

			if wait_(0.2) then
				if _G.StopWhenChalice and (_G.AutoFarmChest or _G.AutoChestBP) then
					pcall(function()
						if GetBP("God's Chalice") or GetBP("Sweet Chalice") or GetBP("Fist of Darkness") then
							_G.AutoFarmChest = false
							_G.AutoChestBP = false
						end
					end)
				end
			else
				break
			end
		end
	end)

	Tabs.Main:AddSection({ "Collect Berry" })

	Berry = Tabs.Main:AddToggle({
		Name = "Auto Collect Berry",
		Flag = "Berry",
		Description = "",
		Default = false,
		Callback = fn21,
	})

	task.spawn(function()
		while task.wait(Sec) do
			if _G.AutoBerry then
				local CollectionService_ = game:GetService("CollectionService")
				local localPlayer3 = game:GetService("Players").LocalPlayer
				local tagged = CollectionService_:GetTagged("BerryBush")
				local n_10 = #tagged

				for n_11 = 1, n_10 do
					local v87 = tagged[n_11]
					local v88 = pairs

					for v91, v92 in v88(v87:GetAttributes()) do
						if not BerryArray or table.find(BerryArray, v92) then
							local v93 = _tp
							v93(v87.Parent:GetPivot())
							local n_12 = #tagged

							for n_13 = 1, n_12 do
								local v94 = pairs

								for v97, v98 in v94(tagged[n_13]:GetChildren()) do
									if not BerryArray or table.find(BerryArray, v98) then
										_tp(v98.WorldPivot)
										fireproximityprompt(v98.ProximityPrompt, math.huge)
									end
								end
							end
						end
					end
				end
			end
		end
	end)

	BerryH = Tabs.Main:AddToggle({
		Name = "Auto Collect Berry + Server Hop",
		Flag = "BerryH",
		Description = "",
		Default = false,
		Callback = fn18,
	})

	task.spawn(function()
		while task.wait(Sec) do
			if _G.AutoBerryH then
				local CollectionService_ = game:GetService("CollectionService")
				local localPlayer3 = game:GetService("Players").LocalPlayer
				local tagged = CollectionService_:GetTagged("BerryBush")

				if #tagged == 0 then
					local TeleportService_ = game:GetService("TeleportService")
					local tbl4 = nil

					local function fn22()
						local HttpService_ = game:GetService("HttpService")
						local jsonDecode = HttpService_.JSONDecode
						tbl4 = jsonDecode(HttpService_, game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
					end

					tbl4 = {}

					if table.pack(pcall(fn22))[1] and tbl4.data then
						for v90, v91 in pairs(tbl4.data) do
							if v91.playing < v91.maxPlayers and v91.id ~= game.JobId then
								TeleportService_:TeleportToPlaceInstance(game.PlaceId, v91.id, localPlayer3)
								break
							end
						end
					end
				else
					local n_10 = #tagged

					for n_11 = 1, n_10 do
						local v87 = tagged[n_11]
						local v88 = pairs

						for v91, v92 in v88(v87:GetAttributes()) do
							if not BerryArray or table.find(BerryArray, v92) then
								local v93 = _tp
								v93(v87.Parent:GetPivot())
								local n_12 = #tagged

								for n_13 = 1, n_12 do
									local v94 = pairs

									for v97, v98 in v94(tagged[n_13]:GetChildren()) do
										if not BerryArray or table.find(BerryArray, v98.Name) then
											_tp(v98.WorldPivot)
											fireproximityprompt(v98.ProximityPrompt, math.huge)
										end
									end
								end
							end
						end
					end
				end
			end
		end
	end)

	Tabs.Main:AddSection({ "Farm Elite Hunter" })
	Process = Tabs.Main:AddParagraph({ Title = "Elites Process ", Content = "" })

	task.spawn(function()
		while task.wait(Sec) do
			pcall(function()
				Process:SetDesc("Elite Procress :  " .. replicated.Remotes.CommF_:InvokeServer("EliteHunter", "Progress"))
			end)
		end
	end)

	EliteHunter = Tabs.Main:AddParagraph({ Title = "Elite Spawned", Content = "Status: " })

	task.spawn(function()
		local str2 = ""

		while true do
			local wait_ = task.wait

			if wait_(1) then
				local str3 = (game:GetService("ReplicatedStorage"):FindFirstChild("Diablo") or game:GetService("ReplicatedStorage"):FindFirstChild("Deandre") or game:GetService("ReplicatedStorage"):FindFirstChild("Urban") or game:GetService("Workspace").Enemies:FindFirstChild("Diablo") or game:GetService("Workspace").Enemies:FindFirstChild("Deandre") or game:GetService("Workspace").Enemies:FindFirstChild("Urban")) and "âï¸" or "âï¸"
				local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter", "Progress")

				if str3 ~= str2 then
					EliteHunter:SetDesc("Status: " .. str3 .. " | Killed: " .. response)
					str2 = str3
				end
			else
				break
			end
		end
	end)

	EliteQ = Tabs.Main:AddToggle({
		Name = "Auto Farm Elite",
		Flag = "EliteQ",
		Description = "",
		Default = false,
		Callback = fn20,
	})
end

local Players, str, fn15

do
	task.spawn(function()
		while task.wait(1) do
			pcall(function()
				if _G.FarmEliteHunt then
					if not HasQuest() then
						local response = replicated.Remotes.CommF_:InvokeServer("EliteHunter")
						if response == nil or string.find(response, "Cooldown") then
							wait(10)
							return
						end
						task.wait(1)
					else
						local v76 = nil
						local find = pairs

						for v79, v80 in find({ "Diablo", "Urban", "Deandre" }) do
							find = string.find

							if find(questTitle, v80) then
								find = v80
								v76 = find
								break
							end
						end

						if v76 then
							local v80 = nil
							local v81 = pairs

							for v84, v85 in v81(replicated:GetChildren()) do
								if v85.Name == v76 and v85:FindFirstChild("HumanoidRootPart") then
									v80 = v85
									break
								end
							end

							local v85 = pairs

							for v88, v89 in v85(Enemies:GetChildren()) do
								if v89.Name == v76 and Attack.Alive(v89) then
									v80 = v89
									break
								end
							end

							if v80 and v80:FindFirstChild("HumanoidRootPart") then
								_tp(v80.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

								repeat
									wait()
									Attack.Kill(v80, _G.FarmEliteHunt)
								until not _G.FarmEliteHunt or not v80.Parent or v80.Humanoid.Health <= 0 or not HasQuest()
							else
								wait(5)
							end
						else
							replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
						end
					end
				end
			end)
		end
	end)

	local v76, v77, v78

	do
		local function fn16()
			local HttpService_ = game:GetService("HttpService")
			local TeleportService_ = game:GetService("TeleportService")
			local placeId = game.PlaceId
			local str3 = ""
			local flag12 = false

			while true do
				local data = pcall

				local v79, v80 = data(function()
					return game:HttpGet("https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100&cursor=" .. str3)
				end)

				if v79 and v80 then
					local data2 = HttpService_:JSONDecode(v80)
					data = data2.data

					if data then
						data = pairs

						for v83, v84 in data(data2.data) do
							if v84.playing < v84.maxPlayers and v84.id ~= game.JobId then
								data = true
								flag12 = data
								TeleportService_:TeleportToPlaceInstance(placeId, v84.id)
								break
							end
						end

						str3 = data2.nextPageCursor or ""
					end
				end

				local flag13 = not str3
				if not (flag13 or flag12) then
					continue
				end
				break
			end
		end

		EliteH = Tabs.Main:AddToggle({
			Name = "Auto Farm Elite + Server Hop",
			Flag = "EliteH",
			Description = "",
			Default = false,
			Callback = fn11,
		})

		local function fn17(arg)
			local v79 = arg and arg.Parent and not arg:FindFirstChild("VehicleSeat") and arg:FindFirstChild("Humanoid") and arg.Humanoid.Health > 0 and arg:FindFirstChild("HumanoidRootPart")
			return v79
		end

		local v79 = fn16

		task.spawn(function()
			while task.wait(1) do
				pcall(function()
					if _G.FarmEliteH then
						if not HasQuest() then
							local response = replicated.Remotes.CommF_:InvokeServer("EliteHunter")
							if response == nil or string.find(response, "Cooldown") then
								v79()
								return
							end
							task.wait(1)
						else
							local v80 = nil
							local find = pairs

							for v83, v84 in find({ "Diablo", "Urban", "Deandre" }) do
								find = string.find

								if find(questTitle, v84) then
									find = v84
									v80 = find
									break
								end
							end

							if v80 then
								local v84 = nil
								local v85 = pairs

								for v88, v89 in v85(replicated:GetChildren()) do
									if v89.Name == v80 and v89:FindFirstChild("HumanoidRootPart") then
										v84 = v89
										break
									end
								end

								local v89 = pairs

								for v92, v93 in v89(workspace.Enemies:GetChildren()) do
									if v93.Name == v80 and Attack.Alive(v93) then
										v84 = v93
										break
									end
								end

								if v84 and v84:FindFirstChild("HumanoidRootPart") then
									_tp(v84.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

									repeat
										wait()
										Attack.Kill(v84, _G.FarmEliteH)
									until not _G.FarmEliteH or not v84.Parent or v84.Humanoid.Health <= 0 or not HasQuest()
								else
									task.wait(5)
									v79()
								end
							else
								replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
								task.wait(1)
								v79()
							end
						end
					end
				end)
			end
		end)

		v76 = nil

		local function fn18(arg)
			local character = localPlayer2.Character
			if not character then
				return
			end
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart then
				return
			end
			local enemies = workspace:FindFirstChild("Enemies")
			if not enemies then
				return
			end
			local tbl4 = {}
			local v82 = ipairs
			local tbl5 = typeof(arg) == "table" and arg or { arg }

			for v85, v86 in v82(tbl5) do
				tbl4[v86] = true
			end

			local huge = math.huge
			local v86 = nil
			local v87 = ipairs

			for v90, v91 in v87(enemies:GetChildren()) do
				if tbl4[v91.Name] then
					local v92 = v91:FindFirstChildOfClass("Humanoid")
					local humanoidRootPart2 = v91:FindFirstChild("HumanoidRootPart") or v91.PrimaryPart

					if v92 and v92.Health > 0 and humanoidRootPart2 then
						local magnitude = (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude

						if magnitude < huge then
							huge = magnitude
							v86 = v91
						end
					end
				end
			end

			return v86
		end

		local function fn19(...)
			return replicated.Remotes.CommF_:InvokeServer(select(1, ...))
		end

		local function fn20(arg)
			local pmtHubCache = workspace:FindFirstChild("PMTHubCache")
			local mobSpawns = pmtHubCache and pmtHubCache:FindFirstChild("MobSpawns")
			if not mobSpawns then
				return
			end
			local children = mobSpawns:GetChildren()

			local function fn21(arg2)
				local v81 = arg2
				local flag13 = typeof(arg) == "string" and v81.Name:lower() == arg:lower() or typeof(arg) == "table" and table.find(arg, v81.Name)
				return flag13
			end

			local character = localPlayer2.Character
			local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart then
				return
			end
			local v80 = v76(arg)

			if v80 then
				local humanoidRootPart2 = v80:FindFirstChild("HumanoidRootPart")
				if humanoidRootPart2 and (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude < 10 then
					return
				end
			end

			local v81 = nil
			local huge = math.huge
			local flag12 = ipairs

			for v84, v85 in flag12(children) do
				flag12 = fn21(v85)

				if flag12 then
					local cFrame = v85:IsA("Model") and v85:GetPivot() or v85.CFrame
					local magnitude = (humanoidRootPart.Position - cFrame.Position).Magnitude
					flag12 = magnitude < huge

					if flag12 then
						v81 = cFrame
						flag12 = magnitude
						huge = flag12
					end
				end
			end

			if not v81 then
				return
			end
			PosMon = v81.Position
			local n_8 = v81 * CFrame.new(0, 36, 0)

			for n_9 = 1, 12 do
				task.wait()
				local character2 = localPlayer2.Character
				local humanoidRootPart2 = character2 and character2:FindFirstChild("HumanoidRootPart")
				if not humanoidRootPart2 then
					return
				end

				if (humanoidRootPart2.Position - n_8.Position).Magnitude <= 5 then
					return
				end
				local v86 = v76(arg)

				if v86 then
					local humanoidRootPart3 = v86:FindFirstChild("HumanoidRootPart")
					if humanoidRootPart3 and (humanoidRootPart3.Position - humanoidRootPart2.Position).Magnitude < 100 then
						return
					end
				end

				_tp(n_8)
			end
		end

		v76 = fn18
		v77 = fn17

		local function fn21()
			if not pcall(function()
				local v80 = require
				local v82 = v80(replicated:WaitForChild("Quests"))
				local pmtHubCache = workspace:FindFirstChild("PMTHubCache")

				if not pmtHubCache then
					pmtHubCache = Instance.new("Folder")
					pmtHubCache.Name = "PMTHubCache"
					pmtHubCache.Parent = workspace
				end

				local mobSpawns = pmtHubCache:FindFirstChild("MobSpawns")

				if mobSpawns then
					mobSpawns:Destroy()
				end

				local folder = Instance.new("Folder")
				folder.Name = "MobSpawns"
				local v83 = folder
				v83.Parent = pmtHubCache
				local name

				if workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("EnemySpawns") then
					v83 = next
					local v84 = table.pack(workspace._WorldOrigin.EnemySpawns:GetChildren())
					local v85 = v84[2]
					local v86 = v83
					local v87 = v84[1]

					while true do
						local v88
						v85, v88 = v86(v87, v85)

						if v85 then
							local clone = v88:Clone()
							name = clone.Name:gsub(" %pLv. %d+%p", "")
							clone.Name = name
							clone.Parent = folder
						else
							break
						end
					end
				end

				local tbl4 = {}
				local tbl5 = {}
				local v84 = v82
				local v85 = next
				local v86 = nil

				while true do
					local v87
					v86, v87 = v85(v84, v86)

					if v86 then
						local v88 = next
						name = nil
						local v89 = v87

						while true do
							local v90
							name, v90 = v88(v89, name)

							if name then
								local v91 = next
								local task_ = v90.Task
								local v92 = nil

								while true do
									local v93
									v92, v93 = v91(task_, v92)

									if v92 then
										local v95 = v92

										if v93 > 1 and not tbl4[v95] then
											tbl4[v95] = true
											tbl5[#tbl5 + 1] = v95
										end
									else
										break
									end
								end
							else
								break
							end
						end
					else
						break
					end
				end

				local function fn22(arg)
					if not table.find(tbl5, arg.Name) then
						return
					end

					if arg:IsA("Model") and arg:FindFirstChild("HumanoidRootPart") then
						local part = Instance.new("Part")
						part.Name = arg.Name
						part.Anchored = true
						part.CanCollide = false
						part.Transparency = 1
						part.Size = Vector3.one
						part.CFrame = arg.HumanoidRootPart.CFrame
						part.Parent = folder
					elseif arg:IsA("Part") then
						arg:Clone().Parent = folder
					end
				end

				local v87 = next
				local children, v88 = workspace.Enemies:GetChildren()

				while true do
					local v89
					v88, v89 = v87(children, v88)

					if v88 then
						name = fn22
						name(v89)
					else
						break
					end
				end

				local v89 = next
				local children2, v90 = replicated:GetChildren()

				while true do
					local v91
					v90, v91 = v89(children2, v90)

					if v90 then
						fn22(v91)
					else
						break
					end
				end

				if getnilinstances then
					local v91 = next
					local v92, v93 = getnilinstances()

					while true do
						local v94
						v93, v94 = v91(v92, v93)

						if v93 then
							local v95 = v94

							local function fn23()
								if v95:FindFirstChild("Humanoid") then
									fn22(v95)
								end
							end

							pcall(fn23)
						else
							break
						end
					end
				end
			end) then
				warn("[Farm Cake/Bone] CreateCacheFolder tháº¥t báº¡i - cÃ³ thá» thiáº¿u module Quests hoáº·c _WorldOrigin.EnemySpawns")
			end
		end

		fn21()
		v78 = fn20
	end

	_G.farmy = 10
	local fn16

	do
		local function fn17(autoDoughKing)
			_G.AutoDoughKing = autoDoughKing
		end

		Tabs.Settings:AddSlider({
			Name = "Pos Y",
			Flag = "FarmYCakeBone",
			Description = "",
			Min = 1,
			Max = 30,
			Default = 10,
			Rounding = 0,
			Callback = fn7,
		})

		local function fn18(autoCakePrince)
			_G.Auto_Cake_Prince = autoCakePrince

			if not autoCakePrince then
				StopTween()
			end
		end

		Tabs.Main:AddSection({ "Farming Cake" })

		local function fn19(doughv2)
			_G.Doughv2 = doughv2
		end

		MobKilled = Tabs.Main:AddParagraph({ Title = "Cake Prince:", Content = "" })

		task.spawn(function()
			while task.wait(0.2) do
				pcall(function()
					local v79 = string.match(replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner"), "%d+")

					if v79 then
						MobKilled:SetDesc(" Killed : " .. 500 - v79)
					end
				end)
			end
		end)

		Cake = Tabs.Main:AddToggle({
			Name = "Auto Farm Cake Prince",
			Flag = "Cake",
			Description = "",
			Default = false,
			Callback = fn18,
		})

		local v79 = nil

		local function fn20(autoSpawnCP)
			_G.AutoSpawnCP = autoSpawnCP
		end

		local n_8 = -math.huge

		fn16 = function(farmPhaBinh)
			getgenv().FarmPhaBinh = farmPhaBinh
		end

		task.spawn(function()
			while task.wait(0.1) do
				local str3 = "Äang táº¯t"

				if _G.Auto_Cake_Prince then
					local v80 = table.pack(pcall(function()
						local skiTaKiImported = getgenv().SkiTaKiImported
						assert(skiTaKiImported and skiTaKiImported.FarmCakePrince, "Cake Prince donor adapter not loaded")
						return skiTaKiImported.FarmCakePrince()
					end))

					local v81 = v80[2]

					if v80[1] then
						str3 = v81 or "Äang cháº¡y"
					else
						str3 = "Lá»i thao tÃ¡c â xem console"

						if os.clock() - n_8 >= 5 then
							n_8 = os.clock()
							warn("[Sus Cake Prince]", v81)
						end
					end
				end

				if str3 ~= v79 then
					v79 = str3

					pcall(function()
						CakeFarmStatus:SetDesc(str3)
					end)
				end
			end
		end)

		CakeSM = Tabs.Main:AddToggle({
			Name = "Auto Summon Dough Prince",
			Flag = "CakeSM",
			Description = "",
			Default = false,
			Callback = fn20,
		})

		task.spawn(function()
			while task.wait(2) do
				if _G.AutoSpawnCP then
					pcall(function()
						local commF = game.ReplicatedStorage.Remotes.CommF_
						local enemies = workspace.Enemies
						local bigMirror = workspace.Map.CakeLoaf:FindFirstChild("BigMirror")
						if not bigMirror then
							return
						end

						if enemies:FindFirstChild("Cake Prince") then
							return
						end

						if bigMirror.Other.Transparency == 0 then
							return
						end
						commF:InvokeServer("CakePrinceSpawner", true)
					end)
				end
			end
		end)

		local function fn21(autoHopDough)
			_G.AutoHop_Dough = autoHopDough
		end

		DoughKingFarm = Tabs.Main:AddToggle({
			Name = "Auto Farm Dough King",
			Flag = "DoughKingFarm",
			Description = "",
			Default = false,
			Callback = fn17,
		})

		task.spawn(function()
			while task.wait(Sec) do
				pcall(function()
					if not _G.AutoDoughKing then
						return
					end
					local localPlayer3 = game.Players.LocalPlayer
					if not (localPlayer3.Character and localPlayer3.Character:FindFirstChild("HumanoidRootPart")) then
						return
					end
					local cakeLoaf = workspace.Map.CakeLoaf

					if GetM("Conjured Cocoa") < 10 then
						local v80 = GetConnectionEnemies({ "Cocoa Warrior", "Chocolate Bar Battler" })

						if v80 then
							repeat
								task.wait()
								local kill = Attack.Kill
								kill(v80, _G.AutoDoughKing)
							until not _G.AutoDoughKing or not v80.Parent or v80.Humanoid.Health <= 0
						else
							local v81 = _tp
							v81(CFrame.new(402.7, 81.06, -12259.54))
						end

						return
					end

					if not GetBP("God's Chalice") then
						_G.FarmEliteHunt = true
						return
					end

					if GetM("Conjured Cocoa") >= 10 and GetBP("God's Chalice") and not GetBP("Sweet Chalice") then
						replicated.Remotes.CommF_:InvokeServer("SweetChaliceNpc")
						return
					end
					local tbl4 = { "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker" }

					if not cakeLoaf:FindFirstChild("RedDoor") then
						local v80 = GetConnectionEnemies(tbl4)

						if v80 then
							repeat
								task.wait()
								local kill = Attack.Kill
								kill(v80, _G.AutoDoughKing)
							until not _G.AutoDoughKing or not v80.Parent or v80.Humanoid.Health <= 0
						else
							local v81 = _tp
							v81(CFrame.new(-2077, 252, -12373))
						end

						return
					end

					if GetBP("Sweet Chalice") or localPlayer3.Character:FindFirstChild("Sweet Chalice") then
						EquipWeapon("Sweet Chalice")
						replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner", true)
						task.wait(1)
						local v80 = _tp
						v80(CFrame.new(-2682, 64, -12854))
					end

					local v80 = GetConnectionEnemies("Dough King")

					if v80 then
						repeat
							task.wait()
							local kill = Attack.Kill
							kill(v80, _G.AutoDoughKing)
						until not _G.AutoDoughKing or not v80.Parent or v80.Humanoid.Health <= 0
					end
				end)
			end
		end)

		HopDough = Tabs.Main:AddToggle({
			Name = "Auto Server Hop Dough King",
			Flag = "HopDough",
			Description = "",
			Default = false,
			Callback = fn21,
		})

		task.spawn(function()
			while task.wait(5) do
				if _G.AutoHop_Dough then
					pcall(function()
						local localPlayer3 = game.Players.LocalPlayer
						local doughKing = workspace.Enemies:FindFirstChild("Dough King")
						workspace.Map.CakeLoaf:FindFirstChild("BigMirror")

						if doughKing then
							local v80 = _tp
							v80(CFrame.new(-1943.6765, 251.5095, -12337.8808))
							task.wait(40)
						else
							local v80 = game
							local HttpService_ = v80:GetService("HttpService")
							local v85 = syn and syn.request or http_request or request
							if not v85 then
								return
							end

							local v86, v87, v88 = pairs(HttpService_:JSONDecode(v85({
								Url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100",
							}).Body).data)

							while true do
								local v89
								v88, v89 = v86(v87, v88)

								if v88 then
									if v89.playing < v89.maxPlayers then
										local id = v89.id
										game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, id, localPlayer3)
										break
									end
								else
									break
								end
							end
						end
					end)
				end
			end
		end)

		Tabs.Main:AddSection({ "Unlocked Dungeon" })

		local function fn22(autoPhoenixF)
			_G.AutoPhoenixF = autoPhoenixF
		end

		DouD = Tabs.Main:AddToggle({
			Name = "Auto Unlock Dough Raid",
			Flag = "DouD",
			Description = "",
			Default = false,
			Callback = fn19,
		})

		task.spawn(function()
			while task.wait(Sec) do
				if _G.Doughv2 then
					pcall(function()
						if not workspace.Map.CakeLoaf:FindFirstChild("RedDoor") then
							if GetBP("Red Key") then
								replicated.Remotes.CommF_:InvokeServer("CakeScientist", "Check")
								replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Check")
							end
						elseif workspace.Map.CakeLoaf:FindFirstChild("RedDoor") then
							if GetBP("Red Key") then
								repeat
									task.wait(0.1)
									local v80 = _tp
									v80(CFrame.new(-2681.97998, 64.3921585, -12853.7363, 0.149007782, -1.87902192e-08, 0.98883605, 3.60619588e-08, 1, 1.35681812e-08, -0.98883605, 3.36376011e-08, 0.149007782))
								until not _G.Doughv2 or (localPlayer2.Character.HumanoidRootPart.CFrame - CFrame.new(-2681.97998, 64.3921585, -12853.7363, 0.149007782, -1.87902192e-08, 0.98883605, 3.60619588e-08, 1, 1.35681812e-08, -0.98883605, 3.36376011e-08, 0.149007782)).Magnitude <= 5

								EquipWeapon("Red Key")
							end
						elseif GetConnectionEnemies("Dough King") then
							local v80 = GetConnectionEnemies("Dough King")

							if v80 then
								repeat
									task.wait(0.1)
									local kill = Attack.Kill
									kill(v80, _G.Doughv2)
								until not _G.Doughv2 or not v80.Parent or v80.Humanoid.Health <= 0
							else
								local v81 = _tp
								v81(CFrame.new(-1943.6765136719, 251.50956726074, -12337.880859375))
							end
						end

						if GetBP("Sweet Chalice") then
							replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner", true)
							_G.AutoMiror = true
						else
							_G.AutoMiror = false
						end

						if GetBP("God's Chalice") and GetM("Conjured Cocoa") >= 10 then
							replicated.Remotes.CommF_:InvokeServer("SweetChaliceNpc")
						end

						if not localPlayer2.Backpack:FindFirstChild("God's Chalice") or localPlayer2.Character:FindFirstChild("God's Chalice") then
							_G.FarmEliteHunt = true
						else
							_G.FarmEliteHunt = false
						end

						if GetM("Conjured Cocoa") <= 10 then
							local v80 = GetConnectionEnemies({ "Cocoa Warrior", "Chocolate Bar Battler" })

							if v80 then
								repeat
									task.wait(0.1)
									local kill = Attack.Kill
									kill(v80, _G.Doughv2)
								until _G.Doughv2 == false or not v80.Parent or v80.Humanoid.Health <= 0
							else
								local v81 = _tp
								v81(CFrame.new(402.71890258789, 81.060501098633, -12259.54296875))
							end
						end
					end)
				end
			end
		end)

		PhoD = Tabs.Main:AddToggle({
			Name = "Auto Unlock Phoenix Raid",
			Flag = "PhoD",
			Description = "",
			Default = false,
			Callback = fn22,
		})
	end

	task.spawn(function()
		while task.wait(0.1) do
			if _G.AutoPhoenixF then
				pcall(function()
					if GetBP("Bird-Bird: Phoenix") then
						if localPlayer2.Backpack:FindFirstChild(localPlayer2.Data.DevilFruit.Value) then
							if localPlayer2.Backpack:FindFirstChild(localPlayer2.Data.DevilFruit.Value).Level.Value >= 400 then
								local v79 = _tp
								v79(CFrame.new(-2812.7670898438, 254.80346679688, -12595.560546875))
								local position = localPlayer2.Character.HumanoidRootPart.Position

								if (CFrame.new(-2812.7670898438, 254.80346679688, -12595.560546875).Position - position).Magnitude <= 10 then
									replicated.Remotes.CommF_:InvokeServer("SickScientist", "Check")
									replicated.Remotes.CommF_:InvokeServer("SickScientist", "Heal")
								end
							end
						elseif localPlayer2.Character:FindFirstChild(localPlayer2.Data.DevilFruit.Value) then
							if localPlayer2.Character:FindFirstChild(localPlayer2.Data.DevilFruit.Value).Level.Value >= 400 then
								local v79 = _tp
								v79(CFrame.new(-2812.7670898438, 254.80346679688, -12595.560546875))
								local position = localPlayer2.Character.HumanoidRootPart.Position

								if (CFrame.new(-2812.7670898438, 254.80346679688, -12595.560546875).Position - position).Magnitude <= 10 then
									replicated.Remotes.CommF_:InvokeServer("SickScientist", "Check")
									replicated.Remotes.CommF_:InvokeServer("SickScientist", "Heal")
								end
							end
						end
					end
				end)
			end
		end
	end)

	Tabs.Main:AddSection({ "Farming Bone" })
	CheckingBone = Tabs.Main:AddParagraph({ Title = " Bone :", Content = "" })

	task.spawn(function()
		while task.wait(0.2) do
			pcall(function()
				CheckingBone:SetDesc(" Bones : " .. GetM("Bones"))
			end)
		end
	end)

	do
		local v79 = Tabs.Main:AddToggle({
			Name = "Auto Farm Bone",
			Flag = "Bone",
			Description = "",
			Default = false,
			Callback = fn10,
		})

		local function fn17(autoHytHallow)
			_G.AutoHytHallow = autoHytHallow
		end

		Bone = v79
		local tbl4 = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" }

		task.spawn(function()
			while task.wait(Sec) do
				if _G.AutoFarm_Bone then
					if not (getgenv().OnFarm == false and shouldTween == true) then
						if v77(localPlayer2.Character) then
							pcall(function()
								local v80 = v76(tbl4)

								if v77(v80) then
									while true do
										task.wait()

										if not (not _G.AutoFarm_Bone or not v77(v80)) then
											_tp(v80.HumanoidRootPart.CFrame * CFrame.new(0, _G.farmy, 4))
											Attack.Kill(v80, true)
											if not false then
												continue
											end
										end

										break
									end
								else
									v78(tbl4)
								end
							end)
						end
					end
				end
			end
		end)

		Tabs.Main:AddToggle({ Name = "Auto Soul Reaper", Description = "", Default = false, Callback = fn17 })
	end

	task.spawn(function()
		while task.wait(Sec) do
			if _G.AutoHytHallow then
				pcall(function()
					local v79 = GetConnectionEnemies("Soul Reaper")

					if v79 then
						repeat
							task.wait()
							Attack.Kill(v79, _G.AutoHytHallow)
						until v79.Humanoid.Health <= 0 or _G.AutoHytHallow == false
					elseif not GetBP("Hallow Essence") then
						repeat
							task.wait(0.1)
							replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
						until _G.AutoHytHallow == false or GetBP("Hallow Essence")
					else
						repeat
							wait(0.1)
							local v80 = _tp
							v80(CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125))
						until _G.AutoHytHallow == false or localPlayer2.Character.HumanoidRootPart.CFrame == CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125)

						EquipWeapon("Hallow Essence")
					end
				end)
			end
		end
	end)

	RanBone = Tabs.Main:AddToggle({
		Name = "Auto Spin Bone",
		Flag = "RanBone",
		Description = "",
		Default = false,
		Callback = fn12,
	})

	task.spawn(function()
		while task.wait(Sec) do
			pcall(function()
				if _G.Auto_Random_Bone then
					repeat
						task.wait()
						game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("Bones", "Buy", 1, 1)
					until not _G.Auto_Random_Bone
				end
			end)
		end
	end)

	Lucky = Tabs.Main:AddToggle({
		Name = "Auto Try Luck Tombstone",
		Flag = "Lucky",
		Description = "",
		Default = false,
		Callback = fn13,
	})

	task.spawn(function()
		while task.wait(Sec) do
			if _G.TryLucky then
				local cframe = CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813)

				if localPlayer2.Character.HumanoidRootPart.CFrame ~= cframe then
					local v79 = _tp
					v79(CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813))
				elseif localPlayer2.Character.HumanoidRootPart.CFrame == cframe then
					replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 1)
				end
			end
		end
	end)

	Pray = Tabs.Main:AddToggle({
		Name = "Auto Pray Tombstone",
		Flag = "Pray",
		Description = "",
		Default = false,
		Callback = fn9,
	})

	task.spawn(function()
		while task.wait(Sec) do
			if _G.Praying then
				local cframe = CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813)

				if localPlayer2.Character.HumanoidRootPart.CFrame ~= cframe then
					local v79 = _tp
					v79(CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813))
				elseif localPlayer2.Character.HumanoidRootPart.CFrame == cframe then
					replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
				end
			end
		end
	end)

	Tabs.Main:AddSection({ "Tyrant of the Skies" })
	TyrantStatus = Tabs.Main:AddParagraph({ Title = "Boss Spawned", Content = "" })

	task.spawn(function()
		pcall(function()
			while task.wait(1) do
				if workspace.Enemies:FindFirstChild("Tyrant of the Skies") then
					TyrantStatus:SetDesc("â ÄÃ£ Spawn")
				else
					TyrantStatus:SetDesc("â ChÆ°a Spawn")
				end
			end
		end)
	end)

	FarmTyrant = Tabs.Main:AddToggle({
		Name = "Auto Farm Tyrant of the Skies",
		Flag = "FarmTyrant",
		Description = "",
		Default = false,
		Callback = fn8,
	})

	do
		local function fn17(arg, arg2)
			local n_8 = arg2 or 60
			local now = tick()
			local v79 = n_8

			while getgenv().FarmTyrant do
				local character = localPlayer2.Character
				local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
				if not humanoidRootPart then
					break
				end

				if (humanoidRootPart.Position - arg).Magnitude <= 10 then
					return true
				end
				local v82 = _tp
				v82(CFrame.new(arg))
				task.wait(0.15)
				if tick() - now > v79 then
					break
				end
			end

			return false
		end

		local v79 = fn17

		task.spawn(function()
			while task.wait(Sec) do
				if getgenv().FarmTyrant then
					pcall(function()
						if not localPlayer2.Character then
							return
						end
						local humanoidRootPart = localPlayer2.Character:FindFirstChild("HumanoidRootPart")
						if not humanoidRootPart then
							return
						end
						local enemies = workspace.Enemies
						local tyrantOfTheSkies = enemies:FindFirstChild("Tyrant of the Skies")

						if tyrantOfTheSkies and tyrantOfTheSkies:FindFirstChild("Humanoid") and tyrantOfTheSkies.Humanoid.Health > 0 then
							local humanoidRootPart2 = tyrantOfTheSkies:FindFirstChild("HumanoidRootPart")
							local v80 = humanoidRootPart2

							if v80 and (humanoidRootPart.Position - v80.Position).Magnitude > 15 then
								humanoidRootPart2 = v79
								humanoidRootPart2(v80.Position, 30)
							end

							if getgenv().FarmTyrant and tyrantOfTheSkies.Parent and tyrantOfTheSkies.Humanoid.Health > 0 then
								while getgenv().FarmTyrant do
									local tyrantOfTheSkies2 = workspace.Enemies:FindFirstChild("Tyrant of the Skies")

									if not tyrantOfTheSkies2 or tyrantOfTheSkies2.Humanoid.Health <= 0 then
										break
									else
										local humanoidRootPart3 = tyrantOfTheSkies2:FindFirstChild("HumanoidRootPart")

										if humanoidRootPart3 then
											_tp(humanoidRootPart3.CFrame * CFrame.new(0, 30, 0))
										end

										if Attack and Attack.Kill then
											Attack.Kill(tyrantOfTheSkies2, getgenv().FarmTyrant)
										end

										local wait_ = task.wait
										wait_()
										if not (not getgenv().FarmTyrant or not tyrantOfTheSkies2 or not tyrantOfTheSkies2.Parent or tyrantOfTheSkies2.Humanoid.Health <= 0) then
											continue
										end
									end

									break
								end
							end

							return
						end

						local vector = Vector3.new(-16268.287, 152.616, 1390.773)
						if (humanoidRootPart.Position - vector).Magnitude > 50 then
							v79(vector, 30)
							return
						end
						local v80 = nil
						local v81 = ipairs

						for v84, v85 in v81({ "Serpent Hunter", "Skull Slayer", "Isle Champion", "Sun-kissed Warrior" }) do
							v81 = pairs

							for v88, v89 in v81(workspace.Enemies:GetChildren()) do
								if v89 and v89.Name == v85 and v89:FindFirstChild("HumanoidRootPart") and v89:FindFirstChild("Humanoid") and v89.Humanoid.Health > 0 then
									v81 = v89
									v80 = v81
									break
								end
							end

							if v80 then
								break
							end
						end

						if v80 then
							local v85 = v81
							local humanoidRootPart2 = v80:FindFirstChild("HumanoidRootPart")
							local flag13 = humanoidRootPart2 and (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude > 20
							local v86 = v85

							if flag13 then
								v79(humanoidRootPart2.Position, 20)
							end

							local v87 = v86
							local flag14 = v80.Parent and v80.Humanoid.Health > 0
							local v88 = v87

							if flag14 then
								while getgenv().FarmTyrant do
									local v89 = v88
									local flag15 = not v80.Parent or v80.Humanoid.Health <= 0
									local v90 = v89

									if not flag15 then
										local v91 = v90
										local kill = Attack and Attack.Kill
										local v92 = v91

										if kill then
											Attack.Kill(v80, getgenv().FarmTyrant)
										end

										task.wait()
										local v93 = v92
										local flag17 = not getgenv().FarmTyrant or not v80.Parent or v80.Humanoid.Health <= 0
										v88 = v93
										if not flag17 then
											continue
										end
									end

									break
								end
							end
						else
							task.wait(1)
						end
					end)
				end
			end
		end)
	end

	FarmPhaBinh = Tabs.Main:AddToggle({
		Name = "Auto Summon Boss",
		Flag = "FarmPhaBinh",
		Description = "",
		Default = false,
		Callback = fn16,
	})

	do
		local v79 = nil

		local function fn17(arg)
			local VirtualInputManager = game:GetService("VirtualInputManager")
			VirtualInputManager:SendKeyEvent(true, arg, false, game)
			task.wait(0.05)
			VirtualInputManager:SendKeyEvent(false, arg, false, game)
		end

		local function fn18(arg)
			local character = localPlayer2.Character
			local v81 = localPlayer2.Backpack
			if not (character and character:FindFirstChild("Humanoid") and character.Humanoid.Health > 0) then
				return
			end
			local v82 = pairs

			for v85, v86 in v82(v81:GetChildren()) do
				if v86:IsA("Tool") and v86.ToolTip == arg then
					v86.Parent = character
					task.wait(0.12)
					local wait_ = ipairs

					for v89, v90 in wait_({ "Z", "X", "C", "V", "F" }) do
						local v91 = v90

						if not getgenv().FarmPhaBinh then
							break
						else
							pcall(function()
								v79(v91)
							end)

							wait_ = task.wait
							wait_(0.12)
						end
					end

					v86.Parent = v81
					return
				end
			end
		end

		v79 = fn17
		local v80 = fn18
		local cframe = CFrame.new(-16332.526367188, 158.07200622559, 1440.3249511719)
		local cframe2 = CFrame.new(-16288.609375, 158.16700744629, 1470.3680419922)
		local cframe3 = CFrame.new(-16245.412109375, 158.43699645996, 1463.3659667969)
		local cframe4 = CFrame.new(-16212.46875, 158.16700744629, 1466.3439941406)
		local cframe5 = CFrame.new(-16211.946289063, 158.07200622559, 1322.3979492188)
		local cframe6 = CFrame.new(-16260.921875, 154.92100524902, 1323.6159667969)
		local cframe7 = CFrame.new(-16297.059570313, 159.32299804688, 1317.2239990234)
		PhaBinhPoints = table.pack(cframe, cframe2, cframe3, cframe4, cframe5, cframe6, cframe7, CFrame.new(-16335.096679688, 159.33399963379, 1324.8859863281))

		local function fn19(arg, arg2)
			local n_8 = arg2 or 15
			local now = tick()
			local v81

			while true do
				local v82 = v81
				local flag12 = getgenv().FarmPhaBinh and tick() - now < n_8
				local v83 = v82

				if flag12 then
					local character = localPlayer2.Character
					local v84 = v83
					local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
					v81 = v84
					if not humanoidRootPart then
						return false
					end

					if (humanoidRootPart.Position - arg.Position).Magnitude <= 5 then
						break
					end
					_tp(arg)
					task.wait(0.15)
					continue
				end

				return false
			end

			return true
		end

		task.spawn(function()
			while task.wait(Sec) do
				if getgenv().FarmPhaBinh then
					pcall(function()
						if not (localPlayer2 and localPlayer2.Character and localPlayer2.Character:FindFirstChild("HumanoidRootPart") and localPlayer2.Character:FindFirstChild("Humanoid") and localPlayer2.Character.Humanoid.Health > 0) then
							return
						end

						for v85, v86 in ipairs(PhaBinhPoints) do
							if not getgenv().FarmPhaBinh then
								break
							else
								local v87 = fn19(v86, 15)

								if getgenv().FarmPhaBinh and v87 then
									v80("Melee")
									v80("Sword")
									v80("Gun")
								end

								if not getgenv().FarmPhaBinh then
									break
								end
							end
						end
					end)
				end
			end
		end)
	end

	Tabs.Main:AddSection({ "Farm Material" })

	getfenv().Test = Tabs.Main:AddDropdown({
		Name = "Select Material",
		Flag = "Test",
		Description = "",
		Options = MaterialList,
		Default = false,
		Callback = fn14,
	})

	local function fn17(autoMaterial)
		getgenv().AutoMaterial = autoMaterial
	end

	Toggle = Tabs.Main:AddToggle({
		Name = "Auto Materials",
		Flag = "Toggle",
		Description = "",
		Default = false,
		Callback = fn17,
	})

	task.spawn(function()
		local function fn18(arg, arg2)
			if arg:FindFirstChild("Humanoid") and arg:FindFirstChild("HumanoidRootPart") and arg.Humanoid.Health > 0 then
				if arg.Name == arg2 then
					repeat
						task.wait(0.1)
						local kill = Attack.Kill
						kill(arg, getgenv().AutoMaterial)
					until not getgenv().AutoMaterial or not arg.Parent or arg.Humanoid.Health <= 0
				end
			end
		end

		local v79 = fn18

		local function fn19()
			local v80 = pairs

			for v83, v84 in v80(game:GetService("Workspace")._WorldOrigin.EnemySpawns:GetChildren()) do
				for v87, v88 in ipairs(MMon) do
					if string.find(v84.Name, v88) then
						if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v84.Position).Magnitude >= 10 then
							_tp(v84.CFrame * Pos)
						end
					end
				end
			end
		end

		while task.wait(0.1) do
			if getgenv().AutoMaterial then
				pcall(function()
					if getgenv().SelectMaterial then
						MaterialMon(getgenv().SelectMaterial)
						_tp(MPos)
					end

					for v82, v83 in ipairs(MMon) do
						local v84 = pairs

						for v87, v88 in v84(workspace.Enemies:GetChildren()) do
							v79(v88, v83)
						end
					end

					fn19()
				end)
			end
		end
	end)

	Tabs.Main:AddSection({ "Farm Boss" })

	if World1 then
		BossList = {
			"The Gorilla King",
			"Bobby",
			"The Saw",
			"Yeti",
			"Mob Leader",
			"Vice Admiral",
			"Saber Expert",
			"Warden",
			"Chief Warden",
			"Swan",
			"Magma Admiral",
			"Fishman Lord",
			"Wysper",
			"Thunder God",
			"Cyborg",
			"Ice Admiral",
			"Greybeard",
		}
	elseif World2 then
		getfenv().BossList = {
			"Diamond",
			"Jeremy",
			"Orbitus",
			"Don Swan",
			"Smoke Admiral",
			"Awakened Ice Admiral",
			"Tide Keeper",
			"Darkbeard",
			"Cursed Captain",
			"Order",
		}
	elseif World3 then
		BossList = {
			"Stone",
			"Hydra Leader",
			"Kilo Admiral",
			"Captain Elephant",
			"Beautiful Pirate",
			"Cake Queen",
			"Dough King",
			"Longma",
			"Soul Reaper",
			"Tyrant of the Skies",
		}
	end

	do
		local v80 = _G
		v80.BossStorage = _G.BossStorage or { SelectBoss = nil, AutoFarmBoss = false, StatusRunning = true }
	end

	BS = _G.BossStorage
	local fn18, fn19, fn20, fn21

	do
		local function fn22(arg)
			local v79 = nil
			local v80 = string.upper(arg)

			pcall(function()
				local enemies = workspace:FindFirstChild("Enemies")
				if not enemies then
					return
				end
				local v81 = ipairs

				for v85, v87 in v81(enemies:GetChildren()) do
					local tbl4 = v87

					pcall(function()
						if not tbl4 or not tbl4.Parent then
							return
						end

						if not string.find(string.upper(tbl4.Name), v80, 1, true) then
							return
						end
						local v88 = tbl4
						local humanoid = tbl4:FindFirstChildWhichIsA("Humanoid")
						local humanoidRootPart = v88:FindFirstChild("HumanoidRootPart")

						if humanoid and humanoidRootPart and humanoid.Health > 0 then
							tbl4 = { model = tbl4, hum = humanoid, hrp = humanoidRootPart }
						end
					end)

					if tbl4 then
						break
					end
				end
			end)

			return v79
		end

		BossStatus = Tabs.Main:AddParagraph({ Title = "Boss Status", Content = "ChÆ°a Chá»n Boss" })

		local function fn23(arg)
			pcall(function()
				local v79 = BossStatus
				v79:SetDesc(tostring(arg))
			end)
		end

		local v79 = fn23
		local v80 = fn22

		local function fn24(selectBoss)
			BS.SelectBoss = selectBoss
			getgenv().SelectBoss = selectBoss
			_G.SelectBoss = selectBoss
			v79("Äang TÃ¬m: " .. tostring(selectBoss) .. "...")
			print("[Chá»n Boss] " .. tostring(selectBoss))
		end

		fn18 = function(destroyHit)
			_G.DestroyHit = destroyHit
		end

		task.spawn(function()
			while BS.StatusRunning do
				pcall(function()
					local selectBoss = BS.SelectBoss
					if not selectBoss or selectBoss == "" then
						v79("ChÆ°a Chá»n Boss")
						return
					end
					local v81 = v80(selectBoss)

					if v81 then
						local n_8 = math.floor(v81.hum.Health)
						local n_9 = math.floor(v81.hum.MaxHealth)
						local n_10 = math.floor(n_8 / n_9 * 100)
						local v82 = v79
						v82(string.format("â %s\nHP: %d/%d (%d%%)", v81.model.Name, n_8, n_9, n_10))
					else
						v79("â ChÆ°a Spawn - QuÃ¡ Xa KhÃ´ng Thá» Check")
					end
				end)

				task.wait(0.5)
			end
		end)

		local function fn25(autoFarmBoss)
			local str4 = autoFarmBoss and "Báº¬T"
			BS.AutoFarmBoss = autoFarmBoss
			getgenv().AutoFarmBoss = autoFarmBoss
			print("[Farm Boss] " .. (str4 or "Táº®T"))
		end

		BossDropdown = Tabs.Main:AddDropdown({
			Name = "Select Boss",
			Flag = "BossDropdown",
			Description = "",
			Options = BossList,
			Default = nil,
			Callback = fn24,
		})

		fn19 = function(arg)
			RemoveDamage = arg
		end

		FarmBossToggle = Tabs.Main:AddToggle({
			Name = "Auto Farm Boss",
			Flag = "FarmBossToggle",
			Description = "",
			Default = false,
			Callback = fn25,
		})

		local function fn26(nhi1)
			_G.Nhi1 = nhi1
		end

		local function fn27(seriality)
			_G.Seriality = seriality
		end

		task.spawn(function()
			while task.wait(0.2) do
				while true do
					if not (not BS.AutoFarmBoss or not BS.SelectBoss) then
						pcall(function()
							local character = game.Players.LocalPlayer.Character
							if not (character and character:FindFirstChild("HumanoidRootPart")) then
								return
							end
							local v81 = v80(BS.SelectBoss)

							if v81 then
								_tp(v81.hrp.CFrame * CFrame.new(0, 35, 0))
								local v82 = Attack

								if v82 and typeof(Attack.Kill) == "function" then
									Attack.Kill(v81.model, true)
								end
							else
								local v82 = string.upper(BS.SelectBoss)

								pcall(function()
									local v83 = ipairs

									for v86, v87 in v83(game.ReplicatedStorage:GetChildren()) do
										if string.find(string.upper(v87.Name), v82, 1, true) then
											local humanoidRootPart2 = v87:FindFirstChild("HumanoidRootPart") or v87:FindFirstChildWhichIsA("BasePart")
											if humanoidRootPart2 then
												_tp(humanoidRootPart2.CFrame * CFrame.new(0, 15, 0))
												break
											end
										end
									end
								end)
							end
						end)

						if not true then
							continue
						end
					end

					break
				end
			end
		end)

		local function fn28(arg)
			Settings["Bring Mob"] = arg

			if not arg then
				local skiTaKiImported = getgenv().SkiTaKiImported

				if skiTaKiImported then
					skiTaKiImported.ResetBring()
				end
			end
		end

		Tabs.Settings:AddSection({ "Settings / Configure" })

		fn20 = function(arg)
			AntiKick = arg
		end

		Tabs.Settings:AddToggle({
			Name = "Fast Attack M1 Fruits",
			Default = true,
			Flag = "hieudz",
			Callback = fn26,
		})

		fn21 = function(arg)
			RDeath = arg
		end

		task.spawn(function()
			local localPlayer3 = game:GetService("Players").LocalPlayer
			local enemies = workspace:WaitForChild("Enemies")

			while task.wait(0.01) do
				while _G.Nhi1 do
					local character = localPlayer3.Character

					if not character or not character:FindFirstChild("HumanoidRootPart") then
						break
					else
						local humanoidRootPart = character.HumanoidRootPart
						local leftClickRemote = nil
						local isTool = pairs

						for v83, v84 in isTool(character:GetChildren()) do
							isTool = v84:IsA("Tool")

							if isTool then
								isTool = v84:FindFirstChild("LeftClickRemote", true)
								leftClickRemote = isTool
								if leftClickRemote then
									break
								end
							end
						end

						if not leftClickRemote then
							local backpack = localPlayer3:WaitForChild("Backpack")
							local v84 = pairs

							for v87, v88 in v84(backpack:GetChildren()) do
								if v88:IsA("Tool") then
									leftClickRemote = v88:FindFirstChild("LeftClickRemote", true)
									if leftClickRemote then
										break
									end
								end
							end
						end

						if not leftClickRemote then
							break
						else
							local huge = math.huge
							local v84 = nil
							local v85 = pairs

							for v88, v89 in v85(enemies:GetChildren()) do
								local humanoid = v89:FindFirstChildOfClass("Humanoid")
								local humanoidRootPart2 = v89:FindFirstChild("HumanoidRootPart")

								if humanoid and humanoidRootPart2 and humanoid.Health > 0 then
									local magnitude = (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude

									if magnitude < huge then
										huge = magnitude
										v84 = humanoidRootPart2
									end
								end
							end

							if v84 then
								local n_8 = v84.Position - humanoidRootPart.Position
								local vector

								if n_8.Magnitude == 0 then
									vector = Vector3.zero
								else
									vector = n_8.Unit
								end

								for n_9 = 1, 3 do
									leftClickRemote:FireServer(vector, 1, false)
									task.wait(0)
								end
							end

							if not true then
								continue
							end
						end
					end

					break
				end
			end
		end)

		local function fn29(arg)
			Settings["Bring Mob Count"] = arg
		end

		Initialize = Tabs.Settings:AddToggle({
			Name = "Fast Attack",
			Flag = "Initialize",
			Description = "",
			Default = true,
			Callback = fn27,
		})

		Tabs.Settings:AddToggle({
			Name = "Bring Mob",
			Flag = "BringMobToggle",
			Description = "",
			Default = true,
			Callback = fn28,
		})

		Tabs.Settings:AddSlider({
			Name = "Bring Mob Count",
			Flag = "BringMobCount",
			Description = "",
			Min = 2,
			Max = 6,
			Default = 2,
			Rounding = 0,
			Callback = fn29,
		})
	end

	do
		local function fn22(posRotate)
			_G.PosRotate = posRotate
		end

		local function fn23(autoHopServer)
			_G.AutoHopServer = autoHopServer
		end

		local function fn24(raceClickAutov3)
			_G.RaceClickAutov3 = raceClickAutov3
		end

		HopToggle = Tabs.Settings:AddToggle({
			Name = "Auto Server Hop Every 30 Minutes",
			Flag = "HopToggle",
			Description = "",
			Default = false,
			Callback = fn23,
		})

		local function fn25(arg)
			Boud = arg
		end

		task.spawn(function()
			while task.wait(1) do
				pcall(function()
					if _G.AutoHopServer then
						if not _G.HopTimer then
							_G.HopTimer = tick()
						end

						local hopTimer = _G.HopTimer

						if tick() - hopTimer >= 1800 then
							_G.HopTimer = tick()

							if syn and syn.queue_on_teleport then
								syn.queue_on_teleport("loadstring(game:HttpGet('https://pastefy.app/iiFOhcot/raw'))()")
							end

							game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
						end
					else
						_G.HopTimer = nil
					end
				end)
			end
		end)

		BusuAura = Tabs.Settings:AddToggle({
			Name = "Auto Enable Haki",
			Flag = "BusuAura",
			Description = "",
			Default = true,
			Callback = fn25,
		})

		local function fn26(bypass)
			_G.Bypass = bypass
		end

		task.spawn(function()
			while task.wait(Sec) do
				pcall(function()
					if Boud then
						local tbl4 = { "HasBuso", "Buso" }

						if not localPlayer2.Character:FindFirstChild(tbl4[1]) then
							replicated.Remotes.CommF_:InvokeServer(tbl4[2])
						end
					end
				end)
			end
		end)

		RaceV3Aura = Tabs.Settings:AddToggle({
			Name = "Auto Enable Race V3",
			Flag = "RaceV3Aura",
			Description = "",
			Default = false,
			Callback = fn24,
		})

		local function fn27()
			while task.wait(0.2) do
				pcall(function()
					if _G.RaceClickAutov3 then
						repeat
							replicated.Remotes.CommE:FireServer("ActivateAbility")
							wait(30)
						until not _G.RaceClickAutov3
					end
				end)
			end
		end

		local function fn28(safemode)
			_G.Safemode = safemode
		end

		task.spawn(fn27)
		_G.PosRotate = false
		local n_8 = 25
		local n_10 = 17

		PosRotateToggle = Tabs.Settings:AddToggle({
			Name = "Rotate Position While Farming",
			Flag = "PosRotateToggle",
			Description = "",
			Default = false,
			Callback = fn22,
		})

		task.spawn(function()
			local v79 = Random.new()
			local n_11 = 0
			local n_12 = nil
			local v80 = nil

			while true do
				task.wait(0.5)

				pcall(function()
					if not _G.PosRotate then
						n_12 = nil
						v80 = nil
						return
					end

					local character = localPlayer2.Character
					local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
					local humanoid = character and character:FindFirstChildOfClass("Humanoid")
					if not humanoidRootPart or not humanoid or humanoid.Health <= 0 then
						return
					end

					if getgenv().OnFarm == false then
						return
					end

					if not PosMon then
						n_12 = nil
						v80 = nil
						return
					end

					local position = typeof(PosMon) == "CFrame" and PosMon.Position or PosMon

					if not v80 or (position - v80).Magnitude > n_8 * 3 then
						v80 = position
						n_12 = nil
						n_11 = 0
					end

					local now = tick()

					if not n_12 or now - n_11 >= 0.1 then
						local v93 = v79:NextNumber(0, math.pi * 2)
						local v94 = v79:NextNumber(n_8 * 0.4, n_8)
						n_12 = position + Vector3.new(math.cos(v93) * v94, 0, math.sin(v93) * v94) + Vector3.new(0, n_10, 0)
						n_11 = now
						local v95 = _tp
						v95(CFrame.new(n_12))
					end
				end)
			end
		end)

		Byp = Tabs.Settings:AddToggle({
			Name = "Enable Teleport Bypass",
			Flag = "Byp",
			Description = "",
			Default = false,
			Callback = fn26,
		})

		SafeModes = Tabs.Settings:AddToggle({
			Name = "Panic Mode",
			Flag = "SafeModes",
			Description = "",
			Default = false,
			Callback = fn28,
		})
	end

	task.spawn(function()
		while task.wait(Sec) do
			pcall(function()
				if _G.Safemode then
					if localPlayer2.Character.Humanoid.Health / localPlayer2.Character.Humanoid.MaxHealth * 100 < Num_self then
						shouldTween = true
						_tp(Root.CFrame * CFrame.new(0, 500, 0))
					else
						shouldTween = false
					end
				end
			end)
		end
	end)

	DisableHitVFX = Tabs.Settings:AddToggle({
		Name = "Remove Hit Effects",
		Flag = "DisableHitVFX",
		Description = "Removes slash and sword visual effects for better visibility",
		Default = false,
		Callback = fn18,
	})

	HitEffects = { "SlashHit", "CurvedRing", "SwordSlash", "SlashTail" }

	task.spawn(function()
		while task.wait(Sec) do
			if _G.DestroyHit then
				pcall(function()
					local v79 = pairs

					for v82, v83 in v79(workspace._WorldOrigin:GetChildren()) do
						if table.find(HitEffects, v83.Name) then
							v83:Destroy()
						end
					end
				end)
			end
		end
	end)

	RmvVFX = Tabs.Settings:AddToggle({
		Name = "Remove Death & Hit Effects",
		Flag = "RmvVFX",
		Description = "",
		Default = false,
		Callback = fn21,
	})

	task.spawn(function()
		while task.wait(Sec) do
			pcall(function()
				if RDeath then
					if replicated.Effect.Container:FindFirstChild("Death") then
						replicated.Effect.Container.Death:Destroy()
					end

					if replicated.Effect.Container:FindFirstChild("Respawn") then
						replicated.Effect.Container.Respawn:Destroy()
					end
				end
			end)
		end
	end)

	DisblesNotify = Tabs.Settings:AddToggle({
		Name = "Disable Notifications",
		Flag = "DisblesNotify",
		Description = "",
		Default = false,
		Callback = fn19,
	})

	task.spawn(function()
		while task.wait(Sec) do
			pcall(function()
				if RemoveDamage then
					replicated.Assets.GUI.DamageCounter.Enabled = false
					localPlayer2.PlayerGui.Notifications.Enabled = false
				else
					replicated.Assets.GUI.DamageCounter.Enabled = true
					localPlayer2.PlayerGui.Notifications.Enabled = true
				end
			end)
		end
	end)

	local Players2 = game:GetService("Players")
	VirtualUser = game:GetService("VirtualUser")
	localPlayer2 = Players2.LocalPlayer
	getfenv().AntiKick = true
	AntiKickDelay = 1080

	AntiAFK = Tabs.Settings:AddToggle({
		Name = "Anti Kick",
		Flag = "AntiAFK",
		Description = "",
		Default = true,
		Callback = fn20,
	})

	localPlayer2.Idled:Connect(function()
		if AntiKick then
			local cFrame = workspace.CurrentCamera.CFrame
			VirtualUser:Button2Down(Vector2.new(0, 0), cFrame)
			task.wait(1)
			local cFrame2 = workspace.CurrentCamera.CFrame
			VirtualUser:Button2Up(Vector2.new(0, 0), cFrame2)
		end
	end)

	task.spawn(function()
		while task.wait(AntiKickDelay) do
			pcall(function()
				if AntiKick then
					local cFrame = workspace.CurrentCamera.CFrame
					VirtualUser:Button1Down(Vector2.new(0, 0), cFrame)
					task.wait(1)
					local cFrame2 = workspace.CurrentCamera.CFrame
					VirtualUser:Button1Up(Vector2.new(0, 0), cFrame2)
				end
			end)
		end
	end)

	HttpService = game:GetService("HttpService")
	CoreGui = game:GetService("CoreGui")
	_G.AutoTranslate = false
	_G.TargetLang = "vi"
	TranslatedCache = {}

	getfenv().LanguageList = {
		["Tiáº¿ng Viá»t"] = "vi",
		["Tieng Viet"] = "vi-nodau",
		["English (US)"] = "en-US",
		["à¸ à¸²à¸©à¸²à¹à¸à¸¢"] = "th",
		Indonesia = "id",
		Filipino = "tl",
		Melayu = "ms",
		["áá¼ááºáá¬áá¬áá¬"] = "my",
		["ááááá"] = "km",
		["àº¥àº²àº§"] = "lo",
		["æ¥æ¬èª"] = "ja",
		["ç®ä½ä¸­æ"] = "zh-CN",
		["ç¹é«ä¸­æ"] = "zh-TW",
		["íêµ­ì´"] = "ko",
		["PortuguÃªs (Brasil)"] = "pt",
		["EspaÃ±ol"] = "es",
		["FranÃ§ais"] = "fr",
		Deutsch = "de",
		Italiano = "it",
		Nederlands = "nl",
		Svenska = "sv",
		Norsk = "no",
		Dansk = "da",
		Suomi = "fi",
		["Ð ÑÑÑÐºÐ¸Ð¹"] = "ru",
		["Ð£ÐºÑÐ°ÑÐ½ÑÑÐºÐ°"] = "uk",
		Polski = "pl",
		["TÃ¼rkÃ§e"] = "tr",
		["RomÃ¢nÄ"] = "ro",
		Magyar = "hu",
		["ÄeÅ¡tina"] = "cs",
		["ÎÎ»Î»Î·Î½Î¹ÎºÎ¬"] = "el",
		["Ø§ÙØ¹Ø±Ø¨ÙØ©"] = "ar",
		["à¤¹à¤¿à¤¨à¥à¤¦à¥"] = "hi",
		["à¦¬à¦¾à¦à¦²à¦¾"] = "bn",
		["Ø§Ø±Ø¯Ù"] = "ur",
		["×¢××¨××ª"] = "he",
	}

	getfenv().LanguageOptions = {}

	for v81, v82 in pairs(LanguageList) do
		table.insert(LanguageOptions, v81)
	end

	table.sort(LanguageOptions)

	do
		local fn22 = nil

		local function fn23(arg)
			if arg:IsA("TextLabel") or arg:IsA("TextButton") or arg:IsA("TextBox") then
				if not arg:GetAttribute("RawText") then
					arg:SetAttribute("RawText", arg.Text)
				end

				local attribute = arg:GetAttribute("RawText")

				if _G.AutoTranslate then
					task.spawn(function()
						local v80 = fn22(attribute)

						if arg.Text ~= v80 then
							arg.Text = v80
						end
					end)
				elseif arg.Text ~= attribute then
					arg.Text = attribute
				end
			end
		end

		fn22 = function(arg)
			if arg == "" or tonumber(arg) or #arg < 2 then
				return arg
			end
			local str7 = _G.TargetLang .. ":" .. arg
			if TranslatedCache[str7] then
				return TranslatedCache[str7]
			end
			local str8 = nil

			local function fn24()
				return game:HttpGet(str8)
			end

			str8 = "https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl=" .. _G.TargetLang .. "&dt=t&q=" .. HttpService:UrlEncode(arg)
			local v79 = table.pack(pcall(fn24))
			local v80 = v79[2]

			if v79[1] then
				local v81 = HttpService
				local data = v81:JSONDecode(v80)

				if data and data[1] and data[1][1] then
					local v83 = data[1][1][1]
					TranslatedCache[str7] = v83
					return v83
				end
			end

			return arg
		end

		local v79 = fn23

		Tabs.Misc:AddDropdown({
			Name = "Select Language",
			Options = LanguageOptions,
			Default = "English",
			Callback = function(arg)
				_G.TargetLang = LanguageList[arg]

				if _G.AutoTranslate then
					local v80 = ipairs

					for v83, v84 in v80(CoreGui:GetDescendants()) do
						v79(v84)
					end
				end
			end,
		})

		local function fn24(autoTranslate)
			_G.AutoTranslate = autoTranslate
			local v80 = ipairs

			for v84, v85 in v80(CoreGui:GetDescendants()) do
				v79(v85)
			end

			if not _G.TranslationWatcher then
				_G.TranslationWatcher = CoreGui.DescendantAdded:Connect(function(descendant)
					task.wait(0.3)
					v79(descendant)
				end)
			end
		end

		local function fn25(arg)
			pSats = arg
		end

		Tabs.Misc:AddToggle({ Name = "Auto Translation", Default = false, Callback = fn24 })
		Players = game:GetService("Players")
		localPlayer = Players.LocalPlayer
		getfenv().CollectionService = game:GetService("CollectionService")
		getfenv().ESPPlayer = false
		_G.ChestESP = false
		DevilFruitESP = false
		getfenv().IslandESP = false
		getfenv().Number = math.random(1, 1000000)

		local function fn26(arg)
			return math.floor(tonumber(arg) + 0.5)
		end

		local v80 = fn26

		getfenv().UpdateIslandESP = function()
			local v81 = pairs

			for v84, v85 in v81(workspace._WorldOrigin.Locations:GetChildren()) do
				local v86 = v85

				local function fn27()
					if IslandESP and v86.Name ~= "Sea" then
						if not v86:FindFirstChild("NameEsp") then
							local billboardGui = Instance.new("BillboardGui", v86)
							billboardGui.Name = "NameEsp"
							billboardGui.Size = UDim2.new(1, 200, 1, 30)
							billboardGui.ExtentsOffset = Vector3.new(0, 1, 0)
							billboardGui.Adornee = v86
							billboardGui.AlwaysOnTop = true
							local textLabel = Instance.new("TextLabel", billboardGui)
							textLabel.Size = UDim2.new(1, 0, 1, 0)
							textLabel.BackgroundTransparency = 1
							textLabel.TextStrokeTransparency = 0.5
							textLabel.Font = Enum.Font.GothamSemibold
							textLabel.TextWrapped = true
							textLabel.TextColor3 = Color3.new(1, 1, 1)
						else
							v86.NameEsp.TextLabel.Text = v86.Name .. "\n" .. v80((localPlayer.Character.Head.Position - v86.Position).Magnitude / 3) .. "m"
						end
					elseif v86:FindFirstChild("NameEsp") then
						v86.NameEsp:Destroy()
					end
				end

				pcall(fn27)
			end
		end

		UpdatePlayerChams = function()
			local v81 = pairs

			for v83, v86 in v81(Players:GetPlayers()) do
				local v87 = v86
				v81 = pcall

				v81(function()
					if v87 ~= localPlayer and v87.Character and v87.Character:FindFirstChild("Head") then
						local head2 = v87.Character.Head
						local name = "NameEsp" .. Number

						if not ESPPlayer then
							if head2:FindFirstChild(name) then
								head2[name]:Destroy()
							end
						elseif not head2:FindFirstChild(name) then
							local billboardGui = Instance.new("BillboardGui", head2)
							billboardGui.Name = name
							billboardGui.Size = UDim2.new(1, 200, 1, 30)
							billboardGui.ExtentsOffset = Vector3.new(0, 1, 0)
							billboardGui.Adornee = head2
							billboardGui.AlwaysOnTop = true
							local textLabel = Instance.new("TextLabel", billboardGui)
							textLabel.Size = UDim2.new(1, 0, 1, 0)
							textLabel.BackgroundTransparency = 1
							textLabel.TextStrokeTransparency = 0.5
							textLabel.Font = Enum.Font.GothamSemibold
							textLabel.TextWrapped = true
							textLabel.TextColor3 = v87.Team == localPlayer.Team and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
						else
							head2[name].TextLabel.Text = v87.Name .. " | " .. v80((localPlayer.Character.Head.Position - head2.Position).Magnitude / 3) .. "m\nHP: " .. v80(v87.Character.Humanoid.Health * 100 / v87.Character.Humanoid.MaxHealth) .. "%"
						end
					end
				end)
			end
		end

		local function fn27(arg)
			ESPPlayer = arg

			if not arg then
				UpdatePlayerChams()
			end
		end

		UpdateChestESP = function()
			local v81 = pairs

			for v84, v85 in v81(CollectionService:GetTagged("_ChestTagged")) do
				local v86 = v85

				local function fn28()
					if _G.ChestESP and not v86:GetAttribute("IsDisabled") then
						if not v86:FindFirstChild("ChestEsp") then
							local billboardGui = Instance.new("BillboardGui", v86)
							billboardGui.Name = "ChestEsp"
							billboardGui.Size = UDim2.new(1, 200, 1, 30)
							billboardGui.ExtentsOffset = Vector3.new(0, 1, 0)
							billboardGui.Adornee = v86
							billboardGui.AlwaysOnTop = true
							local textLabel = Instance.new("TextLabel", billboardGui)
							textLabel.Size = UDim2.new(1, 0, 1, 0)
							textLabel.BackgroundTransparency = 1
							textLabel.TextStrokeTransparency = 0.5
							textLabel.Font = Enum.Font.Code
							textLabel.TextWrapped = true
							textLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
						else
							v86.ChestEsp.TextLabel.Text = "Chest\n" .. v80((localPlayer.Character.Head.Position - v86:GetPivot().Position).Magnitude / 3) .. "m"
						end
					elseif v86:FindFirstChild("ChestEsp") then
						v86.ChestEsp:Destroy()
					end
				end

				pcall(fn28)
			end
		end

		UpdateDevilChams = function()
			local v81 = pairs

			for v85, v86 in v81(workspace:GetChildren()) do
				local v87 = v86
				v81 = pcall

				v81(function()
					if DevilFruitESP and string.find(v87.Name, "Fruit") and v87:FindFirstChild("Handle") then
						local handle2 = v87.Handle
						local name = "NameEsp" .. Number

						if not handle2:FindFirstChild(name) then
							local billboardGui = Instance.new("BillboardGui", handle2)
							billboardGui.Name = name
							billboardGui.Size = UDim2.new(1, 200, 1, 30)
							billboardGui.ExtentsOffset = Vector3.new(0, 1, 0)
							billboardGui.Adornee = handle2
							billboardGui.AlwaysOnTop = true
							local textLabel = Instance.new("TextLabel", billboardGui)
							textLabel.Size = UDim2.new(1, 0, 1, 0)
							textLabel.BackgroundTransparency = 1
							textLabel.TextStrokeTransparency = 0.5
							textLabel.Font = Enum.Font.GothamSemibold
							textLabel.TextWrapped = true
							textLabel.TextColor3 = Color3.new(1, 1, 1)
						else
							handle2[name].TextLabel.Text = v87.Name .. "\n" .. v80((localPlayer.Character.Head.Position - handle2.Position).Magnitude / 3) .. "m"
						end
					elseif v87:FindFirstChild("Handle") and v87.Handle:FindFirstChild("NameEsp" .. Number) then
						v87.Handle["NameEsp" .. Number]:Destroy()
					end
				end)
			end
		end

		task.spawn(function()
			while task.wait(0.5) do
				if ESPPlayer then
					UpdatePlayerChams()
				end

				if _G.ChestESP then
					UpdateChestESP()
				end

				if DevilFruitESP then
					UpdateDevilChams()
				end

				if IslandESP then
					UpdateIslandESP()
				end
			end
		end)

		Tabs.Settings:AddSection("ESP | Äá»nh vá»")
		Tabs.Settings:AddToggle({ Name = "Locate Player", Default = false, Callback = fn27 })

		local function fn28(arg)
			DevilFruitESP = arg

			if not arg then
				UpdateDevilChams()
			end
		end

		Tabs.Settings:AddToggle({
			Name = "Locate Chest",
			Default = false,
			Callback = function(chestESP)
				_G.ChestESP = chestESP

				if not chestESP then
					UpdateChestESP()
				end
			end,
		})

		Tabs.Settings:AddToggle({ Name = "ESP Devil Fruit", Default = false, Callback = fn28 })

		Tabs.Settings:AddToggle({
			Name = "Locate Island",
			Default = false,
			Callback = function(arg)
				IslandESP = arg

				if not arg then
					UpdateIslandESP()
				end
			end,
		})

		Tabs.Settings:AddSection({ "Stats Upgrade" })

		local function fn29(autoGun)
			_G.Auto_Gun = autoGun
		end

		local function fn30(autoMelee)
			_G.Auto_Melee = autoMelee
		end

		StatusSelect = Tabs.Settings:AddSlider({
			Name = "Stats Value",
			Flag = "StatusSelect",
			Description = "",
			Default = 10,
			Min = 0,
			Max = 1000,
			Rounding = 1,
			Callback = fn25,
		})

		local function fn31(autoSword)
			_G.Auto_Sword = autoSword
		end

		local function fn32(autoDevilFruit)
			_G.Auto_DevilFruit = autoDevilFruit
		end

		StatsUpg = Tabs.Settings:AddToggle({
			Name = "Auto Melee",
			Flag = "StatsUpg",
			Description = "",
			Default = false,
			Callback = fn30,
		})

		task.spawn(function()
			while task.wait(Sec) do
				pcall(function()
					if _G.Auto_Melee then
						statsSetings("Melee", pSats)
					end
				end)
			end
		end)

		local function fn33(autoDefense)
			_G.Auto_Defense = autoDefense
		end

		StatsUpg = Tabs.Settings:AddToggle({
			Name = "Auto Swords",
			Flag = "StatsUpg_2",
			Description = "",
			Default = false,
			Callback = fn31,
		})

		task.spawn(function()
			while task.wait(Sec) do
				pcall(function()
					if _G.Auto_Sword then
						statsSetings("Sword", pSats)
					end
				end)
			end
		end)

		StatsUpg = Tabs.Settings:AddToggle({
			Name = "Auto Gun",
			Flag = "StatsUpg_3",
			Description = "",
			Default = false,
			Callback = fn29,
		})

		task.spawn(function()
			while task.wait(Sec) do
				pcall(function()
					if _G.Auto_Gun then
						statsSetings("Gun", pSats)
					end
				end)
			end
		end)

		StatsUpg = Tabs.Settings:AddToggle({
			Name = "Auto Blox Devil Fruit",
			Flag = "StatsUpg_4",
			Description = "",
			Default = false,
			Callback = fn32,
		})

		task.spawn(function()
			while task.wait(Sec) do
				pcall(function()
					if _G.Auto_DevilFruit then
						statsSetings("Devil", pSats)
					end
				end)
			end
		end)

		StatsUpg = Tabs.Settings:AddToggle({
			Name = "Auto Defense",
			Flag = "StatsUpg_5",
			Description = "",
			Default = false,
			Callback = fn33,
		})
	end

	task.spawn(function()
		while task.wait(Sec) do
			pcall(function()
				if _G.Auto_Defense then
					statsSetings("Defense", pSats)
				end
			end)
		end
	end)

	_G.AutoFishing = false
	_G.AutoFishingQuest = false
	_G.AutoBuyBait = false
	_G.AutoQuestComplete = false
	_G.AutoSellFish = false
	_G.AutoSkillZ = false

	local function fn22()
		local ok2, result = pcall(function()
			getgenv().SkiTaKiImported.MountFishing()
		end)

		if not ok2 then
			warn("[Sus Fishing]", result)
		end

		return ok2
	end

	if not fn22() then
		Tabs.Fish:AddParagraph({
			Title = "Fishing chÆ°a táº£i",
			Content = "Chá» game táº£i FishReplicated rá»i nháº¥n thá»­ láº¡i; xem console náº¿u váº«n lá»i.",
		})

		Tabs.Fish:AddButton({ Name = "Thá»­ táº£i Fishing", Callback = fn22 })
	end

	local function fn23(travelDres)
		_G.TravelDres = travelDres
	end

	Tabs.Quests:AddSection({ "Auto Quest Sea 2 & 3" })

	TravelDress = Tabs.Quests:AddToggle({
		Name = "Auto Sea 2 Quest",
		Flag = "TravelDress",
		Description = "",
		Default = false,
		Callback = fn23,
	})

	task.spawn(function()
		while task.wait(Sec) do
			pcall(function()
				if _G.lDres then
					if localPlayer2.Data.Level.Value >= 700 then
						if workspace.Map.Ice.Door.CanCollide == true and workspace.Map.Ice.Door.Transparency == 0 then
							replicated.Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Detective")
							EquipWeapon("Key")

							repeat
								task.wait(0.1)
								local v79 = _tp
								v79(CFrame.new(1347.7124, 37.3751602, -1325.6488))
							until not _G.TravelDres or Root.Position == CFrame.new(1347.7124, 37.3751602, -1325.6488).Position
						elseif workspace.Map.Ice.Door.CanCollide == false and workspace.Map.Ice.Door.Transparency == 1 then
							if Enemies:FindFirstChild("Ice Admiral") then
								local v79 = pairs

								for v82, v83 in v79(Enemies:GetChildren()) do
									if v83.Name == "Ice Admiral" and Attack.Alive(v83) then
										repeat
											task.wait()
											Attack.Kill(v83, _G.TravelDres)
										until _G.TravelDres == false or v83.Humanoid.Health <= 0

										replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
									end
								end
							else
								local v79 = _tp
								v79(CFrame.new(1347.7124, 37.3751602, -1325.6488))
							end
						else
							replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
						end
					end
				end
			end)
		end
	end)

	local function fn24(autoZou)
		_G.AutoZou = autoZou
	end

	Zou = Tabs.Quests:AddToggle({
		Name = "Auto Sea 3 Quest",
		Flag = "Zou",
		Description = "",
		Default = false,
		Callback = fn24,
	})

	task.spawn(function()
		while task.wait(Sec) do
			pcall(function()
				if _G.AutoZou then
					if localPlayer2.Data.Level.Value >= 1500 then
						if replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 3 then
							if replicated.Remotes.CommF_:InvokeServer("GetUnlockables").FlamingoAccess ~= nil then
								replicated.Remotes.CommF_:InvokeServer("F_", "TravelZou")

								if replicated.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 0 then
									local ripIndra = GetConnectionEnemies("rip_indra")

									if ripIndra then
										repeat
											task.wait(0.1)
											local kill = Attack.Kill
											kill(ripIndra, _G.AutoZou)
										until not _G.AutoZou or not ripIndra.Parent or ripIndra.Humanoid.Health <= 0

										Check = 2

										repeat
											task.wait(0.1)
											replicated.Remotes.CommF_:InvokeServer("F_", "TravelZou")
										until Check == 1
									else
										replicated.Remotes.CommF_:InvokeServer("F_", "ZQuestProgress", "Check")
										wait(0.1)
										replicated.Remotes.CommF_:InvokeServer("F_", "ZQuestProgress", "Begin")
									end
								elseif replicated.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 1 then
									replicated.Remotes.CommF_:InvokeServer("F_", "TravelZou")
								else
									local v79 = GetConnectionEnemies("Don Swan")

									if v79 then
										repeat
											task.wait(0.1)
											Attack.Kill(v79, _G.AutoZou)
										until not _G.AutoZou or not v79.Parent or v79.Humanoid.Health <= 0
									else
										repeat
											task.wait(0.1)
											local v80 = _tp
											v80(CFrame.new(2288.802, 15.1870775, 863.034607))
										until not _G.AutoZou or Root.Position == CFrame.new(2288.802, 15.1870775, 863.034607).Position

										if Root.CFrame == CFrame.new(2288.802, 15.1870775, 863.034607) then
											local v80 = notween
											v80(CFrame.new(2288.802, 15.1870775, 863.034607))
										end
									end
								end
							elseif replicated.Remotes.CommF_:InvokeServer("GetUnlockables").FlamingoAccess == nil then
								getfenv().TabelDevilFruitStore = {}
								TabelDevilFruitOpen = {}
								local v79 = pairs

								for v82, v83 in v79(replicated.Remotes.CommF_:InvokeServer("getInventoryFruits")) do
									for v86, v87 in pairs(v83) do
										if v86 == "Name" then
											table.insert(TabelDevilFruitStore, v87)
										end
									end
								end

								local v83 = next
								local response, v84 = game.ReplicatedStorage:WaitForChild("Remotes").CommF_:InvokeServer("GetFruits")

								while true do
									local v85
									v84, v85 = v83(response, v84)

									if v84 then
										if v85.Price >= 1000000 then
											table.insert(TabelDevilFruitOpen, v85.Name)
										end
									else
										break
									end
								end

								for v87, v88 in pairs(TabelDevilFruitOpen) do
									for v91, v92 in pairs(TabelDevilFruitStore) do
										if v88 == v92 and replicated.Remotes.CommF_:InvokeServer("GetUnlockables").FlamingoAccess == nil then
											if not localPlayer2.Backpack:FindFirstChild(v92) then
												replicated.Remotes.CommF_:InvokeServer("F_", "LoadFruit", v92)
											else
												replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "1")
												replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "2")
												replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "3")
											end
										end
									end
								end

								replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "1")
								replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "2")
								replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "3")
							end
						else
							local commF = replicated.Remotes.CommF_

							if commF:InvokeServer("BartiloQuestProgress", "Bartilo") == 0 then
								if string.find(GetQuestTitle(), "Swan Pirates") and string.find(GetQuestTitle(), "50") and HasQuest() then
									local v82 = GetConnectionEnemies("Swan Pirate")

									if v82 then
										pcall(function()
											repeat
												task.wait(0.1)
												local kill = Attack.Kill
												kill(v82, _G.AutoZou)
											until not v82.Parent or v82.Humanoid.Health <= 0 or _G.AutoZou == false or not HasQuest()
										end)
									else
										local v83 = _tp
										v83(CFrame.new(1057.92761, 137.614319, 1242.08069))
									end
								else
									local v82 = _tp
									v82(CFrame.new(-456.28952, 73.0200958, 299.895966))
								end
							elseif replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 1 then
								local Jeremy = GetConnectionEnemies("Jeremy")

								if Jeremy then
									repeat
										task.wait(0.1)
										Attack.Kill(Jeremy, _G.AutoZou)
									until not Jeremy.Parent or Jeremy.Humanoid.Health <= 0 or _G.AutoZou == false
								else
									local v79 = _tp
									v79(CFrame.new(2099.88159, 448.931, 648.997375))
								end
							elseif replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 2 then
								repeat
									task.wait(0.1)
									local v79 = _tp
									v79(CFrame.new(-1836, 11, 1714))
								until not _G.AutoZou or Root.Position == CFrame.new(-1836, 11, 1714).Position

								if Root.CFrame == CFrame.new(-1836, 11, 1714) then
									local v79 = notween
									v79(CFrame.new(-1836, 11, 1714))
								end

								local v79 = notween
								v79(CFrame.new(-1850.49329, 13.1789551, 1750.89685))
								wait(0.1)
								local v80 = notween
								v80(CFrame.new(-1858.87305, 19.3777466, 1712.01807))
								wait(0.1)
								local v81 = notween
								v81(CFrame.new(-1803.94324, 16.5789185, 1750.89685))
								wait(0.1)
								local v82 = notween
								v82(CFrame.new(-1858.55835, 16.8604317, 1724.79541))
								wait(0.1)
								local v83 = notween
								v83(CFrame.new(-1869.54224, 15.987854, 1681.00659))
								wait(0.1)
								local v84 = notween
								v84(CFrame.new(-1800.0979, 16.4978027, 1684.52368))
								wait(0.1)
								local v85 = notween
								v85(CFrame.new(-1819.26343, 14.795166, 1717.90625))
								wait(0.1)
								local v86 = notween
								v86(CFrame.new(-1813.51843, 14.8604736, 1724.79541))
							end
						end
					end
				end
			end)
		end
	end)

	Tabs.Quests:AddSection({ "Fish Slap" })
	_G.MiNigame = _G.MiNigame or false

	Tabs.Quests:AddToggle({
		Name = "Auto Fish Slap",
		Default = false,
		Callback = function(miNigame)
			_G.MiNigame = miNigame
		end,
	})

	Players = game:GetService("Players")

	local function fn25(arg)
		local v80 = arg
		if not (v80 and v80.AbsoluteSize) then
			return
		end
		local absoluteSize = v80.AbsoluteSize
		local absolutePosition = v80.AbsolutePosition
		return absolutePosition.X, absolutePosition.Y, absolutePosition.X + absoluteSize.X, absolutePosition.Y + absoluteSize.Y
	end

	local function fn26()
		local playerGui = LP:FindFirstChildOfClass("PlayerGui")
		if not playerGui then
			return
		end
		local continueScreen = playerGui:FindFirstChild("ContinueScreen")
		if not continueScreen then
			return
		end
		return continueScreen:FindFirstChild("Continue")
	end

	ReplicatedStorage = game:GetService("RunService")
	getfenv().LP = Players.LocalPlayer

	local function fn27()
		local playerGui = LP:FindFirstChildOfClass("PlayerGui")
		if not playerGui then
			return
		end
		local fishSlapMinigame = playerGui:FindFirstChild("FishSlapMinigame")
		if not fishSlapMinigame then
			return
		end
		local bar = fishSlapMinigame:FindFirstChild("Bar")
		if not bar then
			return
		end
		local greenZone = bar:FindFirstChild("GreenZone")
		local tick_ = bar:FindFirstChild("Tick")
		return greenZone, tick_, fishSlapMinigame:FindFirstChild("SlapButton")
	end

	local v79 = fn27

	local function fn28(arg)
		if not arg then
			return false
		end
		local flag12 = false

		pcall(function()
			if firesignal then
				local activated = arg.Activated or arg.MouseButton1Click

				if activated then
					firesignal(activated)
					flag12 = true
				end
			end
		end)

		if not flag12 then
			pcall(function()
				arg:Activate()
				flag12 = true
			end)
		end

		return flag12
	end

	local v80 = fn26
	local v81 = fn25

	local function fn29(arg, arg2)
		local v82 = table.pack(v81(arg))
		local v83 = v82[4]
		local v84 = v81
		local v85 = v82[3]
		local v86 = v82[2]
		local v87 = v82[1]
		local v88 = table.pack(v84(arg2))
		local v89 = v88[3]
		local v90 = v88[2]
		local v92 = v88[4]
		local v93 = v88[1]
		if not (v87 and v93) then
			return false
		end
		local v94 = v87 < v89 and v85 > v93 and v86 < v92 and v83 > v90
		return v94
	end

	local v82 = fn29
	local v83 = fn28

	if _G.__FishSlapConn then
		pcall(function()
			_G.__FishSlapConn:Disconnect()
		end)
	end

	getfenv().last = 0
	lastC = 0
	prev = false
	str = "__FishSlapConn"

	fn15 = function()
		if not _G.MiNigame then
			prev = false
			return
		end
		local v84, v85, v86 = v79()

		if v84 and v85 and v86 then
			local v91 = v82(v85, v84)
			local now = tick()

			if v91 and not prev and now - last >= 0.03 then
				if v83(v86) then
					last = now
				end
			end

			prev = v91
		else
			prev = false
		end

		local v90 = v80()
		local v92 = v90

		if v90 then
			local visible = v90.Visible
			local flag13 = visible

			if visible then
				local v94 = lastC
				flag13 = tick() - v94 >= 0.25
			end

			v92 = flag13
		end

		if v92 then
			if v83(v90) then
				lastC = tick()
			end
		end
	end
end

local fn16, fn17, fn18, fn19, fn20, fn21, fn22, fn23, fn24, fn25
local fn26, fn27, fn28, fn29, fn30, fn31, fn32, fn33

do
	local function fn34(tpLgS)
		_G.Tp_LgS = tpLgS
	end

	fn16 = function(swanCoat)
		_G.SwanCoat = swanCoat
	end

	local function fn35(buyLegendarySword)
		_G.BuyLegendarySword = buyLegendarySword
	end

	_G[str] = ReplicatedStorage.RenderStepped:Connect(fn15)

	fn17 = function(marinesCoat)
		_G.MarinesCoat = marinesCoat
	end

	local function fn36(autoLawKak)
		_G.AutoLawKak = autoLawKak
	end

	local function fn37(autoPole)
		_G.AutoPole = autoPole
	end

	Tabs.Quests:AddSection({ "True Triple Katana Sword" })

	local function fn38(autoPoleV2)
		_G.AutoPoleV2 = autoPoleV2
	end

	Tabs.Quests:AddToggle({ Name = "Auto Buy Legendary Sword", Default = false, Callback = fn35 })

	task.spawn(function()
		while task.wait(2) do
			if _G.BuyLegendarySword then
				pcall(function()
					local commF = game:GetService("ReplicatedStorage").Remotes.CommF_

					if commF:InvokeServer("LegendarySwordDealer", "1") then
						print("Legendary Sword: Shisui")
					elseif commF:InvokeServer("LegendarySwordDealer", "2") then
						print("Legendary Sword: Saddi")
					elseif commF:InvokeServer("LegendarySwordDealer", "3") then
						print("Legendary Sword: Wando")
					end
				end)
			end
		end
	end)

	Tabs.Quests:AddButton({
		Name = "Auto Craft True Triple Katana",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("MysteriousMan", "2")
		end,
	})

	fn18 = function(tpMasterA)
		_G.Tp_MasterA = tpMasterA
	end

	Q = Tabs.Quests:AddToggle({
		Name = "Fly To Legendary Sword NPC",
		Flag = "Q_6",
		Description = "",
		Default = false,
		Callback = fn34,
	})

	task.spawn(function()
		while task.wait(Sec) do
			if _G.Tp_LgS then
				pcall(function()
					local v76 = pairs

					for v79, v80 in v76(replicated.NPCs:GetChildren()) do
						if v80.Name == "Legendary Sword Dealer " then
							_tp(v80.HumanoidRootPart.CFrame)
						end
					end
				end)
			end
		end
	end)

	local function fn39(autoSaber)
		_G.AutoSaber = autoSaber
	end

	Tabs.Quests:AddSection({ "Pole / God Enal's" })

	local function fn40(autoGetUsoap)
		_G.AutoGetUsoap = autoGetUsoap
	end

	fn19 = function(blackSpikey)
		_G.BlackSpikey = blackSpikey
	end

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Pole V1",
		Flag = "Q_7",
		Description = "",
		Default = false,
		Callback = fn37,
	})

	local function fn41(wardenBoss)
		_G.WardenBoss = wardenBoss
	end

	fn20 = function(dummyMan)
		_G.DummyMan = dummyMan
	end

	task.spawn(function()
		while task.wait(Sec) do
			if _G.AutoPole then
				pcall(function()
					local v76 = GetConnectionEnemies("Thunder God")

					if v76 then
						repeat
							task.wait()
							local kill = Attack.Kill
							kill(v76, _G.AutoPole)
						until not _G.AutoPole or not v76.Parent or v76.Humanoid.Health <= 0
					else
						local v77 = _tp
						v77(CFrame.new(-7994.984375, 5761.025390625, -2088.6479492188))
					end
				end)
			end
		end
	end)

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Pole V2 [Beta]",
		Flag = "Q_8",
		Description = "",
		Default = false,
		Callback = fn38,
	})

	fn21 = function(findMirage)
		_G.FindMirage = findMirage
	end

	task.spawn(function()
		while task.wait(Sec) do
			pcall(function()
				if _G.AutoPoleV2 then
					if not GetBP("Pole (1st Form)") then
						replicated.Remotes.CommF_:InvokeServer("LoadItem", "Pole (1st Form)")
					end

					if not GetBP("Pole (2nd Form)") then
						replicated.Remotes.CommF_:InvokeServer("LoadItem", "Pole (2nd Form)")
					end

					if GetBP("Pole (1st Form)") and GetBP("Pole (1st Form)").Level.Value <= 179 then
						_G.Level = true
					elseif GetBP("Pole (1st Form)") and GetBP("Pole (1st Form)").Level.Value >= 180 then
						_G.Level = false
					end

					if not GetBP("Rumble Fruit") then
						return
					end

					if GetBP("Rumble Fruit").AwakenedMoves:FindFirstChild("Z") and GetBP("Rumble Fruit").AwakenedMoves:FindFirstChild("X") and GetBP("Rumble Fruit").AwakenedMoves:FindFirstChild("C") and GetBP("Rumble Fruit").AwakenedMoves:FindFirstChild("V") and GetBP("Rumble Fruit").AwakenedMoves:FindFirstChild("F") then
						_G.SelectChip = nil
						_G.Raiding = false
						_G.Auto_Awakener = false

						if localPlayer2.Data.Fragments.Value >= 5000 then
							replicated.Remotes.CommF_:InvokeServer("Thunder God", "Talk")
							wait(Sec)
							replicated.Remotes.CommF_:InvokeServer("Thunder God", "Sure")
						end
					elseif replicated.Remotes.CommF_:InvokeServer("Awakener", "Check") == nil or replicated.Remotes.CommF_:InvokeServer("Awakener", "Check") == 0 then
						_G.SelectChip = "Rumble"
						local response = replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)

						if response then
							response:Stop()
						end

						_G.Raiding = true
						_G.Auto_Awakener = true
					end
				end
			end)
		end
	end)

	Tabs.Quests:AddSection({ "Items Law/Order Sword" })

	fn22 = function(autoSerpentBow)
		_G.AutoSerpentBow = autoSerpentBow
	end

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Get Law Sword",
		Flag = "Q_9",
		Description = "",
		Default = false,
		Callback = fn36,
	})

	fn23 = function(longsWord)
		_G.LongsWord = longsWord
	end

	local function fn42()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Microchip", "2")
	end

	local function fn43()
		while task.wait(Sec) do
			if _G.AutoLawKak then
				pcall(function()
					local Order = GetConnectionEnemies("Order")

					if Order then
						repeat
							task.wait()
							local kill = Attack.Kill
							kill(Order, _G.AutoLawKak)
						until _G.AutoLawKak == false or not Order.Parent or Order.Humanoid.Health <= 0
					else
						local v76 = _tp
						v76(CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875))
					end
				end)
			end
		end
	end

	fn24 = function(autoDonAcces)
		_G.Auto_DonAcces = autoDonAcces
	end

	fn25 = function(autoRainbowHaki)
		_G.Auto_Rainbow_Haki = autoRainbowHaki
	end

	local function fn44(keysRen)
		_G.KeysRen = keysRen
	end

	task.spawn(fn43)
	Tabs.Quests:AddButton({ Name = "Mua Microchip Law", Description = "", Callback = fn42 })

	local function fn45(autoSaw)
		_G.AutoSaw = autoSaw
	end

	Tabs.Quests:AddButton({
		Name = "Start Law Raids",
		Description = "",
		Callback = function()
			fireclickdetector(workspace.Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
		end,
	})

	Tabs.Quests:AddSection({ "East Blue Misc" })

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Saw Sword",
		Flag = "Q_10",
		Description = "",
		Default = false,
		Callback = fn45,
	})

	task.spawn(function()
		while task.wait(0.2) do
			pcall(function()
				if _G.AutoSaw then
					local v76 = GetConnectionEnemies("The Saw")

					if v76 then
						repeat
							task.wait()
							Attack.Kill(v76, _G.AutoSaw)
						until _G.AutoSaw == false or v76.Humanoid.Health <= 0
					else
						local v77 = _tp
						v77(CFrame.new(-784.89715576172, 72.427383422852, 1603.5822753906))
					end
				end
			end)
		end
	end)

	fn26 = function(tpgear)
		_G.TPGEAR = tpgear
	end

	local function fn46(greybeard)
		_G.Greybeard = greybeard
	end

	fn27 = function(dtUzoth)
		_G.DT_Uzoth = dtUzoth
	end

	fn28 = function(autoEcBoss)
		_G.AutoEcBoss = autoEcBoss
	end

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Get Saber Sword",
		Flag = "Q_11",
		Description = "",
		Default = false,
		Callback = fn39,
	})

	task.spawn(function()
		while task.wait(0.2) do
			pcall(function()
				if _G.AutoSaber and localPlayer2.Data.Level.Value >= 200 and not localPlayer2.Backpack:FindFirstChild("Saber") and not localPlayer2.Character:FindFirstChild("Saber") then
					if workspace.Map.Jungle.Final.Part.Transparency == 0 then
						if workspace.Map.Jungle.QuestPlates.Door.Transparency == 0 then
							local position = localPlayer2.Character.HumanoidRootPart.Position

							if (CFrame.new(-1612.55884, 36.9774132, 148.719543, 0.37091279, 3.0717151e-09, -0.928667724, 3.97099491e-08, 1, 1.91679348e-08, 0.928667724, -4.39869794e-08, 0.37091279).Position - position).Magnitude <= 100 then
								_tp(localPlayer2.Character.HumanoidRootPart.CFrame)
								wait(0.5)
								localPlayer2.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate1.Button.CFrame
								wait(0.5)
								localPlayer2.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate2.Button.CFrame
								wait(0.5)
								localPlayer2.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate3.Button.CFrame
								wait(0.5)
								localPlayer2.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate4.Button.CFrame
								wait(0.5)
								localPlayer2.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate5.Button.CFrame
								wait(0.5)
							else
								local v77 = _tp
								v77(CFrame.new(-1612.55884, 36.9774132, 148.719543, 0.37091279, 3.0717151e-09, -0.928667724, 3.97099491e-08, 1, 1.91679348e-08, 0.928667724, -4.39869794e-08, 0.37091279))
							end
						elseif workspace.Map.Desert.Burn.Part.Transparency == 0 then
							if localPlayer2.Backpack:FindFirstChild("Torch") or localPlayer2.Character:FindFirstChild("Torch") then
								EquipWeapon("Torch")
								firetouchinterest(localPlayer2.Character.Torch.Handle, workspace.Map.Desert.Burn.Fire, 0)
								firetouchinterest(localPlayer2.Character.Torch.Handle, workspace.Map.Desert.Burn.Fire, 1)
								local v77 = _tp
								v77(CFrame.new(1114.61475, 5.04679728, 4350.22803, -0.648466587, -1.28799094e-09, 0.761243105, -5.70652914e-10, 1, 1.20584542e-09, -0.761243105, 3.47544882e-10, -0.648466587))
							else
								local v77 = _tp
								v77(CFrame.new(-1610.00757, 11.5049858, 164.001587, 0.984807551, -0.167722285, -0.0449818149, 0.17364943, 0.951244235, 0.254912198, 3.42372805e-05, -0.258850515, 0.965917408))
							end
						elseif replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "SickMan") ~= 0 then
							replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "GetCup")
							wait(0.5)
							EquipWeapon("Cup")
							wait(0.5)
							replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "FillCup", localPlayer2.Character.Cup)
							wait(Sec)
							replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "SickMan")
						elseif replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") == nil then
							replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
						elseif replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") == 0 then
							if workspace.Enemies:FindFirstChild("Mob Leader") or replicated:FindFirstChild("Mob Leader") then
								local v77 = _tp
								v77(CFrame.new(-2967.59521, -4.91089821, 5328.70703, 0.342208564, -0.0227849055, 0.939347804, 0.0251603816, 0.999569714, 0.0150796166, -0.939287126, 0.0184739735, 0.342634559))
								local v78 = pairs

								for v81, v82 in v78(workspace.Enemies:GetChildren()) do
									if v82.Name == "Mob Leader" and Attack.Alive(v82) then
										repeat
											task.wait()
											Attack.Kill(v82, _G.AutoSaber)
										until v82.Humanoid.Health <= 0 or _G.AutoSaber == false
									end
								end
							end
						elseif replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") == 1 then
							replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
							EquipWeapon("Relic")
							local v77 = _tp
							v77(CFrame.new(-1404.91504, 29.9773273, 3.80598116, 0.876514494, 5.66906877e-09, 0.481375456, 2.53851997e-08, 1, -5.79995607e-08, -0.481375456, 6.30572643e-08, 0.876514494))
						end
					elseif workspace.Enemies:FindFirstChild("Saber Expert") or replicated:FindFirstChild("Saber Expert") then
						local v77 = pairs

						for v80, v81 in v77(workspace.Enemies:GetChildren()) do
							if v81.Name == "Saber Expert" and Attack.Alive(v81) then
								repeat
									task.wait()
									Attack.Kill(v81, _G.AutoSaber)
								until v81.Humanoid.Health <= 0 or _G.AutoSaber == false

								if v81.Humanoid.Health <= 0 then
									replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "PlaceRelic")
								end
							end
						end
					else
						local v77 = _tp
						v77(CFrame.new(-1401.85046, 29.9773273, 8.81916237, 0.85820812, 8.76083845e-08, 0.513301849, -8.55007443e-08, 1, -2.77243419e-08, -0.513301849, -2.00944328e-08, 0.85820812))
					end
				end
			end)
		end
	end)

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Get Usoap's Hat",
		Flag = "Q_13",
		Description = "",
		Default = false,
		Callback = fn40,
	})

	task.spawn(function()
		while task.wait(Sec) do
			pcall(function()
				if _G.AutoGetUsoap then
					local v76 = pairs

					for v79, v80 in v76(workspace.Characters:GetChildren()) do
						if v80.Name ~= localPlayer2.Name then
							if v80.Humanoid.Health > 0 and v80:FindFirstChild("HumanoidRootPart") and v80.Parent and (Root.Position - v80.HumanoidRootPart.Position).Magnitude <= 230 then
								repeat
									task.wait()
									EquipWeapon(_G.SelectWeapon)
									local v82 = _tp
									v82(v80.HumanoidRootPart.CFrame * CFrame.new(1, 1, 2))
								until _G.AutoGetUsoap == false or v80.Humanoid.Health <= 0 or not v80.Parent or not v80:FindFirstChild("HumanoidRootPart") or not v80:FindFirstChild("Humanoid")
							end
						end
					end
				end
			end)
		end
	end)

	fn29 = function(addealer)
		_G.Addealer = addealer
	end

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Bisento V2",
		Flag = "Q_14",
		Description = "",
		Default = false,
		Callback = fn46,
	})

	local function fn47(autoTridentW2)
		_G.AutoTridentW2 = autoTridentW2
	end

	task.spawn(function()
		while task.wait(Sec) do
			if _G.Greybeard then
				pcall(function()
					if not GetWP("Bisento") then
						replicated.Remotes.CommF_:InvokeServer("BuyItem", "Bisento")
					elseif GetWP("Bisento") then
						replicated.Remotes.CommF_:InvokeServer("LoadItem", "Bisento")
						local Greybeard = GetConnectionEnemies("Greybeard")

						if Greybeard then
							repeat
								task.wait(0.1)
								local kill = Attack.Kill
								kill(Greybeard, _G.Greybeard)
							until _G.Greybeard == false or not Greybeard.Parent or Greybeard.Humanoid.Health <= 0
						else
							local v76 = _tp
							v76(CFrame.new(-5023.3833007813, 28.652032852173, 4332.3818359375))
						end
					end
				end)
			end
		end
	end)

	fn30 = function(citizenQuest)
		_G.CitizenQuest = citizenQuest
	end

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Get Warden Sword",
		Flag = "Q_15",
		Description = "",
		Default = false,
		Callback = fn41,
	})

	local function fn48()
		while task.wait(0.1) do
			if _G.WardenBoss then
				pcall(function()
					local v76 = GetConnectionEnemies("Chief Warden")

					if v76 then
						repeat
							task.wait(0.1)
							local kill = Attack.Kill
							kill(v76, _G.WardenBoss)
						until _G.WardenBoss == false or not v76.Parent or v76.Humanoid.Health <= 0
					else
						local v77 = _tp
						v77(CFrame.new(5206.92578, 0.997753382, 814.976746, 0.342041343, -0.00062915677, 0.939684749, 0.00191645394, 0.999998152, -2.80422337e-05, -0.939682961, 0.00181045406, 0.342041939))
					end
				end)
			end
		end
	end

	fn31 = function(getQFast)
		_G.GetQFast = getQFast
	end

	task.spawn(fn48)

	fn32 = function(autoUnHaki)
		_G.AutoUnHaki = autoUnHaki
	end

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Get Marine Coat",
		Flag = "Q_16",
		Description = "",
		Default = false,
		Callback = fn17,
	})

	local function fn49(iceBossRen)
		_G.IceBossRen = iceBossRen
	end

	task.spawn(function()
		while task.wait(0.1) do
			if _G.MarinesCoat then
				pcall(function()
					local v76 = GetConnectionEnemies("Vice Admiral")

					if v76 then
						repeat
							task.wait(0.1)
							local kill = Attack.Kill
							kill(v76, _G.MarinesCoat)
						until _G.MarinesCoat == false or not v76.Parent or v76.Humanoid.Health <= 0
					else
						local v77 = _tp
						v77(CFrame.new(-5006.5454101563, 88.032081604004, 4353.162109375))
					end
				end)
			end
		end
	end)

	fn33 = function(autoKilo)
		_G.AutoKilo = autoKilo
	end

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Doflamingo Coat",
		Flag = "Q_17",
		Description = "",
		Default = false,
		Callback = fn16,
	})

	task.spawn(function()
		while task.wait(0.1) do
			if _G.SwanCoat then
				pcall(function()
					local Swan = GetConnectionEnemies("Swan")

					if Swan then
						repeat
							task.wait(0.1)
							local kill = Attack.Kill
							kill(Swan, _G.SwanCoat)
						until _G.SwanCoat == false or not Swan.Parent or Swan.Humanoid.Health <= 0
					else
						local v76 = _tp
						v76(CFrame.new(5325.09619, 7.03906584, 719.570679, -0.309060812, 0, 0.951042235, 0, 1, 0, -0.951042235, 0, -0.309060812))
					end
				end)
			end
		end
	end)

	Tabs.Quests:AddSection({ "Rengoku Sword" })

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Get Rengoku Sword",
		Flag = "Q_18",
		Description = "",
		Default = false,
		Callback = fn49,
	})

	task.spawn(function()
		pcall(function()
			while task.wait(0.1) do
				if _G.IceBossRen then
					local v76 = GetConnectionEnemies("Awakened Ice Admiral")

					if v76 then
						repeat
							task.wait()
							local kill = Attack.Kill
							kill(v76, _G.IceBossRen)
						until _G.IceBossRen == false or not v76.Parent or v76.Humanoid.Health <= 0
					else
						local v77 = _tp
						v77(CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813))
					end
				end
			end
		end)
	end)

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Get Rengoku Key",
		Flag = "Q_19",
		Description = "",
		Default = false,
		Callback = fn44,
	})

	task.spawn(function()
		while task.wait(0.1) do
			pcall(function()
				if _G.KeysRen then
					if localPlayer2.Backpack:FindFirstChild(RenMon[3]) or localPlayer2.Character:FindFirstChild(RenMon[3]) then
						EquipWeapon(RenMon[3])
						wait(0.1)
						local v76 = _tp
						v76(CFrame.new(6571.1201171875, 299.23028564453, -6967.841796875))
					else
						local v76 = GetConnectionEnemies(RenMon)

						if v76 then
							repeat
								task.wait()
								local kill = Attack.Kill
								kill(v76, _G.KeysRen)
							until localPlayer2.Backpack:FindFirstChild(RenMon[3]) or _G.KeysRen == false or not v76.Parent or v76.Humanoid.Health <= 0
						else
							local v77 = _tp
							v77(CFrame.new(5439.716796875, 84.420944213867, -6715.1635742188))
						end
					end
				end
			end)
		end
	end)

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Get Dragon Trident",
		Flag = "Q_20",
		Description = "",
		Default = false,
		Callback = fn47,
	})
end

local fn34, fn35, fn36

do
	local function fn37(autoCavender)
		_G.Auto_Cavender = autoCavender
	end

	task.spawn(function()
		while task.wait(0.1) do
			pcall(function()
				if _G.AutoTridentW2 then
					local v76 = GetConnectionEnemies("Tide Keeper")

					if v76 then
						repeat
							task.wait()
							local kill = Attack.Kill
							kill(v76, _G.AutoTridentW2)
						until _G.AutoTridentW2 == false or not v76.Parent or v76.Humanoid.Health <= 0
					else
						local v77 = _tp
						v77(CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188))
					end
				end
			end)
		end
	end)

	local function fn38(darkBladev3)
		_G.DarkBladev3 = darkBladev3
	end

	local function fn39(autoSwanGG)
		_G.Auto_SwanGG = autoSwanGG
	end

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Get Dragon Sword",
		Flag = "Q_21",
		Description = "",
		Default = false,
		Callback = fn23,
	})

	task.spawn(function()
		while task.wait(0.1) do
			pcall(function()
				if _G.LongsWord then
					local Diamond = GetConnectionEnemies("Diamond")

					if Diamond then
						repeat
							task.wait()
							local kill = Attack.Kill
							kill(Diamond, _G.LongsWord)
						until _G.LongsWord == false or not Diamond.Parent or Diamond.Humanoid.Health <= 0
					else
						local v76 = _tp
						v76(CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407))
					end
				end
			end)
		end
	end)

	local function fn40(autoBigmom)
		_G.AutoBigmom = autoBigmom
	end

	local function fn41(twinHook)
		_G.TwinHook = twinHook
	end

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Get Black Spikey",
		Flag = "Q_22",
		Description = "",
		Default = false,
		Callback = fn19,
	})

	fn34 = function(can)
		_G.can = can
	end

	task.spawn(function()
		while task.wait(0.1) do
			if _G.BlackSpikey then
				pcall(function()
					local Jeremy = GetConnectionEnemies("Jeremy")

					if Jeremy then
						repeat
							task.wait(0.1)
							local kill = Attack.Kill
							kill(Jeremy, _G.BlackSpikey)
						until _G.BlackSpikey == false or not Jeremy.Parent or Jeremy.Humanoid.Health <= 0
					else
						local v76 = _tp
						v76(CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109))
					end
				end)
			end
		end
	end)

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Upgrade Dark Blade V3",
		Flag = "Q_23",
		Description = "",
		Default = false,
		Callback = fn38,
	})

	local function fn42()
		while task.wait(Sec) do
			pcall(function()
				if _G.DarkBladev3 and World2 then
					if not GetBP("Dark Blade") then
						replicated.Remotes.CommF_:InvokeServer("LoadItem", "Dark Blade")
					end

					if GetBP("Fist of Darkness") > 1 then
						if not workspace.Enemies:FindFirstChild("Darkbeard") then
							local v76 = _tp
							v76(CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531))
						elseif GetConnectionEnemies("Darkbeard") and GetBP("Fist of Darkness") >= 1 then
							repeat
								task.wait(0.1)
								local v76 = _tp
								v76(CFrame.new(-5719.3637695313, 48.505905151367, -782.97595214844))
							until not _G.DarkBladev3 or Root.Position == CFrame.new(-5719.3637695313, 48.505905151367, -782.97595214844).Position

							fireclickdetector(workspace.Map.GraveIsland.Mountain.Rocks.Button.ClickDetector)
						end
					else
						_G.AutoFarmChest = true
					end
				end
			end)
		end
	end

	local function fn43(autoDefDarkCoat)
		_G.Auto_Def_DarkCoat = autoDefDarkCoat
	end

	task.spawn(fn42)

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Get Midnight Blade",
		Flag = "Q_24",
		Description = "",
		Default = false,
		Callback = fn28,
	})

	task.spawn(function()
		while task.wait(Sec) do
			pcall(function()
				if _G.AutoEcBoss then
					if GetM("Ectoplasm") >= 99 then
						replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 3)
					elseif GetM("Ectoplasm") <= 99 then
						local v76 = GetConnectionEnemies("Cursed Captain")

						if v76 then
							repeat
								task.wait(0.1)
								local kill = Attack.Kill
								kill(v76, _G.AutoEcBoss)
							until not _G.AutoEcBoss or not v76.Parent or v76.Humanoid.Health <= 0
						else
							local commF = replicated.Remotes.CommF_
							commF:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
							wait(0.5)
							local v77 = _tp
							v77(CFrame.new(916.928589, 181.092773, 33422))
						end
					end
				end
			end)
		end
	end)

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Fight Darkbeard",
		Flag = "Q_25",
		Description = "",
		Default = false,
		Callback = fn43,
	})

	task.spawn(function()
		while task.wait(0.1) do
			if _G.Auto_Def_DarkCoat then
				pcall(function()
					if GetBP("Fist of Darkness") and not workspace.Enemies:FindFirstChild("Darkbeard") then
						local v76 = _tp
						v76(CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531))
					elseif GetConnectionEnemies("Darkbeard") then
						local Darkbeard = GetConnectionEnemies("Darkbeard")

						if Darkbeard then
							repeat
								task.wait(0.1)
								local kill = Attack.Kill
								kill(Darkbeard, _G.Auto_Def_DarkCoat)
							until _G.Auto_Def_DarkCoat == false or not Darkbeard.Parent or Darkbeard.Humanoid.Helath <= 0
						end
					elseif not GetBP("Fist of Darkness") and not GetConnectionEnemies("Darkbeard") then
						repeat
							wait(0.1)
							local v76 = _G
							v76.AutoFarmChest = true
							local flag12 = not _G.Auto_Def_DarkCoat
							local Darkbeard = flag12

							if not flag12 then
								Darkbeard = GetBP("Fist of Darkness") or GetConnectionEnemies("Darkbeard")
							end
						until Darkbeard

						_G.AutoFarmChest = false
					end
				end)
			end
		end
	end)

	fn35 = function(arg)
		LookM = arg
	end

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Unlock DonSwan",
		Flag = "Q_26",
		Description = "",
		Default = false,
		Callback = fn24,
	})

	task.spawn(function()
		while task.wait(0.1) do
			if _G.Auto_DonAcces then
				pcall(function()
					if replicated.Remotes.CommF_:InvokeServer("GetUnlockables").FlamingoAccess == nil and localPlayer2.Data.Level.Value >= 1500 then
						FruitPrice = {}
						FruitStore = {}
						local v76 = next
						local response, v77 = replicated:WaitForChild("Remotes").CommF_:InvokeServer("GetFruits")

						while true do
							local v78
							v77, v78 = v76(response, v77)

							if v77 then
								if v78.Price >= 1000000 then
									table.insert(FruitPrice, v78.Name)
								end
							else
								break
							end
						end

						local v78 = pairs

						for v81, v82 in v78(replicated.Remotes.CommF_:InvokeServer("getInventoryFruits")) do
							for v85, v86 in pairs(v82) do
								if v85 == "Name" then
									table.insert(FruitStore, v86)
								end
							end

							replicated.Remotes.CommF_:InvokeServer("Cousin", "DLCBoxData")

							for v88, v89 in pairs(FruitPrice) do
								for v92, v93 in pairs(FruitStore) do
									if v89 == v93 and replicated.Remotes.CommF_:InvokeServer("GetUnlockables").FlamingoAccess == nil then
										_G.StoreF = false

										if not localPlayer2.Backpack:FindFirstChild(FruitStore) then
											local commF = replicated.Remotes.CommF_
											local invokeServer = commF.InvokeServer
											invokeServer(commF, "LoadFruit", tostring(v89))
										else
											replicated.Remotes.CommF_:InvokeServer("TalkTrevor", "1")
											replicated.Remotes.CommF_:InvokeServer("TalkTrevor", "2")
											replicated.Remotes.CommF_:InvokeServer("TalkTrevor", "3")
										end
									end
								end
							end

							if replicated.Remotes.CommF_:InvokeServer("GetUnlockables").FlamingoAccess ~= nil then
								_G.StoreF = true
								_G.Auto_DonAcces = false
							end
						end
					end
				end)
			end
		end
	end)

	local function fn44(autoRipIndra)
		_G.AutoRip_indra = autoRipIndra
	end

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Get Swan Glasses",
		Flag = "Q_27",
		Description = "",
		Default = false,
		Callback = fn39,
	})

	fn36 = function(buyDrago)
		_G.BuyDrago = buyDrago
	end

	task.spawn(function()
		while task.wait(0.2) do
			if _G.Auto_SwanGG then
				pcall(function()
					local v76 = GetConnectionEnemies("Don Swan")

					if v76 then
						repeat
							task.wait(0.1)
							local kill = Attack.Kill
							kill(v76, _G.Auto_SwanGG)
						until _G.Auto_SwanGG == false or not v76.Parent or v76.Humanoid.Health <= 0
					else
						local v77 = _tp
						v77(CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875))
					end
				end)
			end
		end
	end)

	Tabs.Quests:AddSection({ "Cavender + Twin Hooks + Bigmom" })

	local function fn45(bartiloQuest)
		_G.Bartilo_Quest = bartiloQuest
	end

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Get Buddy Sword",
		Flag = "Q_28",
		Description = "",
		Default = false,
		Callback = fn40,
	})

	task.spawn(function()
		while task.wait(Sec) do
			if _G.AutoBigmom then
				pcall(function()
					local v76 = GetConnectionEnemies("Cake Queen")

					if v76 then
						repeat
							task.wait()
							local kill = Attack.Kill
							kill(v76, _G.AutoBigmom)
						until not _G.AutoBigmom or not v76.Parent or v76.Humanoid.Health <= 0
					else
						local v77 = _tp
						v77(CFrame.new(-709.31329345703, 381.6005859375, -11011.396484375))
					end
				end)
			end
		end
	end)

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Get Florentino Sword",
		Flag = "Q_29",
		Description = "",
		Default = false,
		Callback = fn37,
	})

	task.spawn(function()
		while task.wait(Sec) do
			pcall(function()
				if _G.Auto_Cavender then
					local v76 = GetConnectionEnemies("Beautiful Pirate")

					if v76 then
						repeat
							task.wait(0.1)
							Attack.Kill(v76, _G.Auto_Cavender)
						until not _G.Auto_Cavender or v76.Humanoid.Health <= 0
					else
						local v77 = _tp
						v77(CFrame.new(5283.609375, 22.56223487854, -110.78285217285))
					end
				end
			end)
		end
	end)

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Get Twin Hooks",
		Flag = "Q_30",
		Description = "",
		Default = false,
		Callback = fn41,
	})

	task.spawn(function()
		while task.wait(Sec) do
			pcall(function()
				if _G.TwinHook then
					local v76 = GetConnectionEnemies("Captain Elephant")

					if v76 then
						repeat
							task.wait(0.1)
							Attack.Kill(v76, _G.TwinHook)
						until not _G.TwinHook or v76.Humanoid.Health <= 0
					else
						local commF = replicated.Remotes.CommF_
						commF:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
						wait(0.2)
						local v77 = _tp
						v77(CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125))
					end
				end
			end)
		end
	end)

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Get Serpent Bow",
		Flag = "Q_31",
		Description = "",
		Default = false,
		Callback = fn22,
	})

	task.spawn(function()
		while task.wait(Sec) do
			if _G.AutoSerpentBow then
				local v76 = GetConnectionEnemies("Hydra Leader")

				if v76 then
					repeat
						task.wait(0.1)
						local kill = Attack.Kill
						kill(v76, _G.AutoSerpentBow)
					until not _G.AutoSerpentBow or not v76.Parent or v76.Humanoid.Health <= 0
				else
					local v77 = _tp
					v77(CFrame.new(5821.8979492188, 1019.0950927734, -73.719230651855))
				end
			end
		end
	end)

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Get Lei Accessory",
		Flag = "Q_32",
		Description = "",
		Default = false,
		Callback = fn33,
	})

	task.spawn(function()
		while task.wait(0.2) do
			if _G.AutoKilo then
				pcall(function()
					local v76 = GetConnectionEnemies("Kilo Admiral")

					if v76 then
						repeat
							task.wait()
							local kill = Attack.Kill
							kill(v76, _G.AutoKilo)
						until not _G.AutoKilo or not v76.Parent or v76.Humanoid.Health <= 0
					else
						local v77 = _tp
						v77(CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125))
					end
				end)
			end
		end
	end)

	Tabs.Quests:AddSection({ "Buso/Aura Colours" })

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Teleport Barista Cousin",
		Flag = "Q_33",
		Description = "",
		Default = false,
		Callback = fn18,
	})

	task.spawn(function()
		while task.wait(0.1) do
			if _G.Tp_MasterA then
				pcall(function()
					local v76 = pairs

					for v79, v80 in v76(replicated.NPCs:GetChildren()) do
						if v80.Name == "Barista Cousin" then
							_tp(v80.HumanoidRootPart.CFrame)
						end
					end
				end)
			end
		end
	end)

	Tabs.Quests:AddButton({
		Name = "Buy Color Haki",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("ColorsDealer", "2")
		end,
	})

	Q = Tabs.Quests:AddToggle({
		Name = "Auto 7-Color Haki",
		Flag = "Q_34",
		Description = "",
		Default = false,
		Callback = fn25,
	})

	task.spawn(function()
		pcall(function()
			while task.wait(Sec) do
				if _G.Auto_Rainbow_Haki then
					if not HasQuest() then
						if _G.GetQFast then
							if not HasQuest() then
								replicated.Remotes.CommF_:InvokeServer("HornedMan", "Bet")
							end
						else
							Rainbow1 = CFrame.new(-11892.0703125, 930.57672119141, -8760.1591796875)

							if localPlayer2.Character.HumanoidRootPart.CFrame ~= Rainbow1 then
								_tp(Rainbow1)
							elseif localPlayer2.Character.HumanoidRootPart.CFrame == Rainbow1 then
								wait(1)
								replicated.Remotes.CommF_:InvokeServer("HornedMan", "Bet")
							end
						end
					elseif HasQuest() and string.find(GetQuestTitle(), "Stone") then
						local Stone = GetConnectionEnemies("Stone")

						if Stone then
							repeat
								task.wait(0.1)
								local kill = Attack.Kill
								kill(Stone, _G.Auto_Rainbow_Haki)
							until _G.Auto_Rainbow_Haki == false or Stone.Humanoid.Health <= 0 or not Stone.Parent or not HasQuest()
						else
							local v76 = _tp
							v76(CFrame.new(-1086.11621, 38.8425903, 6768.71436, 0.0231462717, -0.592676699, 0.805107772, 2.03251839e-05, 0.805323839, 0.592835128, -0.999732077, -0.0137055516, 0.0186523199))
						end
					elseif HasQuest() and string.find(GetQuestTitle(), "Hydra Leader") then
						local v76 = GetConnectionEnemies("Hydra Leader")

						if v76 then
							repeat
								task.wait()
								local kill = Attack.Kill
								kill(v76, _G.Auto_Rainbow_Haki)
							until _G.Auto_Rainbow_Haki == false or v76.Humanoid.Health <= 0 or not v76.Parent or not HasQuest()
						else
							local commF = replicated.Remotes.CommF_
							local invokeServer = commF.InvokeServer
							invokeServer(commF, "requestEntrance", Vector3.new(5643.4526367188, 1013.0858154297, -340.51025390625))
							local vector = Vector3.new(5643.4526367188, 1013.0858154297, -340.51025390625)
							local cframe = CFrame.new(5821.8979492188, 1019.0950927734, -73.719230651855)

							if localPlayer2.Character.HumanoidRootPart.CFrame.Position == vector then
								_tp(cframe)
							end
						end
					elseif HasQuest() and string.find(GetQuestTitle(), "Kilo Admiral") then
						local v76 = GetConnectionEnemies("Kilo Admiral")

						if v76 then
							repeat
								task.wait()
								local kill = Attack.Kill
								kill(v76, _G.Auto_Rainbow_Haki)
							until _G.Auto_Rainbow_Haki == false or v76.Humanoid.Health <= 0 or not v76.Parent or not HasQuest()
						else
							local v77 = _tp
							v77(CFrame.new(2877.61743, 423.558685, -7207.31006, -0.989591599, 0, -0.143904909, 0, 1.00000012, 0, 0.143904924, 0, -0.989591479))
						end
					elseif HasQuest() and string.find(GetQuestTitle(), "Captain Elephant") then
						local v76 = GetConnectionEnemies("Captain Elephant")

						if v76 then
							repeat
								task.wait()
								local kill = Attack.Kill
								kill(v76, _G.Auto_Rainbow_Haki)
							until _G.Auto_Rainbow_Haki == false or v76.Humanoid.Health <= 0 or not v76.Parent or not HasQuest()
						else
							local vector = Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375)
							local cframe = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)

							if localPlayer2.Character.HumanoidRootPart.CFrame.Position ~= vector then
								local commF = replicated.Remotes.CommF_
								local invokeServer = commF.InvokeServer
								invokeServer(commF, "requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
							elseif localPlayer2.Character.HumanoidRootPart.CFrame.Position == vector then
								_tp(cframe)
							end
						end
					elseif HasQuest() and string.find(GetQuestTitle(), "Beautiful Pirate") then
						local v76 = GetConnectionEnemies("Captain Elephant")

						if v76 then
							repeat
								task.wait()
								local kill = Attack.Kill
								kill(v76, _G.Auto_Rainbow_Haki)
							until _G.Auto_Rainbow_Haki == false or v76.Humanoid.Health <= 0 or not v76.Parent or not HasQuest()
						else
							local commF = replicated.Remotes.CommF_
							local invokeServer = commF.InvokeServer
							invokeServer(commF, "requestEntrance", Vector3.new(5314.5463867188, 22.562219619751, -127.06755065918))
						end
					end
				end
			end
		end)
	end)

	Q = Tabs.Quests:AddToggle({
		Name = "Fast Get 7-Color Haki Quest",
		Flag = "Q_35",
		Description = "",
		Default = false,
		Callback = fn31,
	})

	_G.obsFarm = false
	_G.AutoKenVTWO = false
	getgenv().SkiTaKiImported.MountObservation()

	Bartilo = Tabs.Quests:AddToggle({
		Name = "Auto Complete Bartilo Quest",
		Flag = "Bartilo",
		Description = "",
		Default = false,
		Callback = fn45,
	})

	task.spawn(function()
		while task.wait(0.1) do
			pcall(function()
				if _G.Bartilo_Quest and Lv >= 850 then
					if replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 0 then
						_G.Level = false

						if HasQuest() then
							if GetConnectionEnemies("Swan Pirate") then
								local v76 = GetConnectionEnemies(BartMon)

								if v76 then
									repeat
										task.wait()
										local commF

										if not string.find(GetQuestTitle(), "Swan Pirate") then
											commF = replicated.Remotes.CommF_
											commF:InvokeServer("AbandonQuest")
										else
											commF = Attack.Kill
											commF(v76, _G.Bartilo_Quest)
										end
									until _G.Bartilo_Quest == false or not v76.Parent or v76.Humanoid.Health <= 0 or not HasQuest() or not v76:FindFirstChild("HumanoidRootPart")
								end
							else
								local v76 = _tp
								v76(CFrame.nee(970.369446, 142.653198, 1217.3667, 0.162079468, -4.85452638e-08, -0.986777723, 1.03357589e-08, 1, -4.74980872e-08, 0.986777723, -2.50063148e-09, 0.162079468))
							end
						else
							repeat
								task.wait(0.1)
								local v76 = _tp
								v76(CFrame.new(-461.533203, 72.3478546, 300.311096, 0.050853312, 0, -0.998706102, 0, 1, 0, 0.998706102, 0, 0.050853312))
								local position = localPlayer2.Character.HumanoidRootPart.Position
							until (CFrame.new(-461.533203, 72.3478546, 300.311096, 0.050853312, 0, -0.998706102, 0, 1, 0, 0.998706102, 0, 0.050853312).Position - position).Magnitude <= 20 or _G.Bartilo_Quest == false

							local position = localPlayer2.Character.HumanoidRootPart.Position

							if (CFrame.new(-461.533203, 72.3478546, 300.311096, 0.050853312, 0, -0.998706102, 0, 1, 0, 0.998706102, 0, 0.050853312).Position - position).Magnitude <= 1 then
								replicated.Remotes.CommF_:InvokeServer("StartQuest", "BartiloQuest", 1)
							end
						end
					elseif replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 1 then
						_G.Level = false
						local Jeremy = GetConnectionEnemies("Jeremy")

						if Jeremy then
							repeat
								task.wait()
								local kill = Attack.Kill
								kill(Jeremy, _G.Bartilo_Quest)
							until _G.Bartilo_Quest == false or not Jeremy.Parent or Jeremy.Humanoid.Health <= 0 or not HasQuest() or not Jeremy:FindFirstChild("HumanoidRootPart")
						else
							local v76 = _tp
							v76(CFrame.new(2158.97412, 449.056244, 705.411682, -0.754199564, -4.17389057e-09, -0.656645238, -4.47752875e-08, 1, 4.50709301e-08, 0.656645238, 6.3393955e-08, -0.754199564))
						end
					elseif replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 2 then
						repeat
							task.wait(0.1)
							local v76 = _tp
							v76(CFrame.new(-1830.83972, 10.5578213, 1680.60229, 0.979988456, -2.02152783e-08, -0.199054286, 2.20792113e-08, 1, 7.1442483e-09, 0.199054286, -1.13962431e-08, 0.979988456))
							local position = localPlayer2.Character.HumanoidRootPart.Position
						until (CFrame.new(-1830.83972, 10.5578213, 1680.60229, 0.979988456, -2.02152783e-08, -0.199054286, 2.20792113e-08, 1, 7.1442483e-09, 0.199054286, -1.13962431e-08, 0.979988456).Position - position).Magnitude <= 1 or _G.Bartilo_Quest == false

						wait(0.5)
						localPlayer2.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate1.CFrame
						wait(0.5)
						localPlayer2.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate2.CFrame
						wait(0.5)
						localPlayer2.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate3.CFrame
						wait(0.5)
						localPlayer2.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate4.CFrame
						wait(0.5)
						localPlayer2.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate5.CFrame
						wait(0.5)
						localPlayer2.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate6.CFrame
						wait(0.5)
						localPlayer2.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate7.CFrame
						wait(0.5)
						localPlayer2.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate8.CFrame
						wait(2.5)
					end
				end
			end)
		end
	end)

	CitizenQ = Tabs.Quests:AddToggle({
		Name = "Auto Complete Citizen Quest",
		Flag = "CitizenQ",
		Description = "",
		Default = false,
		Callback = fn30,
	})

	task.spawn(function()
		while task.wait(Sec) do
			pcall(function()
				if _G.CitizenQuest then
					if Lv >= 1800 and replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress").KilledBandits == false then
						if string.find(GetQuestTitle(), "Forest Pirate") and string.find(GetQuestTitle(), "50") and HasQuest() then
							local v78 = GetConnectionEnemies("Forest Pirate")

							if v78 then
								repeat
									task.wait()
									local kill = Attack.Kill
									kill(v78, _G.CitizenQuest)
								until _G.CitizenQuest == false or not v78.Parent or v78.Humanoid.Health <= 0 or not HasQuest()
							else
								local v79 = _tp
								v79(CFrame.new(-13206.452148438, 425.89199829102, -7964.5537109375))
							end
						else
							local v78 = _tp
							v78(CFrame.new(-12443.8671875, 332.40396118164, -7675.4892578125))
							local position = localPlayer2.Character.HumanoidRootPart.Position

							if (Vector3.new(-12443.8671875, 332.40396118164, -7675.4892578125) - position).Magnitude <= 30 then
								wait(1.5)
								replicated.Remotes.CommF_:InvokeServer("StartQuest", "CitizenQuest", 1)
							end
						end
					elseif Lv >= 1800 and replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress").KilledBoss == false then
						local v76 = GetConnectionEnemies
						local captainElephant = v76("Captain Elephant")

						if HasQuest() and string.find(GetQuestTitle(), "Captain Elephant") and HasQuest() then
							if captainElephant then
								repeat
									task.wait()
									local kill = Attack.Kill
									kill(captainElephant, _G.CitizenQuest)
								until _G.CitizenQuest == false or captainElephant.Humanoid.Health <= 0 or not captainElephant.Parent or not HasQuest()
							else
								local v79 = _tp
								v79(CFrame.new(-13374.889648438, 421.27752685547, -8225.208984375))
							end
						else
							local v79 = _tp
							v79(CFrame.new(-12443.8671875, 332.40396118164, -7675.4892578125))
							local position = localPlayer2.Character.HumanoidRootPart.Position

							if (CFrame.new(-12443.8671875, 332.40396118164, -7675.4892578125).Position - position).Magnitude <= 4 then
								wait(1.5)
								replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
							end
						end
					elseif Lv >= 1800 and replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 2 then
						local v76 = _tp
						v76(CFrame.new(-12512.138671875, 340.39279174805, -9872.8203125))
					end
				end
			end)
		end
	end)

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Fight Training Dummy",
		Flag = "Q_38",
		Description = "",
		Default = false,
		Callback = fn20,
	})

	task.spawn(function()
		while task.wait(Sec) do
			if _G.DummyMan then
				pcall(function()
					if not HasQuest() then
						local commF = replicated:WaitForChild("Remotes"):WaitForChild("CommF_")
						local invokeServer = commF.InvokeServer
						invokeServer(commF, "ArenaTrainer")
					else
						local v76 = GetConnectionEnemies("Training Dummy")

						if v76 then
							repeat
								task.wait(0.1)
								local kill = Attack.Kill
								kill(v76, _G.DummyMan)
							until not _G.DummyMan or not v76.Parent or v76.Humanoid.Health <= 0
						else
							local v77 = _tp
							v77(CFrame.new(3688.0051269531, 12.746943473816, 170.20953369141))
						end
					end
				end)
			end
		end
	end)

	Tabs.Quests:AddSection({ "Rip_Indra True Form" })

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Fight Rip_Indra",
		Flag = "Q_39",
		Description = "",
		Default = false,
		Callback = fn44,
	})
end

task.spawn(function()
	while wait(Sec or 0.1) do
		pcall(function()
			if _G.AutoRip_indra then
				local ripIndra = GetConnectionEnemies("rip_indra True Form")
				local flag12 = not ripIndra

				if flag12 then
					flag12 = GetConnectionEnemies
					ripIndra = flag12("rip_indra")
				end

				if (not GetWP("Dark Dagger") or not GetIn("Valkyrie")) and ripIndra and ripIndra:FindFirstChild("Humanoid") and ripIndra.Humanoid.Health > 0 then
					repeat
						wait()
						local kill = Attack.Kill
						kill(ripIndra, _G.AutoRip_indra)
					until not _G.AutoRip_indra or not ripIndra.Parent or ripIndra.Humanoid.Health <= 0
				else
					if replicated and replicated:FindFirstChild("Remotes") then
						local commF = replicated.Remotes.CommF_
						local invokeServer = commF.InvokeServer
						invokeServer(commF, "requestEntrance", Vector3.new(-5097.93164, 316.447021, -3142.66602, -0.405007899, -4.31682743e-08, 0.914313197, -1.90943332e-08, 1, 3.8755779e-08, -0.914313197, -1.76180437e-09, -0.405007899))
					end

					wait(0.1)

					if _tp then
						local v77 = _tp
						v77(CFrame.new(-5344.822265625, 423.98541259766, -2725.0930175781))
					end
				end
			end
		end)
	end
end)

do
	local function fn37(highestMirage)
		_G.HighestMirage = highestMirage
	end

	local function fn38(farmChestM)
		_G.FarmChestM = farmChestM
	end

	Q = Tabs.Quests:AddToggle({
		Name = "Auto Solve 3-Color Haki Puzzle",
		Flag = "Q_40",
		Description = "",
		Default = false,
		Callback = fn32,
	})

	AuraSkin = function(arg)
		local tbl4 = { [1] = { StorageName = arg, Type = "AuraSkin", Context = "Equip" } }
		local rfFruitCustomizerRF = replicated:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/FruitCustomizerRF")
		local invokeServer = rfFruitCustomizerRF.InvokeServer
		invokeServer(rfFruitCustomizerRF, unpack(tbl4))
	end

	VaildColor = function(arg)
		if arg and arg.BrickColor then
			return tostring(arg.BrickColor) == "Lime green"
		end
	end

	HakiCalculate = function(arg)
		local tbl4 = { ["Really red"] = "Pure Red", Oyster = "Snow White", ["Hot pink"] = "Winter Sky" }
		if arg and arg.BrickColor then
			return tbl4[tostring(arg.BrickColor)]
		end
	end

	task.spawn(function()
		while task.wait(Sec) do
			if _G.AutoUnHaki then
				pcall(function()
					local summoner = workspace.Map["Boat Castle"]:FindFirstChild("Summoner")

					if summoner and summoner:FindFirstChild("Circle") then
						local v76 = pairs

						for v79, v80 in v76(summoner:FindFirstChild("Circle"):GetChildren()) do
							if v80.Name == "Part" then
								local part = v80:FindFirstChild("Part")

								if VaildColor(part) == false then
									local v81 = AuraSkin
									v81(HakiCalculate(v80))

									repeat
										task.wait(0.1)
										_tp(v80.CFrame)
									until VaildColor(part) == true or not _G.AutoUnHaki
								end
							end
						end
					end
				end)
			end
		end
	end)

	Tabs.Mirage:AddSection({ "Äáº£o BÃ­ áº¨n / TrÄng TrÃ²n" })
	FullMOOn = Tabs.Mirage:AddParagraph({ Title = "Full Moon Status", Content = "" })
	getfenv().Ismirage = Tabs.Mirage:AddParagraph({ Title = "Mysterious Island Status", Content = "" })

	task.spawn(function()
		while task.wait(0.2) do
			if workspace.Map:FindFirstChild("MysticIsland") or workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") then
				Ismirage:SetDesc(" Mirage Island : True")
			else
				Ismirage:SetDesc(" Mirage Island : False")
			end
		end
	end)

	task.spawn(function()
		while task.wait(0.2) do
			pcall(function()
				moon8 = "http://www.roblox.com/asset/?id=9709150401"
				moon7 = "http://www.roblox.com/asset/?id=9709150086"
				moon6 = "http://www.roblox.com/asset/?id=9709149680"
				moon5 = "http://www.roblox.com/asset/?id=9709149431"
				moon4 = "http://www.roblox.com/asset/?id=9709149052"
				moon3 = "http://www.roblox.com/asset/?id=9709143733"
				moon2 = "http://www.roblox.com/asset/?id=9709139597"
				moon1 = "http://www.roblox.com/asset/?id=9709135895"
				moon = Getmoon()

				if moon == moon1 then
					FullMOOn:SetDesc("Moon : 0 / 8")
				elseif moon == moon2 then
					FullMOOn:SetDesc("Moon : 1 / 8")
				elseif moon == moon3 then
					FullMOOn:SetDesc("Moon : 2 / 8")
				elseif moon == moon4 then
					FullMOOn:SetDesc("Moon : 3 / 8 [ Next Night ]")
				elseif moon == moon5 then
					FullMOOn:SetDesc("Moon : 4 / 8 [ Full Moon ]")
				elseif moon == moon6 then
					FullMOOn:SetDesc("Moon : 5 / 8 [ Last Night ]")
				elseif moon == moon7 then
					FullMOOn:SetDesc("Moon : 6 / 8")
				elseif moon == moon8 then
					FullMOOn:SetDesc("Moon : 7 / 8")
				end
			end)
		end
	end)

	Q = Tabs.Mirage:AddToggle({
		Name = "Auto Find Mysterious Island",
		Flag = "Q_41",
		Description = "",
		Default = false,
		Callback = fn21,
	})

	task.spawn(function()
		while task.wait(0.1) do
			if _G.FindMirage then
				pcall(function()
					if not workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island", true) then
						local v76 = CheckBoat()

						if not v76 then
							local cframe = CFrame.new(-16927.451, 9.086, 433.864)
							TeleportToTarget(cframe)

							if (cframe.Position - localPlayer2.Character.HumanoidRootPart.Position).Magnitude <= 10 then
								replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
							end
						elseif localPlayer2.Character.Humanoid.Sit == false then
							_tp(v76.VehicleSeat.CFrame * CFrame.new(0, 1, 0))
						else
							repeat
								task.wait(0.1)
								local cframe = CFrame.new
								local v77 = cframe(-10000000, 31, 37016.25)
								local v79 = CheckEnemiesBoat() or CheckTerrorShark() or CheckPirateGrandBrigade()
								local v80

								if v79 then
									v80 = _tp
									v80(CFrame.new(-10000000, 150, 37016.25))
								else
									v80 = _tp
									v80(CFrame.new(-10000000, 31, 37016.25))
								end
							until not _G.FindMirage or (v77.Position - localPlayer2.Character.HumanoidRootPart.Position).Magnitude <= 10 or workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") or localPlayer2.Character.Humanoid.Sit == false

							localPlayer2.Character.Humanoid.Sit = false
						end
					else
						_tp(workspace.Map.MysticIsland.Center.CFrame * CFrame.new(0, 300, 0))
					end
				end)
			end
		end
	end)

	Q = Tabs.Mirage:AddToggle({
		Name = "Auto Fly To Highest Point",
		Flag = "Q_42",
		Description = "",
		Default = false,
		Callback = fn37,
	})

	task.spawn(function()
		while task.wait(Sec) do
			if _G.HighestMirage then
				pcall(function()
					if workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island", true) then
						_tp(workspace.Map.MysticIsland.Center.CFrame * CFrame.new(0, 400, 0))
					end
				end)
			end
		end
	end)

	Q = Tabs.Mirage:AddToggle({
		Name = "Auto Collect Gear",
		Flag = "Q_43",
		Description = "",
		Default = false,
		Callback = fn26,
	})

	task.spawn(function()
		pcall(function()
			while task.wait(0.1) do
				if _G.TPGEAR then
					local v76 = pairs

					for v79, v80 in v76(workspace.Map:FindFirstChild("MysticIsland"):GetChildren()) do
						if v80.Name == "Part" then
							if v80.ClassName == "MeshPart" then
								_tp(v80.CFrame)
							end
						end
					end
				end
			end
		end)
	end)

	Q = Tabs.Mirage:AddToggle({
		Name = "Change Transparency can see",
		Flag = "Q_44",
		Description = "",
		Default = false,
		Callback = fn34,
	})

	task.spawn(function()
		pcall(function()
			while task.wait(Sec) do
				if _G.can then
					local v76 = pairs

					for v79, v80 in v76(workspace.Map:FindFirstChild("MysticIsland"):GetChildren()) do
						if v80.Name == "Part" then
							if v80.ClassName == "MeshPart" then
								v80.Transparency = 0
							else
								v80.Transparency = 1
							end
						end
					end
				end
			end
		end)
	end)

	Q = Tabs.Mirage:AddToggle({
		Name = "Auto Fly To Fruit Dealer",
		Flag = "Q_45",
		Description = "",
		Default = false,
		Callback = fn29,
	})

	task.spawn(function()
		while task.wait(0.1) do
			if _G.Addealer then
				pcall(function()
					local v76 = pairs

					for v79, v80 in v76(replicated.NPCs:GetChildren()) do
						if v80.Name == "Advanced Fruit Dealer" then
							_tp(v80.HumanoidRootPart.CFrame)
						end
					end
				end)
			end
		end
	end)

	Q = Tabs.Mirage:AddToggle({
		Name = "Auto Collect Island Chests",
		Flag = "Q_46",
		Description = "",
		Default = false,
		Callback = fn38,
	})
end

task.spawn(function()
	while task.wait(0.2) do
		if _G.FarmChestM then
			pcall(function()
				if workspace.Map.MysticIsland.Chests:FindFirstChild("DiamondChest") or workspace.Map.MysticIsland.Chests:FindFirstChild("FragChest") then
					local CollectionService_ = game:GetService("CollectionService")
					local localPlayer3 = game:GetService("Players").LocalPlayer
					local character = localPlayer3.Character or localPlayer3.CharacterAdded:Wait()
					if not character then
						return
					end
					local position = character:GetPivot().Position
					local v76 = math
					local tagged = CollectionService_:GetTagged("_ChestTagged")
					local huge = v76.huge
					local v77 = nil
					local n_8 = #tagged

					for n_9 = 1, n_8 do
						local v78 = tagged[n_9]
						local magnitude = (v78:GetPivot().Position - position).Magnitude

						if not SelectedIsland or v78:IsDescendantOf(SelectedIsland) then
							if not v78:GetAttribute("IsDisabled") and magnitude < huge then
								huge = magnitude
								v77 = v78
							end
						end
					end

					if v77 then
						local v78 = _tp
						v78(v77:GetPivot())
					end
				end
			end)
		end
	end
end)

Tabs.Mirage:AddSection({ "Skull Guitars / Misc" })
_G.Auto_Soul_Guitar = false
_G.AutoMatSoul = false

do
	local mirage = Tabs.Mirage

	local function fn37()
		replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Begin")
		replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Check")
		replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Teleport")
		replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Continue")
	end

	getgenv().SkiTaKiImported.MountSoulGuitarUI(mirage)
	Tabs.Mirage:AddButton({ Name = "Talk To Rock", Description = "", Callback = fn37 })
end

Q = Tabs.Mirage:AddToggle({
	Name = "Auto Look At Moon",
	Flag = "Q_49",
	Description = "",
	Default = false,
	Callback = fn35,
})

MoveCamtoMoon = function()
	workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, Lighting:GetMoonDirection() + workspace.CurrentCamera.CFrame.Position)
	localPlayer2.Character.HumanoidRootPart.CFrame = CFrame.new(localPlayer2.Character.HumanoidRootPart.Position, Lighting:GetMoonDirection() + localPlayer2.Character.HumanoidRootPart.CFrame.Position)
end

task.spawn(function()
	while task.wait() do
		if LookM then
			MoveCamtoMoon()
			wait(0.1)
			replicated.Remotes.CommE:FireServer("ActivateAbility")
		end
	end
end)

bdrago = Tabs.Drago:AddToggle({
	Name = "Switch Draco Race",
	Flag = "bdrago",
	Description = "",
	Default = false,
	Callback = fn36,
})

task.spawn(function()
	while task.wait(Sec) do
		if _G.BuyDrago then
			pcall(function()
				local position = Root.Position

				if (CFrame.new(5814.4272460938, 1208.3267822266, 884.57855224609).Position - position).Magnitude >= 300 then
					local v76 = _tp
					v76(CFrame.new(5814.4272460938, 1208.3267822266, 884.57855224609))
				else
					local v76 = _tp
					v76(CFrame.new(5814.4272460938, 1208.3267822266, 884.57855224609))
					local rfInteractDragonQuest = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest")
					rfInteractDragonQuest:InvokeServer(unpack({ [1] = { NPC = "Dragon Wizard", Command = "DragonRace" } }))
				end
			end)
		end
	end
end)

UpTalon = Tabs.Drago:AddToggle({
	Name = "Upgrade Dragon Talon V3",
	Flag = "UpTalon",
	Description = "",
	Default = false,
	Callback = fn27,
})

task.spawn(function()
	while task.wait(Sec) do
		if _G.DT_Uzoth then
			local cframe = CFrame.new(5661.89014, 1211.31909, 864.836731, 0.811413169, -1.36805838e-08, -0.584473014, 4.75227395e-08, 1, 4.25682458e-08, 0.584473014, -6.23161966e-08, 0.811413169)
			_tp(cframe)

			if (cframe.Position - localPlayer2.Character.HumanoidRootPart.Position).Magnitude <= 25 then
				replicated.Modules.Net["RF/InteractDragonQuest"]:InvokeServer({ NPC = "Uzoth", Command = "Upgrade" })
			end
		end
	end
end)

do
	local function fn37()
		TravelToWorld(1)
	end

	Tabs.Travel:AddSection({ "Travel - Worlds" })
	Tabs.Travel:AddButton({ Name = "Teleport To World 1", Description = "", Callback = fn37 })
end

do
	local function fn37()
		TravelToWorld(3)
	end

	Tabs.Travel:AddButton({
		Name = "Teleport To World 2",
		Description = "",
		Callback = function()
			TravelToWorld(2)
		end,
	})

	Tabs.Travel:AddButton({ Name = "Teleport To World 3", Description = "", Callback = fn37 })
end

Tabs.Travel:AddSection({ "Travel - Island" })
Location = {}

do
	local v76 = pairs

	for v79, v80 in v76(workspace._WorldOrigin.Locations:GetChildren()) do
		table.insert(Location, v80.Name)
	end
end

do
	local function fn37(island)
		_G.Island = island
	end

	local function fn38(teleport)
		_G.Teleport = teleport

		if teleport then
			local v76 = pairs

			for v79, v80 in v76(workspace._WorldOrigin.Locations:GetChildren()) do
				if v80.Name == _G.Island then
					repeat
						task.wait(0.1)
						_tp(v80.CFrame * CFrame.new(0, 30, 0))
					until not _G.Teleport or Root.CFrame == v80.CFrame
				end
			end
		end
	end

	Travelllll = Tabs.Travel:AddDropdown({
		Name = "Select Travelling",
		Flag = "Travelllll",
		Description = "",
		Options = Location,
		Default = false,
		Callback = fn37,
	})

	local function fn39()
		replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Buso")
	end

	getfenv().GoIsland = Tabs.Travel:AddToggle({
		Name = "Auto Travel",
		Flag = "GoIsland",
		Description = "",
		Default = false,
		Callback = fn38,
	})

	Tabs.Shop:AddSection({ "Shop Options" })
	Tabs.Shop:AddButton({ Name = "Mua Haki Tay", Description = "", Callback = fn39 })
end

do
	local function fn37()
		replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Soru")
	end

	Tabs.Shop:AddButton({
		Name = "Buy Continuous Jump",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Geppo")
		end,
	})

	Tabs.Shop:AddButton({ Name = "Buy Teleport", Description = "", Callback = fn37 })
end

Tabs.Shop:AddButton({
	Name = "Buy Observation Haki",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("KenTalk", "Buy")
	end,
})

Tabs.Shop:AddSection({ "Fighting Shop" })
World1 = game.PlaceId == 2753915549 or game.PlaceId == 85211729168715
World2 = game.PlaceId == 4442272183 or game.PlaceId == 79091703265657
World3 = game.PlaceId == 7449423635 or game.PlaceId == 100117331123089
lp = game:GetService("Players").LocalPlayer
getfenv().replicated = game:GetService("ReplicatedStorage")
TweenService = game:GetService("TweenService")
game:GetService("RunService")

do
	local shop = Tabs.Shop
	getgenv().SkiTaKiImported.MountBuyMeleeUI(shop)
end

do
	local function fn37()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Tomoe Ring")
	end

	Tabs.Shop:AddSection({ "Accessory" })
	Tabs.Shop:AddButton({ Name = "Mua Tomoe Ring", Description = "", Callback = fn37 })
end

local fn37

do
	local function fn38()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Swordsman Hat")
	end

	Tabs.Shop:AddButton({
		Name = "Mua Black Cape",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BuyItem", "Black Cape")
		end,
	})

	fn37 = function(arg)
		bright = arg

		if arg == true then
			Lighting.Ambient = Color3.new(1, 1, 1)
			Lighting.ColorShift_Bottom = Color3.new(1, 1, 1)
			Lighting.ColorShift_Top = Color3.new(1, 1, 1)
		else
			Lighting.Ambient = Color3.new(0, 0, 0)
			Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
			Lighting.ColorShift_Top = Color3.new(0, 0, 0)
		end
	end

	Tabs.Shop:AddButton({ Name = "Mua Swordsman Hat", Description = "", Callback = fn38 })
end

local fn38, fn39, fn40

do
	local function fn41()
		replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 1)
	end

	fn38 = function(arg)
		targetJobID = arg
	end

	fn39 = function(arg)
		ReLeader = arg

		if ReLeader == true then
			game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
		elseif ReLeader == false then
			game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
		end
	end

	fn40 = function(rtxMode)
		_G.RTXMode = rtxMode
		local lighting = game.Lighting
		local colorCorrectionEffect = Instance.new("ColorCorrectionEffect", lighting)
		local colorCorrectionEffect2 = Instance.new("ColorCorrectionEffect", lighting)
		OldAmbient = lighting.Ambient
		OldBrightness = lighting.Brightness
		OldColorShift_Top = lighting.ColorShift_Top
		OldBrightnessc = colorCorrectionEffect.Brightness
		OldContrastc = colorCorrectionEffect.Contrast
		OldTintColorc = colorCorrectionEffect.TintColor
		OldTintColore = colorCorrectionEffect2.TintColor
		if not _G.RTXMode then
			return
		end

		while _G.RTXMode do
			wait()
			lighting.Ambient = Color3.fromRGB(33, 33, 33)
			lighting.Brightness = 0.3
			colorCorrectionEffect.Brightness = 0.176
			colorCorrectionEffect.Contrast = 0.39
			colorCorrectionEffect.TintColor = Color3.fromRGB(217, 145, 57)
			game.Lighting.FogEnd = 999

			if not localPlayer2.Character.HumanoidRootPart:FindFirstChild("PointLight") then
				local pointLight = Instance.new("PointLight")
				pointLight.Parent = localPlayer2.Character.HumanoidRootPart
				pointLight.Range = 15
				pointLight.Color = Color3.fromRGB(217, 145, 57)
			end

			if not _G.RTXMode then
				lighting.Ambient = OldAmbient
				lighting.Brightness = OldBrightness
				lighting.ColorShift_Top = OldColorShift_Top
				colorCorrectionEffect.Contrast = OldContrastc
				colorCorrectionEffect.Brightness = OldBrightnessc
				colorCorrectionEffect.TintColor = OldTintColorc
				colorCorrectionEffect2.TintColor = OldTintColore
				game.Lighting.FogEnd = 2500
				localPlayer2.Character.HumanoidRootPart:FindFirstChild("PointLight"):Destroy()
			end
		end
	end

	Tabs.Shop:AddButton({ Name = "Mua Bizarre Rifle", Description = "", Callback = fn41 })
end

Tabs.Shop:AddButton({
	Name = "Mua Ghoul Mask",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 2)
	end,
})

Tabs.Shop:AddSection({ "Accessory SeaEvent" })

Tabs.Shop:AddButton({
	Name = "Craft Dragonheart",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "Dragonheart")
	end,
})

Tabs.Shop:AddButton({
	Name = "Craft Dragonstorm",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "Dragonstorm")
	end,
})

Tabs.Shop:AddButton({
	Name = "Craft DinoHood",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "DinoHood")
	end,
})

Tabs.Shop:AddButton({
	Name = "Craft SharkTooth",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "SharkTooth")
	end,
})

Tabs.Shop:AddButton({
	Name = "Craft TerrorJaw",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "TerrorJaw")
	end,
})

Tabs.Shop:AddButton({
	Name = "Craft SharkAnchor",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "SharkAnchor")
	end,
})

Tabs.Shop:AddButton({
	Name = "Craft LeviathanCrown",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "LeviathanCrown")
	end,
})

local fn41

fn41 = function(portalUnLock)
	_G.PortalUnLock = portalUnLock
end

Tabs.Shop:AddButton({
	Name = "Craft LeviathanShield",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "LeviathanShield")
	end,
})

Tabs.Shop:AddButton({
	Name = "Craft LeviathanBoat",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "LeviathanBoat")
	end,
})

Tabs.Shop:AddButton({
	Name = "Craft LegendaryScroll",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "LegendaryScroll")
	end,
})

Tabs.Shop:AddButton({
	Name = "Craft MythicalScroll",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("CraftItem", "Craft", "MythicalScroll")
	end,
})

Tabs.Shop:AddSection({ "Weapon World1" })

Tabs.Shop:AddButton({
	Name = "Mua Cutlass",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cutlass")
	end,
})

local fn42

do
	local function fn43()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Iron Mace")
	end

	Tabs.Shop:AddButton({
		Name = "Mua Katana",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BuyItem", "Katana")
		end,
	})

	fn42 = function(selectDN)
		_G.SelectDN = selectDN
	end

	Tabs.Shop:AddButton({ Name = "Mua Iron Mace", Description = "", Callback = fn43 })
end

local fn43

do
	local function fn44()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Duel Katana")
	end

	fn43 = function(selectStateHaki)
		_G.SelectStateHaki = selectStateHaki
	end

	Tabs.Shop:AddButton({ Name = "Mua Duel Katana", Description = "", Callback = fn44 })
end

Tabs.Shop:AddButton({
	Name = "Mua Triple Katana",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Triple Katana")
	end,
})

Tabs.Shop:AddButton({
	Name = "Mua Pipe",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Pipe")
	end,
})

Tabs.Shop:AddButton({
	Name = "Mua Dual-Headed Blade",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual-Headed Blade")
	end,
})

Tabs.Shop:AddButton({
	Name = "Mua Bisento",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Bisento")
	end,
})

Tabs.Shop:AddButton({
	Name = "MuaSoul Cane",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Soul Cane")
	end,
})

do
	local function fn44()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Musket")
	end

	Tabs.Shop:AddButton({
		Name = "Mua Slingshot",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BuyItem", "Slingshot")
		end,
	})

	local tbl4 = { Name = "Mua Musket", Description = "", Callback = fn44 }

	local function fn45()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual Flintlock")
	end

	Tabs.Shop:AddButton(tbl4)
	local tbl5 = { Name = "Mua Dual Flintlock", Description = "", Callback = fn45 }

	local function fn46()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Flintlock")
	end

	Tabs.Shop:AddButton(tbl5)
	Tabs.Shop:AddButton({ Name = "Mua Flintlock", Description = "", Callback = fn46 })
end

Tabs.Shop:AddButton({
	Name = "Mua Refined Flintlock",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Refined Flintlock")
	end,
})

Tabs.Shop:AddButton({
	Name = "Mua Cannon",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cannon")
	end,
})

Tabs.Shop:AddButton({
	Name = "Mua Kabucha",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Slingshot", "2")
	end,
})

local fn44

do
	local function fn45()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
	end

	Tabs.Shop:AddSection({ "Fragments shop" })

	fn44 = function(walkWater_)
		_G.WalkWater = walkWater_
	end

	Tabs.Shop:AddButton({ Name = "Reset Stats", Description = "", Callback = fn45 })
end

Tabs.Shop:AddButton({
	Name = "Change Race",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
	end,
})

Tabs.Shop:AddButton({
	Name = "Buy Demon Race (2.5k)",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("Ectoplasm", " Change", 4)
	end,
})

do
	local function fn45()
		game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
	end

	Tabs.Shop:AddButton({
		Name = "Buy Cyborg Race (2.5k)",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("CyborgTrainer", " Buy")
		end,
	})

	Tabs.Misc:AddSection({ "Server - Function" })
	Tabs.Misc:AddButton({ Name = "Rejoin Server", Description = "", Callback = fn45 })
end

Tabs.Misc:AddButton({
	Name = "Server Hop",
	Description = "",
	Callback = function()
		Hop()
	end,
})

Tabs.Misc:AddButton({
	Name = "Hop To Low Population Server",
	Description = "",
	Callback = function()
		local HttpService_ = game:GetService("HttpService")
		local TeleportService_ = game:GetService("TeleportService")
		local placeId = game.PlaceId
		local str3 = "https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100"

		getfenv().ListServers = function(arg)
			local str4 = arg
			local v77 = game
			local v78 = str3

			if arg then
				str4 = "&cursor=" .. arg
			end

			local response = v77:HttpGet(v78 .. (str4 or ""))
			return HttpService_:JSONDecode(response)
		end

		local nextPageCursor = nil
		local v77

		repeat
			local v78 = ListServers(nextPageCursor)
			local v79 = v78.data[1]
			nextPageCursor = v78.nextPageCursor
			v77 = v79
		until v77

		TeleportService_:TeleportToPlaceInstance(placeId, v77.id, localPlayer2)
	end,
})

Tabs.Misc:AddButton({
	Name = "Hop To Low Ping Server",
	Description = "",
	Callback = function()
		getfenv().HTTPService = game:GetService("HttpService")
		TeleportService = game:GetService("TeleportService")
		StatsService = game:GetService("Stats")

		local function fn45(arg, arg2)
			local str3 = nil

			local function fn46()
				local v77 = HTTPService
				return v77:JSONDecode(game:HttpGet(str3))
			end

			str3 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?limit=%d", arg, arg2)
			local v77 = pcall
			local v78 = table.pack(v77(fn46))
			local v79 = v78[1]
			local data = v79
			local v80 = v78[2]

			if v79 then
				data = v80 and v80.data
			end

			if data then
				return v80.data
			end
			return nil
		end

		local placeId = game.PlaceId
		local v77 = fn45(placeId, 100)
		if not v77 then
			return
		end
		local v78 = v77[1]

		for v81, v82 in pairs(v77) do
			if v82.ping < v78.ping and v82.maxPlayers > v82.playing then
				v78 = v82
			end
		end

		task.wait(0.5)
		local v82 = tonumber

		if v82(StatsService.Network.ServerStatsItem["Data Ping"]:GetValueString():match("(%d+)")) >= 100 then
			TeleportService:TeleportToPlaceInstance(placeId, v78.id)
		end
	end,
})

targetJobID = ""

do
	local function fn45()
		if targetJobID ~= "" then
			replicated.__ServerBrowser:InvokeServer("teleport", targetJobID)
		else
			warn("Vui LÃ²ng Nháº­p Job ID!")
		end
	end

	Tabs.Misc:AddTextBox({
		Name = "Enter Job ID",
		Default = "",
		PlaceholderText = "DÃ¡n Job ID VÃ o ÄÃ¢y",
		Callback = fn38,
	})

	Tabs.Misc:AddButton({ Name = "Teleport [Job ID]", Callback = fn45 })
end

Tabs.Misc:AddButton({
	Name = "Copy JobID",
	Description = "",
	Callback = function()
		local v77 = setclipboard
		v77(tostring(game.JobId))
	end,
})

do
	local function fn45()
		localPlayer2.PlayerGui.Main.AwakeningToggler.Visible = true
	end

	local function fn46(rechat)
		_G.Rechat = rechat

		if _G.Rechat == true then
			game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
		elseif _G.chat == false then
			game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
		end
	end

	Tabs.Misc:AddSection({ "Player Gui / Others" })
	Tabs.Misc:AddButton({ Name = "Open Awakening Expert", Description = "", Callback = fn45 })

	Tabs.Misc:AddButton({
		Name = "Open Title Selection",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("getTitles", true)
			localPlayer2.PlayerGui.Main.Titles.Visible = true
		end,
	})

	DisbleChat = Tabs.Misc:AddToggle({
		Name = "Disable Chat Frame",
		Flag = "DisbleChat",
		Description = "",
		Default = false,
		Callback = fn46,
	})
end

do
	local function fn45()
		Pirates()
	end

	DisbleLeaderB = Tabs.Misc:AddToggle({
		Name = "Disable Leaderboard UI",
		Flag = "DisbleLeaderB",
		Description = "",
		Default = false,
		Callback = fn39,
	})

	Tabs.Misc:AddButton({ Name = "Switch To Pirates", Description = "", Callback = fn45 })
end

Tabs.Misc:AddButton({
	Name = "Switch To Marines",
	Description = "",
	Callback = function()
		Marines()
	end,
})

UnPortal = Tabs.Misc:AddToggle({
	Name = "Unlock All Portals",
	Flag = "UnPortal",
	Description = "",
	Default = false,
	Callback = fn41,
})

do
	local function fn45()
		print("[Redeem Button] Báº¯t Äáº§u redeem codes WORKING 2026...")

		local tbl4 = {
			"LIGHTNINGABUSE",
			"KITT_RESET",
			"SUB2GAMERROBOT_RESET1",
			"Sub2UncleKizaru",
			"Sub2CaptainMaui",
			"kittgaming",
			"Sub2Fer999",
			"Enyu_is_Pro",
			"Magicbus",
			"JCWK",
			"Starcodeheo",
			"Bluxxy",
			"Axiore",
			"SUB2OFFICIALNOOBIE",
			"AXIORE",
			"BIGNEWS",
			"fudd10_v2",
			"Fudd10",
			"Chandler",
			"SUB2NOOBMASTER123",
			"Sub2Daigrock",
			"TantaiGaming",
			"StrawHatMaine",
			"THEGREATACE",
		}

		local n_8 = #tbl4
		local n_9 = 0
		local v77 = ipairs

		for v80, v81 in v77(tbl4) do
			local v82 = v81
			local v83 = print
			v83(string.format("[%d/%d] Thá»­ redeem: %s", v80, n_8, v82))

			local v84 = table.pack(pcall(function()
				game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Redeem"):InvokeServer(v82)
			end))

			local v85 = v84[2]

			if v84[1] then
				n_9 += 1
			else
				warn("Lá»i redeem " .. v82 .. ": " .. tostring(v85 or "Unknown"))
			end

			task.wait(0.45)
		end

		print("HoÃ n thÃ nh! ÄÃ£ thá»­ redeem " .. n_9 .. "/" .. n_8 .. " codes.")
		print("LÆ°u Ã½: Codes ÄÃ£ redeem trÆ°á»c hoáº·c háº¿t háº¡n sáº½ khÃ´ng cho reward má»i.")

		pcall(function()
			game:GetService("StarterGui"):SetCore("SendNotification", { Title = "Redeem Codes", Text = "ÄÃ£ Redeem " .. n_9 .. "/" .. n_8 .. " Code", Duration = 8 })
		end)
	end

	task.spawn(function()
		while task.wait(Sec) do
			pcall(function()
				if _G.PortalUnLock then
					if Attack.Pos(CstlePos_Miti, 8) then
						local commF = replicated.Remotes.CommF_
						local invokeServer = commF.InvokeServer
						invokeServer(commF, "requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
					elseif Attack.Pos(Man3Pos_Miti, 8) then
						local commF = replicated.Remotes.CommF_
						local invokeServer = commF.InvokeServer
						invokeServer(commF, "requestEntrance", Vector3.new(-5072.08984375, 314.5412902832, -3151.1098632812))
					elseif Attack.Pos(HydraPos_Miti, 8) then
						local commF = replicated.Remotes.CommF_
						local invokeServer = commF.InvokeServer
						invokeServer(commF, "requestEntrance", Vector3.new(5748.7587890625, 610.44982910156, -267.81704711914))
					elseif Attack.Pos(HydratoCastle, 8) then
						local commF = replicated.Remotes.CommF_
						local invokeServer = commF.InvokeServer
						invokeServer(commF, "requestEntrance", Vector3.new(-5072.08984375, 314.5412902832, -3151.1098632812))
					end
				end
			end)
		end
	end)

	Tabs.Misc:AddButton({ Name = "Redeem All Codes", Description = "", Default = false, Callback = fn45 })
end

Tabs.Misc:AddSection({ "Graphics / Haki Stats" })
HakiSt = { "State 0", "State 1", "State 2", "State 3", "State 4", "State 5" }

HakiStat = Tabs.Misc:AddDropdown({
	Name = "Select Haki States",
	Flag = "HakiStat",
	Options = HakiSt,
	Default = false,
	Callback = fn43,
})

Tabs.Misc:AddButton({
	Name = "ChangeBusoStage",
	Description = "",
	Callback = function()
		if _G.SelectStateHaki == "State 0" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 0)
		elseif _G.SelectStateHaki == "State 1" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 1)
		elseif _G.SelectStateHaki == "State 2" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 2)
		elseif _G.SelectStateHaki == "State 3" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 3)
		elseif _G.SelectStateHaki == "State 4" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 4)
		elseif _G.SelectStateHaki == "State 5" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 5)
		end
	end,
})

do
	local function fn45()
		local v77 = next
		local descendants, v78 = workspace:GetDescendants()
		local v79 = v77

		while true do
			local v80
			v78, v80 = v79(descendants, v78)

			if v78 then
				if table.find(Past, v80.ClassName) then
					v80.Material = "Plastic"
				end
			else
				break
			end
		end
	end

	rtxM = Tabs.Misc:AddToggle({
		Name = "Enable RTX Mode",
		Flag = "rtxM",
		Description = "",
		Default = false,
		Callback = fn40,
	})

	local tbl4 = { Name = "Enable Fast Mode", Description = "", Callback = fn45 }

	local function fn46()
		LowCpu()
	end

	Tabs.Misc:AddButton(tbl4)
	local tbl5 = { Name = "Enable Low CPU Mode", Description = "", Callback = fn46 }

	local function fn47()
		local v77 = pairs

		for v80, v81 in v77(workspace.Boats:GetDescendants()) do
			if table.find(ListSeaBoat, v81.Name) and tostring(v81.Owner.Value) == tostring(localPlayer2.Name) then
				v81.VehicleSeat.MaxSpeed = 350
				v81.VehicleSeat.Torque = 0.2
				v81.VehicleSeat.TurnSpeed = 5
				v81.VehicleSeat.HeadsUpDisplay = true
			end
		end
	end

	Tabs.Misc:AddButton(tbl5)
	local tbl6 = { Name = "Enable Boat Speed Boost", Description = "", Callback = fn47 }

	local function fn48()
		if Lighting:FindFirstChild("LightingLayers") then
			Lighting.LightingLayers:Destroy()
		end

		if Lighting:FindFirstChild("SeaTerrorCC") then
			Lighting.SeaTerrorCC:Destroy()
		end

		if Lighting:FindFirstChild("FantasySky") then
			Lighting.FantasySky:Destroy()
		end
	end

	Tabs.Misc:AddButton(tbl6)
	Tabs.Misc:AddButton({ Name = "Remove Fog", Description = "", Callback = fn48 })
end

Tabs.Misc:AddSection({ "Configure - God" })

briggt1 = Tabs.Misc:AddToggle({
	Name = "Enable Max View Distance",
	Flag = "briggt1",
	Description = "",
	Default = false,
	Callback = fn37,
})

DayN = Tabs.Misc:AddDropdown({
	Name = "Select Time",
	Flag = "DayN",
	Description = "",
	Options = { "SÃ¡ng", "Tá»i" },
	Default = false,
	Callback = fn42,
})

do
	local function fn45(daylightN)
		_G.daylightN = daylightN
	end

	dayornight = Tabs.Misc:AddToggle({
		Name = "Enable Time",
		Flag = "dayornight",
		Description = "",
		Default = false,
		Callback = fn45,
	})
end

task.spawn(function()
	while task.wait() do
		if _G.daylightN then
			if _G.SelectDN == "Day" then
				Lighting.ClockTime = 12
			elseif _G.SelectDN == "Night" then
				Lighting.ClockTime = 0
			end
		end
	end
end)

do
	local function fn45(walkWaterPart)
		_G.WalkWater_Part = walkWaterPart

		if _G.WalkWater_Part then
			game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 112, 1000)
		else
			game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 80, 1000)
		end
	end

	walkWater = Tabs.Misc:AddToggle({
		Name = "Enable Walk On Water",
		Flag = "walkWater",
		Description = "",
		Default = true,
		Callback = fn45,
	})
end

iceWalk = Tabs.Misc:AddToggle({
	Name = "Enable Ice Walk Mode",
	Flag = "iceWalk",
	Description = "",
	Default = false,
	Callback = fn44,
})

task.spawn(function()
	while task.wait() do
		if _G.WalkWater then
			pcall(function()
				if localPlayer2.Character and localPlayer2.Character:FindFirstChild("LeftFoot") then
					local clone = replicated.Assets.Models.IceSpikes4:Clone()
					clone.Parent = workspace
					clone.Size = Vector3.new(3 + math.random(10, 12), 1.7, 3 + math.random(10, 12))
					clone.Color = Color3.fromRGB(128, 187, 219)
					local cframe = CFrame.Angles
					clone.CFrame = CFrame.new(localPlayer2.Character.Head.Position.X, -3.8, localPlayer2.Character.Head.Position.Z) * cframe((math.random() - 0.5) * 0.06, math.random() * 7, (math.random() - 0.5) * 0.07)
					local tbl4 = { Size = Vector3.new(0, 0.3, 0) }

					local function fn45()
						clone:Destroy()
					end

					local tween = TW:Create(clone, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), tbl4)
					tween.Completed:Connect(fn45)
					tween:Play()
				end
			end)
		end
	end
end)

Players = game:GetService("Players")
ReplicatedStorage = game:GetService("ReplicatedStorage")
game:GetService("RunService")
localPlayer2 = Players.LocalPlayer
v1 = next
local util = ReplicatedStorage:WaitForChild("Util")
local common = ReplicatedStorage:WaitForChild("Common")
local remotes = ReplicatedStorage:WaitForChild("Remotes")
local assets = ReplicatedStorage:WaitForChild("Assets")
v2 = table.pack(util, common, remotes, assets, ReplicatedStorage:WaitForChild("FX"))
v3 = nil
u4 = nil
u5 = nil

while true do
	local v77 = table.pack(v1(v2, v3))
	local v78 = v77[2]
	v3 = v77[1]

	if v3 == nil then
		break
	else
		local v79 = ipairs

		for v82, v83 in v79(v78:GetChildren()) do
			if v83:IsA("RemoteEvent") and v83:GetAttribute("Id") then
				u5 = v83:GetAttribute("Id")
				u4 = v83
			end
		end

		v78.ChildAdded:Connect(function(child)
			if child:IsA("RemoteEvent") and child:GetAttribute("Id") then
				u5 = child:GetAttribute("Id")
				u4 = child
			end
		end)
	end
end

local function fn45(arg, arg2)
	local humanoidRootPart = arg
	local v77 = arg2

	if arg then
		humanoidRootPart = arg:FindFirstChild("HumanoidRootPart")
	end

	local v78 = humanoidRootPart
	if not v78 then
		return {}
	end
	local tbl4 = {}
	local v79 = ipairs
	local enemies = workspace:FindFirstChild("Enemies")
	local v80 = table.pack(enemies, workspace:FindFirstChild("Characters"))

	for v83, v84 in v79(v80) do
		if v84 then
			local v85 = ipairs

			for v88, v89 in v85(v84:GetChildren()) do
				if v89 ~= arg then
					local findFirstChildOfClass = v89.FindFirstChildOfClass
					local humanoidRootPart2 = v89:FindFirstChild("HumanoidRootPart")
					local humanoid = findFirstChildOfClass(v89, "Humanoid")
					local humanoid2 = humanoid
					local v90 = humanoidRootPart2

					if not humanoid then
						humanoid2 = v89:FindFirstChild("Humanoid")
					end

					if v90 and humanoid2 and humanoid2.Health > 0 then
						if (v90.Position - v78.Position).Magnitude <= v77 then
							local v91 = ipairs

							for v94, v95 in v91(v89:GetChildren()) do
								if v95:IsA("BasePart") then
									tbl4[#tbl4 + 1] = { v89, v95 }
								end
							end
						end
					end
				end
			end
		end
	end

	return tbl4
end

return
