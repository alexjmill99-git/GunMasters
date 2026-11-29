local RS = game:GetService("ReplicatedStorage")

local Status = RS:WaitForChild("Status")

Status.Changed:Connect(function()
	script.Parent.Text = Status.Value
end)