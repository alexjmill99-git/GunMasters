local tool = script.Parent
local player = game:GetService("Players").LocalPlayer
local remote = game:GetService("ReplicatedStorage").GunRemote
local db = false
local toolName = script.Parent.Name
local gunValue = 1
local mouse = player:GetMouse()
 
tool.Equipped:Connect(function(mouse)
	mouse.Icon = "rbxassetid://3982173194"
	mouse.Button1Down:Connect(function()
		if db == false then
			db = true
		
			local mouse2 = mouse.Hit.p
				
			local beam = Instance.new("Part", workspace)
			beam.BrickColor = BrickColor.new("White")
			beam.FormFactor = "Custom"
			beam.Material = "Neon"
			beam.Transparency = 0.25
			beam.Anchored = true
			beam.Locked = true
			beam.CanCollide = false
		 
			local distance = math.min((tool.Tip.CFrame.Position - mouse2).magnitude, 300)
			beam.Size = Vector3.new(0.05, 0.05, distance)
			beam.CFrame = CFrame.new(tool.Tip.CFrame.Position, mouse2) * CFrame.new(0, 0, -distance / 2)
 
			game:GetService("Debris"):AddItem(beam, .05)
			
			remote:FireServer(mouse2, tool, toolName, gunValue)
			
			wait(1)
			
			db = false
		end
	end)
end)

 
tool.Unequipped:Connect(function()
	mouse.Icon = ""
end)