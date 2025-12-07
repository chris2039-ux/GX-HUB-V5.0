-- GX HUB PRO - LocalScript (Pegar en StarterGui)
-- Versión Final: Separación vertical ajustada.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer

-- ==========================================
--          CONFIGURACIÓN VISUAL
-- ==========================================
local GUI_WIDTH = 750
local GUI_HEIGHT = 450
local LEFT_COL_WIDTH = 200
local BUTTON_SIZE = 60
local PANEL_BG = Color3.fromRGB(12, 12, 14)       -- Negro mate profundo
local BORDER_COLOR = Color3.fromRGB(30, 130, 255) -- Azul eléctrico fino
local ACCENT_COLOR = Color3.fromRGB(40, 140, 255)
local TOGGLE_ON = Color3.fromRGB(46, 204, 113)    -- Verde esmeralda
local TOGGLE_OFF = Color3.fromRGB(231, 76, 60)    -- Rojo flat
local BUTTON_ACTION = Color3.fromRGB(50, 50, 60)  -- Gris oscuro botones

-- IDs de Sonido
local SOUND_OPEN_ID    = "rbxassetid://6895079853"
local SOUND_CLOSE_ID   = "rbxassetid://6895079719"
local SOUND_CLICK_ID   = "rbxassetid://4210583531"

-- ==========================================
--          UTILIDADES BÁSICAS
-- ==========================================
local function make(instance, props)
	local obj = Instance.new(instance)
	if props then
		for k,v in pairs(props) do
			if k == "Parent" then obj.Parent = v
			else obj[k] = v
			end
		end
	end
	return obj
end

local function tween(obj, props, time, style, dir)
	style = style or Enum.EasingStyle.Quart
	dir = dir or Enum.EasingDirection.Out
	local info = TweenInfo.new(time or 0.25, style, dir)
	local t = TweenService:Create(obj, info, props)
	t:Play()
	return t
end

-- Limpieza preventiva
local playerGui = LocalPlayer:WaitForChild("PlayerGui")
if playerGui:FindFirstChild("GX_HUB_PRO") then playerGui.GX_HUB_PRO:Destroy() end

-- ==========================================
--          CREACIÓN DE LA INTERFAZ
-- ==========================================
local screenGui = make("ScreenGui", {Name = "GX_HUB_PRO", Parent = playerGui, ZIndexBehavior = Enum.ZIndexBehavior.Sibling})

-- Sonidos
local soundFolder = make("Folder", {Name = "Sounds", Parent = screenGui})
local sOpen = make("Sound", {Name="Open", Parent=soundFolder, SoundId=SOUND_OPEN_ID, Volume=0.5})
local sClose = make("Sound", {Name="Close", Parent=soundFolder, SoundId=SOUND_CLOSE_ID, Volume=0.5})
local sClick = make("Sound", {Name="Click", Parent=soundFolder, SoundId=SOUND_CLICK_ID, Volume=0.5})
local function playSound(snd) pcall(function() snd:Play() end) end

-- Botón Flotante GX
local btnGX = make("TextButton", {
	Name = "GXButton",
	Parent = screenGui,
	Size = UDim2.new(0,BUTTON_SIZE,0,BUTTON_SIZE),
	Position = UDim2.new(0,20,0,20),
	BackgroundColor3 = Color3.fromRGB(0,0,0),
	BackgroundTransparency = 0,
	Text = "",
	AutoButtonColor = false,
	ZIndex = 10
})
make("UICorner", {Parent = btnGX, CornerRadius = UDim.new(1,0)})
make("UIStroke", {Parent = btnGX, Color = BORDER_COLOR, Thickness = 2.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border})

make("TextLabel", {
	Parent = btnGX,
	Size = UDim2.new(1,0,1,0),
	BackgroundTransparency = 1,
	Text = "GX",
	Font = Enum.Font.GothamBlack,
	TextColor3 = Color3.new(1,1,1),
	TextSize = 22,
	ZIndex = 11
})

-- Panel Principal
local mainFrame = make("Frame", {
	Name = "MainFrame",
	Parent = screenGui,
	Size = UDim2.new(0, GUI_WIDTH, 0, GUI_HEIGHT),
	Position = UDim2.new(0.5, -GUI_WIDTH/2, 0.5, -GUI_HEIGHT/2),
	BackgroundColor3 = PANEL_BG,
	Visible = false,
	BorderSizePixel = 0,
	ClipsDescendants = true
})
make("UICorner", {Parent = mainFrame, CornerRadius = UDim.new(0, 8)})
make("UIStroke", {Parent = mainFrame, Color = BORDER_COLOR, Thickness = 1.5})

