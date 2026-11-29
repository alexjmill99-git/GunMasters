local numTable = {1,2,3,4,5,6}

local currentHighest = 6

for slot, num in pairs(numTable) do
	if num < currentHighest then
		currentHighest = num
	end
end

print(currentHighest)