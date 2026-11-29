local remote = game:GetService("ReplicatedStorage").ShopActivate

local player = game:GetService("Players").LocalPlayer

remote.OnClientEvent:Connect(function(value)
	if value == "On" then
		player.PlayerGui.ScreenGui.Shop.Visible = true
	else
		player.PlayerGui.ScreenGui.Shop.Visible = false
	end
end)