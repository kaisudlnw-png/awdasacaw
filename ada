-- -- Grow a Garden 2 - Sheckles Changer GUI (Futuristic Hologram Edition)
-- Paste this into your executor

local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "ShecklesGUI_FutureTech"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

-- ───────────────────────────────────────────
-- FUTURISTIC COLOR PALETTE
-- ───────────────────────────────────────────
local COL_MAIN_BG   = Color3.fromRGB(10, 14, 22)        -- Deep Space Void
local COL_CONTAINER = Color3.fromRGB(16, 24, 38)       -- Hologram Dark Blue
local COL_CYAN      = Color3.fromRGB(0, 240, 255)      -- Cyber Cyan Glow
local COL_PURPLE    = Color3.fromRGB(180, 0, 255)      -- Neon Laser Purple
local COL_WHITE     = Color3.fromRGB(240, 250, 255)    -- Pure Data White
local COL_TEXT_MUTED= Color3.fromRGB(110, 135, 160)    -- Terminal Gray
local COL_ALERT     = Color3.fromRGB(255, 40, 90)      -- Overheat Red

-- ───────────────────────────────────────────
-- HELPERS
-- ───────────────────────────────────────────
local function addCorner(parent, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius or 8)
	c.Parent = parent
	return c
end

local function addStroke(parent, color, thickness, mode)
	local s = Instance.new("UIStroke")
	s.Color = color or COL_CYAN
	s.Thickness = thickness or 1
	s.ApplyStrokeMode = mode or Enum.ApplyStrokeMode.Border
	s.Parent = parent
	return s
end

-- ───────────────────────────────────────────
-- MAIN FRAME (Futuristic Terminal)
-- ───────────────────────────────────────────
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 310, 0, 220)
frame.Position = UDim2.new(0.5, -155, 0.5, -110)
frame.BackgroundColor3 = COL_MAIN_BG
frame.BackgroundTransparency = 0.05 -- ปรับให้ดูเป็นโฮโลแกรมกระจกบางๆ
frame.BorderSizePixel = 0
frame.Active = true
frame.Parent = gui
addCorner(frame, 14)
local frameStroke = addStroke(frame, COL_CYAN, 1.5)

-- Top Laser Line
local accent = Instance.new("Frame")
accent.Size = UDim2.new(1, -32, 0, 2)
accent.Position = UDim2.new(0, 16, 0, 0)
accent.BackgroundColor3 = COL_PURPLE
accent.BorderSizePixel = 0
accent.Parent = frame
addCorner(accent, 2)

-- Smooth Dragging System
local dragging, dragInput, dragStart, startPos
frame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = frame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then dragging = false end
		end)
	end
end)
frame.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - dragStart
		frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

-- ───────────────────────────────────────────
-- TERMINAL HEADER
-- ───────────────────────────────────────────
local icon = Instance.new("TextLabel")
icon.Size = UDim2.new(0, 28, 0, 28)
icon.Position = UDim2.new(0, 16, 0, 16)
icon.BackgroundTransparency = 1
icon.Text = "🪐"
icon.TextSize = 18
icon.Font = Enum.Font.GothamBold
icon.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -90, 0, 16)
title.Position = UDim2.new(0, 48, 0, 15)
title.BackgroundTransparency = 1
title.Text = "SHECKLES MATRIX v4.0"
title.TextColor3 = COL_WHITE
title.TextSize = 13
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = frame

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -90, 0, 12)
subtitle.Position = UDim2.new(0, 48, 0, 31)
subtitle.BackgroundTransparency = 1
subtitle.Text = "GROW A GARDEN 2 // QUANTUM INJECTOR"
subtitle.TextColor3 = COL_TEXT_MUTED
subtitle.TextSize = 8
subtitle.Font = Enum.Font.GothamBold
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = frame

-- ───────────────────────────────────────────
-- CLOSE BUTTON (Cyber Square)
-- ───────────────────────────────────────────
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 24, 0, 24)
closeBtn.Position = UDim2.new(1, -40, 0, 16)
closeBtn.BackgroundColor3 = Color3.fromRGB(24, 12, 18)
closeBtn.Text = "✕"
closeBtn.TextColor3 = COL_ALERT
closeBtn.TextSize = 11
closeBtn.Font = Enum.Font.GothamBold
closeBtn.BorderSizePixel = 0
closeBtn.Parent = frame
addCorner(closeBtn, 4) -- เหลี่ยมขึ้นแบบ Sci-fi
local closeStroke = addStroke(closeBtn, Color3.fromRGB(60, 20, 30), 1)

