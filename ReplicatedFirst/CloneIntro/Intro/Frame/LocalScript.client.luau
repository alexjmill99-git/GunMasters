local blank = script.Parent.TweenVal
local Gradient = script.Parent.Gradient.UIGradient
local TweenService = game:GetService("TweenService")
local play = script.Parent.Play
local tweenFinished = false

local bools = {
	false,
	false,
	false,
	false,
	false,
	false,
	false,
	false,
	false,
	false,
	false
	}

local goal = {Value = 1}
local tweenInfo = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 10, false, 0)
local tween = TweenService:Create(blank, tweenInfo, goal)

tween:Play()

tween.Completed:Connect(function()
	tweenFinished = true
	play.TextButton.Text = "Play"
	play.TextButton.Visible = true
end)

--spawn(play)

local function one(x)
	Gradient.Transparency = NumberSequence.new{
		NumberSequenceKeypoint.new(0,x),
		NumberSequenceKeypoint.new(0.1,0),
		NumberSequenceKeypoint.new(0.2,0),
		NumberSequenceKeypoint.new(0.3,0),
		NumberSequenceKeypoint.new(0.4,0),
		NumberSequenceKeypoint.new(0.5,0),
		NumberSequenceKeypoint.new(0.6,0),
		NumberSequenceKeypoint.new(0.7,0),
		NumberSequenceKeypoint.new(0.8,0),
		NumberSequenceKeypoint.new(0.9,0),
		NumberSequenceKeypoint.new(1,0)}
end

local function two(x)
	Gradient.Transparency = NumberSequence.new{
		NumberSequenceKeypoint.new(0,1),
		NumberSequenceKeypoint.new(0.1,x),
		NumberSequenceKeypoint.new(0.2,0),
		NumberSequenceKeypoint.new(0.3,0),
		NumberSequenceKeypoint.new(0.4,0),
		NumberSequenceKeypoint.new(0.5,0),
		NumberSequenceKeypoint.new(0.6,0),
		NumberSequenceKeypoint.new(0.7,0),
		NumberSequenceKeypoint.new(0.8,0),
		NumberSequenceKeypoint.new(0.9,0),
		NumberSequenceKeypoint.new(1,0)}
end

local function three(x)
	Gradient.Transparency = NumberSequence.new{
		NumberSequenceKeypoint.new(0,1),
		NumberSequenceKeypoint.new(0.1,1),
		NumberSequenceKeypoint.new(0.2,x),
		NumberSequenceKeypoint.new(0.3,0),
		NumberSequenceKeypoint.new(0.4,0),
		NumberSequenceKeypoint.new(0.5,0),
		NumberSequenceKeypoint.new(0.6,0),
		NumberSequenceKeypoint.new(0.7,0),
		NumberSequenceKeypoint.new(0.8,0),
		NumberSequenceKeypoint.new(0.9,0),
		NumberSequenceKeypoint.new(1,0)}
end

local function four(x)
	Gradient.Transparency = NumberSequence.new{
		NumberSequenceKeypoint.new(0,1),
		NumberSequenceKeypoint.new(0.1,1),
		NumberSequenceKeypoint.new(0.2,1),
		NumberSequenceKeypoint.new(0.3,x),
		NumberSequenceKeypoint.new(0.4,0),
		NumberSequenceKeypoint.new(0.5,0),
		NumberSequenceKeypoint.new(0.6,0),
		NumberSequenceKeypoint.new(0.7,0),
		NumberSequenceKeypoint.new(0.8,0),
		NumberSequenceKeypoint.new(0.9,0),
		NumberSequenceKeypoint.new(1,0)}
end

local function five(x)
	Gradient.Transparency = NumberSequence.new{
		NumberSequenceKeypoint.new(0,1),
		NumberSequenceKeypoint.new(0.1,1),
		NumberSequenceKeypoint.new(0.2,1),
		NumberSequenceKeypoint.new(0.3,1),
		NumberSequenceKeypoint.new(0.4,x),
		NumberSequenceKeypoint.new(0.5,0),
		NumberSequenceKeypoint.new(0.6,0),
		NumberSequenceKeypoint.new(0.7,0),
		NumberSequenceKeypoint.new(0.8,0),
		NumberSequenceKeypoint.new(0.9,0),
		NumberSequenceKeypoint.new(1,0)}	
end

local function six(x)
	Gradient.Transparency = NumberSequence.new{
		NumberSequenceKeypoint.new(0,1),
		NumberSequenceKeypoint.new(0.1,1),
		NumberSequenceKeypoint.new(0.2,1),
		NumberSequenceKeypoint.new(0.3,1),
		NumberSequenceKeypoint.new(0.4,1),
		NumberSequenceKeypoint.new(0.5,x),
		NumberSequenceKeypoint.new(0.6,0),
		NumberSequenceKeypoint.new(0.7,0),
		NumberSequenceKeypoint.new(0.8,0),
		NumberSequenceKeypoint.new(0.9,0),
		NumberSequenceKeypoint.new(1,0)}	
end

local function seven(x)
	Gradient.Transparency = NumberSequence.new{
		NumberSequenceKeypoint.new(0,1),
		NumberSequenceKeypoint.new(0.1,1),
		NumberSequenceKeypoint.new(0.2,1),
		NumberSequenceKeypoint.new(0.3,1),
		NumberSequenceKeypoint.new(0.4,1),
		NumberSequenceKeypoint.new(0.5,1),
		NumberSequenceKeypoint.new(0.6,x),
		NumberSequenceKeypoint.new(0.7,0),
		NumberSequenceKeypoint.new(0.8,0),
		NumberSequenceKeypoint.new(0.9,0),
		NumberSequenceKeypoint.new(1,0)}	
