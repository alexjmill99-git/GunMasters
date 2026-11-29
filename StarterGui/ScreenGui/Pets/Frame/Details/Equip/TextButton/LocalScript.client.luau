local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local module = require(game:GetService("ReplicatedStorage"):WaitForChild("LocalModule"))
local Frame = script.Parent.Parent.Parent.Parent
local player = game:GetService("Players").LocalPlayer

local Size = script.Parent.Parent.Size

local moduleValues = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemValues"))
local module = require(game:GetService("ReplicatedStorage"):WaitForChild("LocalModule"))

local Library = game.ReplicatedStorage:WaitForChild("PetLibrary")

local petRemote = game:GetService("ReplicatedStorage"):WaitForChild("PetEquip")
local petGPRemote = game:GetService("ReplicatedStorage"):WaitForChild("PetGPEquip")

local slot1 = Frame.Slot1
local slot2 = Frame.Slot2 
local slot3 = Frame.Slot3
local slot4 = Frame.Slot4

local db = true

--local remote = game:GetService("ReplicatedStorage"):WaitForChild("k")

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	if db then
		db = false
		Click:Play()
		local Pet = script.Parent.Parent.Parent.PetName.Text
		local OwnsGamepass = player:WaitForChild("Gamepasses"):WaitForChild("PetCapacPass")

		if not OwnsGamepass.Value then
			if (module.playerData["PetsEquipped"]["Slot1"] == "Empty") then
				petRemote:FireServer(Pet, "Slot1")
				Frame.Slot1.Value = Frame.Selected.Value
				Frame.Items[Frame.Selected.Value].CheckLabel.Visible = true
				Frame.Details.Unequip.Visible = true
				Frame.Details.Equip.Visible = false
				
				local amt = 0
				for i,v in pairs (Frame:GetChildren()) do
					if v.Name == "Slot1" or v.Name == "Slot2" then
						if v.Value ~= "Empty" then
							amt = amt + 1
						end 
					end
				end
				
				Frame.Parent.Shop.PetAmount.Text = amt.."/2"
				
			elseif (module.playerData["PetsEquipped"]["Slot2"] == "Empty") then
				petRemote:FireServer(Pet, "Slot2")
				Frame.Slot2.Value = Frame.Selected.Value
				Frame.Items[Frame.Selected.Value].CheckLabel.Visible = true
				Frame.Details.Unequip.Visible = true
				Frame.Details.Equip.Visible = false
				
				local amt = 0
				for i,v in pairs (Frame:GetChildren()) do
					if v.Name == "Slot1" or v.Name == "Slot2" then
						if v.Value ~= "Empty" then
							amt = amt + 1
						end 
					end
				end
				
				Frame.Parent.Shop.PetAmount.Text = amt.."/2"
			else
				local Warning = Frame.Warning
				Warning.Visible = true
				
				local tweenInfo1 = TweenInfo.new(.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
				local tween1 = game:GetService("TweenService"):Create(Warning, tweenInfo1, {Position = UDim2.new(0,0,Warning.Position.Y.Scale,0)})
				local tweenInfo2 = TweenInfo.new(.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
				local tween2 = game:GetService("TweenService"):Create(Warning, tweenInfo2, {Position = UDim2.new(-2,0,Warning.Position.Y.Scale,0)})
				
				tween1.Completed:Connect(function()
					wait(.75)
					tween2:Play()
				end)
				
				tween1:Play()
				
				tween2.Completed:Connect(function()
					Warning.Visible = false
					Warning.Position = UDim2.new(2,0,1,0)		
				end)
			end
		else
			local checkSlots = false
			local slot 
			
			local openSlot = 5
			
			for i,v in pairs(module.playerData["PetsEquipped"]) do
				if v == "Empty" then
					local num = i:match("%d+")
					num = tonumber(num)
			
					if num < openSlot then
						openSlot = num
					end
					
					checkSlots = true
				end
			end
			
			slot = "Slot"..openSlot
			
			if checkSlots then
				-- Slot Open
				petGPRemote:FireServer(slot, Pet)		
				Frame[slot].Value = Frame.Selected.Value
				Frame.Items[Frame.Selected.Value].CheckLabel.Visible = true
				Frame.Details.Unequip.Visible = true
				Frame.Details.Equip.Visible = false
				
				local amt = 0
				for i,v in pairs (Frame:GetChildren()) do
					if v.Name == "Slot1" or v.Name == "Slot2" or v.Name == "Slot3" or v.Name == "Slot4" then
						if v.Value ~= "Empty" then
							amt = amt + 1
						end 
					end
				end
				
				Frame.Parent.Shop.PetAmount.Text = amt.."/4"
				
				
			else
				local Warning = Frame.Warning
				Warning.Visible = true
				
				local tweenInfo1 = TweenInfo.new(.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
				local tween1 = game:GetService("TweenService"):Create(Warning, tweenInfo1, {Position = UDim2.new(0,0,Warning.Position.Y.Scale,0)})
				local tweenInfo2 = TweenInfo.new(.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
				local tween2 = game:GetService("TweenService"):Create(Warning, tweenInfo2, {Position = UDim2.new(-2,0,Warning.Position.Y.Scale,0)})
				
				tween1.Completed:Connect(function()
					wait(.75)
					tween2:Play()
				end)
				
				tween1:Play()
				
				tween2.Completed:Connect(function()
					Warning.Visible = false
					Warning.Position = UDim2.new(2,0,1,0)		
				end)
				
			end

		end
		
		
		-- If pet full warn
		-- If Pet > Capacity then 
		-- Spawn Pet in model
		-- +1 capacity
		-- 
		
		
		
--				for _, v in pairs(Frame.Items:GetChildren()) do
--					if v:IsA("ViewportFrame") then
--						if v.Check.Visible then
--							v.Check.Visible = false
--						elseif (v.Check.Visible == false) and (v.Name == ("Template"..module.playerData["PetsEquipped"]["Slot1"])) then
--							module.playerData["PetsEquipped"]["Slot1"] = Pet
--							v.Check.Visible = true
--							Frame.Details.Equip.Visible = false
--							Frame.Details.Unequip.Visible = true
--						end
--					end
--				end
		
		
		
		
		wait(1)
		db = true
	end
end)
