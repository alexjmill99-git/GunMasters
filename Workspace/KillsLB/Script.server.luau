local DataStoreService = game:GetService("DataStoreService")

local KillsData = DataStoreService:GetOrderedDataStore("KillsData2")

suffix_list = { "", "K", "M", "B", "T" }

--- string number.format(number num, number idp = 0)
-- formats a number and leaves `idp` decimal places in the resulting mantissa and uses `suffix_list` for suffixes
function format(num, idp)
    idp = idp or 0
    
    local exponent = math.log10(math.max(1, math.abs(num)))
    local lower = exponent%3
    local suffix_idx = math.floor(exponent/3) + 1
    local suffix = suffix_list[suffix_idx] or "e+" .. math.floor(exponent)
    
    return math.floor(num / 10^(exponent-lower-idp))/(10^idp) .. suffix
end

wait(1)

function updateBoard(board, data)
	for k,v in pairs(data) do
		local pos = k
		local name = v.key
		local score = v.value
		
		local Slot = board:WaitForChild("Frame"..pos)
		Slot.PlayerName.Text = name
		Slot.Amount.Text = format(score, 2)
	end	
end

local pages = KillsData:GetSortedAsync(false, 10)
local data = pages:GetCurrentPage()
updateBoard(script.Parent.ScoreBlock.SurfaceGui.Values, data)

while wait(60) do
	local pages = KillsData:GetSortedAsync(false, 10)
	local data = pages:GetCurrentPage()
	updateBoard(script.Parent.ScoreBlock.SurfaceGui.Values, data)
end