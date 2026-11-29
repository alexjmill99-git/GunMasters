local remote = game:GetService("ReplicatedStorage").TeleportRemote

remote.OnServerEvent:Connect(function(plr)
	local humanoidrootpart = plr.Character:FindFirstChild("HumanoidRootPart")
	humanoidrootpart.CFrame = CFrame.new(workspace.SellBrick.Position) + Vector3.new(0,4,0)  
end)