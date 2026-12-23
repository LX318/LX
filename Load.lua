local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")

local function getContainer()
	if typeof(gethui) == "function" then
		local ok, res = pcall(gethui)
		if ok and res then
			return res
		end
	end
	local okCore = pcall(function()
		return CoreGui:GetChildren()
	end)
	if okCore then
		return CoreGui
	end
	local lp = Players.LocalPlayer
	if lp then
		return lp:WaitForChild("PlayerGui")
	end
	return CoreGui
end

local GLYPHS = {
	F = { "11111", "10000", "10000", "11110", "10000", "10000", "10000" },
	o = { "00000", "00000", "01110", "10001", "10001", "10001", "01110" },
	r = { "00000", "00000", "10110", "11001", "10000", "10000", "10000" },
	g = { "00000", "00000", "01111", "10001", "10001", "01111", "00001", "01110" },
	e = { "00000", "00000", "01110", "10001", "11111", "10000", "01110" },
	t = { "00100", "00100", "11111", "00100", "00100", "00101", "00010" },
	["["] = { "111", "100", "100", "100", "100", "100", "111" },
	["]"] = { "111", "001", "001", "001", "001", "001", "111" },
	c = { "000", "011", "100", "100", "100", "011", "000" },
	l = { "110", "010", "010", "010", "010", "010", "111" },
	i = { "010", "000", "010", "010", "010", "010", "111" },
	k = { "101", "101", "110", "100", "110", "101", "101" },
}

local WORD = { "F", "o", "r", "g", "e", "t" }
local CLICK_WORD = { "[", "c", "l", "i", "c", "k", "]" }
local COLS, ROWS = 112, 64

local container = getContainer()
local old = container:FindFirstChild("ForgetSandLoader_V9")
if old then
	old:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "ForgetSandLoader_V9"
gui.ResetOnSpawn = false
gui.DisplayOrder = 2147483647
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.IgnoreGuiInset = true
pcall(function()
	gui.ScreenInsets = Enum.ScreenInsets.None
	gui.ClipToDeviceSafeArea = false
end)
gui.Parent = container

local root = Instance.new("Frame")
root.Size = UDim2.fromScale(1, 1)
root.BackgroundTransparency = 1
root.BorderSizePixel = 0
root.ClipsDescendants = true
root.ZIndex = 1
root.Parent = gui

local curtainHolder = Instance.new("Frame")
curtainHolder.Name = "SandCurtain"
curtainHolder.Size = UDim2.fromScale(1, 1)
curtainHolder.BackgroundTransparency = 1
curtainHolder.BorderSizePixel = 0
curtainHolder.ZIndex = 10
curtainHolder.Parent = root

local CURTAIN_COLS = 96
local curtainCols = {}
local rng = Random.new()

for i = 1, CURTAIN_COLS do
	local colW = 1 / CURTAIN_COLS
	local shade = rng:NextInteger(241, 249)
	local col = Instance.new("Frame")
	col.Name = "Col_" .. i
	col.Size = UDim2.fromScale(colW + 0.002, 1.08)
	col.Position = UDim2.fromScale((i - 1) * colW, 0)
	col.BackgroundColor3 = Color3.fromRGB(shade, shade - 1, shade + 1)
	col.BorderSizePixel = 0
	col.ZIndex = 10
	col.Parent = curtainHolder

	local lip = Instance.new("Frame")
	lip.Size = UDim2.fromScale(1, 0.032)
	lip.Position = UDim2.fromScale(0, 0.968)
	lip.BackgroundColor3 = Color3.fromRGB(rng:NextInteger(55, 115), rng:NextInteger(55, 115), rng:NextInteger(60, 120))
	lip.BackgroundTransparency = rng:NextNumber(0.35, 0.72)
	lip.BorderSizePixel = 0
	lip.ZIndex = 11
	lip.Parent = col

	table.insert(curtainCols, {
		frame = col,
		index = i,
		delay = ((i - 1) % 8) * 0.025 + rng:NextNumber(0, 0.14),
		duration = rng:NextNumber(0.46, 0.78),
	})
