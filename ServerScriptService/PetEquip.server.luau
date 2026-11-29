local petRemote = game:GetService("ReplicatedStorage"):WaitForChild("PetEquip")
local NopetRemote = game:GetService("ReplicatedStorage"):WaitForChild("PetUnequip")
local petGPRemote = game:GetService("ReplicatedStorage"):WaitForChild("PetGPEquip")
local petDeleteRemote = game:GetService("ReplicatedStorage"):WaitForChild("DeletePet")

local moduleValues = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemValues"))
local module = require(game:GetService("ServerScriptService"):WaitForChild("DataSave"))

petRemote.OnServerEvent:Connect(function(player, Pet, PetSlot)
	local playerUserId = "Player_" .. player.UserId
	local Data = module.sessionData[playerUserId]
	
	local AllowedToEquip = false
	
	for slot, pet in pairs(Data["PetsEquipped"]) do
		if pet == "Empty" then
			AllowedToEquip = true
			break
		end
	end
	
	if Data["Pets"][Pet] > 0 and PetSlot == "Slot1" or PetSlot == "Slot2" and AllowedToEquip then
		local amtEquipped = 0
	
		for slot, value in pairs(Data["PetsEquipped"]) do
			if value == Pet then
				amtEquipped = amtEquipped + 1
			end
		end
		
		local amtOwned = Data["Pets"][Pet]
			
		if amtOwned > amtEquipped then
			module.ChangeStat(1, player, PetSlot, Pet, "PetsEquipped")
			
			local PetClone = game.ReplicatedStorage.PetLibrary[Pet]:Clone()
			PetClone.Head.Slot.Value = PetSlot
        	PetClone.Parent = player.Character.PetsFolder
        	PetClone.Head.CFrame = CFrame.new(player.Character.Head.Position)
			PetClone.Head:SetNetworkOwner(player)
			
			local Multi = 1
			
			for slot, petName in pairs(Data["PetsEquipped"]) do
				if petName ~= "Empty" then
					local num = moduleValues.items["Pets"][petName]["PrecisionGain"]
					Multi = Multi + num
				end
			end
			
			player:WaitForChild("Stats"):WaitForChild("PetMultiplier").Value = Multi
		end
	end
end)

petGPRemote.OnServerEvent:Connect(function(player, Slot, Pet)
	local playerUserId = "Player_" .. player.UserId
	local Data = module.sessionData[playerUserId]
		
	local gamePassOwn = player.Gamepasses.PetCapacPass.Value
	local amtEquipped = 0
	local amtOwned = Data["Pets"][Pet]
	
	for slot, value in pairs(Data["PetsEquipped"]) do
		if value == Pet then
			amtEquipped = amtEquipped + 1
		end
	end
	
	if gamePassOwn and (Data["Pets"][Pet] > 0) and (amtOwned > amtEquipped) then
		module.ChangeStat(1, player, Slot, Pet, "PetsEquipped")

		local PetClone = game.ReplicatedStorage.PetLibrary[Pet]:Clone()
		PetClone.Head.Slot.Value = Slot
    	PetClone.Parent = player.Character.PetsFolder
    	PetClone.Head.CFrame = CFrame.new(player.Character.Head.Position)
		PetClone.Head:SetNetworkOwner(player)
		
		local Multi = 1
		
		for slot, petName in pairs(Data["PetsEquipped"]) do
			if petName ~= "Empty" then
				local num = moduleValues.items["Pets"][petName]["PrecisionGain"]
				Multi = Multi + num
			end
		end
		
		player:WaitForChild("Stats"):WaitForChild("PetMultiplier").Value = Multi
	end
end)

NopetRemote.OnServerEvent:Connect(function(player, slot)
	local playerUserId = "Player_" .. player.UserId
	local Data = module.sessionData[playerUserId]
	
	if slot == "Slot1" or slot == "Slot2" or slot == "Slot3" or slot == "Slot4" then
		
		local Pet = Data["PetsEquipped"][slot]
		
		local num = moduleValues.items["Pets"][Pet]["PrecisionGain"]
		
		
		if player:WaitForChild("Stats"):WaitForChild("PetMultiplier").Value > 1 then
			player:WaitForChild("Stats"):WaitForChild("PetMultiplier").Value = player:WaitForChild("Stats"):WaitForChild("PetMultiplier").Value - num
		end
		
		if player.Character and player.Character:FindFirstChild("PetsFolder") and player.Character.PetsFolder:FindFirstChild(Pet) then
			for _, pets in pairs(player.Character.PetsFolder:GetChildren()) do
				if pets.Head.Slot.Value == slot then
					pets:Destroy()
					break
				end
			end
		end
		
		module.ChangeStat(1, player, slot, "Empty", "PetsEquipped")
	end
end)

petDeleteRemote.OnServerEvent:Connect(function(player, Pet)
	local playerUserId = "Player_" .. player.UserId
	local Data = module.sessionData[playerUserId]
	
	Data["Pets"][Pet] = Data["Pets"][Pet] - 1
	player:WaitForChild("Stats"):WaitForChild("CurrentPets").Value = player:WaitForChild("Stats"):WaitForChild("CurrentPets").Value - 1
end)


