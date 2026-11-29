local tool = script.Parent
local player = game:GetService("Players").LocalPlayer
local remote = game:GetService("ReplicatedStorage"):WaitForChild("PistolRemote")
local reloadRemote = game:GetService("ReplicatedStorage"):WaitForChild("TrailRemote")

local shots = 20
local Ammo = script.Parent:WaitForChild("Ammo")

local toolName = script.Parent.Name
local mouse = player:GetMouse()
local reloading = false

local gui = player.PlayerGui:WaitForChild("ScreenGui").ClipSize
local TextLabel = gui.TextLabel
local Camera = workspace.CurrentCamera
local Animations = script.Parent:WaitForChild("Animations")

local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local IdleAnim = hum:LoadAnimation(Animations.Idle)
local ReloadAnim = hum:LoadAnimation(Animations.Reload)
local ShootAnim = hum:LoadAnimation(Animations.Shoot)
local DrawAnim = hum:LoadAnimation(Animations.Draw)

tool.Equipped:Connect(function(mouse)
	DrawAnim:Play()
	DrawAnim.Stopped:wait()
	
	IdleAnim:Play()
	TextLabel.Text = Ammo.Value.." / 20"
	mouse.Icon = "rbxassetid://3982173194"		
	gui.Visible = true	
end)

tool.Unequipped:Connect(function()
	IdleAnim:Stop()
	ReloadAnim:Stop()
	ShootAnim:Stop()
	DrawAnim:Stop()
	
	mouse.Icon = ""
	gui.Visible = false
end)

mouse.Button1Down:Connect(function()
	if tool.Parent == player.Character then
    if (Ammo.Value > 0) and not reloading then
			ShootAnim:Play()
--			ShootAnim:AdjustSpeed(2)
			
            local mouse2 = mouse.Hit.p

			local ray = Ray.new(tool.Tip.CFrame.Position, (mouse2 - tool.Tip.CFrame.Position).unit * 300)
			local part, position = workspace:FindPartOnRay(ray, player.Character, false, true)

			local beam = Instance.new("Part")
			beam.BrickColor = BrickColor.new("White")
			beam.FormFactor = "Custom"
			beam.Material = "Neon"
			beam.Transparency = 0.25
			beam.Anchored = true
			beam.Locked = true
			beam.CanCollide = false
			beam.Parent = workspace

			remote:FireServer(mouse2, tool)

			Camera.CFrame = Camera.CFrame * CFrame.Angles(math.rad(1),0,0)
			
			local distance = (tool.Tip.CFrame.p - position).magnitude
			beam.Size = Vector3.new(0.05, 0.05, distance)
			beam.CFrame = CFrame.new(tool.Tip.CFrame.p, position) * CFrame.new(0, 0, -distance / 2)
					 
			game:GetService("Debris"):AddItem(beam, .05)
			Ammo.Value = Ammo.Value - 1
			TextLabel.Text = Ammo.Value.." / 20"
            wait(1/2)
		end
    end
end)


Ammo.Changed:Connect(function()
	if Ammo.Value == 0 then
		reloading = true
		reloadRemote:FireServer(tool)
		ReloadAnim:Play()
		wait(1.2)
		Ammo.Value = shots
		reloading = false
		reloadRemote:FireServer(tool)
		TextLabel.Text = Ammo.Value.." / 20"
	end
end)



