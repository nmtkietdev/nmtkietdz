local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local TARGET_URL = "https://raw.githubusercontent.com/nmtkietdev/nmtkietdz/refs/heads/main/AD.lua"

if playerGui:FindFirstChild("red_one_loader") then
	return
end

local gui = Instance.new("ScreenGui")
gui.Name = "red_one_loader"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local bg = Instance.new("Frame")
bg.Size = UDim2.fromScale(1, 1)
bg.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
bg.BackgroundTransparency = 1
bg.BorderSizePixel = 0
bg.Parent = gui

local box = Instance.new("Frame")
box.Size = UDim2.fromOffset(370, 190)
box.Position = UDim2.fromScale(0.5, 0.53)
box.AnchorPoint = Vector2.new(0.5, 0.5)
box.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
box.BackgroundTransparency = 1
box.BorderSizePixel = 0
box.Parent = bg
Instance.new("UICorner", box).CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(60, 60, 60)
stroke.Thickness = 1
stroke.Transparency = 1
stroke.Parent = box

local brand = Instance.new("TextLabel")
brand.Size = UDim2.new(1, -28, 0, 20)
brand.Position = UDim2.fromOffset(14, 12)
brand.BackgroundTransparency = 1
brand.Font = Enum.Font.GothamBlack
brand.TextSize = 14
brand.TextColor3 = Color3.fromRGB(230, 230, 230)
brand.TextTransparency = 1
brand.TextXAlignment = Enum.TextXAlignment.Left
brand.Text = "RED ONE"
brand.Parent = box

local credit = Instance.new("TextLabel")
credit.Size = UDim2.new(0, 120, 0, 20)
credit.Position = UDim2.new(1, -134, 0, 12)
credit.BackgroundTransparency = 1
credit.Font = Enum.Font.GothamMedium
credit.TextSize = 12
credit.TextColor3 = Color3.fromRGB(130, 130, 130)
credit.TextTransparency = 1
credit.TextXAlignment = Enum.TextXAlignment.Right
credit.Text = "By nmtkiet"
credit.Parent = box

local question = Instance.new("TextLabel")
question.Size = UDim2.new(1, -28, 0, 44)
question.Position = UDim2.fromOffset(14, 38)
question.BackgroundTransparency = 1
question.Font = Enum.Font.GothamBold
question.TextSize = 20
question.TextColor3 = Color3.fromRGB(235, 235, 235)
question.TextTransparency = 1
question.TextWrapped = true
question.Text = "Kiệt có bá khí không?"
question.Parent = box

local btnRow = Instance.new("Frame")
btnRow.Size = UDim2.new(1, -28, 0, 74)
btnRow.Position = UDim2.new(0, 14, 1, -90)
btnRow.BackgroundTransparency = 1
btnRow.Parent = box

local yesBtn = Instance.new("TextButton")
yesBtn.Size = UDim2.fromOffset(120, 44)
yesBtn.Position = UDim2.new(0.27, 0, 0.5, 0)
yesBtn.AnchorPoint = Vector2.new(0.5, 0.5)
yesBtn.BackgroundColor3 = Color3.fromRGB(36, 36, 36)
yesBtn.BackgroundTransparency = 1
yesBtn.BorderSizePixel = 0
yesBtn.Font = Enum.Font.GothamBold
yesBtn.TextSize = 18
yesBtn.TextColor3 = Color3.fromRGB(240, 240, 240)
yesBtn.TextTransparency = 1
yesBtn.Text = "Có"
yesBtn.AutoButtonColor = false
yesBtn.Parent = btnRow
Instance.new("UICorner", yesBtn).CornerRadius = UDim.new(0, 10)

local yesStroke = Instance.new("UIStroke")
yesStroke.Color = Color3.fromRGB(140, 140, 140)
yesStroke.Thickness = 1
yesStroke.Transparency = 1
yesStroke.Parent = yesBtn