closeBtn.MouseEnter:Connect(function()
	TweenService:Create(closeBtn, TweenInfo.new(0.2), {BackgroundColor3 = COL_ALERT, TextColor3 = COL_WHITE}):Play()
end)
closeBtn.MouseLeave:Connect(function()
	TweenService:Create(closeBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(24, 12, 18), TextColor3 = COL_ALERT}):Play()
end)

-- ───────────────────────────────────────────
-- HOLO INPUT CONTAINER
-- ───────────────────────────────────────────
local inputField = Instance.new("Frame")
inputField.Size = UDim2.new(1, -32, 0, 42)
inputField.Position = UDim2.new(0, 16, 0, 62)
inputField.BackgroundColor3 = COL_CONTAINER
inputField.BorderSizePixel = 0
inputField.Parent = frame
addCorner(inputField, 6)
local fieldStroke = addStroke(inputField, Color3.fromRGB(30, 50, 75), 1)

local inputLabel = Instance.new("TextLabel")
inputLabel.Size = UDim2.new(0, 70, 0, 12)
inputLabel.Position = UDim2.new(0, 12, 0, -6)
inputLabel.BackgroundColor3 = COL_MAIN_BG
inputLabel.Text = "[ ENTER DATA ]"
inputLabel.TextColor3 = COL_CYAN
inputLabel.TextSize = 8
inputLabel.Font = Enum.Font.GothamBold
inputLabel.Parent = inputField

local textbox = Instance.new("TextBox")
textbox.Size = UDim2.new(1, -20, 1, 0)
textbox.Position = UDim2.new(0, 10, 0, 0)
textbox.BackgroundTransparency = 1
textbox.PlaceholderText = ">> VALUE_REQ..."
textbox.PlaceholderColor3 = Color3.fromRGB(45, 65, 85)
textbox.Text = ""
textbox.TextColor3 = COL_CYAN
textbox.TextSize = 13
textbox.Font = Enum.Font.Code
textbox.ClearTextOnFocus = false
textbox.Parent = inputField

textbox.Focused:Connect(function()
	TweenService:Create(fieldStroke, TweenInfo.new(0.2), {Color = COL_PURPLE, Thickness = 1.5}):Play()
end)
textbox.FocusLost:Connect(function()
	TweenService:Create(fieldStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(30, 50, 75), Thickness = 1}):Play()
end)

-- ───────────────────────────────────────────
-- FUTURISTIC BUTTON (Neon Override)
-- ───────────────────────────────────────────
local button = Instance.new("TextButton")
button.Size = UDim2.new(1, -32, 0, 44)
button.Position = UDim2.new(0, 16, 0, 116)
button.BackgroundColor3 = COL_CONTAINER
button.Text = "" 
button.BorderSizePixel = 0
button.Parent = frame
addCorner(button, 6)
local buttonStroke = addStroke(button, COL_CYAN, 1.5)

local btnText1 = Instance.new("TextLabel")
btnText1.Size = UDim2.new(1, 0, 0, 18)
btnText1.Position = UDim2.new(0, 0, 0, 6)
btnText1.BackgroundTransparency = 1
btnText1.Text = "INITIALIZE INJECTION"
btnText1.TextColor3 = COL_WHITE
btnText1.TextSize = 12
btnText1.Font = Enum.Font.GothamBold
btnText1.Parent = button

local btnText2 = Instance.new("TextLabel")
btnText2.Size = UDim2.new(1, 0, 0, 12)
btnText2.Position = UDim2.new(0, 0, 0, 24)
btnText2.BackgroundTransparency = 1
btnText2.Text = "► TRANSLATE DATA TO SHECKLES ◄"
btnText2.TextColor3 = COL_CYAN
btnText2.TextSize = 8
btnText2.Font = Enum.Font.GothamBold
btnText2.Parent = button

