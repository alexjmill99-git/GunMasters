local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")

local Size = script.Parent.Size

local petRemote = game:GetService("ReplicatedStorage"):WaitForChild("PetUnequip")
local petDeleteRemote = game:GetService("ReplicatedStorage"):WaitForChild("DeletePet")

local db = true


script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	
	local Details = script.Parent.Parent.Parent.Parent.Details
	local Pet = Details.PetName.Text
	local IsEquipped = false
	local slotVal
	
	local slot1 = Details.Parent.Slot1
	local slot2 = Details.Parent.Slot2 
	local slot3 = Details.Parent.Slot3
	local slot4 = Details.Parent.Slot4
	
	if db and Details.Parent.Items:FindFirstChild(Details.Parent.Selected.Value) then
		db = false
			Click:Play()
			for i,v in pairs (Details.Parent:GetChildren()) do
				if v.Name == "Slot1" or v.Name == "Slot2" or v.Name == "Slot3" or v.Name == "Slot4" then
					if (v.Value == Details.Parent.Selected.Value) then
						IsEquipped = true
						slotVal = v
					end 
				end
			end
			
			if IsEquipped then				
				Details.Unequip.Visible = false
				Details.Equip.Visible = false
				Details.Parent.Items[Details.Parent.Selected.Value]:Destroy()
				Details.Parent.Selected.Value = ""
				slotVal.Value = "Empty"
				petDeleteRemote:FireServer(Pet)
				petRemote:FireServer(slotVal.Name)
			else
				Details.Unequip.Visible = false
				Details.Equip.Visible = false
				Details.Parent.Items[Details.Parent.Selected.Value]:Destroy()
				Details.Parent.Selected.Value = ""
				petDeleteRemote:FireServer(Pet)
			end
			
			local amt = 0
			
			for i,v in pairs(Details.Parent:GetChildren()) do
				if v.Name == "Slot1" or v.Name == "Slot2" or v.Name == "Slot3" or v.Name == "Slot4" then
					if v.Value ~= "Empty" then
						amt = amt + 1
					end
				end
			end
			
			if not game:GetService("Players").LocalPlayer.Gamepasses.PetCapacPass.Value then
				Details.Parent.Parent.Shop.PetAmount.Text = amt.."/2"
			else
				Details.Parent.Parent.Shop.PetAmount.Text = amt.."/4"
			end
			
			script.Parent.Parent.Parent.Visible = false
			Details.Visible = true
			
			wait(1)
		db = true
	end
end)
