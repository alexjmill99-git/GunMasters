local Current = true
local debounce = true

local player = game:GetService("Players").LocalPlayer
local CollectionService = game:GetService("CollectionService")

local remote = game:GetService("ReplicatedStorage"):WaitForChild("PVPRemote")
local BindRemote = game:GetService("ReplicatedStorage"):WaitForChild("TurnPVPon")

local tpRemote = game:GetService("ReplicatedStorage"):WaitForChild("ResetToSpawn")

script.Parent.MouseButton1Down:Connect(function()
	
	if Current then
		if debounce then
			
			remote:FireServer("OFF")
			
			Current = false
			debounce = false
			tpRemote:FireServer()
			
			script.Parent.Parent.ImageColor3 = Color3.fromRGB(255, 51, 37)
			script.Parent.Parent.Parent.Warning.Visible = true

			for i = 10, 1, -1 do
				script.Parent.Parent.TextLabel.Text = "OFF ("..i..")"
				wait(1)
			end
			
			script.Parent.Parent.TextLabel.Text = "OFF"
			
			
			debounce = true
		end
	else
		if debounce then
			
			remote:FireServer("ON")
			
			Current = true
			debounce = false
			script.Parent.Parent.ImageColor3 = Color3.fromRGB(3, 255, 142)
			script.Parent.Parent.Parent.Warning.Visible = false
			
			for i = 10, 1, -1 do
				script.Parent.Parent.TextLabel.Text = "ON ("..i..")"
				wait(1)
			end
			
			script.Parent.Parent.TextLabel.Text = "ON"
			
			debounce = true
		end
	end
end)


BindRemote.Event:Connect(function()
	remote:FireServer("ON")

	Current = true
	debounce = true
	script.Parent.Parent.ImageColor3 = Color3.fromRGB(3, 255, 142)
	script.Parent.Parent.Parent.Warning.Visible = false
	script.Parent.Parent.TextLabel.Text = "ON"
end)