button.MouseEnter:Connect(function()
	TweenService:Create(button, TweenInfo.new(0.25), {BackgroundColor3 = Color3.fromRGB(20, 45, 70)}):Play()
	TweenService:Create(buttonStroke, TweenInfo.new(0.25), {Color = COL_PURPLE, Thickness = 2}):Play()
end)
button.MouseLeave:Connect(function()
	TweenService:Create(button, TweenInfo.new(0.25), {BackgroundColor3 = COL_CONTAINER}):Play()
	TweenService:Create(buttonStroke, TweenInfo.new(0.25), {Color = COL_CYAN, Thickness = 1.5}):Play()
end)

-- ───────────────────────────────────────────
-- TERMINAL STATUS & FOOTER
-- ───────────────────────────────────────────
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -32, 0, 22)
status.Position = UDim2.new(0, 16, 0, 168)
status.BackgroundColor3 = Color3.fromRGB(14, 20, 32)
status.Text = ":: STATUS: SYSTEM_ONLINE ::"
status.TextColor3 = COL_TEXT_MUTED
status.TextSize = 9
status.Font = Enum.Font.Code
status.Parent = frame
addCorner(status, 4)
local statusStroke = addStroke(status, Color3.fromRGB(25, 40, 60), 1)

local credit = Instance.new("TextLabel")
credit.Size = UDim2.new(1, -32, 0, 12)
credit.Position = UDim2.new(0, 16, 1, -16)
credit.BackgroundTransparency = 1
credit.Text = "SECURE NETWORK // CORE BY VIRAL HUB // ARCHITECTURE BY R1SE"
credit.TextColor3 = Color3.fromRGB(50, 70, 95)
credit.TextSize = 7
credit.Font = Enum.Font.GothamBold
credit.TextXAlignment = Enum.TextXAlignment.Center
credit.Parent = frame

local function setStatus(msg, isSuccess)
	status.Text = ":: " .. msg .. " ::"
	status.TextColor3 = isSuccess and COL_CYAN or COL_ALERT
	statusStroke.Color = isSuccess and COL_CYAN or COL_ALERT
	status.BackgroundColor3 = isSuccess and Color3.fromRGB(12, 32, 40) or Color3.fromRGB(32, 12, 20)
	
	task.delay(4, function()
		if status.Text == ":: " .. msg .. " ::" then
			status.Text = ":: STATUS: SYSTEM_ONLINE ::"
			status.TextColor3 = COL_TEXT_MUTED
			statusStroke.Color = Color3.fromRGB(25, 40, 60)
			status.BackgroundColor3 = Color3.fromRGB(14, 20, 32)
		end
	end)
end

-- ───────────────────────────────────────────
-- INJECTION LOGIC
-- ───────────────────────────────────────────
local function setSheckles(amount)
	local success = false
	local leaderstats = player:FindFirstChild("leaderstats")
	
	if leaderstats then
		local s = leaderstats:FindFirstChild("Sheckles")
			or leaderstats:FindFirstChild("Money")
			or leaderstats:FindFirstChild("Cash")
		if s then
			s.Value = tonumber(amount) or 0
			success = true
		end
	end

	if not success then
		for _, v in ipairs(player:GetDescendants()) do
			if (v:IsA("IntValue") or v:IsA("NumberValue")) and
				(string.find(v.Name:lower(), "sheckle") or string.find(v.Name:lower(), "money")) then
				v.Value = tonumber(amount) or 0
				success = true
				break
			end
		end
	end

	if success then
		setStatus("SUCCESS: DATA OVERRIDE [" .. amount .. "]", true)
		print("Sheckles injected: " .. amount)
	else
		setStatus("ERROR: LINK_NOT_FOUND", false)
		warn("Could not find data value path.")
	end
end

button.MouseButton1Click:Connect(function()
	local amount = textbox.Text
	if amount and tonumber(amount) then
		setSheckles(amount)
	else
		setStatus("ERROR: INVALID_ARGUMENT", false)
	end
end)

closeBtn.MouseButton1Click:Connect(function()
	gui:Destroy()
end)

-- Futuristic Cyber Breathing Loop (ลูปเปลี่ยนแสงสีโฮโลแกรมสลับฟ้า-ม่วง)
task.spawn(function()
	while task.wait(2) do
		if not gui or not gui.Parent then break end
		TweenService:Create(frameStroke, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Color = COL_PURPLE}):Play()
		task.wait(2)
		TweenService:Create(frameStroke, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Color = COL_CYAN}):Play()
	end
end)

print("✓ Futuristic Hologram Matrix loaded successfully.")