-- Barra Superior y Cerrar
local topBar = make("Frame", {Parent = mainFrame, Size = UDim2.new(1,0,0,50), BackgroundTransparency = 1})
make("TextLabel", {Parent = topBar, Text = "GX HUB <font color=\"rgb(100,200,255)\">ULTIMATE</font>", RichText = true, Font = Enum.Font.GothamBlack, TextSize = 24, TextColor3 = Color3.new(1,1,1), Size = UDim2.new(0.5, 0, 1, 0), Position = UDim2.new(0, 20, 0, 0), TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1})
local closeBtn = make("TextButton", {Parent = topBar, Size = UDim2.new(0,30,0,30), Position = UDim2.new(1,-40,0.5,-15), Text = "X", Font = Enum.Font.GothamBold, TextColor3 = Color3.new(1,1,1), BackgroundColor3 = Color3.fromRGB(200,50,50), BackgroundTransparency = 0.2})
make("UICorner", {Parent = closeBtn, CornerRadius = UDim.new(0,6)})

-- Contenedores (Carpetas y Poderes)
-- [AJUSTE] Posición Y movida de 65 a 75 para más espacio
local leftContainer = make("ScrollingFrame", {Parent = mainFrame, Size = UDim2.new(0, LEFT_COL_WIDTH, 1, -60), Position = UDim2.new(0, 10, 0, 75), BackgroundTransparency = 1, ScrollBarThickness = 2, BorderSizePixel = 0})
local rightContainer = make("ScrollingFrame", {Parent = mainFrame, Size = UDim2.new(1, -LEFT_COL_WIDTH - 30, 1, -60), Position = UDim2.new(0, LEFT_COL_WIDTH + 20, 0, 75), BackgroundTransparency = 1, ScrollBarThickness = 4, BorderSizePixel = 0})
make("UIListLayout", {Parent = leftContainer, Padding = UDim.new(0,10), SortOrder = Enum.SortOrder.LayoutOrder})
make("UIListLayout", {Parent = rightContainer, Padding = UDim.new(0,12), SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Center})


-- ==========================================
--          LÓGICA DE PODERES (BACKEND)
-- ==========================================

local handlers = {}
local savedCloneModel = nil
local fpsEnabled = false
local shiftLockConn = nil
local DEFAULT_JUMP_POWER = 50 

-- 1. Steal: Clon Holográfico
local function createVisualClone()
	local char = LocalPlayer.Character
	if not char then return end
	if savedCloneModel then savedCloneModel:Destroy() end

	char.Archivable = true
	local clone = char:Clone()
	clone.Name = "GX_Clone_Pos"
	for _, child in pairs(clone:GetDescendants()) do
		if child:IsA("Script") or child:IsA("LocalScript") or child:IsA("Tool") then child:Destroy() end
		if child:IsA("BasePart") then
			child.Anchored = true; child.CanCollide = false; child.Material = Enum.Material.Neon
			child.Color = Color3.fromRGB(100, 200, 255); child.Transparency = 0.4
		elseif child:IsA("Decal") then child:Destroy() end
	end
	clone:SetPrimaryPartCFrame(char.PrimaryPart.CFrame)
	clone.Parent = workspace
	savedCloneModel = clone
	playSound(sClick)
end

local function tpToClone()
	if savedCloneModel and LocalPlayer.Character then
		LocalPlayer.Character:SetPrimaryPartCFrame(savedCloneModel.PrimaryPart.CFrame + Vector3.new(0,2,0))
	end
end

-- 2. FPS Booster
local function setFPSBooster(state)
	fpsEnabled = state
	if state then
		game.Lighting.GlobalShadows = false
		for _, v in pairs(workspace:GetDescendants()) do
			if v:IsA("BasePart") and not v.Parent:FindFirstChild("Humanoid") then
				v.Material = Enum.Material.SmoothPlastic; v.Reflectance = 0; v.CastShadow = false
			elseif v:IsA("Decal") or v:IsA("Texture") then v.Transparency = 1
			elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Enabled = false end
		end
	end
end

-- 3. ShiftLock con Mouse Libre
handlers.shiftlock = function(state)
	local char = LocalPlayer.Character
	if not char then return end
	local hum = char:FindFirstChild("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")

	if shiftLockConn then shiftLockConn:Disconnect() end

	if state then
		if hum then hum.AutoRotate = false end
		shiftLockConn = RunService.RenderStepped:Connect(function()
			if root and hum.Health > 0 then
				local camLook = workspace.CurrentCamera.CFrame.LookVector
				local lookPos = root.Position + Vector3.new(camLook.X, 0, camLook.Z)
				root.CFrame = CFrame.new(root.Position, lookPos)
			end
		end)
		UserInputService.MouseBehavior = Enum.MouseBehavior.Default
	else
		if hum then hum.AutoRotate = true end
		UserInputService.MouseBehavior = Enum.MouseBehavior.Default
	end
