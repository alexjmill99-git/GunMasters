local moduleValues = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemValues"))
local module = require(game:GetService("ReplicatedStorage"):WaitForChild("LocalModule"))

local Library = game.ReplicatedStorage:WaitForChild("PetLibrary")

local db = true

local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")

script.Parent.MouseEnter:Connect(function()
	script.Parent.Parent.BorderColor3 = Color3.fromRGB(57, 255, 35)
	Hover:Play()
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.BorderColor3 = Color3.fromRGB(255, 255, 255)
end)

script.Parent.MouseButton1Down:Connect(function()
	if db then
		local Details = script.Parent.Parent.Parent.Parent.Details
		local PetName = script.Parent.Parent.PetName.Value
		local Pets = moduleValues.items["Pets"]
		local Rarity = Pets[PetName]["Rarity"]
		local Precision = Pets[PetName]["PrecisionGain"]
		local Gems = Pets[PetName]["GemGain"]	
		
		db = false
		Click:Play()
		
		Details.Parent.Selected.Value = script.Parent.Parent.Name
		Details.PetName.Text = PetName
		Details.PetRarity.Text = Rarity
		
		if Rarity == "Common" then
			Details.PetRarity.TextColor3 = Color3.fromRGB(52, 255, 92)
		elseif Rarity == "Uncommon" then
			Details.PetRarity.TextColor3 = Color3.fromRGB(255, 241, 42)
		elseif Rarity == "Epic" then
			Details.PetRarity.TextColor3 = Color3.fromRGB(170, 24, 255)
		elseif Rarity == "Legendary" then
			Details.PetRarity.TextColor3 = Color3.fromRGB(255, 92, 28)
		end
		
		Details.PrecisionAmount.Text = "x"..Precision+1
		Details.GemAmount.Text = "x"..Gems+1
	
		for i,v in pairs(Details.ViewPet:GetChildren()) do
			v:Destroy()
		end
			
		local GUIPet = Library:WaitForChild(PetName):Clone()
	    local PetPos = GUIPet.PrimaryPart.Position
	
		
		if Details.ViewPet:FindFirstChild("Camera") then
			Details.ViewPet.Camera:Destroy()
			local ViewPortCamera = Instance.new("Camera")
		    ViewPortCamera.Parent = Details.ViewPet	
			Details.ViewPet.CurrentCamera = ViewPortCamera	
	   		GUIPet.Parent = Details.ViewPet
	
			if PetName == "Starfish" then
				ViewPortCamera.CFrame = CFrame.new(Vector3.new(PetPos.X,PetPos.Y,PetPos.Z+GUIPet.PrimaryPart.Size.X-7.5),PetPos)
			else
				ViewPortCamera.CFrame = CFrame.new(Vector3.new(PetPos.X,PetPos.Y,PetPos.Z+GUIPet.PrimaryPart.Size.X-5.5),PetPos)
			end
	   		
		else
			local ViewPortCamera = Instance.new("Camera")
		    ViewPortCamera.Parent = Details.ViewPet		
			Details.ViewPet.CurrentCamera = ViewPortCamera	
	   		GUIPet.Parent = Details.ViewPet
	
			if PetName == "Starfish" then
				ViewPortCamera.CFrame = CFrame.new(Vector3.new(PetPos.X,PetPos.Y,PetPos.Z+GUIPet.PrimaryPart.Size.X-7.5),PetPos)
			else
				ViewPortCamera.CFrame = CFrame.new(Vector3.new(PetPos.X,PetPos.Y,PetPos.Z+GUIPet.PrimaryPart.Size.X-5.5),PetPos)
			end
			
--	   		ViewPortCamera.CFrame = CFrame.new(Vector3.new(PetPos.X,PetPos.Y,PetPos.Z+GUIPet.PrimaryPart.Size.X-5.5),PetPos)
		end

		local bV = false

		for slot, pet in pairs(module.playerData["PetsEquipped"]) do
			if (pet == PetName) and (script.Parent.Parent.CheckLabel.Visible)  then
				bV = true
				break
			end
		end
		
		if bV then
			Details.Equip.Visible = false
			Details.Unequip.Visible = true
		else
			Details.Unequip.Visible = false
			Details.Equip.Visible = true
		end		
	
		wait(.5)
		db = true
	end
end)
