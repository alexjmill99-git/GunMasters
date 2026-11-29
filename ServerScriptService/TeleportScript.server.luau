local tpRemote = game:GetService("ReplicatedStorage"):WaitForChild("ResetToSpawn")
local removeTables = game:GetService("ReplicatedStorage"):WaitForChild("ClearTable")

local counter = {}
local threshold = 1


tpRemote.OnServerEvent:Connect(function(plr)
	if not counter[plr] then
	    counter[plr] = 0
    end
        
    counter[plr] = counter[plr] + 1
        
    if not (counter[plr] > threshold + 1) then
		local humanoidrootpart = plr.Character:FindFirstChild("HumanoidRootPart")
		humanoidrootpart.CFrame = CFrame.new(workspace.SpawnBrick.Position) + Vector3.new(0,4,0)  
	end
end)


removeTables.Event:Connect(function(player)
	if counter[player] then
		counter[player] = nil
	end
end)

while true do 
   wait(5)
   for i,v in pairs(counter) do
      if v > 0 then
         counter[i] = math.max(0, v - 1)
      end
   end    
end