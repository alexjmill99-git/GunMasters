local itemTable = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemValues"))
local module = require(game:GetService("ReplicatedStorage"):WaitForChild("LocalModule"))

local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click") 
local GunStats = itemTable.items["Rifles"]["FAMAS"]["Base"]

function addComas(str)
	return #str % 3 == 0 and str:reverse():gsub("(%d%d%d)", "%1,"):reverse():sub(2) or str:reverse():gsub("(%d%d%d)", "%1,"):reverse()
end

local Name = "FAMAS"
local Gun = "FAMAS"
local Upgrade = "Base"
local Precision = GunStats.PrecisionGain.." Prec/Second"
local Cost = addComas(tostring(GunStats.Cost)).." Cash"
local Damage = addComas(tostring(GunStats.BodyDamage)).." DPS"
local offsetValue = Vector3.new(0,0,2)

local db = true

script.Parent.MouseEnter:Connect(function()
	script.Parent.Parent.BorderColor3 = Color3.fromRGB(57, 255, 35)
	Hover:Play()
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.BorderColor3 = Color3.fromRGB(255, 255, 255)
end)

script.Parent.MouseButton1Down:Connect(function()
	if db == true then
	Click:Play()
	local owned = module.playerData["Guns"]["Rifles"][Gun][Upgrade]
	local equiptGun = module.playerData["Misc"]["Equipt"]["Gun"]
	local equiptUpgrade = module.playerData["Misc"]["Equipt"]["Upgrade"]
	db = false
	local details = script.Parent.Parent.Parent.Parent.Details
	details.Title.Text = Name
	details.AmountFrame.Amount.Text = Precision
	details.CostFrame.Amount.Text = Cost
	details.DamageFrame.Amount.Text = Damage
	details.Gun.Value = Gun
	details.Upgrade.Value = Upgrade
	details.camOffset.Value = offsetValue
	details.Unlock.Value = script.Parent.Parent.Name
	details.GunType.Value = script.Parent.Parent.Parent.Name
	
	if owned and (equiptGun == Gun) and (equiptUpgrade == Upgrade) then
		details.Equip.Visible = false
		details.Robux.Visible = false
		details.Purchase.Visible = false
		details.Equipped.Visible = true
	elseif owned then
		details.Equip.Visible = true
		details.Robux.Visible = false
		details.Purchase.Visible = false
		details.Equipped.Visible = false
	elseif not owned then
		details.Equip.Visible = false
		details.Robux.Visible = true
		details.Purchase.Visible = true
		details.Equipped.Visible = false
	end

		if details.ViewGun:FindFirstChild("Gun") then
			details.ViewGun.Gun:Destroy()
			details.ViewGun.SpinScript.Disabled = true
			local clone = script.Parent.Parent.Gun:Clone()
			clone.Parent = details.ViewGun
			details.ViewGun.SpinScript.Disabled = false
		else
			local clone = script.Parent.Parent.Gun:Clone()
			clone.Parent = details.ViewGun
			details.ViewGun.SpinScript.Disabled = false
		end
		wait(1)
		db = true
	end
end)
