local module = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemValues"))

local LocalModule = require(game:GetService("ReplicatedStorage"):WaitForChild("LocalModule"))

local frame = script.Parent.Items

local player = game:GetService("Players").LocalPlayer

local ClientRemote = game:GetService("ReplicatedStorage"):WaitForChild("PetAdd")

local PurchaseAdd = game:GetService("ReplicatedStorage"):WaitForChild("PurchaseAdd")
                                 
local temp = game.ReplicatedStorage:WaitForChild("Template")

--local clearPet = game:GetService("ReplicatedStorage"):WaitForChild("PetRemotes").clearPetFolder    

local Library = game.ReplicatedStorage:WaitForChild("PetLibrary")

local Frame = script.Parent

local taken = {}


local function createpetgui(pet, num, petsEquipped)
    local back = temp:Clone()
    back.Parent = frame
   	back.Name = pet..num
	
	taken[pet] = num
                   
    local GUIPet = Library:WaitForChild(pet):Clone()
    local PetPos = GUIPet.PrimaryPart.Position

    local ViewPortCamera = Instance.new("Camera")
    ViewPortCamera.Parent = back
    back.CurrentCamera = ViewPortCamera
    GUIPet.Parent = back

	if pet == "Starfish" then
   		ViewPortCamera.CFrame = CFrame.new(Vector3.new(PetPos.X,PetPos.Y,PetPos.Z+GUIPet.PrimaryPart.Size.X-7.5),PetPos)
	else
		ViewPortCamera.CFrame = CFrame.new(Vector3.new(PetPos.X,PetPos.Y,PetPos.Z+GUIPet.PrimaryPart.Size.X-5.5),PetPos)
	end

--
--    ViewPortCamera.CFrame = CFrame.new(Vector3.new(PetPos.X,PetPos.Y,PetPos.Z+GUIPet.PrimaryPart.Size.X-5.5),PetPos)

	back.PetName.Value = pet
	
--	pet..num
	
	if petsEquipped["Slot1"] == pet and (Frame.Slot1.Value == "Empty") then
		Frame.Slot1.Value = pet..num
		back.CheckLabel.Visible = true
	elseif petsEquipped["Slot2"] == pet and (Frame.Slot2.Value == "Empty") then
		Frame.Slot2.Value = pet..num
		back.CheckLabel.Visible = true
	elseif petsEquipped["Slot3"] == pet and (Frame.Slot3.Value == "Empty") then
		Frame.Slot3.Value = pet..num
		back.CheckLabel.Visible = true
	elseif petsEquipped["Slot4"] == pet and (Frame.Slot4.Value == "Empty") then
		Frame.Slot4.Value = pet..num
		back.CheckLabel.Visible = true
	end
end


ClientRemote.OnClientEvent:Connect(function(petTable, petsEquipped)
    for petname, num in pairs(petTable) do
        for i = 1, num do
            createpetgui(petname, i, petsEquipped)
        end
    end
	
	local amt = 0
	
	for i,v in pairs(petsEquipped) do
		if v ~= "Empty" then
			amt = amt +1
		end	
	end
	
	if player:WaitForChild("Gamepasses"):WaitForChild("PetCapacPass").Value then
		Frame.Parent.Shop.PetAmount.Text = amt.."/4"
	else
		Frame.Parent.Shop.PetAmount.Text = amt.."/2"
	end
end)

PurchaseAdd.OnClientEvent:Connect(function(pet)
	local num
	if taken[pet] then
		num = taken[pet] + 1
	else
		taken[pet] = 1
		num = 1
	end
	
	local back = temp:Clone()
    back.Parent = frame
   	back.Name = pet..num
	
	taken[pet] = num
                   
    local GUIPet = Library:WaitForChild(pet):Clone()
    local PetPos = GUIPet.PrimaryPart.Position

    local ViewPortCamera = Instance.new("Camera")
    ViewPortCamera.Parent = back
    back.CurrentCamera = ViewPortCamera
    GUIPet.Parent = back

	if pet == "Starfish" then
   		ViewPortCamera.CFrame = CFrame.new(Vector3.new(PetPos.X,PetPos.Y,PetPos.Z+GUIPet.PrimaryPart.Size.X-7.5),PetPos)
	else
		ViewPortCamera.CFrame = CFrame.new(Vector3.new(PetPos.X,PetPos.Y,PetPos.Z+GUIPet.PrimaryPart.Size.X-5.5),PetPos)
	end

	back.PetName.Value = pet
end)

player:WaitForChild("Gamepasses"):WaitForChild("PetSlotsPass").Changed:Connect(function()
	Frame.Parent.Shop.Inventory.Text = player.Stats.CurrentPets.Value.."/250"
end)

player:WaitForChild("Gamepasses"):WaitForChild("PetCapacPass").Changed:Connect(function()
	local amt = 0
	
	for i,v in pairs(LocalModule.playerData["PetsEquipped"]) do
		if v ~= "Empty" then
			amt = amt +1
		end	
	end
	
	Frame.Parent.Shop.PetAmount.Text = amt.."/4"
end)