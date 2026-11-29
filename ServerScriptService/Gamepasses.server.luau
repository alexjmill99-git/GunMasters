local Marketplace = game:GetService("MarketplaceService")
local module = require(game:GetService("ServerScriptService"):WaitForChild("DataSave"))

local gpTable = {
	SpeedPass = 7462166,
	DamagePass = 7462188,
	MoneyPass = 7462213,
	PrecisionPass = 7462217,
	HealthPass = 7462221,
	InfMoneyPass = 7462235,
	InfPrecPass = 7462238,
	VIP = 7462241,
	PetSlotsPass = 7750411,
	PetCapacPass = 7949195}

local function gamepassPurchaseFinished(player, ID, success)
	if success then
		for valName, passID in pairs(gpTable) do
			if passID == ID then
				player.Gamepasses[valName].Value = true
				
--				if ID == 7750411 then
--					module.ChangeStat(1, player, "MaxSlots", 250, "Stats")
--				end
			end
		end
	end
end

Marketplace.PromptGamePassPurchaseFinished:Connect(gamepassPurchaseFinished)