local noBtn = Instance.new("TextButton")
noBtn.Size = UDim2.fromOffset(120, 44)
noBtn.Position = UDim2.new(0.73, 0, 0.5, 0)
noBtn.AnchorPoint = Vector2.new(0.5, 0.5)
noBtn.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
noBtn.BackgroundTransparency = 1
noBtn.BorderSizePixel = 0
noBtn.Font = Enum.Font.GothamBold
noBtn.TextSize = 18
noBtn.TextColor3 = Color3.fromRGB(170, 170, 170)
noBtn.TextTransparency = 1
noBtn.Text = "Không"
noBtn.AutoButtonColor = false
noBtn.Parent = btnRow
Instance.new("UICorner", noBtn).CornerRadius = UDim.new(0, 10)

local noStroke = Instance.new("UIStroke")
noStroke.Color = Color3.fromRGB(70, 70, 70)
noStroke.Thickness = 1
noStroke.Transparency = 1
noStroke.Parent = noBtn

local loaderArea = Instance.new("Frame")
loaderArea.Size = UDim2.new(1, -28, 0, 66)
loaderArea.Position = UDim2.new(0, 14, 1, -82)
loaderArea.BackgroundTransparency = 1
loaderArea.Visible = false
loaderArea.Parent = box

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -70, 0, 24)
title.Position = UDim2.fromOffset(0, 4)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.TextColor3 = Color3.fromRGB(210, 210, 210)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Text = "Đang Tải Giao Diện"
title.Parent = loaderArea

local percentLabel = Instance.new("TextLabel")
percentLabel.Size = UDim2.new(0, 60, 0, 24)
percentLabel.Position = UDim2.new(1, -60, 0, 4)
percentLabel.BackgroundTransparency = 1
percentLabel.Font = Enum.Font.GothamBold
percentLabel.TextSize = 15
percentLabel.TextColor3 = Color3.fromRGB(190, 190, 190)
percentLabel.TextXAlignment = Enum.TextXAlignment.Right
percentLabel.Text = "0%"
percentLabel.Parent = loaderArea

local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(1, 0, 0, 12)
barBg.Position = UDim2.new(0, 0, 1, -14)
barBg.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
barBg.BorderSizePixel = 0
barBg.Parent = loaderArea
Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(160, 160, 160)
barFill.BorderSizePixel = 0
barFill.Parent = barBg
Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)

local noClicks = 0
local accepted = false

local function startLoader()
	if accepted then
		return
	end
	accepted = true

	btnRow.Visible = false
	question.Text = "Chuẩn bị mở giao diện..."
	question.TextSize = 17
	loaderArea.Visible = true

	local currentPct = 0
	local capPct = 65
	local stopMeter = false

	local function setProgress(target, duration)
		target = math.clamp(target, currentPct, 100)
		duration = duration or 0.25

		local tween = TweenService:Create(
			barFill,
			TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{ Size = UDim2.new(target / 100, 0, 1, 0) }
		)
		tween:Play()

		local startPct = currentPct
		local elapsed = 0
		while elapsed < duration do
			elapsed += task.wait(0.03)
			local alpha = math.clamp(elapsed / duration, 0, 1)
			local shown = math.floor(startPct + (target - startPct) * alpha)
			percentLabel.Text = shown .. "%"
		end
		currentPct = target
		percentLabel.Text = currentPct .. "%"
	end

	task.spawn(function()
		while not stopMeter do
			if currentPct < capPct then
				currentPct += 1
				percentLabel.Text = currentPct .. "%"
				barFill.Size = UDim2.new(currentPct / 100, 0, 1, 0)
			end
			task.wait(0.08)
		end
	end)

	local source
	local okHttp = pcall(function()
		source = game:HttpGet(TARGET_URL)
	end)

	if not okHttp or type(source) ~= "string" or #source == 0 then
		stopMeter = true
		title.Text = "Tải Thất Bại"
		task.wait(0.8)
		gui:Destroy()
		return
	end

	capPct = 88
	setProgress(72, 0.25)

	local fn
	local okCompile = pcall(function()
		fn = loadstring(source)
	end)

	if not okCompile or type(fn) ~= "function" then
		stopMeter = true
		title.Text = "Lỗi Biên Dịch"
		task.wait(0.8)
		gui:Destroy()
		return
	end

	stopMeter = true
	setProgress(100, 0.3)
	task.wait(0.2)

	local fadeOutInfo = TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	local fadeOutLast = TweenService:Create(bg, fadeOutInfo, { BackgroundTransparency = 1 })
	TweenService:Create(box, fadeOutInfo, {
		BackgroundTransparency = 1,
		Position = UDim2.fromScale(0.5, 0.47),
	}):Play()
	TweenService:Create(stroke, fadeOutInfo, { Transparency = 1 }):Play()
	TweenService:Create(brand, fadeOutInfo, { TextTransparency = 1 }):Play()
	TweenService:Create(credit, fadeOutInfo, { TextTransparency = 1 }):Play()
	TweenService:Create(question, fadeOutInfo, { TextTransparency = 1 }):Play()
	TweenService:Create(title, fadeOutInfo, { TextTransparency = 1 }):Play()
	TweenService:Create(percentLabel, fadeOutInfo, { TextTransparency = 1 }):Play()
	TweenService:Create(barBg, fadeOutInfo, { BackgroundTransparency = 1 }):Play()
	TweenService:Create(barFill, fadeOutInfo, { BackgroundTransparency = 1 }):Play()

	fadeOutLast:Play()
	fadeOutLast.Completed:Wait()

	gui:Destroy()
	pcall(fn)