end

-- 4. Otros Poderes
handlers.speed = function(s) if LocalPlayer.Character then LocalPlayer.Character.Humanoid.WalkSpeed = s and 80 or 16 end end
handlers.superjump = function(s) if LocalPlayer.Character then LocalPlayer.Character.Humanoid.JumpPower = s and 200 or DEFAULT_JUMP_POWER end end
handlers.invisible = function(s)
	local char = LocalPlayer.Character
	if not char then return end
	for _,p in pairs(char:GetDescendants()) do
		if p:IsA("BasePart") or p:IsA("Decal") then
			if s then p.Transparency = 1 else p.Transparency = 0 end
		end
	end
end
local noclipConn
handlers.noclip = function(s)
	if noclipConn then noclipConn:Disconnect() end
	if s then
		noclipConn = RunService.Stepped:Connect(function()
			if LocalPlayer.Character then
				for _,p in pairs(LocalPlayer.Character:GetDescendants()) do
					if p:IsA("BasePart") then p.CanCollide = false end
				end
			end
		end)
	end
end
handlers.antihit = function(s) if LocalPlayer.Character then LocalPlayer.Character.Humanoid.MaxHealth = s and math.huge or 100; LocalPlayer.Character.Humanoid.Health = LocalPlayer.Character.Humanoid.MaxHealth end end
handlers.hitbox = function(s)
	for _,p in pairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
			local hrp = p.Character.HumanoidRootPart
			hrp.Size = s and Vector3.new(10,10,10) or Vector3.new(2,2,1)
			hrp.Transparency = s and 0.5 or 1
			hrp.Color = Color3.fromRGB(255,0,0)
			hrp.CanCollide = false
		end
	end
end


-- ==========================================
--          GENERADORES DE BOTONES (UI FACTORY)
-- ==========================================

local function clearRight()
	for _,c in pairs(rightContainer:GetChildren()) do if c:IsA("Frame") then c:Destroy() end end
end

-- Creador de Categorías (Carpetas)
local activeCategoryBtn = nil
local function createCategory(name, iconId, callback)
	local btn = make("TextButton", {Parent = leftContainer, Size = UDim2.new(1, -10, 0, 60), BackgroundColor3 = Color3.fromRGB(18, 18, 20), Text = "", AutoButtonColor = false})
	make("UICorner", {Parent = btn, CornerRadius = UDim.new(0, 8)})
	make("ImageLabel", {Parent = btn, Size = UDim2.new(0, 30, 0, 30), Position = UDim2.new(0, 15, 0.5, -15), Image = iconId, BackgroundTransparency = 1, ImageColor3 = ACCENT_COLOR})
	make("TextLabel", {Parent = btn, Text = name, Font = Enum.Font.GothamBold, TextSize = 16, TextColor3 = Color3.fromRGB(200, 200, 200), Size = UDim2.new(1, -60, 1, 0), Position = UDim2.new(0, 60, 0, 0), TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1})

	btn.MouseButton1Click:Connect(function()
		playSound(sClick)
		if activeCategoryBtn then tween(activeCategoryBtn, {BackgroundColor3 = Color3.fromRGB(18, 18, 20)}, 0.2) end
		activeCategoryBtn = btn
		tween(btn, {BackgroundColor3 = Color3.fromRGB(25, 25, 30)}, 0.2)
		callback()
	end)
	return btn
end