end

local vignette = Instance.new("Frame")
vignette.Size = UDim2.fromScale(1, 1)
vignette.BackgroundColor3 = Color3.fromRGB(215, 220, 228)
vignette.BackgroundTransparency = 0.72
vignette.BorderSizePixel = 0
vignette.ZIndex = 20
vignette.Parent = root

local vigGrad = Instance.new("UIGradient")
vigGrad.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.35),
	NumberSequenceKeypoint.new(0.5, 1),
	NumberSequenceKeypoint.new(1, 0.35),
})
vigGrad.Parent = vignette

local board = Instance.new("Frame")
board.AnchorPoint = Vector2.new(0.5, 0.5)
board.Position = UDim2.fromScale(0.5, 0.44)
board.Size = UDim2.fromScale(0.94, 0.70)
board.BackgroundTransparency = 1
board.ZIndex = 40
board.Parent = root

local ratio = Instance.new("UIAspectRatioConstraint")
ratio.AspectRatio = COLS / ROWS
ratio.DominantAxis = Enum.DominantAxis.Width
ratio.Parent = board

local clickBoard = Instance.new("Frame")
clickBoard.Name = "ClickSandBoard"
clickBoard.AnchorPoint = Vector2.new(0.5, 0.5)
clickBoard.Position = UDim2.fromScale(0.5, 0.85)
clickBoard.Size = UDim2.fromScale(0.32, 0.11)
clickBoard.BackgroundTransparency = 1
clickBoard.ZIndex = 80
clickBoard.Parent = root

local clickRatio = Instance.new("UIAspectRatioConstraint")
clickRatio.AspectRatio = 4.2
clickRatio.DominantAxis = Enum.DominantAxis.Height
clickRatio.Parent = clickBoard

local clickHitbox = Instance.new("TextButton")
clickHitbox.Name = "ClickHitbox"
clickHitbox.Size = UDim2.fromScale(1, 1)
clickHitbox.BackgroundTransparency = 1
clickHitbox.Text = ""
clickHitbox.AutoButtonColor = false
clickHitbox.ZIndex = 120
clickHitbox.Active = false
clickHitbox.Parent = clickBoard

local targets = {}
local glyphW, gap = 5, 1
local totalWordW = #WORD * glyphW + (#WORD - 1) * gap
local scaleFactor = 2
local startX = math.floor((COLS - totalWordW * scaleFactor) * 0.5)
local startY = math.floor((ROWS - 8 * scaleFactor) * 0.5)

for gi, ch in ipairs(WORD) do
	local g = GLYPHS[ch]
	for r = 1, #g do
		local line = g[r]
		for c = 1, #line do
			if line:sub(c, c) == "1" then
				local isPureBlack = rng:NextNumber() > 0.14
				local shade = isPureBlack and rng:NextInteger(6, 28) or rng:NextInteger(72, 118)
				for dy = 0, scaleFactor - 1 do
					for dx = 0, scaleFactor - 1 do
						local tx = startX + ((gi - 1) * (glyphW + gap) + (c - 1)) * scaleFactor + dx
						local ty = startY + (r - 1) * scaleFactor + dy
						table.insert(targets, {
							x = tx,
							y = ty,
							letter = gi,
							color = Color3.fromRGB(shade, shade, shade),
						})
					end
				end
			end
		end
	end
end

local MAX_GRAINS = 1150
local grains = {}
local cellW = 1 / COLS
local cellH = 1 / ROWS

local spouts = {
	math.floor(COLS * 0.22),
	math.floor(COLS * 0.50),
	math.floor(COLS * 0.78),
}

