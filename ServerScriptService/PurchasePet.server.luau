local module = require(game:GetService("ServerScriptService"):WaitForChild("DataSave"))
local itemTable = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemValues"))

local Library = game:GetService("ReplicatedStorage"):WaitForChild("PetLibrary")

local remote = game:GetService("ReplicatedStorage"):WaitForChild("PurchasePet")
local remote2 = game:GetService("ReplicatedStorage"):WaitForChild("GUIControl")
local PurchaseAdd = game:GetService("ReplicatedStorage"):WaitForChild("PurchaseAdd")
local PetFinished = game:GetService("ReplicatedStorage"):WaitForChild("EggFinished")

local function ChoosePet(player, eggName)
	local PetsTab = itemTable.items["Pets"]
	local TotalWeight = 0
	local Pets = {}
		
	for pet,tab in pairs(PetsTab) do
		for name, val in pairs(tab) do
			if val == eggName then
				Pets[pet] = PetsTab[pet]["Odds"]
			end
		end
	end
	
	for i,v in pairs(Pets) do
		TotalWeight = TotalWeight + v
	end
	
	local Chance = math.random(1,TotalWeight)
	local Counter = 0
	
	for i,v in pairs(Pets) do
		Counter = Counter+v
		if Chance <= Counter then
			return i
		end
	end
end


local function UnBox(Player, EggName)
	local playerUserId = "Player_" .. Player.UserId
	local PlayerData = module.sessionData[playerUserId]
	local Data = module.sessionData[playerUserId]["Pets"]
	
	local EggCostTble = {
				Mammal = 300,
				Ocean = 1500,
				Dominus = 7500}
	
	local Cost = EggCostTble[EggName]
	
	local stats = Player:WaitForChild("Stats")
	local Gems = stats:WaitForChild("Gems")
	
	if Gems.Value >= Cost then
		-- PLAYER HAS ENOUGH GEMS!
		local MaxPetsAllowed = PlayerData["Stats"].MaxSlots
		local Counter = Player:WaitForChild("Stats").CurrentPets
		
		if Counter.Value >= MaxPetsAllowed then
			-- PLAYER HAS TOO MANY PET SLOTS TAKEN UP! WARN!
			remote2:FireClient(Player, "Section1")
			
			wait(2)
			
			if Player:FindFirstChild("GettingPet") then
				Player.GettingPet:Destroy()
			end
		else
			-- PLAYER IS ABLE TO CONTINUE SELECTING PET	
			Gems.Value = Gems.Value - Cost
			local PetChosen = ChoosePet(Player, EggName)
			
			Data[PetChosen] = Data[PetChosen] + 1
			local PetsTab = itemTable.items["Pets"]
			local Rarity = PetsTab[PetChosen]["Rarity"]
			PurchaseAdd:FireClient(Player, PetChosen)
			
			Counter.Value = Counter.Value + 1
			remote2:FireClient(Player, "Section2", PetChosen, EggName, Rarity)			
			
		end
	else
		-- NOT ENOUGH GEMS
		remote2:FireClient(Player, "Section3")
		
		wait(2)
		
		if Player:FindFirstChild("GettingPet") then
			Player.GettingPet:Destroy()
		end
	end
end

remote.OnServerEvent:Connect(function(player, EggName)
	if player:FindFirstChild("GettingPet") then return end
	local debounce = Instance.new("BoolValue")
	debounce.Name = "GettingPet"
	debounce.Parent = player
	UnBox(player, EggName)
end)

PetFinished.OnServerEvent:Connect(function(Player)
	if Player:FindFirstChild("GettingPet") then
		Player.GettingPet:Destroy()
	end
end)
