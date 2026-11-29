local remote = game:GetService("ReplicatedStorage"):WaitForChild("PetGui")

remote.OnClientEvent:Connect(function(egg)
	local gui = script.Parent[egg]
	gui.Enabled = not gui.Enabled
end)