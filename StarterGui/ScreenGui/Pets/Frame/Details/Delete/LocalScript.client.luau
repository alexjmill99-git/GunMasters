local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")

local Size = script.Parent.Size

local db = true

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	if db and script.Parent.Parent.Parent.Selected.Value ~= "" and script.Parent.Parent.Parent.Items:FindFirstChild(script.Parent.Parent.Parent.Selected.Value) then
		db = false
			Click:Play()
				
			script.Parent.Parent.Visible = false
			script.Parent.Parent.Parent.DeleteFrame.Visible = true
			
			wait(1)
		db = true
	end
end)
