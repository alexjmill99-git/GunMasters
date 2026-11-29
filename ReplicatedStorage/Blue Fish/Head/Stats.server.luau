local character = script.Parent.Parent.Parent.Parent
local plr = game.Players:GetPlayerFromCharacter(character)
local percent = plr.Inventory.Percentage.Value
local loc = script.Parent
local amount = 16
local percent = plr:WaitForChild("Inventory").Percentage.Value




while wait(5) do
	if character then
		loc.Tracker.Frame.TextL.Text = "+"..amount*percent.." Marshmallows"
		loc.Tracker.Frame.Visible = true
		for i=0, 10, 1 do
			wait(.1)
			loc.Tracker.ExtentsOffset = loc.Tracker.ExtentsOffset + Vector3.new(0,i,0)
		end
		
		plr.Inventory.Marshmallows.Value = plr.Inventory.Marshmallows.Value + (amount*percent)
		wait(.1)
		loc.Tracker.Frame.Visible = false
		loc.Tracker.ExtentsOffset = Vector3.new(0, 5, 0)
	end
end