local remote = game:GetService("ReplicatedStorage").ShotgunBeamRemote

local killRemote = game:GetService("ReplicatedStorage").KillRemote

remote.OnClientEvent:Connect(function(plr, tool, mouse, seed, ignore)
	
	local rand = Random.new(seed)
	
	for _ = 1,8 do
		local Spread = 5
		local X,Y = rand:NextNumber(-Spread, Spread), rand:NextNumber(-Spread, Spread)
					
		local BulletCFrame = CFrame.new(tool.Tip.Position, mouse) * CFrame.Angles(math.rad(X), math.rad(Y), 0)
		
		local ray = Ray.new(BulletCFrame.Position, BulletCFrame.LookVector * 300)
		local part, position = workspace:FindPartOnRayWithIgnoreList(ray, ignore, false, true)
		
		local beam = Instance.new("Part")
		beam.BrickColor = BrickColor.new("White")
		beam.FormFactor = "Custom"
		beam.Material = "Neon"
		beam.Transparency = 0.25
		beam.Anchored = true
		beam.Locked = true
		beam.CanCollide = false
		beam.Parent = workspace
		
		local distance = (tool.Tip.CFrame.p - position).magnitude
		beam.Size = Vector3.new(0.05, 0.05, distance)
		beam.CFrame = BulletCFrame * CFrame.new(0, 0, -distance / 2)
		
		game:GetService("Debris"):AddItem(beam, .05)
	end
end)