for i = 1, MAX_GRAINS do
	local roll = rng:NextNumber()
	local v = roll < 0.52 and rng:NextInteger(24, 72)
		or (roll < 0.84 and rng:NextInteger(95, 155) or rng:NextInteger(185, 222))

	local f = Instance.new("Frame")
	f.Size = UDim2.fromScale(cellW * 1.08, cellH * 1.08)
	f.BorderSizePixel = 0
	f.BackgroundColor3 = Color3.fromRGB(v, v, v)
	f.ZIndex = 45
	f.Parent = board

	local spout = spouts[(i % #spouts) + 1]
	local x = math.clamp(spout + rng:NextInteger(-14, 14), 1, COLS)
	local y = -rng:NextInteger(2, 36)
	f.Position = UDim2.fromScale((x - 1) * cellW, (y - 1) * cellH)

	grains[i] = {
		frame = f,
		x = x,
		y = y,
		vy = rng:NextNumber(1.2, 2.4),
		locked = false,
		target = nil,
		waveSeed = rng:NextNumber(0, math.pi * 2),
		dropDelay = (i % 6) * 0.08 + rng:NextNumber(0, 0.16),
	}
end

for i = #targets, 2, -1 do
	local j = rng:NextInteger(1, i)
	targets[i], targets[j] = targets[j], targets[i]
end

local targetGrainCount = math.min(#targets, MAX_GRAINS - 180)
for i = 1, targetGrainCount do
	grains[i].target = targets[i]
	grains[i].frame.ZIndex = 55
end

local clickCols, clickRows = 27, 7
local cCellW = 1 / clickCols
local cCellH = 1 / clickRows
local clickGrains = {}

local cCursor = 0
for gi, ch in ipairs(CLICK_WORD) do
	local g = GLYPHS[ch]
	local gw = #g[1]
	for r = 1, #g do
		local line = g[r]
		for c = 1, #line do
			if line:sub(c, c) == "1" then
				local shade = (rng:NextNumber() > 0.18) and rng:NextInteger(8, 34) or rng:NextInteger(85, 130)
				local tx = cCursor + (c - 1)
				local ty = r - 1

				local p = Instance.new("Frame")
				p.Size = UDim2.fromScale(cCellW * 0.96, cCellH * 0.96)
				p.BorderSizePixel = 0
				p.BackgroundColor3 = Color3.fromRGB(shade, shade, shade)
				p.BackgroundTransparency = 1
				p.Position = UDim2.fromScale(
					math.clamp(tx + rng:NextInteger(-8, 8), 0, clickCols - 1) * cCellW,
					(ty - rng:NextInteger(6, 16)) * cCellH
				)
				p.ZIndex = 90
				p.Parent = clickBoard

				table.insert(clickGrains, {
					frame = p,
					tx = tx * cCellW,
					ty = ty * cCellH,
					baseShade = shade,
					order = gi,
				})
			end
		end
	end
	cCursor += gw + 1
end

local occupied = {}
local function keyOf(x, y)
	return (y + 256) * 512 + x
end

local elapsed = 0
local phase = "pour"
local gatherStart = 0
local clicked = false
local promptShown = false
local shimmerConn
local conn
local topGuardRunning = true

local function enforceTopMost()
	if not gui or not gui.Parent then
		return
	end
	pcall(function()
		gui.Enabled = true
		gui.DisplayOrder = 2147483647
		if gui.Parent ~= container then
			gui.Parent = container
		end
		local parent = gui.Parent
		if parent then
			for _, sibling in ipairs(parent:GetChildren()) do
				if sibling ~= gui and sibling:IsA("ScreenGui") and sibling.DisplayOrder >= 2147483647 then
					sibling.DisplayOrder = 2147483646
				end
			end
		end
	end)
end

enforceTopMost()

local parentConn = gui:GetPropertyChangedSignal("Parent"):Connect(function()
	if topGuardRunning and gui and gui.Parent ~= container then
		task.defer(enforceTopMost)
	end
end)

task.spawn(function()
	while topGuardRunning and gui and gui.Parent do
		task.wait(0.35)
		if not topGuardRunning then
			break
		end
		enforceTopMost()
	end
end)

local function animateClickSand()
	for _, cg in ipairs(clickGrains) do
		if cg.frame and cg.frame.Parent then
			local delayT = (cg.order - 1) * 0.045 + rng:NextNumber(0, 0.12)
			task.delay(delayT, function()
				if not cg.frame or not cg.frame.Parent or phase == "exiting" then
					return
				end
				cg.frame.BackgroundTransparency = 0
				local tw = TweenService:Create(
					cg.frame,
					TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
					{ Position = UDim2.fromScale(cg.tx, cg.ty) }
				)
				tw:Play()
			end)
		end
	end

	task.delay(0.65, function()
		if phase ~= "waiting_click" then
			return
		end
		clickHitbox.Active = true
		shimmerConn = RunService.Heartbeat:Connect(function(dt)
			if phase ~= "waiting_click" then
				return
			end
			if rng:NextNumber() < dt * 18 then
				local pick = clickGrains[rng:NextInteger(1, #clickGrains)]
				if pick and pick.frame and pick.frame.Parent then
					local delta = rng:NextInteger(-18, 22)
					local v = math.clamp(pick.baseShade + delta, 4, 150)
					pick.frame.BackgroundColor3 = Color3.fromRGB(v, v, v)
				end
			end
		end)
	end)
end

local function showClickPrompt()
	if promptShown then
		return
	end
	promptShown = true
	phase = "waiting_click"
	enforceTopMost()
	animateClickSand()
end

local function snapRemainingAndPrompt()
	for i = 1, MAX_GRAINS do
		local g = grains[i]
		if g.frame and g.frame.Parent then
			if g.target then
				g.x, g.y = g.target.x, g.target.y
				g.locked = true
				g.frame.BackgroundColor3 = g.target.color
				TweenService:Create(g.frame, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
					Position = UDim2.fromScale((g.x - 1) * cellW, (g.y - 1) * cellH),
				}):Play()
			else
				local dirX = (g.x >= COLS * 0.5) and 0.14 or -0.14
				TweenService:Create(g.frame, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Position = g.frame.Position + UDim2.fromScale(dirX, 0.08),
					BackgroundTransparency = 1,
				}):Play()
			end
		end
	end
	showClickPrompt()
end

local function triggerExit()
	if clicked then
		return
	end
	clicked = true
	phase = "exiting"
	topGuardRunning = false
	clickHitbox.Active = false

	if parentConn then
		parentConn:Disconnect()
		parentConn = nil
	end
	if conn then
		conn:Disconnect()
		conn = nil
	end
	if shimmerConn then
		shimmerConn:Disconnect()
		shimmerConn = nil
	end

	for _, cg in ipairs(clickGrains) do
		if cg.frame and cg.frame.Parent then
			TweenService:Create(cg.frame, TweenInfo.new(0.38, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
				Position = cg.frame.Position + UDim2.fromScale(rng:NextNumber(-0.14, 0.14), rng:NextNumber(0.55, 1.15)),
				BackgroundTransparency = 1,
			}):Play()
		end
	end

	for _, g in ipairs(grains) do
		if g.frame and g.frame.Parent then
			local fallDelay = rng:NextNumber(0, 0.24)
			task.delay(fallDelay, function()
				if g.frame and g.frame.Parent then
					TweenService:Create(g.frame, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
						Position = UDim2.fromScale(g.frame.Position.X.Scale + rng:NextNumber(-0.05, 0.05), 1.25),
						BackgroundTransparency = 1,
					}):Play()
				end
			end)
		end
	end

	TweenService:Create(vignette, TweenInfo.new(0.28), { BackgroundTransparency = 1 }):Play()

	local maxFinish = 0
	for _, colItem in ipairs(curtainCols) do
		local totalT = colItem.delay + colItem.duration
		if totalT > maxFinish then
			maxFinish = totalT
		end
		task.delay(colItem.delay, function()
			if colItem.frame and colItem.frame.Parent then
				local tw = TweenService:Create(
					colItem.frame,
					TweenInfo.new(colItem.duration, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ Position = UDim2.fromScale(colItem.frame.Position.X.Scale, 1.16) }
				)
				tw:Play()
			end
		end)
	end

	task.wait(maxFinish + 0.12)
	if gui and gui.Parent then
		gui:Destroy()
	end
end

clickHitbox.MouseButton1Click:Connect(triggerExit)

conn = RunService.RenderStepped:Connect(function(dt)
	if phase == "exiting" or phase == "waiting_click" then
		return
	end

	local ok, err = pcall(function()
		elapsed += dt
		dt = math.min(dt, 0.05)

		if phase == "pour" and elapsed >= 1.35 then
			phase = "gather"
			gatherStart = elapsed
		end

		table.clear(occupied)
		local lockedCount = 0
		for i = 1, MAX_GRAINS do
			local g = grains[i]
			if g.locked then
				occupied[keyOf(math.floor(g.x + 0.5), math.floor(g.y + 0.5))] = true
				lockedCount += 1
			end
		end

		for i = 1, MAX_GRAINS do
			local g = grains[i]
			if not g.locked and elapsed >= g.dropDelay then
				if phase == "pour" then
					g.vy = math.min(g.vy + dt * 7.2, 3.6)
					local ny = math.floor(g.y + g.vy)
					local nx = math.floor(g.x + 0.5)

					if ny < 1 then
						g.y += g.vy
					elseif ny <= ROWS then
						local dir = (math.sin(elapsed * 3 + g.waveSeed) > 0) and 1 or -1
						local tries = {
							{ nx, ny },
							{ nx + dir, ny },
							{ nx - dir, ny },
						}
						local moved = false
						for _, t in ipairs(tries) do
							local tx, ty = t[1], t[2]
							if tx >= 1 and tx <= COLS and not occupied[keyOf(tx, ty)] then
								g.x, g.y = tx, ty
								occupied[keyOf(tx, ty)] = true
								moved = true
								break
							end
						end
						if not moved then
							local slide = (rng:NextNumber() < 0.5) and -1 or 1
							g.x = math.clamp(g.x + slide * 0.5, 1, COLS)
						end
					end
				elseif phase == "gather" then
					if g.target then
						local letterUnlock = (g.target.letter - 1) * 0.09
						local localT = elapsed - gatherStart - letterUnlock
						if localT >= 0 then
							local dx = g.target.x - g.x
							local dy = g.target.y - g.y
							local dist = math.sqrt(dx * dx + dy * dy)

							if dist < 24 then
								g.frame.BackgroundColor3 = g.target.color
							end

							if dist <= 1.4 or localT >= 1.25 then
								g.x, g.y = g.target.x, g.target.y
								g.locked = true
								g.frame.BackgroundColor3 = g.target.color
								lockedCount += 1
							else
								local wave = math.sin(elapsed * 10 + g.waveSeed) * math.clamp(dist * 0.06, 0, 1.8)
								local alpha = math.clamp(dt * 9.5 + localT * 0.14, 0.14, 0.55)
								g.x += dx * alpha + wave * dt * 2.0
								g.y += dy * alpha
							end
						end
					else
						local side = (g.x >= COLS * 0.5) and 1 or -1
						g.x += side * dt * 65
						g.y += dt * 16
						g.frame.BackgroundTransparency = math.min(1, g.frame.BackgroundTransparency + dt * 1.6)
					end
				end

				g.frame.Position = UDim2.fromScale((g.x - 1) * cellW, (g.y - 1) * cellH)
			end
		end

		if phase == "gather" and (lockedCount >= targetGrainCount * 0.85 or (elapsed - gatherStart) >= 2.2) then
			if conn then
				conn:Disconnect()
				conn = nil
			end
			snapRemainingAndPrompt()
		end
	end)

	if not ok then
		warn("[ForgetSandLoader_V9]", err)
		if conn then
			conn:Disconnect()
			conn = nil
		end
		snapRemainingAndPrompt()
	end
end)
