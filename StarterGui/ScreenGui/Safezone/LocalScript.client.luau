local remote = game:GetService("ReplicatedStorage"):WaitForChild("Safezone")

remote.OnClientEvent:Connect(function(val)
	script.Parent.Visible = val
end)
