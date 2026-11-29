local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local remote = game:GetService("ReplicatedStorage").TeleportRemote
local db = false
local Size = script.Parent.Parent.Size

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	if db == false then
		db = true
		remote:FireServer()
		wait(2)
		db = false
	end
end)