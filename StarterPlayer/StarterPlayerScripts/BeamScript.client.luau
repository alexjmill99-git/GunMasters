local remote = game:GetService("ReplicatedStorage").BeamRemote

local killRemote = game:GetService("ReplicatedStorage").KillRemote

remote.OnClientEvent:Connect(function(plr, tool, position, BR)
	
		local beam = Instance.new("Part")
		beam.Parent = workspace
		
		if BR then
			beam.BrickColor = BrickColor.new("Gold")
		else
			beam.BrickColor = BrickColor.new("White")
		end
		
		beam.FormFactor = "Custom"
		beam.Material = "Neon"
		beam.Transparency = 0.25
		beam.Anchored = true
		beam.Locked = true
		beam.CanCollide = false
 
		local distance = (tool.Tip.CFrame.p - position).magnitude
		beam.Size = Vector3.new(0.05, 0.05, distance)
		beam.CFrame = CFrame.new(tool.Tip.CFrame.p, position) * CFrame.new(0, 0, -distance / 2)
 
		game:GetService("Debris"):AddItem(beam, .05)
end)