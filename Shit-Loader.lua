
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local NEW_LOADER_SCRIPT = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/discordfrgood-boop/Project-Eternal/refs/heads/main/Loader.lua"))()'
local NEW_LOADER_DISCORD = "https://discord.com/invite/XTsS4jhEbJ"

-- remove an older copy if it is already on screen
pcall(function()
	local parent = (gethui and gethui()) or game:GetService("CoreGui")
	local old = parent:FindFirstChild("LoaderDiscontinued")
	if old then
		old:Destroy()
	end
end)

local RunService = game:GetService("RunService")

local WHITE = Color3.fromRGB(255, 255, 255)
local BLACK = Color3.fromRGB(0, 0, 0)
local DIM = Color3.fromRGB(140, 140, 140)

local function make(class, props, parent)
	local inst = Instance.new(class)
	for k, v in pairs(props) do
		inst[k] = v
	end
	if parent then
		inst.Parent = parent
	end
	return inst
end

local function tween(inst, props, time, style, dir)
	local t = TweenService:Create(
		inst,
		TweenInfo.new(time or 0.2, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out),
		props
	)
	t:Play()
	return t
end

local gui = make("ScreenGui", {
	Name = "LoaderDiscontinued",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 1001,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
pcall(function()
	if syn and syn.protect_gui then
		syn.protect_gui(gui)
	elseif protect_gui then
		protect_gui(gui)
	end
end)
local parented = pcall(function()
	gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
end)
if not parented or not gui.Parent then
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

-- soft dim behind everything
local dim = make("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = BLACK,
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
}, gui)
tween(dim, { BackgroundTransparency = 0.55 }, 0.5)

-- holder (panel + white shade box), centred
local holder = make("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(440, 246),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
}, gui)
local holderScale = make("UIScale", { Scale = 0.92 }, holder)

local shade = make("Frame", {
	Position = UDim2.new(0, -9, 0, -9),
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = WHITE,
	BackgroundTransparency = 0.9,
	BorderSizePixel = 0,
}, holder)
make("UIStroke", {
	Color = WHITE,
	Thickness = 1,
	Transparency = 0.82,
	LineJoinMode = Enum.LineJoinMode.Miter,
	ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, shade)
make("UIGradient", {
	Rotation = 45,
	Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(1, 0.85),
	}),
}, shade)

local panel = make("CanvasGroup", {
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	BorderSizePixel = 0,
	GroupTransparency = 1,
}, holder)
local panelStroke = make("UIStroke", {
	Color = WHITE,
	Thickness = 1.5,
	LineJoinMode = Enum.LineJoinMode.Miter,
	ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, panel)
local panelGradient = make("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, WHITE),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(40, 40, 40)),
		ColorSequenceKeypoint.new(1, WHITE),
	}),
}, panelStroke)

-- accent strip
make("Frame", {
	Size = UDim2.new(0, 4, 1, 0),
	BackgroundColor3 = WHITE,
	BorderSizePixel = 0,
}, panel)

-- very faint tilted line texture
for i = 0, 11 do
	make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, 170 + i * 24, 0.5, 0),
		Size = UDim2.new(0, 1, 0, 320),
		Rotation = 35,
		BackgroundColor3 = WHITE,
		BackgroundTransparency = 0.95,
		BorderSizePixel = 0,
	}, panel)
end

make("TextLabel", {
	Position = UDim2.new(0, 24, 0, 16),
	Size = UDim2.new(1, -48, 0, 22),
	BackgroundTransparency = 1,
	Text = "This Loader Has Been Discontinued",
	TextColor3 = WHITE,
	Font = Enum.Font.GothamBold,
	TextSize = 17,
	TextXAlignment = Enum.TextXAlignment.Left,
}, panel)
make("TextLabel", {
	Position = UDim2.new(0, 24, 0, 40),
	Size = UDim2.new(1, -48, 0, 32),
	BackgroundTransparency = 1,
	Text = "Join The Discord To Get The New Loader Or Copy From Below",
	TextColor3 = DIM,
	Font = Enum.Font.Gotham,
	TextSize = 12,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top,
}, panel)

