local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local module = require(game:GetService("ReplicatedStorage"):WaitForChild("LocalModule"))
local Frame = script.Parent.Parent.Parent.Parent

local Player = game:GetService("Players").LocalPlayer

local Size = script.Parent.Parent.Size

local moduleValues = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemValues"))
local module = require(game:GetService("ReplicatedStorage"):WaitForChild("LocalModule"))

local Library = game.ReplicatedStorage:WaitForChild("PetLibrary")

local petRemote = game:GetService("ReplicatedStorage"):WaitForChild("PetUnequip")

local db = true


script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	
	local Pet = script.Parent.Parent.Parent.PetName.Text
	
	if db then
		db = false
			Click:Play()
			
			local AvalSlot = 0
			
			for i,slot in pairs (Frame:GetChildren()) do
				if slot.Name == "Slot1" or slot.Name == "Slot2" or slot.Name == "Slot3" or slot.Name == "Slot4" then
					
					local slotName = slot.Value:match("%a+")
					local frameName = Frame.Selected.Value:match("%a+")
					
					if (slotName == frameName) then
						local num = slot.Name:match("%d+")
						
						num = tonumber(num)
						
						if num > AvalSlot then
							AvalSlot = num
						end
					end
				end
			end
			
			AvalSlot = "Slot"..AvalSlot
			
			Frame.Details.Unequip.Visible = false
			Frame.Details.Equip.Visible = true
			Frame.Items[Frame.Selected.Value].CheckLabel.Visible = false
			Frame[AvalSlot].Value = "Empty"
			petRemote:FireServer(AvalSlot)
			
			local amt = 0
			
			for i,v in pairs(Frame:GetChildren()) do
				if v.Name == "Slot1" or v.Name == "Slot2" or v.Name == "Slot3" or v.Name == "Slot4" then
					if v.Value ~= "Empty" then
						amt = amt + 1
					end
				end
			end
			
			local hasPass = Player:WaitForChild("Gamepasses"):WaitForChild("PetCapacPass")
			
			if not hasPass.Value then
				Frame.Parent.Shop.PetAmount.Text = amt.."/2"
			else
				Frame.Parent.Shop.PetAmount.Text = amt.."/4"
			end
			
			wait(1)
		db = true
	end
end)
