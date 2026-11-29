local Lighting = game:GetService("Lighting")

local minutesAfterMidnight = 0

local Day = 6 * 60

local Night = 18 * 60

while true do
	minutesAfterMidnight = minutesAfterMidnight + 10
	Lighting:SetMinutesAfterMidnight(minutesAfterMidnight)
	if Lighting:GetMinutesAfterMidnight() > Day and Lighting:GetMinutesAfterMidnight() < Night then
		wait(2)
	else
		wait(.5)
	end
	
	if game.Lighting:GetMinutesAfterMidnight() == Day then
		for i,v in pairs(workspace.Lamps:GetDescendants()) do
			if v:IsA("PointLight") then
				v.Enabled = false
			end
		end
		
	elseif game.Lighting:GetMinutesAfterMidnight() == Night then
		for i,v in pairs(workspace.Lamps:GetDescendants()) do
			if v:IsA("PointLight") then
				v.Enabled = true
			end
		end
	end
end