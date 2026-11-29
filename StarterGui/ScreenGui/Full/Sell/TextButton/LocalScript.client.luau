local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local remote = game:GetService("ReplicatedStorage").TeleportRemote
local db = false

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = UDim2.new(0.546, 0, 0.26, 0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = UDim2.new(0.539, 0, 0.253, 0)
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	if db == false then
		db = true
		remote:FireServer()
		script.Parent.Parent.Parent.Visible = false
		wait(2)
		db = false
	end
end)