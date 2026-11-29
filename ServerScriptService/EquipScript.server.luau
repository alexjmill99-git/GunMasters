local module = require(game:GetService("ServerScriptService").DataSave)
local remote = game:GetService("ReplicatedStorage"):WaitForChild("EquipWeaponRemote")

local function clearWeapons(Player)
	for _, parts in pairs(Player.Character:GetChildren()) do
		if parts:IsA("Tool") then
			parts.Parent = Player.Backpack
		end
	end

	for i,items in pairs(Player.Backpack:GetChildren()) do
		items:Destroy()
	end
end

remote.OnServerEvent:Connect(function(Player, GunType, Gun, Upgrade)
	local playerUserId = "Player_" .. Player.UserId
	local Data = module.sessionData[playerUserId]["Guns"]
	local CurrentEquipt = module.sessionData[playerUserId]["Misc"]["Equipt"]

	if Data[GunType][Gun][Upgrade] then
		
		module.ChangeStat(1, Player, "Gun", Gun, "Misc", "Equipt")	
		module.ChangeStat(1, Player, "Upgrade", Upgrade, "Misc", "Equipt")
		module.ChangeStat(1, Player, "GunType", GunType, "Misc", "Equipt")
		
--		CurrentEquipt["Gun"] = Gun
--		CurrentEquipt["Upgrade"] = Upgrade
--		CurrentEquipt["GunType"] = GunType

		clearWeapons(Player)

		local NewGun = game:GetService("ServerStorage")[GunType][Upgrade][Gun]:Clone()
		NewGun.Parent = Player.Backpack

	end
end)