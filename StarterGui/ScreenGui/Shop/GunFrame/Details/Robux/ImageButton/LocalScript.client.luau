local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")

local module = require(game:GetService("ReplicatedStorage"):WaitForChild("LocalModule"))
local remote = game:GetService("ReplicatedStorage"):WaitForChild("ShopRemote")

local remote2 = game:GetService("ReplicatedStorage"):WaitForChild("Tutorial")

local gunremote = game:GetService("ReplicatedStorage"):WaitForChild("DevGun")

local MarketPlace = game:GetService("MarketplaceService")

local Purchase = script.Parent.Parent
local GunFrame = script.Parent.Parent.Parent.Parent

local Equipped = script.Parent.Parent.Parent.Equipped
local Size = script.Parent.Parent.Size

local player = game.Players.LocalPlayer

local db = true

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	local GunType = script.Parent.Parent.Parent.GunType
	local Gun = script.Parent.Parent.Parent.Gun
	local Upgrade = script.Parent.Parent.Parent.Upgrade
	local owned = module.playerData["Guns"][GunType.Value][Gun.Value][Upgrade.Value]
	
	if db and (not owned) then
		db = false
			if GunType.Value == "Pistols" then
				MarketPlace:PromptProductPurchase(player, 947718589)
				gunremote:FireServer(GunType.Value,Gun.Value,Upgrade.Value, 947718589)
			elseif GunType.Value == "SMGs" then
				MarketPlace:PromptProductPurchase(player, 947748833)
				gunremote:FireServer(GunType.Value,Gun.Value,Upgrade.Value, 947748833)
			elseif GunType.Value == "Shotguns" then
				MarketPlace:PromptProductPurchase(player, 947750875)
				gunremote:FireServer(GunType.Value,Gun.Value,Upgrade.Value, 947750875)
			elseif GunType.Value == "Rifles" then
				MarketPlace:PromptProductPurchase(player, 947751324)
				gunremote:FireServer(GunType.Value,Gun.Value,Upgrade.Value, 947751324)
			elseif GunType.Value == "Snipers" then
				MarketPlace:PromptProductPurchase(player, 976288232)
				gunremote:FireServer(GunType.Value,Gun.Value,Upgrade.Value, 976288232)
			end
			wait(.2)
		db = true
	end
end)