-- Creador de Poderes (Items)
local function createPower(name, type, callback)
	local frame = make("Frame", {Parent = rightContainer, Size = UDim2.new(0.95, 0, 0, 60), BackgroundColor3 = Color3.fromRGB(18, 18, 22), BorderSizePixel = 0})
	make("UICorner", {Parent = frame, CornerRadius = UDim.new(1, 10)})
	make("UIStroke", {Parent = frame, Color = BORDER_COLOR, Thickness = 1, Transparency = 0.5})
	make("TextLabel", {Parent = frame, Text = name, Font = Enum.Font.GothamBold, TextSize = 16, TextColor3 = Color3.new(1,1,1), Size = UDim2.new(0.6, 0, 1, 0), Position = UDim2.new(0, 20, 0, 0), TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1})

	if type == "Toggle" then
		local switchBg = make("Frame", {Parent = frame, Size = UDim2.new(0, 50, 0, 26), Position = UDim2.new(1, -70, 0.5, -13), BackgroundColor3 = TOGGLE_OFF})
		make("UICorner", {Parent = switchBg, CornerRadius = UDim.new(1,0)})
		local knob = make("Frame", {Parent = switchBg, Size = UDim2.new(0, 22, 0, 22), Position = UDim2.new(0, 2, 0.5, -11), BackgroundColor3 = Color3.new(1,1,1)})
		make("UICorner", {Parent = knob, CornerRadius = UDim.new(1,0)})
		local btn = make("TextButton", {Parent = switchBg, Size = UDim2.new(1,0,1,0), BackgroundTransparency = 1, Text = ""})
		local isOn = false
		btn.MouseButton1Click:Connect(function()
			isOn = not isOn
			playSound(sClick)
			tween(knob, {Position = isOn and UDim2.new(1, -24, 0.5, -11) or UDim2.new(0, 2, 0.5, -11)}, 0.2)
			tween(switchBg, {BackgroundColor3 = isOn and TOGGLE_ON or TOGGLE_OFF}, 0.2)
			if callback then callback(isOn) end
		end)
	elseif type == "Button" then
		local btn = make("TextButton", {Parent = frame, Size = UDim2.new(0, 100, 0, 34), Position = UDim2.new(1, -120, 0.5, -17), BackgroundColor3 = BUTTON_ACTION, Text = "ACTIVAR", Font = Enum.Font.GothamBold, TextColor3 = Color3.new(1,1,1), TextSize = 12})
		make("UICorner", {Parent = btn, CornerRadius = UDim.new(0, 6)})
		btn.MouseButton1Click:Connect(function()
			playSound(sClick)
			tween(btn, {BackgroundColor3 = ACCENT_COLOR}, 0.1); wait(0.1); tween(btn, {BackgroundColor3 = BUTTON_ACTION}, 0.2)
			if callback then callback() end
		end)
	end
end

-- ==========================================
--          CONFIGURACIÓN DE CATEGORÍAS
-- ==========================================

createCategory("Main", "rbxassetid://3926305904", function()
	clearRight()
	createPower("Esp - Jugadores", "Toggle", handlers.esp)
	createPower("Speed (Velocidad)", "Toggle", handlers.speed)
	createPower("Invisible", "Toggle", handlers.invisible)
	createPower("Super Jump", "Toggle", handlers.superjump)
end)

createCategory("Steal / Teleport", "rbxassetid://3926307971", function()
	clearRight()
	createPower("Guardar Posición (Clon)", "Button", createVisualClone)
	createPower("Ir a Posición Guardada", "Button", tpToClone)
	createPower("Noclip", "Toggle", handlers.noclip)
end)

createCategory("PVP / Settings", "rbxassetid://3926305904", function()
	clearRight()
	createPower("Anti Hit (Vida)", "Toggle", handlers.antihit)
	createPower("Hitbox Player", "Toggle", handlers.hitbox)
	createPower("ShiftLock (Mouse Libre)", "Toggle", handlers.shiftlock)
	createPower("FPS Booster", "Toggle", setFPSBooster)
end)

createCategory("Próximamente", "rbxassetid://3926305904", function()
	clearRight()
	createPower("WIP...", "Button", function() end)
end)


-- ==========================================
--          INTERACCIÓN (ABRIR / CERRAR / DRAG)
-- ==========================================

local isOpen = false
local function toggleUI()
	isOpen = not isOpen
	if isOpen then
		btnGX.Visible = false
		mainFrame.Visible = true; mainFrame.BackgroundTransparency = 1
		mainFrame.Position = UDim2.new(0.5, -GUI_WIDTH/2, 0.5, -GUI_HEIGHT/2 + 30)
		tween(mainFrame, {BackgroundTransparency = 0, Position = UDim2.new(0.5, -GUI_WIDTH/2, 0.5, -GUI_HEIGHT/2)}, 0.3)
		playSound(sOpen)
	else
		tween(mainFrame, {BackgroundTransparency = 1, Position = UDim2.new(0.5, -GUI_WIDTH/2, 0.5, -GUI_HEIGHT/2 + 30)}, 0.2)
		playSound(sClose)
		wait(0.2); mainFrame.Visible = false
		btnGX.Visible = true
	end
end
closeBtn.MouseButton1Click:Connect(toggleUI)
btnGX.MouseButton1Click:Connect(toggleUI)

local dragging, dragInput, dragStart, startPos
btnGX.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 and not isOpen then dragging = true; dragStart = input.Position; startPos = btnGX.Position end end)
btnGX.InputChanged:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseMovement then dragInput = input end end)
UserInputService.InputChanged:Connect(function(input) if input == dragInput and dragging then local delta = input.Position - dragStart; btnGX.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y) end end)
UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end end)

UserInputService.InputBegan:Connect(function(input, gpe) if not gpe and input.KeyCode == Enum.KeyCode.RightShift then toggleUI() end end)

print("GX HUB PRO Loaded - Final UI Adjusted")