end

noBtn.MouseButton1Click:Connect(function()
	if accepted then
		return
	end
	noClicks += 1

	local anim = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

	if noClicks >= 6 then
		noBtn.Active = false
		local hideTween = TweenService:Create(noBtn, anim, {
			BackgroundTransparency = 1,
			TextTransparency = 1,
			Size = UDim2.fromOffset(0, 0),
		})
		TweenService:Create(noStroke, anim, { Transparency = 1 }):Play()
		hideTween:Play()
		hideTween.Completed:Once(function()
			if not accepted then
				noBtn.Visible = false
			end
		end)

		TweenService:Create(yesBtn, anim, {
			TextSize = 36,
			Size = UDim2.fromOffset(330, 66),
			Position = UDim2.new(0.5, 0, 0.5, 0),
		}):Play()
		return
	end

	local noSize = math.max(8, 18 - noClicks * 2.5)
	local noWidth = math.max(44, 120 - noClicks * 14)
	local noHeight = math.max(24, 44 - noClicks * 4)

	local yesSize = math.min(34, 18 + noClicks * 3)
	local yesWidth = math.min(250, 120 + noClicks * 22)
	local yesHeight = math.min(64, 44 + noClicks * 4)

	TweenService:Create(noBtn, anim, {
		TextSize = noSize,
		Size = UDim2.fromOffset(noWidth, noHeight),
		Position = UDim2.new(math.min(0.9, 0.73 + noClicks * 0.025), 0, 0.5, 0),
	}):Play()

	TweenService:Create(yesBtn, anim, {
		TextSize = yesSize,
		Size = UDim2.fromOffset(yesWidth, yesHeight),
		Position = UDim2.new(math.max(0.36, 0.27 + math.min(noClicks, 3) * 0.03), 0, 0.5, 0),
	}):Play()
end)

yesBtn.MouseButton1Click:Connect(startLoader)

task.spawn(function()
	local fadeInInfo = TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	local fadeInLast = TweenService:Create(bg, fadeInInfo, { BackgroundTransparency = 0 })
	TweenService:Create(box, fadeInInfo, {
		BackgroundTransparency = 0,
		Position = UDim2.fromScale(0.5, 0.5),
	}):Play()
	TweenService:Create(stroke, fadeInInfo, { Transparency = 0 }):Play()
	TweenService:Create(brand, fadeInInfo, { TextTransparency = 0 }):Play()
	TweenService:Create(credit, fadeInInfo, { TextTransparency = 0 }):Play()
	TweenService:Create(question, fadeInInfo, { TextTransparency = 0 }):Play()
	TweenService:Create(yesBtn, fadeInInfo, { BackgroundTransparency = 0, TextTransparency = 0 }):Play()
	TweenService:Create(yesStroke, fadeInInfo, { Transparency = 0 }):Play()
	TweenService:Create(noBtn, fadeInInfo, { BackgroundTransparency = 0, TextTransparency = 0 }):Play()
	TweenService:Create(noStroke, fadeInInfo, { Transparency = 0 }):Play()
	fadeInLast:Play()
	fadeInLast.Completed:Wait()
end)
