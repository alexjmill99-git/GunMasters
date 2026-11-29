local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local Size = script.Parent.Parent.Size
local remote = game:GetService("ReplicatedStorage"):WaitForChild("EventRemote")
local db = false
local event = script.Parent.Parent.Parent.Parent.Parent
local status = event.Parent.StatusBar
local close = game:GetService("ReplicatedStorage"):WaitForChild("CloseAll")
local BindRemote = game:GetService("ReplicatedStorage"):WaitForChild("TurnPVPon")


script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	if not db then
		db = true
		remote:FireServer()
		BindRemote:Fire()
		status.Visible = true
		event.Visible = false
		wait(30)
		db = false
	end
end)

close.OnClientEvent:Connect(function()
	status.Visible = false
end)
