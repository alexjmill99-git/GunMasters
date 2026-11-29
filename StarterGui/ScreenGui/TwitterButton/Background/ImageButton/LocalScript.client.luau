local Hover = game:GetService("SoundService"):WaitForChild("Hover")
local Click = game:GetService("SoundService"):WaitForChild("Click")
local Size = script.Parent.Parent.Parent.Size
local Main = script.Parent.Parent.Parent.Parent.Code

script.Parent.MouseEnter:Connect(function()
	Hover:Play()
	script.Parent.Parent.Parent.Size = Size + UDim2.new(.006,0,.013,0)
end)

script.Parent.MouseLeave:Connect(function()
	script.Parent.Parent.Parent.Size = Size
end)

script.Parent.MouseButton1Down:Connect(function()
	Click:Play()
	if not Main.Open.Value then
		if Main.Parent.Robux.Open.Value then
			Main.Parent.Robux.Open.Value = false
			Main.Parent.Robux:TweenPosition(UDim2.new(Main.Parent.Robux.Position.X.Scale,0,-1.5,0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, .5, true)
			Main.Open.Value = true
			Main:TweenPosition(UDim2.new(Main.Position.X.Scale,0,.2,0), Enum.EasingDirection.In, Enum.EasingStyle.Bounce, .5, true)
		elseif Main.Parent.Quests.Open.Value then
			Main.Parent.Quests.Open.Value = false
			Main.Parent.Quests:TweenPosition(UDim2.new(Main.Parent.Quests.Position.X.Scale,0,-1.5,0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, .5, true)
			Main.Open.Value = true
			Main:TweenPosition(UDim2.new(Main.Position.X.Scale,0,.2,0), Enum.EasingDirection.In, Enum.EasingStyle.Bounce, .5, true)
		elseif Main.Parent.Stats.Open.Value then
			Main.Parent.Stats.Open.Value = false
			Main.Parent.Stats:TweenPosition(UDim2.new(Main.Parent.Stats.Position.X.Scale,0,-1.5,0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, .5, true)
			Main.Open.Value = true
			Main:TweenPosition(UDim2.new(Main.Position.X.Scale,0,.2,0), Enum.EasingDirection.In, Enum.EasingStyle.Bounce, .5, true)
		elseif Main.Parent.Settings.Open.Value then
			Main.Parent.Settings.Open.Value = false
			Main.Parent.Settings:TweenPosition(UDim2.new(Main.Parent.Code.Position.X.Scale,0,-1.5,0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, .5, true)
			Main.Open.Value = true
			Main:TweenPosition(UDim2.new(Main.Position.X.Scale,0,.2,0), Enum.EasingDirection.In, Enum.EasingStyle.Bounce, .5, true)
		elseif Main.Parent.Pets.Open.Value then
			Main.Parent.Pets.Open.Value = false
			Main.Parent.Pets:TweenPosition(UDim2.new(Main.Parent.Code.Position.X.Scale,0,-1.5,0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, .5, true)
			Main.Open.Value = true
			Main:TweenPosition(UDim2.new(Main.Position.X.Scale,0,.2,0), Enum.EasingDirection.In, Enum.EasingStyle.Bounce, .5, true)
		else
			Main.Open.Value = true
			Main:TweenPosition(UDim2.new(Main.Position.X.Scale,0,.2,0), Enum.EasingDirection.In, Enum.EasingStyle.Bounce, .5, true)
		end
	else
		-- Close
		Main.Open.Value = false
		Main:TweenPosition(UDim2.new(Main.Position.X.Scale,0,-1.5,0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, .5, true)
	end
end)