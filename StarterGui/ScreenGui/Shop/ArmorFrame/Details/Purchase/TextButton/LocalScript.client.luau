local module = require(game:GetService("ReplicatedStorage").LocalModule)
local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local Size = script.Parent.Parent.Size
local remote = game:GetService("ReplicatedStorage"):WaitForChild("PurchaseArmorRemote")
local unlockRemote = game:GetService("ReplicatedStorage"):WaitForChild("UnlockNextArmor")
local value = script.Parent.Parent.Parent.Item
local Purchase = script.Parent.Parent
local Owned = script.Parent.Parent.Parent.Owned
local ItemsFrame = script.Parent.Parent.Parent.Parent.Items
local db = true


script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	if value.Value ~= "" then
		local owned = module.playerData["ArmorMenu"][value.Value]
		if db and (not owned) then
		db = false
			Click:Play()
			remote:FireServer(value.Value)
			wait(.2)
		db = true
		end
	end
end)

unlockRemote.OnClientEvent:Connect(function()
		local match = value.Value:match("%d+$")
		local numb = match + 1
	
		value.Value = ""
		Purchase.Visible = false
		Owned.Visible = true
		
		if numb < 35 then
			ItemsFrame:FindFirstChild("P"..numb):FindFirstChild("Lock").Visible = false
			ItemsFrame:FindFirstChild("P"..numb):FindFirstChild("Button").Visible = true
		end
end)