local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local Size = script.Parent.Parent.Size

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local MarketplaceService = game:GetService("MarketplaceService")
local remote = game:GetService("ReplicatedStorage"):WaitForChild("DevGUI")

local DevPurchase = script.Parent.Parent.Parent.Parent.Parent
local GunFrame = DevPurchase.Parent
local WepSelect = GunFrame.WepSelect
local Purchase = GunFrame.WepSelect.Details.Purchase

local Unlocked = GunFrame.WepSelect.Details.Unlocked
local Weapons = GunFrame.WepSelect.Weapons

local ID_SMG = 941845980
local ID_Shotgun = 941846362
local ID_Rifle = 941847404
local ID_Sniper = 966785853

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	local ClassUnlock = GunFrame.WepSelect.Details.Gun.Value
	
	if ClassUnlock == "SMGs" then
		MarketplaceService:PromptProductPurchase(player, ID_SMG)
	elseif ClassUnlock == "Shotguns" then
		MarketplaceService:PromptProductPurchase(player, ID_Shotgun)
	elseif ClassUnlock == "Rifles" then
		MarketplaceService:PromptProductPurchase(player, ID_Rifle)
	elseif ClassUnlock == "Snipers" then
		MarketplaceService:PromptProductPurchase(player, ID_Sniper)
	end
end)

remote.OnClientEvent:Connect(function(gunClass, dev)
	if dev then
		Purchase.Visible = false
		Unlocked.Visible = true
		WepSelect.Visible = true
		DevPurchase.Visible = false
		
		if gunClass == "SMGs" then
			Weapons.Weapon2.WeaponPic.Lock.Visible = false
			Weapons.Weapon2.LockValue.Text = "Unlocked"
			Weapons.Weapon2.LockValue.TextColor3 = Color3.fromRGB(99, 214, 255)
			
			for i,v in pairs(GunFrame.Pistols:GetChildren()) do
				if v:IsA("ViewportFrame") then
					v.Ambient = Color3.fromRGB(200,200,200)
					v.LightColor = Color3.fromRGB(200,200,200)
					v:FindFirstChild("Button").Visible = true
				end
			end
			
		elseif gunClass == "Shotguns" then
			Weapons.Weapon3.WeaponPic.Lock.Visible = false
			Weapons.Weapon3.LockValue.Text = "Unlocked"
			Weapons.Weapon3.LockValue.TextColor3 = Color3.fromRGB(99, 214, 255)
			
			for i,v in pairs(GunFrame.SMGs:GetChildren()) do
				if v:IsA("ViewportFrame") then
					v.Ambient = Color3.fromRGB(200,200,200)
					v.LightColor = Color3.fromRGB(200,200,200)
					v:FindFirstChild("Button").Visible = true
				end
			end
			
		elseif gunClass == "Rifles" then
			Weapons.Weapon4.WeaponPic.Lock.Visible = false
			Weapons.Weapon4.LockValue.Text = "Unlocked"
			Weapons.Weapon4.LockValue.TextColor3 = Color3.fromRGB(99, 214, 255)
			
			for i,v in pairs(GunFrame.Shotguns:GetChildren()) do
				if v:IsA("ViewportFrame") then
					v.Ambient = Color3.fromRGB(200,200,200)
					v.LightColor = Color3.fromRGB(200,200,200)
					v:FindFirstChild("Button").Visible = true
				end
			end
					
		elseif gunClass == "Snipers" then
			Weapons.Weapon5.WeaponPic.Lock.Visible = false
			Weapons.Weapon5.LockValue.Text = "Unlocked"
			Weapons.Weapon5.LockValue.TextColor3 = Color3.fromRGB(99, 214, 255)
			
			for i,v in pairs(GunFrame.Rifles:GetChildren()) do
				if v:IsA("ViewportFrame") then
					v.Ambient = Color3.fromRGB(200,200,200)
					v.LightColor = Color3.fromRGB(200,200,200)
					v:FindFirstChild("Button").Visible = true
				end
			end
		end
	else
		Purchase.Visible = false
		GunFrame.Back.Visible = false
		WepSelect.Visible = true
		WepSelect.Details.Gun.Value = gunClass
		GunFrame.Pistols.Visible = false
		GunFrame.SMGs.Visible = false
		GunFrame.Shotguns.Visible = false
		GunFrame.Rifles.Visible = false
		Unlocked.Visible = true
		
		if gunClass == "SMGs" then
			Weapons.Weapon2.WeaponPic.Lock.Visible = false
			Weapons.Weapon2.LockValue.Text = "Unlocked"
			Weapons.Weapon2.LockValue.TextColor3 = Color3.fromRGB(99, 214, 255)
		elseif gunClass == "Shotguns" then
			Weapons.Weapon3.WeaponPic.Lock.Visible = false
			Weapons.Weapon3.LockValue.Text = "Unlocked"
			Weapons.Weapon3.LockValue.TextColor3 = Color3.fromRGB(99, 214, 255)
		elseif gunClass == "Rifles" then
			Weapons.Weapon4.WeaponPic.Lock.Visible = false
			Weapons.Weapon4.LockValue.Text = "Unlocked"
			Weapons.Weapon4.LockValue.TextColor3 = Color3.fromRGB(99, 214, 255)
		elseif gunClass == "Snipers" then
			Weapons.Weapon5.WeaponPic.Lock.Visible = false
			Weapons.Weapon5.LockValue.Text = "Unlocked"
			Weapons.Weapon5.LockValue.TextColor3 = Color3.fromRGB(99, 214, 255)
		end
	end
end)