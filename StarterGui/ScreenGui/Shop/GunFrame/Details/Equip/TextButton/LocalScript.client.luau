local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local remote = game:GetService("ReplicatedStorage"):WaitForChild("EquipWeaponRemote")
local Size = script.Parent.Parent.Size
local Menu = script.Parent.Parent.Parent
local Equip = script.Parent.Parent
local EquippedText = Menu.Equipped

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	local Gun = Menu.Gun
	local GunType = Menu.GunType
	local Upgrade = Menu.Upgrade
	
	remote:FireServer(GunType.Value,Gun.Value,Upgrade.Value)
	
	Equip.Visible = false
	EquippedText.Visible = true	
end)