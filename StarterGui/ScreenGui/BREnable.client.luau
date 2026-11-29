local gui = script.Parent
local remote = game:GetService("ReplicatedStorage"):WaitForChild("BREnable")

local KeepOff = {gui.StatusBar, gui.Shop, gui.Safezone, gui.HatchingFrame, gui.Full, gui.Event, gui.ClipSize, gui.DemonPet}

remote.OnClientEvent:Connect(function(boolVal)
	if boolVal then
		for _, Frame in pairs(gui:GetChildren()) do
			if Frame.Name ~= "StatusBar" and Frame:IsA("Frame") then
				Frame.Visible = false
			end
		end
	else
		for _, Frame in pairs(gui:GetChildren()) do
			if Frame:IsA("Frame") then
				Frame.Visible = true
			end
		end
		
		for i,v in pairs(KeepOff) do
			v.Visible = false
		end
	end
end)