-- copy box (select-able text, so it can still be copied by hand)
local copyBox = make("Frame", {
	Position = UDim2.new(0, 24, 0, 80),
	Size = UDim2.new(1, -48, 0, 72),
	BackgroundColor3 = Color3.fromRGB(16, 16, 16),
	BorderSizePixel = 0,
}, panel)
make("UIStroke", {
	Color = Color3.fromRGB(55, 55, 55),
	Thickness = 1,
	LineJoinMode = Enum.LineJoinMode.Miter,
	ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, copyBox)
make("TextBox", {
	Position = UDim2.new(0, 12, 0, 8),
	Size = UDim2.new(1, -24, 1, -16),
	BackgroundTransparency = 1,
	Text = NEW_LOADER_SCRIPT,
	TextColor3 = WHITE,
	Font = Enum.Font.Code,
	TextSize = 12,
	TextWrapped = true,
	MultiLine = true,
	ClearTextOnFocus = false,
	TextEditable = false,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top,
}, copyBox)

-- buttons
local copyLoaderBtn = make("TextButton", {
	Position = UDim2.new(0, 24, 0, 166),
	Size = UDim2.new(0.58, -24, 0, 40),
	BackgroundColor3 = WHITE,
	Text = "Copy Loader",
	TextColor3 = BLACK,
	Font = Enum.Font.GothamBold,
	TextSize = 14,
	AutoButtonColor = false,
}, panel)

local copyDiscordBtn = make("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -24, 0, 166),
	Size = UDim2.new(0.42, -14, 0, 40),
	BackgroundColor3 = BLACK,
	Text = "Copy Discord",
	TextColor3 = WHITE,
	Font = Enum.Font.GothamBold,
	TextSize = 14,
	AutoButtonColor = false,
}, panel)
make("UIStroke", {
	Color = WHITE,
	Thickness = 1.2,
	LineJoinMode = Enum.LineJoinMode.Miter,
	ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, copyDiscordBtn)

local function hover(btn, normal, over, textNormal, textOver)
	btn.MouseEnter:Connect(function()
		tween(btn, { BackgroundColor3 = over, TextColor3 = textOver }, 0.15)
	end)
	btn.MouseLeave:Connect(function()
		tween(btn, { BackgroundColor3 = normal, TextColor3 = textNormal }, 0.15)
	end)
end
hover(copyLoaderBtn, WHITE, Color3.fromRGB(215, 215, 215), BLACK, BLACK)
hover(copyDiscordBtn, BLACK, WHITE, WHITE, BLACK)

local status = make("TextLabel", {
	Position = UDim2.new(0, 24, 0, 216),
	Size = UDim2.new(1, -48, 0, 16),
	BackgroundTransparency = 1,
	Text = "discord.com/invite/XTsS4jhEbJ",
	TextColor3 = Color3.fromRGB(95, 95, 95),
	Font = Enum.Font.Gotham,
	TextSize = 11,
	TextXAlignment = Enum.TextXAlignment.Left,
}, panel)

local statusToken = 0
local function flash(text)
	statusToken = statusToken + 1
	local mine = statusToken
	status.Text = text
	status.TextColor3 = WHITE
	task.delay(2.5, function()
		if statusToken == mine then
			status.Text = "discord.com/invite/XTsS4jhEbJ"
			status.TextColor3 = Color3.fromRGB(95, 95, 95)
		end
	end)
end

local function copyText(text, doneMessage)
	local copier = setclipboard or toclipboard
	local ok = false
	if type(copier) == "function" then
		ok = pcall(copier, text)
	end
	if ok then
		flash(doneMessage)
	else
		flash("Copy Not Supported - Select The Text Manually")
	end
end

copyLoaderBtn.MouseButton1Click:Connect(function()
	copyText(NEW_LOADER_SCRIPT, "Loader Copied To Clipboard")
end)
copyDiscordBtn.MouseButton1Click:Connect(function()
	copyText(NEW_LOADER_DISCORD, "Discord Link Copied To Clipboard")
end)

-- animated border + responsive scale
local fit = 1
RunService.RenderStepped:Connect(function()
	panelGradient.Rotation = (os.clock() * 70) % 360
end)
local function refit()
	local cam = workspace.CurrentCamera
	if not cam then
		return
	end
	local vp = cam.ViewportSize
	fit = math.min(vp.X * 0.92 / 460, vp.Y * 0.92 / 270, 1)
	holderScale.Scale = fit
end
refit()
if workspace.CurrentCamera then
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(refit)
end

-- intro (it never closes)
holderScale.Scale = fit * 0.92
tween(panel, { GroupTransparency = 0 }, 0.4)
tween(holderScale, { Scale = fit }, 0.5, Enum.EasingStyle.Back)
