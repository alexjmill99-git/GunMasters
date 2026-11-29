local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = UDim2.new(0.12, 0, 0.167, 0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = UDim2.new(0.113, 0, 0.159, 0)
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	script.Parent.Parent.Parent.Visible = false
end)