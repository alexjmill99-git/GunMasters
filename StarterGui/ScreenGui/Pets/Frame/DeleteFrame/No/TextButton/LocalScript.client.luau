local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")

local Frame = script.Parent.Parent.Parent
local player = game:GetService("Players").LocalPlayer

local Size = script.Parent.Parent.Size


local db = true

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	if db then
		db = false
		Click:Play()
		Frame.Visible = false
		Frame.Parent.Details.Visible = true
		wait(1)
		db = true
	end
end)
