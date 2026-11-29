local tool = script.Parent
local player = game:GetService("Players").LocalPlayer
local remote = game:GetService("ReplicatedStorage").SMGRemote

local held = false
local shots = 32
local acc = .1
local firstShot = true

local toolName = script.Parent.Name
local actuallyRandom = Random.new()



local mouse = player:GetMouse()

local shooting = false
local buttonHeld = false
local reloading = false

local gui = player.PlayerGui:WaitForChild("ScreenGui").ClipSize
local Ammo = script.Parent:WaitForChild("Ammo")
local TextLabel = gui.TextLabel
local Camera = workspace.CurrentCamera
local Animations = script.Parent:WaitForChild("Animations")

local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local IdleAnim = hum:LoadAnimation(Animations.Idle)
local ReloadAnim = hum:LoadAnimation(Animations.Reload)
local ShootAnim = hum:LoadAnimation(Animations.Shoot)


tool.Equipped:Connect(function(mouse)
	IdleAnim:Play()
	TextLabel.Text = Ammo.Value.." / 20"
	mouse.Icon = "rbxassetid://3982173194"		
	gui.Visible = true
end)

tool.Unequipped:Connect(function()
	IdleAnim:Stop()
	ReloadAnim:Stop()
	ShootAnim:Stop()
	mouse.Icon = ""
	gui.Visible = false
end)

mouse.Button1Down:Connect(function()
	if tool.Parent == player.Character then
    buttonHeld = true
    if (not shooting) and (Ammo.Value > 0) and not reloading then
        shooting = true

		local seed = actuallyRandom:NextInteger(1, 1000000)
		local rand = Random.new(seed)
		
        while buttonHeld and (Ammo.Value > 0) do
			
			mouse.TargetFilter = workspace.IgnoreFolder
            local mouse2 = mouse.Hit.p

			local beam = Instance.new("Part")
			beam.BrickColor = BrickColor.new("White")
			beam.FormFactor = "Custom"
			beam.Material = "Neon"
			beam.Transparency = 0.25
			beam.Anchored = true
			beam.Locked = true
			beam.CanCollide = false
			beam.Parent = workspace
			
			local distance = math.min((tool.Tip.CFrame.Position - mouse2).magnitude, 300)
			beam.Size = Vector3.new(0.05, 0.05, distance)

			Camera.CFrame = Camera.CFrame * CFrame.Angles(math.rad(1),0,0)
				
			local start, finish = tool.Tip.CFrame.Position, mouse2 + (Vector3.new(Rand:NextNumber(-acc,acc),Rand:NextNumber(-acc,acc),Rand:NextNumber(-acc,acc)))
					
			if firstShot then
				beam.CFrame = CFrame.new(tool.Tip.CFrame.Position, mouse2) * CFrame.new(0, 0, -distance / 2)
				remote:FireServer(mouse2, tool, toolName, firstShot, start, finish)
				firstShot = false
			else
				beam.CFrame = CFrame.new(start, finish) * CFrame.new(0, 0, -distance / 2)
				remote:FireServer(mouse2, tool, toolName, firstShot, start, finish)
			end
			
			game:GetService("Debris"):AddItem(beam, .05)
            wait(1/8)
			acc = acc + .1
			shots = shots - 1
			TextLabel.Text = shots.." / 32"
        end
        shooting = false
else
		if not reloading then
			reloading = true
			shots = 32
			TextLabel.Text = shots.." / 32"
			wait(.25)
			reloading = false
		end
    end
	end
end)

mouse.Button1Up:Connect(function()
	if tool.Parent == player.Character then
	    buttonHeld = false
		firstShot = true
		acc = .1
	end
end)