end

local function eight(x)
	Gradient.Transparency = NumberSequence.new{
		NumberSequenceKeypoint.new(0,1),
		NumberSequenceKeypoint.new(0.1,1),
		NumberSequenceKeypoint.new(0.2,1),
		NumberSequenceKeypoint.new(0.3,1),
		NumberSequenceKeypoint.new(0.4,1),
		NumberSequenceKeypoint.new(0.5,1),
		NumberSequenceKeypoint.new(0.6,1),
		NumberSequenceKeypoint.new(0.7,x),
		NumberSequenceKeypoint.new(0.8,0),
		NumberSequenceKeypoint.new(0.9,0),
		NumberSequenceKeypoint.new(1,0)}	
end

local function nine(x)
	Gradient.Transparency = NumberSequence.new{
		NumberSequenceKeypoint.new(0,1),
		NumberSequenceKeypoint.new(0.1,1),
		NumberSequenceKeypoint.new(0.2,1),
		NumberSequenceKeypoint.new(0.3,1),
		NumberSequenceKeypoint.new(0.4,1),
		NumberSequenceKeypoint.new(0.5,1),
		NumberSequenceKeypoint.new(0.6,1),
		NumberSequenceKeypoint.new(0.7,1),
		NumberSequenceKeypoint.new(0.8,x),
		NumberSequenceKeypoint.new(0.9,0),
		NumberSequenceKeypoint.new(1,0)}	
end

local function ten(x)
	Gradient.Transparency = NumberSequence.new{
		NumberSequenceKeypoint.new(0,1),
		NumberSequenceKeypoint.new(0.1,1),
		NumberSequenceKeypoint.new(0.2,1),
		NumberSequenceKeypoint.new(0.3,1),
		NumberSequenceKeypoint.new(0.4,1),
		NumberSequenceKeypoint.new(0.5,1),
		NumberSequenceKeypoint.new(0.6,1),
		NumberSequenceKeypoint.new(0.7,1),
		NumberSequenceKeypoint.new(0.8,1),
		NumberSequenceKeypoint.new(0.9,x),
		NumberSequenceKeypoint.new(1,0)}	
end

local function eleven(x)
	Gradient.Transparency = NumberSequence.new{
		NumberSequenceKeypoint.new(0,1),
		NumberSequenceKeypoint.new(0.1,1),
		NumberSequenceKeypoint.new(0.2,1),
		NumberSequenceKeypoint.new(0.3,1),
		NumberSequenceKeypoint.new(0.4,1),
		NumberSequenceKeypoint.new(0.5,1),
		NumberSequenceKeypoint.new(0.6,1),
		NumberSequenceKeypoint.new(0.7,1),
		NumberSequenceKeypoint.new(0.8,1),
		NumberSequenceKeypoint.new(0.9,1),
		NumberSequenceKeypoint.new(1,x)}	
end

blank.Changed:Connect(function(x)
	local sequence = {
			NumberSequenceKeypoint.new(0,x),
			NumberSequenceKeypoint.new(.5,x),
			NumberSequenceKeypoint.new(1,x),
		}
	
	if not bools[1] then
		if x == 1 then
			bools[1] = true
			one(x)
		else
			one(x)
		end	
	elseif not bools[2] and bools[1] then
		if x == 1 then
			bools[2] = true
			two(x)
		else
			two(x)
		end	
	elseif not bools[3] and bools[1] and bools[2] then
		if x == 1 then
			bools[3] = true
			three(x)
		else
			three(x)
		end
	elseif not bools[4] and bools[1] and bools[2] and bools[3] then
		if x == 1 then
			bools[4] = true
			four(x)
		else
			four(x)
		end	
	elseif not bools[5] and bools[1] and bools[2] and bools[3] and bools[4] then
		if x == 1 then
			bools[5] = true
			five(x)
		else
			five(x)
		end	
	elseif not bools[6] and bools[1] and bools[2] and bools[3] and bools[4] and bools[5] then
		if x == 1 then
			bools[6] = true
			six(x)
		else
			six(x)
		end	
	elseif not bools[7] and bools[1] and bools[2] and bools[3] and bools[4] and bools[5] and bools[6] then
		if x == 1 then
			bools[7] = true
			seven(x)
		else
			seven(x)
		end	
	elseif not bools[8] and bools[1] and bools[2] and bools[3] and bools[4] and bools[5] and bools[6] and bools[7] then
		if x == 1 then
			bools[8] = true
			eight(x)
		else
			eight(x)
		end	
	elseif not bools[9] and bools[1] and bools[2] and bools[3] and bools[4] and bools[5] and bools[6] and bools[7] and bools[8] then
		if x == 1 then
			bools[9] = true
			nine(x)
		else
			nine(x)
		end	
	elseif not bools[10] and bools[1] and bools[2] and bools[3] and bools[4] and bools[5] and bools[6] and bools[7] and bools[8] and bools[9] then
		if x == 1 then
			bools[10] = true
			ten(x)
		else
			ten(x)
		end	
	elseif not bools[11] and bools[1] and bools[2] and bools[3] and bools[4] and bools[5] and bools[6] and bools[7] and bools[8] and bools[9] and bools[10] then
		if x == 1 then
			bools[11] = true
			eleven(x)
		else
			eleven(x)
		end	
	end
end)



