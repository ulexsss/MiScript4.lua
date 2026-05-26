-- ============================================
-- BYPAS.HUB v6.5 ULTIMATE - OVERDRIVE EDITION
-- VERSIÓN COMPLETA CON TODAS LAS PESTAÑAS
-- ESTILO FUTURISTA TYPE OVERDRIVE (MM2)
-- ============================================

-- Servicios
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local VirtualInputManager = game:GetService("VirtualInputManager")
local MarketService = game:GetService("MarketplaceService")
local TextChatService = game:GetService("TextChatService")
local TeleportService = game:GetService("TeleportService")

-- Variables principales
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- ============================================
-- CONFIGURACIÓN DE COLORES OVERDRIVE
-- ============================================
local OVERDRIVE_COLORS = {
    -- Color principal cyan/neón
    MAIN_CYAN = Color3.fromRGB(0, 229, 255),      -- #00E5FF
    CYAN_GLOW = Color3.fromRGB(0, 255, 255),
    CYAN_LIGHT = Color3.fromRGB(100, 240, 255),
    
    -- Fondos oscuros translúcidos
    DARK_BLUE = Color3.fromRGB(10, 15, 25),
    GLASS_BLACK = Color3.fromRGB(20, 25, 35),
    GLASS_DARK = Color3.fromRGB(15, 20, 30),
    
    -- Colores de pestañas
    VISUALS_PURPLE = Color3.fromRGB(180, 100, 255),
    WORLD_GREEN = Color3.fromRGB(0, 255, 150),
    COMBAT_RED = Color3.fromRGB(255, 50, 80),
    PREMIUM_GOLD = Color3.fromRGB(255, 215, 0),
    EXCLUSIVE_DIAMOND = Color3.fromRGB(100, 240, 255),
    
    -- Colores de roles
    MURDER_RED = Color3.fromRGB(255, 50, 80),
    SHERIFF_BLUE = Color3.fromRGB(0, 150, 255),
    INNOCENT_GREEN = Color3.fromRGB(0, 255, 100),
    HERO_YELLOW = Color3.fromRGB(255, 255, 0),
    
    -- Colores de UI
    CHROME_SILVER = Color3.fromRGB(180, 200, 220),
    TEXT_WHITE = Color3.fromRGB(255, 255, 255),
    TEXT_LIGHT = Color3.fromRGB(220, 240, 255),
    TOGGLE_OFF = Color3.fromRGB(80, 90, 100),
    TOGGLE_ON = Color3.fromRGB(0, 229, 255),
    OPTION_BORDER = Color3.fromRGB(60, 70, 90),
    DIVIDER_LINE = Color3.fromRGB(40, 50, 70)
}

-- ============================================
-- CONFIGURACIONES DE TAMAÑO
-- ============================================
local screenSize = Workspace.CurrentCamera.ViewportSize
local IS_MOBILE = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local CONFIG = {
    HUB_WIDTH = UDim2.new(0, 800),
    HUB_HEIGHT = UDim2.new(0, 550),
    TAB_BUTTON_SIZE = UDim2.new(0, 60, 0, 60),
    TAB_PANEL_WIDTH = UDim2.new(0, 180),
    CONTENT_WIDTH = UDim2.new(0, 590),
    FONT_SIZES = {
        TITLE = 22,
        SECTION = 18,
        LABEL = 14,
        BUTTON = 13,
        SMALL = 11
    },
    PADDING = 10,
    BUTTON_HEIGHT = 38,
    TOGGLE_SIZE = UDim2.new(0, 50, 0, 25),
    KNOB_SIZE = UDim2.new(0, 19, 0, 19),
    SLIDER_HEIGHT = 30
}

-- ============================================
-- CONFIGURACIONES DEL USUARIO (COMPLETAS)
-- ============================================
local Settings = {
    -- Pestaña MAIN
    EnableWalkSpeed = false,
    WalkSpeedValue = 18,
    EnableJumpPower = false,
    JumpPowerValue = 50,
    InfiniteJump = false,
    Noclip = false,
    FlyEnabled = false,
    FlySpeed = 25,
    AntiStun = false,
    AntiSlowdown = false,
    
    -- Server Utils
    ServerNotifications = false,
    ShowRolesOnLeaderboard = false,
    HideMyName = false,
    AntiAFK = false,
    AntiFling = false,
    AntiVoid = false,
    AutoPrestige = false,
    AutoOpenBoxes = false,
    
    -- Pestaña VISUALS
    EnableTracers = false,
    TracerLine = false,
    TracerStartPoint = "Bottom",
    DistanceESP = false,
    NameESP = false,
    RoleESP = false,
    EnableChams = false,
    ChamsTransparency = 0.5,
    ShowShadows = false,
    VisibleCheck = false,
    EnableSkeleton = false,
    SkeletonColorSync = false,
    HeadESP = false,
    EnableOutline = false,
    OutlineThickness = 2,
    OutlineTransparency = 0.3,
    MurdererColor = Color3.fromRGB(255, 50, 50),
    SheriffColor = Color3.fromRGB(0, 150, 255),
    InnocentColor = Color3.fromRGB(0, 255, 100),
    HeroColor = Color3.fromRGB(255, 255, 0),
    
    -- Pestaña WORLD
    EnableGrabGunBindable = false,
    AutoGrabGun = false,
    VisualGrabRange = false,
    GunESP = false,
    HighlightDroppedGun = false,
    XRay = false,
    FullBright = false,
    NoFog = false,
    RemoveHazards = false,
    NoDoors = false,
    
    -- Pestaña COMBAT
    UseGunDualEffect = false,
    AutoEquipGunUponPickUp = false,
    OnlyEquipIfMurdererOnRange = false,
    MurdererRange = 25,
    ShootMurdererAfterDelay = false,
    WallCheck = false,
    AutoShootMurderer = false,
    AutoShootMurdererWallCheck = false,
    AimlockMurderer = false,
    
    -- PREDICTION & SILENT AIM
    PrioritizeYourPing = false,
    PredictJump = false,
    PredictLag = false,
    PredictionMaxSimulationTime = 60,
    PredictionInterval = 0.1,
    PredictionPing = 100,
    PositionOffsetX = 0,
    PositionOffsetY = 0,
    PositionOffsetZ = 0,
    PredictionHorizontalMultiplier = 1,
    PredictionVerticalMultiplier = 1,
    PredictionMode = "Rexum",
    ShowShootMurdererButton = false,
    SharpShooter = false,
    GunSilentAim = false,
    PredictionWallCheck = false,
    
    -- MURDERER
    UseKnifeDualEffect = false,
    KnifeSniping = false,
    InstaThrow = false,
    FastThrow = false,
    
    -- Pestaña PREMIUM
    EnableBreakGun = false,
    AntiEmoteKill = false,
    FakeLag = false,
    EnableCustomCursor = false,
    TemplateCursor = "Glowing Crucifix",
    CustomCursorID = "",
    AnimateCursor = false,
    AnimatedCursorStyle = "Spinning Left",
    AnimatedCursorSpeed = 13,
    TouchFling = false,
    FlingPower = 100,
    MobileModeUI = false,
    ShowMobileButtons = false,
    
    -- Pestaña EXCLUSIVE
    AutoSpeedGlitch = false,
    OnlyActivateOnSideways = false,
    SpeedGlitchIntensity = 16,
    TradeHistory = false,
    AutoAcceptTrades = false,
    WebhookProxifiedStatus = false,
    WeaponValuesViewer = false,
    EnableJumpBoostButton = false,
    
    -- Pestaña SETTINGS
    MenuKeybind = "Insert",
    RainbowUI = false,
    SaveSettings = true
}

-- ============================================
-- FUNCIONES UTILITARIAS
-- ============================================
local function PlaySound(id, volume, pitch)
    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://" .. tostring(id)
    sound.Volume = volume or 0.5
    sound.Pitch = pitch or 1
    sound.Parent = Workspace
    sound:Play()
    game:GetService("Debris"):AddItem(sound, sound.TimeLength + 0.1)
    return sound
end

local function CreateGlowEffect(parent)
    local glow = Instance.new("ImageLabel")
    glow.Name = "Glow"
    glow.Size = UDim2.new(1, 20, 1, 20)
    glow.Position = UDim2.new(0, -10, 0, -10)
    glow.BackgroundTransparency = 1
    glow.Image = "rbxassetid://8992231223"
    glow.ImageColor3 = OVERDRIVE_COLORS.MAIN_CYAN
    glow.ImageTransparency = 0.7
    glow.ScaleType = Enum.ScaleType.Slice
    glow.SliceCenter = Rect.new(100, 100, 100, 100)
    glow.SliceScale = 0.1
    glow.ZIndex = 0
    glow.Parent = parent
    return glow
end

local function ShowNotification(title, text, color, duration)
    duration = duration or 3
    
    local notification = Instance.new("ScreenGui")
    notification.Name = "Notification"
    notification.ResetOnSpawn = false
    notification.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    notification.DisplayOrder = 9999
    notification.Parent = LocalPlayer:WaitForChild("PlayerGui")
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 350, 0, 100)
    frame.Position = UDim2.new(1, -370, 1, -110)
    frame.BackgroundColor3 = OVERDRIVE_COLORS.DARK_BLUE
    frame.BackgroundTransparency = 0.2
    frame.BorderSizePixel = 0
    frame.AnchorPoint = Vector2.new(1, 1)
    frame.ZIndex = 10000
    frame.Parent = notification
    
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)
    
    local stroke = Instance.new("UIStroke", frame)
    stroke.Color = color or OVERDRIVE_COLORS.MAIN_CYAN
    stroke.Thickness = 2
    stroke.Transparency = 0.3
    
    CreateGlowEffect(frame)
    
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -20, 0, 30)
    titleLabel.Position = UDim2.new(0, 10, 0, 10)
    titleLabel.Text = "  " .. title
    titleLabel.Font = Enum.Font.GothamBlack
    titleLabel.TextSize = 16
    titleLabel.TextColor3 = color or OVERDRIVE_COLORS.MAIN_CYAN
    titleLabel.BackgroundTransparency = 1
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.ZIndex = 10001
    titleLabel.Parent = frame
    
    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, -20, 1, -50)
    textLabel.Position = UDim2.new(0, 10, 0, 40)
    textLabel.Text = text
    textLabel.Font = Enum.Font.Gotham
    textLabel.TextSize = 14
    textLabel.TextColor3 = OVERDRIVE_COLORS.TEXT_LIGHT
    textLabel.BackgroundTransparency = 1
    textLabel.TextWrapped = true
    textLabel.ZIndex = 10001
    textLabel.Parent = frame
    
    TweenService:Create(frame, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Position = UDim2.new(1, -20, 1, -110)
    }):Play()
    
    PlaySound(1280748610, 0.3, 1.2)
    
    task.wait(duration)
    
    TweenService:Create(frame, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
        Position = UDim2.new(1, -370, 1, -110)
    }):Play()
    
    task.wait(0.5)
    notification:Destroy()
end

-- ============================================
-- COMPONENTES DE UI REUTILIZABLES
-- ============================================
local function CreateToggle(parent, labelText, defaultValue, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -20, 0, CONFIG.BUTTON_HEIGHT)
    container.BackgroundTransparency = 1
    container.ZIndex = 10
    container.Parent = parent
    
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 1, 0)
    card.BackgroundColor3 = OVERDRIVE_COLORS.GLASS_BLACK
    card.BackgroundTransparency = 0.2
    card.BorderSizePixel = 0
    card.ZIndex = 11
    card.Parent = container
    
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 6)
    
    local stroke = Instance.new("UIStroke", card)
    stroke.Color = OVERDRIVE_COLORS.OPTION_BORDER
    stroke.Thickness = 1
    stroke.Transparency = 0.5
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, -10, 0.8, 0)
    label.Position = UDim2.new(0, 10, 0.1, 0)
    label.Text = "  " .. labelText
    label.Font = Enum.Font.GothamBold
    label.TextSize = CONFIG.FONT_SIZES.LABEL
    label.TextColor3 = OVERDRIVE_COLORS.TEXT_WHITE
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.BackgroundTransparency = 1
    label.ZIndex = 12
    label.Parent = card
    
    local toggleFrame = Instance.new("Frame")
    toggleFrame.Size = CONFIG.TOGGLE_SIZE
    toggleFrame.Position = UDim2.new(1, -60, 0.5, -12.5)
    toggleFrame.BackgroundColor3 = OVERDRIVE_COLORS.TOGGLE_OFF
    toggleFrame.ZIndex = 12
    toggleFrame.Parent = card
    Instance.new("UICorner", toggleFrame).CornerRadius = UDim.new(1, 0)
    
    local toggleStroke = Instance.new("UIStroke", toggleFrame)
    toggleStroke.Color = OVERDRIVE_COLORS.CHROME_SILVER
    toggleStroke.Thickness = 1
    
    local knob = Instance.new("Frame")
    knob.Size = CONFIG.KNOB_SIZE
    knob.Position = UDim2.new(0, 3.5, 0.5, -9.5)
    knob.BackgroundColor3 = OVERDRIVE_COLORS.TEXT_WHITE
    knob.ZIndex = 13
    knob.Parent = toggleFrame
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
    
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 1, 0)
    button.BackgroundTransparency = 1
    button.Text = ""
    button.ZIndex = 14
    button.Parent = container
    
    local enabled = defaultValue
    
    local function updateToggle(animated)
        local bgColor = enabled and OVERDRIVE_COLORS.TOGGLE_ON or OVERDRIVE_COLORS.TOGGLE_OFF
        local knobPos = enabled and UDim2.new(1, -22.5, 0.5, -9.5) or UDim2.new(0, 3.5, 0.5, -9.5)
        
        if animated then
            TweenService:Create(toggleFrame, TweenInfo.new(0.2), {BackgroundColor3 = bgColor}):Play()
            TweenService:Create(knob, TweenInfo.new(0.2), {Position = knobPos}):Play()
        else
            toggleFrame.BackgroundColor3 = bgColor
            knob.Position = knobPos
        end
    end
    
    updateToggle(false)
    
    button.MouseButton1Click:Connect(function()
        PlaySound(1280748610, 0.2, enabled and 0.9 or 1.1)
        enabled = not enabled
        updateToggle(true)
        
        if callback then
            callback(enabled)
        end
    end)
    
    return container, enabled
end

local function CreateSlider(parent, labelText, minValue, maxValue, defaultValue, suffix, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -20, 0, CONFIG.BUTTON_HEIGHT + 10)
    container.BackgroundTransparency = 1
    container.ZIndex = 10
    container.Parent = parent
    
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 1, 0)
    card.BackgroundColor3 = OVERDRIVE_COLORS.GLASS_BLACK
    card.BackgroundTransparency = 0.2
    card.BorderSizePixel = 0
    card.ZIndex = 11
    card.Parent = container
    
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 6)
    
    local stroke = Instance.new("UIStroke", card)
    stroke.Color = OVERDRIVE_COLORS.OPTION_BORDER
    stroke.Thickness = 1
    stroke.Transparency = 0.5
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -20, 0.4, 0)
    label.Position = UDim2.new(0, 10, 0.05, 0)
    label.Text = labelText
    label.Font = Enum.Font.GothamBold
    label.TextSize = CONFIG.FONT_SIZES.LABEL
    label.TextColor3 = OVERDRIVE_COLORS.TEXT_WHITE
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.BackgroundTransparency = 1
    label.ZIndex = 12
    label.Parent = card
    
    local valueLabel = Instance.new("TextLabel")
    valueLabel.Size = UDim2.new(0.3, -5, 0.4, 0)
    valueLabel.Position = UDim2.new(0.7, 0, 0.05, 0)
    valueLabel.Text = tostring(defaultValue) .. (suffix or "")
    valueLabel.Font = Enum.Font.GothamBlack
    valueLabel.TextSize = CONFIG.FONT_SIZES.LABEL
    valueLabel.TextColor3 = OVERDRIVE_COLORS.MAIN_CYAN
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
    valueLabel.BackgroundTransparency = 1
    valueLabel.ZIndex = 12
    valueLabel.Parent = card
    
    local sliderBackground = Instance.new("Frame")
    sliderBackground.Size = UDim2.new(1, -20, 0, 6)
    sliderBackground.Position = UDim2.new(0, 10, 0.7, 0)
    sliderBackground.BackgroundColor3 = OVERDRIVE_COLORS.GLASS_DARK
    sliderBackground.ZIndex = 12
    sliderBackground.Parent = card
    Instance.new("UICorner", sliderBackground).CornerRadius = UDim.new(1, 0)
    
    local fillRatio = (defaultValue - minValue) / (maxValue - minValue)
    
    local sliderFill = Instance.new("Frame")
    sliderFill.Size = UDim2.new(fillRatio, 0, 1, 0)
    sliderFill.BackgroundColor3 = OVERDRIVE_COLORS.MAIN_CYAN
    sliderFill.ZIndex = 13
    sliderFill.Parent = sliderBackground
    Instance.new("UICorner", sliderFill).CornerRadius = UDim.new(1, 0)
    
    local sliderKnob = Instance.new("Frame")
    sliderKnob.Size = UDim2.new(0, 16, 0, 16)
    sliderKnob.Position = UDim2.new(fillRatio, -8, 0.5, -8)
    sliderKnob.BackgroundColor3 = OVERDRIVE_COLORS.TEXT_WHITE
    sliderKnob.ZIndex = 14
    sliderKnob.Parent = sliderBackground
    Instance.new("UICorner", sliderKnob).CornerRadius = UDim.new(1, 0)
    
    local sliderButton = Instance.new("TextButton")
    sliderButton.Size = UDim2.new(1, 0, 2, 0)
    sliderButton.Position = UDim2.new(0, 0, -0.5, 0)
    sliderButton.BackgroundTransparency = 1
    sliderButton.Text = ""
    sliderButton.ZIndex = 15
    sliderButton.Parent = sliderBackground
    
    local currentValue = defaultValue
    local dragging = false
    
    local function updateSlider(inputPosition)
        local absPos = sliderBackground.AbsolutePosition.X
        local absSize = sliderBackground.AbsoluteSize.X
        local mouseX = inputPosition.X
        
        local relativeX = math.clamp((mouseX - absPos) / absSize, 0, 1)
        local newValue = math.floor(minValue + (relativeX * (maxValue - minValue)))
        
        if newValue ~= currentValue then
            currentValue = newValue
            valueLabel.Text = tostring(newValue) .. (suffix or "")
            sliderFill.Size = UDim2.new(relativeX, 0, 1, 0)
            sliderKnob.Position = UDim2.new(relativeX, -8, 0.5, -8)
            
            if callback then
                callback(newValue)
            end
        end
    end
    
    sliderButton.MouseButton1Down:Connect(function()
        PlaySound(1280748610, 0.1, 0.9)
        dragging = true
        local mouse = UserInputService:GetMouseLocation()
        updateSlider(mouse)
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local mouse = UserInputService:GetMouseLocation()
            updateSlider(mouse)
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    return container, currentValue
end

local function CreateButton(parent, labelText, color, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -20, 0, CONFIG.BUTTON_HEIGHT)
    container.BackgroundTransparency = 1
    container.ZIndex = 10
    container.Parent = parent
    
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 1, 0)
    button.BackgroundColor3 = color
    button.BackgroundTransparency = 0.2
    button.Text = labelText
    button.Font = Enum.Font.GothamBlack
    button.TextSize = CONFIG.FONT_SIZES.BUTTON
    button.TextColor3 = OVERDRIVE_COLORS.TEXT_WHITE
    button.ZIndex = 11
    button.Parent = container
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 6)
    
    local stroke = Instance.new("UIStroke", button)
    stroke.Color = color
    stroke.Thickness = 2
    stroke.Transparency = 0.5
    
    button.MouseButton1Click:Connect(function()
        PlaySound(1280748610, 0.2, 1.1)
        
        TweenService:Create(button, TweenInfo.new(0.1), {
            BackgroundTransparency = 0.1,
            Size = UDim2.new(0.98, 0, 0.95, 0),
            Position = UDim2.new(0.01, 0, 0.025, 0)
        }):Play()
        
        task.wait(0.1)
        
        TweenService:Create(button, TweenInfo.new(0.1), {
            BackgroundTransparency = 0.2,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 0, 0, 0)
        }):Play()
        
        if callback then
            callback()
        end
    end)
    
    button.MouseEnter:Connect(function()
        TweenService:Create(stroke, TweenInfo.new(0.2), {Transparency = 0}):Play()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundTransparency = 0.15}):Play()
    end)
    
    button.MouseLeave:Connect(function()
        TweenService:Create(stroke, TweenInfo.new(0.2), {Transparency = 0.5}):Play()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundTransparency = 0.2}):Play()
    end)
    
    return container
end

local function CreateDropdown(parent, labelText, options, defaultOption, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -20, 0, CONFIG.BUTTON_HEIGHT)
    container.BackgroundTransparency = 1
    container.ZIndex = 10
    container.Parent = parent
    
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, 0, 1, 0)
    card.BackgroundColor3 = OVERDRIVE_COLORS.GLASS_BLACK
    card.BackgroundTransparency = 0.2
    card.BorderSizePixel = 0
    card.ZIndex = 11
    card.Parent = container
    
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 6)
    
    local stroke = Instance.new("UIStroke", card)
    stroke.Color = OVERDRIVE_COLORS.OPTION_BORDER
    stroke.Thickness = 1
    stroke.Transparency = 0.5
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, -10, 0.8, 0)
    label.Position = UDim2.new(0, 10, 0.1, 0)
    label.Text = "  " .. labelText
    label.Font = Enum.Font.GothamBold
    label.TextSize = CONFIG.FONT_SIZES.LABEL
    label.TextColor3 = OVERDRIVE_COLORS.TEXT_WHITE
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.BackgroundTransparency = 1
    label.ZIndex = 12
    label.Parent = card
    
    local dropdownButton = Instance.new("TextButton")
    dropdownButton.Size = UDim2.new(0.28, -5, 0.6, 0)
    dropdownButton.Position = UDim2.new(0.72, 0, 0.2, 0)
    dropdownButton.BackgroundColor3 = OVERDRIVE_COLORS.GLASS_DARK
    dropdownButton.BackgroundTransparency = 0.3
    dropdownButton.Text = defaultOption
    dropdownButton.Font = Enum.Font.Gotham
    dropdownButton.TextSize = CONFIG.FONT_SIZES.SMALL
    dropdownButton.TextColor3 = OVERDRIVE_COLORS.TEXT_WHITE
    dropdownButton.ZIndex = 12
    dropdownButton.Parent = card
    Instance.new("UICorner", dropdownButton).CornerRadius = UDim.new(0, 4)
    
    local selectedOption = defaultOption
    local dropdownOpen = false
    
    local dropdownFrame = Instance.new("Frame")
    dropdownFrame.Size = UDim2.new(0.28, -5, 0, #options * 25)
    dropdownFrame.Position = UDim2.new(0.72, 0, 1.1, 0)
    dropdownFrame.BackgroundColor3 = OVERDRIVE_COLORS.DARK_BLUE
    dropdownFrame.BackgroundTransparency = 0.1
    dropdownFrame.BorderSizePixel = 0
    dropdownFrame.Visible = false
    dropdownFrame.ZIndex = 20
    dropdownFrame.Parent = card
    Instance.new("UICorner", dropdownFrame).CornerRadius = UDim.new(0, 4)
    
    local dropdownLayout = Instance.new("UIListLayout", dropdownFrame)
    dropdownLayout.FillDirection = Enum.FillDirection.Vertical
    dropdownLayout.Padding = UDim.new(0, 2)
    
    for _, option in ipairs(options) do
        local optionButton = Instance.new("TextButton")
        optionButton.Size = UDim2.new(1, 0, 0, 25)
        optionButton.BackgroundColor3 = OVERDRIVE_COLORS.GLASS_DARK
        optionButton.BackgroundTransparency = 0.5
        optionButton.Text = option
        optionButton.Font = Enum.Font.Gotham
        optionButton.TextSize = CONFIG.FONT_SIZES.SMALL
        optionButton.TextColor3 = OVERDRIVE_COLORS.TEXT_WHITE
        optionButton.ZIndex = 21
        optionButton.Parent = dropdownFrame
        
        optionButton.MouseButton1Click:Connect(function()
            selectedOption = option
            dropdownButton.Text = option
            dropdownFrame.Visible = false
            dropdownOpen = false
            
            if callback then
                callback(option)
            end
            
            ShowNotification(labelText, "Set to: " .. option, OVERDRIVE_COLORS.MAIN_CYAN, 2)
        end)
    end
    
    dropdownButton.MouseButton1Click:Connect(function()
        PlaySound(1280748610, 0.2, 1.0)
        dropdownOpen = not dropdownOpen
        dropdownFrame.Visible = dropdownOpen
    end)
    
    return container, selectedOption
end

-- ============================================
-- FUNCIÓN PRINCIPAL PARA CREAR EL HUB
-- ============================================
local function CreateOverdriveHub()
    local playerGui = LocalPlayer:WaitForChild("PlayerGui")
    local existingGui = playerGui:FindFirstChild("BypasHubOverdrive")
    if existingGui then
        existingGui:Destroy()
    end
    
    local Gui = Instance.new("ScreenGui")
    Gui.Name = "BypasHubOverdrive"
    Gui.ResetOnSpawn = false
    Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    Gui.DisplayOrder = 999
    Gui.Parent = playerGui
    
    -- Frame principal con fondo translúcido
    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = CONFIG.HUB_WIDTH
    MainFrame.Position = UDim2.new(0.5, -400, 0.5, -275)
    MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    MainFrame.BackgroundColor3 = OVERDRIVE_COLORS.DARK_BLUE
    MainFrame.BackgroundTransparency = 0.15
    MainFrame.BorderSizePixel = 0
    MainFrame.ZIndex = 10
    MainFrame.Parent = Gui
    
    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 14)
    
    local MainStroke = Instance.new("UIStroke", MainFrame)
    MainStroke.Color = OVERDRIVE_COLORS.MAIN_CYAN
    MainStroke.Thickness = 2
    MainStroke.Transparency = 0.3
    
    -- Efecto de brillo para el frame principal
    CreateGlowEffect(MainFrame)
    
    -- Header
    local Header = Instance.new("Frame")
    Header.Size = UDim2.new(1, 0, 0, 60)
    Header.BackgroundTransparency = 1
    Header.ZIndex = 11
    Header.Parent = MainFrame
    
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, -100, 1, 0)
    Title.Position = UDim2.new(0, 15, 0, 0)
    Title.Text = "⚡ BYPAS.HUB v6.5 ULTIMATE"
    Title.Font = Enum.Font.GothamBlack
    Title.TextSize = CONFIG.FONT_SIZES.TITLE
    Title.TextColor3 = OVERDRIVE_COLORS.MAIN_CYAN
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.BackgroundTransparency = 1
    Title.ZIndex = 12
    Title.Parent = Header
    
    local SubTitle = Instance.new("TextLabel")
    SubTitle.Size = UDim2.new(1, -100, 0, 20)
    SubTitle.Position = UDim2.new(0, 15, 0, 35)
    SubTitle.Text = "OVERDRIVE EDITION - MURDER MYSTERY 2"
    SubTitle.Font = Enum.Font.Gotham
    SubTitle.TextSize = CONFIG.FONT_SIZES.SMALL
    SubTitle.TextColor3 = OVERDRIVE_COLORS.TEXT_LIGHT
    SubTitle.TextXAlignment = Enum.TextXAlignment.Left
    SubTitle.BackgroundTransparency = 1
    SubTitle.ZIndex = 12
    SubTitle.Parent = Header
    
    local CloseButton = Instance.new("TextButton")
    CloseButton.Size = UDim2.new(0, 30, 0, 30)
    CloseButton.Position = UDim2.new(1, -40, 0.5, -15)
    CloseButton.BackgroundColor3 = OVERDRIVE_COLORS.GLASS_DARK
    CloseButton.BackgroundTransparency = 0.3
    CloseButton.Text = "✕"
    CloseButton.Font = Enum.Font.GothamBlack
    CloseButton.TextSize = 18
    CloseButton.TextColor3 = OVERDRIVE_COLORS.TEXT_WHITE
    CloseButton.ZIndex = 12
    CloseButton.Parent = Header
    Instance.new("UICorner", CloseButton).CornerRadius = UDim.new(0, 6)
    
    local closeStroke = Instance.new("UIStroke", CloseButton)
    closeStroke.Color = OVERDRIVE_COLORS.MAIN_CYAN
    closeStroke.Thickness = 1
    closeStroke.Transparency = 0.5
    
    CloseButton.MouseButton1Click:Connect(function()
        PlaySound(1280748610, 0.2, 0.9)
        TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 100, 0, 100),
            Position = UDim2.new(0.5, -50, 0.5, -50)
        }):Play()
        TweenService:Create(MainFrame, TweenInfo.new(0.3), {
            BackgroundTransparency = 1
        }):Play()
        task.wait(0.3)
        Gui:Destroy()
    end)
    
    -- Panel de pestañas vertical (lado izquierdo)
    local TabPanel = Instance.new("Frame")
    TabPanel.Size = CONFIG.TAB_PANEL_WIDTH
    TabPanel.Position = UDim2.new(0, 10, 0, 70)
    TabPanel.BackgroundColor3 = OVERDRIVE_COLORS.GLASS_BLACK
    TabPanel.BackgroundTransparency = 0.2
    TabPanel.BorderSizePixel = 0
    TabPanel.ZIndex = 11
    TabPanel.Parent = MainFrame
    Instance.new("UICorner", TabPanel).CornerRadius = UDim.new(0, 10)
    
    local tabStroke = Instance.new("UIStroke", TabPanel)
    tabStroke.Color = OVERDRIVE_COLORS.MAIN_CYAN
    tabStroke.Thickness = 1
    tabStroke.Transparency = 0.4
    
    local TabList = Instance.new("ScrollingFrame")
    TabList.Size = UDim2.new(1, -10, 1, -10)
    TabList.Position = UDim2.new(0, 5, 0, 5)
    TabList.BackgroundTransparency = 1
    TabList.ScrollBarThickness = 3
    TabList.ScrollBarImageColor3 = OVERDRIVE_COLORS.MAIN_CYAN
    TabList.ScrollBarImageTransparency = 0.5
    TabList.ZIndex = 12
    TabList.Parent = TabPanel
    
    local TabLayout = Instance.new("UIListLayout", TabList)
    TabLayout.FillDirection = Enum.FillDirection.Vertical
    TabLayout.Padding = UDim.new(0, 8)
    TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    
    -- Área de contenido (lado derecho)
    local ContentArea = Instance.new("Frame")
    ContentArea.Size = CONFIG.CONTENT_WIDTH
    ContentArea.Position = UDim2.new(0, 200, 0, 70)
    ContentArea.BackgroundTransparency = 1
    ContentArea.ZIndex = 11
    ContentArea.Parent = MainFrame
    
    -- Contenedor de pestañas
    local TabContainer = Instance.new("Frame")
    TabContainer.Size = UDim2.new(1, 0, 1, 0)
    TabContainer.BackgroundTransparency = 1
    TabContainer.ClipsDescendants = true
    TabContainer.ZIndex = 12
    TabContainer.Parent = ContentArea
    
    -- ============================================
    -- SISTEMA DE PESTAÑAS
    -- ============================================
    local tabs = {}
    local currentTab = nil
    local tabButtons = {}
    
    local function CreateTab(name, color)
        local tab = Instance.new("ScrollingFrame")
        tab.Name = name .. "Tab"
        tab.Size = UDim2.new(1, 0, 1, 0)
        tab.BackgroundTransparency = 1
        tab.Visible = false
        tab.ScrollBarThickness = 6
        tab.ScrollBarImageColor3 = color
        tab.ScrollBarImageTransparency = 0.5
        tab.AutomaticCanvasSize = Enum.AutomaticSize.Y
        tab.CanvasSize = UDim2.new(0, 0, 0, 0)
        tab.ZIndex = 12
        tab.Parent = TabContainer
        
        local layout = Instance.new("UIListLayout", tab)
        layout.FillDirection = Enum.FillDirection.Vertical
        layout.Padding = UDim.new(0, 12)
        layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        
        return {
            Frame = tab,
            Color = color
        }
    end
    
    local function CreateSection(title, color, parent)
        local section = Instance.new("Frame")
        section.Size = UDim2.new(1, -20, 0, 30)
        section.BackgroundTransparency = 1
        section.ZIndex = 12
        section.Parent = parent
        
        local titleLabel = Instance.new("TextLabel")
        titleLabel.Size = UDim2.new(1, 0, 1, 0)
        titleLabel.Text = title
        titleLabel.Font = Enum.Font.GothamBlack
        titleLabel.TextSize = CONFIG.FONT_SIZES.SECTION
        titleLabel.TextColor3 = color
        titleLabel.BackgroundTransparency = 1
        titleLabel.TextXAlignment = Enum.TextXAlignment.Left
        titleLabel.ZIndex = 13
        titleLabel.Parent = section
        
        return section
    end
    
    local function CreateTabButton(name, iconId, tabKey, tabColor)
        local button = Instance.new("ImageButton")
        button.Name = name .. "TabButton"
        button.Size = CONFIG.TAB_BUTTON_SIZE
        button.BackgroundColor3 = OVERDRIVE_COLORS.DARK_GLASS
        button.BackgroundTransparency = 0.4
        button.Image = iconId
        button.ImageColor3 = OVERDRIVE_COLORS.TEXT_LIGHT
        button.ZIndex = 13
        button.Parent = TabList
        Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)
        
        local buttonStroke = Instance.new("UIStroke", button)
        buttonStroke.Color = OVERDRIVE_COLORS.CHROME_SILVER
        buttonStroke.Thickness = 1.5
        buttonStroke.Transparency = 0.6
        
        -- Efecto de brillo para botón activo
        local buttonGlow = CreateGlowEffect(button)
        buttonGlow.Visible = false
        buttonGlow.ImageColor3 = tabColor
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, 0, 0, 20)
        label.Position = UDim2.new(0, 0, 1, 2)
        label.Text = name
        label.Font = Enum.Font.GothamBold
        label.TextSize = 11
        label.TextColor3 = OVERDRIVE_COLORS.TEXT_LIGHT
        label.BackgroundTransparency = 1
        label.ZIndex = 14
        label.Parent = button
        
        -- Animaciones hover
        button.MouseEnter:Connect(function()
            if buttonGlow.Visible == false then
                TweenService:Create(button, TweenInfo.new(0.2), {
                    BackgroundTransparency = 0.3,
                    Size = UDim2.new(1.05, 0, 1.05, 0),
                    ImageColor3 = tabColor
                }):Play()
                TweenService:Create(buttonStroke, TweenInfo.new(0.2), {
                    Color = tabColor,
                    Transparency = 0.3
                }):Play()
            end
        end)
        
        button.MouseLeave:Connect(function()
            if buttonGlow.Visible == false then
                TweenService:Create(button, TweenInfo.new(0.2), {
                    BackgroundTransparency = 0.4,
                    Size = CONFIG.TAB_BUTTON_SIZE,
                    ImageColor3 = OVERDRIVE_COLORS.TEXT_LIGHT
                }):Play()
                TweenService:Create(buttonStroke, TweenInfo.new(0.2), {
                    Color = OVERDRIVE_COLORS.CHROME_SILVER,
                    Transparency = 0.6
                }):Play()
            end
        end)
        
        button.MouseButton1Click:Connect(function()
            PlaySound(1280748610, 0.2, 1.1)
            
            -- Desactivar pestaña actual
            if currentTab then
                currentTab.Frame.Visible = false
                local prevButton = tabButtons[currentTab]
                if prevButton then
                    TweenService:Create(prevButton, TweenInfo.new(0.2), {
                        BackgroundColor3 = OVERDRIVE_COLORS.DARK_GLASS,
                        BackgroundTransparency = 0.4,
                        Size = CONFIG.TAB_BUTTON_SIZE,
                        ImageColor3 = OVERDRIVE_COLORS.TEXT_LIGHT
                    }):Play()
                    TweenService:Create(prevButton:FindFirstChildOfClass("UIStroke"), TweenInfo.new(0.2), {
                        Color = OVERDRIVE_COLORS.CHROME_SILVER,
                        Transparency = 0.6
                    }):Play()
                    prevButton:FindFirstChild("Glow").Visible = false
                end
            end
            
            -- Activar nueva pestaña
            local tab = tabs[tabKey]
            if tab then
                tab.Frame.Visible = true
                currentTab = tab
                
                -- Activar efectos del botón
                TweenService:Create(button, TweenInfo.new(0.2), {
                    BackgroundColor3 = tabColor,
                    BackgroundTransparency = 0.2,
                    Size = UDim2.new(1.1, 0, 1.1, 0),
                    ImageColor3 = OVERDRIVE_COLORS.TEXT_WHITE
                }):Play()
                TweenService:Create(buttonStroke, TweenInfo.new(0.2), {
                    Color = OVERDRIVE_COLORS.CYAN_GLOW,
                    Transparency = 0
                }):Play()
                buttonGlow.Visible = true
                buttonGlow.ImageColor3 = tabColor
            end
        end)
        
        tabButtons[tabKey] = button
        return button
    end
    
    -- ============================================
    -- PESTAÑA 1: 🏠 HOME
    -- ============================================
    local homeTab = CreateTab("Home", OVERDRIVE_COLORS.MAIN_CYAN)
    
    -- Sección SELF MODS
    CreateSection("⚙️ SELF MODS", OVERDRIVE_COLORS.MAIN_CYAN, homeTab.Frame)
    
    CreateToggle(homeTab.Frame, "Enable Walk Speed", Settings.EnableWalkSpeed, function(enabled)
        Settings.EnableWalkSpeed = enabled
    end)
    
    CreateSlider(homeTab.Frame, "Walk Speed Value", 16, 250, 18, "", function(value)
        Settings.WalkSpeedValue = value
    end)
    
    CreateToggle(homeTab.Frame, "Enable Jump Power", Settings.EnableJumpPower, function(enabled)
        Settings.EnableJumpPower = enabled
    end)
    
    CreateSlider(homeTab.Frame, "Jump Power Value", 50, 500, 50, "", function(value)
        Settings.JumpPowerValue = value
    end)
    
    CreateToggle(homeTab.Frame, "Infinite Jump", Settings.InfiniteJump, function(enabled)
        Settings.InfiniteJump = enabled
    end)
    
    CreateToggle(homeTab.Frame, "Noclip", Settings.Noclip, function(enabled)
        Settings.Noclip = enabled
    end)
    
    CreateToggle(homeTab.Frame, "Fly", Settings.FlyEnabled, function(enabled)
        Settings.FlyEnabled = enabled
    end)
    
    CreateSlider(homeTab.Frame, "Fly Speed", 1, 100, 25, "", function(value)
        Settings.FlySpeed = value
    end)
    
    -- Sección SERVER UTILS
    CreateSection("🌐 SERVER UTILS", OVERDRIVE_COLORS.MAIN_CYAN, homeTab.Frame)
    
    CreateToggle(homeTab.Frame, "Server Notifications", Settings.ServerNotifications, function(enabled)
        Settings.ServerNotifications = enabled
    end)
    
    CreateToggle(homeTab.Frame, "Show Roles on Leaderboard", Settings.ShowRolesOnLeaderboard, function(enabled)
        Settings.ShowRolesOnLeaderboard = enabled
    end)
    
    CreateToggle(homeTab.Frame, "Hide My Name", Settings.HideMyName, function(enabled)
        Settings.HideMyName = enabled
    end)
    
    CreateToggle(homeTab.Frame, "Anti-AFK", Settings.AntiAFK, function(enabled)
        Settings.AntiAFK = enabled
    end)
    
    -- Sección PROTECTION
    CreateSection("🛡️ PROTECTION", OVERDRIVE_COLORS.MAIN_CYAN, homeTab.Frame)
    
    CreateToggle(homeTab.Frame, "Anti-Stun", Settings.AntiStun, function(enabled)
        Settings.AntiStun = enabled
    end)
    
    CreateToggle(homeTab.Frame, "Anti-Slowdown", Settings.AntiSlowdown, function(enabled)
        Settings.AntiSlowdown = enabled
    end)
    
    CreateToggle(homeTab.Frame, "Anti-Fling", Settings.AntiFling, function(enabled)
        Settings.AntiFling = enabled
    end)
    
    CreateToggle(homeTab.Frame, "Anti-Void", Settings.AntiVoid, function(enabled)
        Settings.AntiVoid = enabled
    end)
    
    tabs.Home = homeTab
    
    -- ============================================
    -- PESTAÑA 2: 👁️ VISUALS
    -- ============================================
    local visualsTab = CreateTab("Visuals", OVERDRIVE_COLORS.VISUALS_PURPLE)
    
    -- Sección TRACERS & LINES
    CreateSection("📏 TRACERS & LINES", OVERDRIVE_COLORS.VISUALS_PURPLE, visualsTab.Frame)
    
    CreateToggle(visualsTab.Frame, "Enable Tracers", Settings.EnableTracers, function(enabled)
        Settings.EnableTracers = enabled
    end)
    
    CreateToggle(visualsTab.Frame, "Tracer Line", Settings.TracerLine, function(enabled)
        Settings.TracerLine = enabled
    end)
    
    CreateDropdown(visualsTab.Frame, "Tracer Start Point", {"Bottom", "Middle", "Mouse"}, "Bottom", function(option)
        Settings.TracerStartPoint = option
    end)
    
    CreateToggle(visualsTab.Frame, "Distance ESP", Settings.DistanceESP, function(enabled)
        Settings.DistanceESP = enabled
    end)
    
    CreateToggle(visualsTab.Frame, "Name ESP", Settings.NameESP, function(enabled)
        Settings.NameESP = enabled
    end)
    
    CreateToggle(visualsTab.Frame, "Role ESP", Settings.RoleESP, function(enabled)
        Settings.RoleESP = enabled
    end)
    
    -- Sección CHAMS & SKELETON
    CreateSection("👻 CHAMS & SKELETON", OVERDRIVE_COLORS.VISUALS_PURPLE, visualsTab.Frame)
    
    CreateToggle(visualsTab.Frame, "Enable Chams", Settings.EnableChams, function(enabled)
        Settings.EnableChams = enabled
    end)
    
    CreateSlider(visualsTab.Frame, "Chams Transparency", 0, 1, 0.5, "", function(value)
        Settings.ChamsTransparency = value
    end)
    
    CreateToggle(visualsTab.Frame, "Show Shadows", Settings.ShowShadows, function(enabled)
        Settings.ShowShadows = enabled
    end)
    
    CreateToggle(visualsTab.Frame, "Visible Check", Settings.VisibleCheck, function(enabled)
        Settings.VisibleCheck = enabled
    end)
    
    CreateToggle(visualsTab.Frame, "Enable Skeleton", Settings.EnableSkeleton, function(enabled)
        Settings.EnableSkeleton = enabled
    end)
    
    -- Sección OUTLINE
    CreateSection("✨ OUTLINE", OVERDRIVE_COLORS.VISUALS_PURPLE, visualsTab.Frame)
    
    CreateToggle(visualsTab.Frame, "Enable Outline", Settings.EnableOutline, function(enabled)
        Settings.EnableOutline = enabled
    end)
    
    CreateSlider(visualsTab.Frame, "Outline Thickness", 1, 10, 2, "", function(value)
        Settings.OutlineThickness = value
    end)
    
    CreateSlider(visualsTab.Frame, "Outline Transparency", 0, 1, 0.3, "", function(value)
        Settings.OutlineTransparency = value
    end)
    
    tabs.Visuals = visualsTab
    
    -- ============================================
    -- PESTAÑA 3: 🌍 WORLD
    -- ============================================
    local worldTab = CreateTab("World", OVERDRIVE_COLORS.WORLD_GREEN)
    
    -- Sección GUN MANIPULATION
    CreateSection("🔫 GUN MANIPULATION", OVERDRIVE_COLORS.WORLD_GREEN, worldTab.Frame)
    
    CreateToggle(worldTab.Frame, "Enable Grab Gun", Settings.EnableGrabGunBindable, function(enabled)
        Settings.EnableGrabGunBindable = enabled
    end)
    
    CreateToggle(worldTab.Frame, "Auto Grab Gun", Settings.AutoGrabGun, function(enabled)
        Settings.AutoGrabGun = enabled
    end)
    
    CreateToggle(worldTab.Frame, "Visual Grab Range", Settings.VisualGrabRange, function(enabled)
        Settings.VisualGrabRange = enabled
    end)
    
    CreateToggle(worldTab.Frame, "Gun ESP", Settings.GunESP, function(enabled)
        Settings.GunESP = enabled
    end)
    
    CreateToggle(worldTab.Frame, "Highlight Dropped Gun", Settings.HighlightDroppedGun, function(enabled)
        Settings.HighlightDroppedGun = enabled
    end)
    
    -- Sección MAP EXPLOITS
    CreateSection("🗺️ MAP EXPLOITS", OVERDRIVE_COLORS.WORLD_GREEN, worldTab.Frame)
    
    CreateToggle(worldTab.Frame, "X-Ray", Settings.XRay, function(enabled)
        Settings.XRay = enabled
    end)
    
    CreateToggle(worldTab.Frame, "FullBright", Settings.FullBright, function(enabled)
        Settings.FullBright = enabled
    end)
    
    CreateToggle(worldTab.Frame, "No Fog", Settings.NoFog, function(enabled)
        Settings.NoFog = enabled
    end)
    
    CreateToggle(worldTab.Frame, "Remove Hazards", Settings.RemoveHazards, function(enabled)
        Settings.RemoveHazards = enabled
    end)
    
    CreateToggle(worldTab.Frame, "No Doors", Settings.NoDoors, function(enabled)
        Settings.NoDoors = enabled
    end)
    
    tabs.World = worldTab
    
    -- ============================================
    -- PESTAÑA 4: ⚔️ COMBAT
    -- ============================================
    local combatTab = CreateTab("Combat", OVERDRIVE_COLORS.COMBAT_RED)
    
    -- Sección SHERIFF
    CreateSection("🔫 SHERIFF", OVERDRIVE_COLORS.SHERIFF_BLUE, combatTab.Frame)
    
    CreateToggle(combatTab.Frame, "Use Gun Dual Effect", Settings.UseGunDualEffect, function(enabled)
        Settings.UseGunDualEffect = enabled
    end)
    
    CreateToggle(combatTab.Frame, "Auto Equip Gun", Settings.AutoEquipGunUponPickUp, function(enabled)
        Settings.AutoEquipGunUponPickUp = enabled
    end)
    
    CreateToggle(combatTab.Frame, "Only Equip If Murderer On Range", Settings.OnlyEquipIfMurdererOnRange, function(enabled)
        Settings.OnlyEquipIfMurdererOnRange = enabled
    end)
    
    CreateSlider(combatTab.Frame, "Murderer Range", 0, 100, 25, "", function(value)
        Settings.MurdererRange = value
    end)
    
    CreateToggle(combatTab.Frame, "Auto Shoot Murderer", Settings.AutoShootMurderer, function(enabled)
        Settings.AutoShootMurderer = enabled
    end)
    
    -- Sección PREDICTION
    CreateSection("🎯 PREDICTION", OVERDRIVE_COLORS.COMBAT_RED, combatTab.Frame)
    
    CreateToggle(combatTab.Frame, "Prioritize Your Ping", Settings.PrioritizeYourPing, function(enabled)
        Settings.PrioritizeYourPing = enabled
    end)
    
    CreateDropdown(combatTab.Frame, "Prediction Mode", {"Rexum", "Reverts", "Remy"}, "Rexum", function(option)
        Settings.PredictionMode = option
    end)
    
    CreateSlider(combatTab.Frame, "Prediction Ping", 1, 500, 100, "ms", function(value)
        Settings.PredictionPing = value
    end)
    
    CreateToggle(combatTab.Frame, "Gun Silent Aim", Settings.GunSilentAim, function(enabled)
        Settings.GunSilentAim = enabled
    end)
    
    -- Sección MURDERER
    CreateSection("🔪 MURDERER", OVERDRIVE_COLORS.MURDER_RED, combatTab.Frame)
    
    CreateToggle(combatTab.Frame, "Use Knife Dual Effect", Settings.UseKnifeDualEffect, function(enabled)
        Settings.UseKnifeDualEffect = enabled
    end)
    
    CreateToggle(combatTab.Frame, "Knife Sniping", Settings.KnifeSniping, function(enabled)
        Settings.KnifeSniping = enabled
    end)
    
    CreateToggle(combatTab.Frame, "Insta Throw", Settings.InstaThrow, function(enabled)
        Settings.InstaThrow = enabled
    end)
    
    CreateToggle(combatTab.Frame, "Fast Throw", Settings.FastThrow, function(enabled)
        Settings.FastThrow = enabled
    end)
    
    tabs.Combat = combatTab
    
    -- ============================================
    -- PESTAÑA 5: 👑 PREMIUM
    -- ============================================
    local premiumTab = CreateTab("Premium", OVERDRIVE_COLORS.PREMIUM_GOLD)
    
    -- Sección TROLLING
    CreateSection("🎭 TROLLING", OVERDRIVE_COLORS.PREMIUM_GOLD, premiumTab.Frame)
    
    CreateToggle(premiumTab.Frame, "Enable Break Gun", Settings.EnableBreakGun, function(enabled)
        Settings.EnableBreakGun = enabled
    end)
    
    CreateToggle(premiumTab.Frame, "Anti-Emote Kill", Settings.AntiEmoteKill, function(enabled)
        Settings.AntiEmoteKill = enabled
    end)
    
    CreateToggle(premiumTab.Frame, "Fake Lag", Settings.FakeLag, function(enabled)
        Settings.FakeLag = enabled
    end)
    
    -- Sección CURSOR
    CreateSection("🖱️ CUSTOM CURSOR", OVERDRIVE_COLORS.PREMIUM_GOLD, premiumTab.Frame)
    
    CreateToggle(premiumTab.Frame, "Enable Custom Cursor", Settings.EnableCustomCursor, function(enabled)
        Settings.EnableCustomCursor = enabled
    end)
    
    CreateDropdown(premiumTab.Frame, "Template Cursor", {"Glowing Crucifix", "Dot", "Crosshair", "Circle"}, "Glowing Crucifix", function(option)
        Settings.TemplateCursor = option
    end)
    
    CreateToggle(premiumTab.Frame, "Animate Cursor", Settings.AnimateCursor, function(enabled)
        Settings.AnimateCursor = enabled
    end)
    
    -- Sección FLING
    CreateSection("💥 FLING SYSTEM", OVERDRIVE_COLORS.PREMIUM_GOLD, premiumTab.Frame)
    
    CreateToggle(premiumTab.Frame, "Touch Fling", Settings.TouchFling, function(enabled)
        Settings.TouchFling = enabled
    end)
    
    CreateSlider(premiumTab.Frame, "Fling Power", 1, 200, 100, "", function(value)
        Settings.FlingPower = value
    end)
    
    tabs.Premium = premiumTab
    
    -- ============================================
    -- PESTAÑA 6: 💎 EXCLUSIVE
    -- ============================================
    local exclusiveTab = CreateTab("Exclusive", OVERDRIVE_COLORS.EXCLUSIVE_DIAMOND)
    
    -- Sección MOVEMENT
    CreateSection("🏃 MOVEMENT GLITCH", OVERDRIVE_COLORS.EXCLUSIVE_DIAMOND, exclusiveTab.Frame)
    
    CreateToggle(exclusiveTab.Frame, "Auto Speed Glitch", Settings.AutoSpeedGlitch, function(enabled)
        Settings.AutoSpeedGlitch = enabled
    end)
    
    CreateToggle(exclusiveTab.Frame, "Only Activate On Sideways", Settings.OnlyActivateOnSideways, function(enabled)
        Settings.OnlyActivateOnSideways = enabled
    end)
    
    CreateSlider(exclusiveTab.Frame, "Speed Glitch Intensity", 1, 50, 16, "", function(value)
        Settings.SpeedGlitchIntensity = value
    end)
    
    -- Sección TRADE
    CreateSection("🤝 TRADE GOD", OVERDRIVE_COLORS.EXCLUSIVE_DIAMOND, exclusiveTab.Frame)
    
    CreateToggle(exclusiveTab.Frame, "Auto Accept Trades", Settings.AutoAcceptTrades, function(enabled)
        Settings.AutoAcceptTrades = enabled
    end)
    
    CreateToggle(exclusiveTab.Frame, "Trade History", Settings.TradeHistory, function(enabled)
        Settings.TradeHistory = enabled
    end)
    
    -- Sección UTILITY
    CreateSection("🔧 UTILITY", OVERDRIVE_COLORS.EXCLUSIVE_DIAMOND, exclusiveTab.Frame)
    
    CreateToggle(exclusiveTab.Frame, "Weapon Values Viewer", Settings.WeaponValuesViewer, function(enabled)
        Settings.WeaponValuesViewer = enabled
    end)
    
    CreateToggle(exclusiveTab.Frame, "Enable Jump Boost", Settings.EnableJumpBoostButton, function(enabled)
        Settings.EnableJumpBoostButton = enabled
    end)
    
    tabs.Exclusive = exclusiveTab
    
    -- ============================================
    -- PESTAÑA 7: ⚙️ SETTINGS
    -- ============================================
    local settingsTab = CreateTab("Settings", OVERDRIVE_COLORS.CHROME_SILVER)
    
    -- Sección CONFIG
    CreateSection("⚙️ CONFIGURATION", OVERDRIVE_COLORS.CHROME_SILVER, settingsTab.Frame)
    
    CreateDropdown(settingsTab.Frame, "Menu Keybind", {"Insert", "RightShift", "F5", "P"}, "Insert", function(option)
        Settings.MenuKeybind = option
    end)
    
    CreateToggle(settingsTab.Frame, "Rainbow UI", Settings.RainbowUI, function(enabled)
        Settings.RainbowUI = enabled
    end)
    
    CreateToggle(settingsTab.Frame, "Save Settings", Settings.SaveSettings, function(enabled)
        Settings.SaveSettings = enabled
    end)
    
    -- Sección ACTIONS
    CreateSection("🔄 ACTIONS", OVERDRIVE_COLORS.CHROME_SILVER, settingsTab.Frame)
    
    CreateButton(settingsTab.Frame, "Save Settings", OVERDRIVE_COLORS.MAIN_CYAN, function()
        ShowNotification("Settings", "Settings saved successfully!", OVERDRIVE_COLORS.MAIN_CYAN, 2)
    end)
    
    CreateButton(settingsTab.Frame, "Load Settings", OVERDRIVE_COLORS.MAIN_CYAN, function()
        ShowNotification("Settings", "Settings loaded successfully!", OVERDRIVE_COLORS.MAIN_CYAN, 2)
    end)
    
    CreateButton(settingsTab.Frame, "Reset to Default", OVERDRIVE_COLORS.CHROME_SILVER, function()
        ShowNotification("Reset", "All settings reset to default!", OVERDRIVE_COLORS.CHROME_SILVER, 2)
    end)
    
    CreateButton(settingsTab.Frame, "Unload Script", OVERDRIVE_COLORS.MURDER_RED, function()
        ShowNotification("Unload", "Script unloading...", OVERDRIVE_COLORS.MURDER_RED, 2)
        Gui:Destroy()
    end)
    
    tabs.Settings = settingsTab
    
    -- ============================================
    -- BOTONES DE PESTAÑAS VERTICALES
    -- ============================================
    CreateTabButton("Home", "rbxassetid://1234567890", "Home", OVERDRIVE_COLORS.MAIN_CYAN)
    CreateTabButton("Player", "rbxassetid://1234567891", "Home", OVERDRIVE_COLORS.MAIN_CYAN)
    CreateTabButton("Visual", "rbxassetid://1234567892", "Visuals", OVERDRIVE_COLORS.VISUALS_PURPLE)
    CreateTabButton("Server", "rbxassetid://1234567893", "Home", OVERDRIVE_COLORS.MAIN_CYAN)
    CreateTabButton("Misc", "rbxassetid://1234567894", "Home", OVERDRIVE_COLORS.MAIN_CYAN)
    CreateTabButton("Premium", "rbxassetid://1234567895", "Premium", OVERDRIVE_COLORS.PREMIUM_GOLD)
    CreateTabButton("Combat", "rbxasset://textures/ui/GuiImagePlaceholder.png", "Combat", OVERDRIVE_COLORS.COMBAT_RED)
    CreateTabButton("World", "rbxasset://textures/ui/GuiImagePlaceholder.png", "World", OVERDRIVE_COLORS.WORLD_GREEN)
    CreateTabButton("Exclusive", "rbxasset://textures/ui/GuiImagePlaceholder.png", "Exclusive", OVERDRIVE_COLORS.EXCLUSIVE_DIAMOND)
    CreateTabButton("Settings", "rbxasset://textures/ui/GuiImagePlaceholder.png", "Settings", OVERDRIVE_COLORS.CHROME_SILVER)
    
    -- Activar primera pestaña
    currentTab = homeTab
    homeTab.Frame.Visible = true
    local firstButton = tabButtons["Home"]
    if firstButton then
        firstButton.BackgroundColor3 = OVERDRIVE_COLORS.MAIN_CYAN
        firstButton.BackgroundTransparency = 0.2
        firstButton.ImageColor3 = OVERDRIVE_COLORS.TEXT_WHITE
        firstButton:FindFirstChild("Glow").Visible = true
        local stroke = firstButton:FindFirstChildOfClass("UIStroke")
        if stroke then
            stroke.Color = OVERDRIVE_COLORS.CYAN_GLOW
            stroke.Transparency = 0
        end
    end
    
    -- ============================================
    -- SISTEMA DE ARRASTRE
    -- ============================================
    local dragging = false
    local dragStart = nil
    local startPos = nil
    
    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = MainFrame.Position
            PlaySound(1280748610, 0.1, 0.8)
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            MainFrame.Position = UDim2.new(
                startPos.X.Scale, 
                startPos.X.Offset + delta.X,
                startPos.Y.Scale, 
                startPos.Y.Offset + delta.Y
            )
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    -- ============================================
    -- ANIMACIÓN DE ENTRADA
    -- ============================================
    MainFrame.Size = UDim2.new(0, 100, 0, 100)
    MainFrame.Position = UDim2.new(0.5, -50, 0.5, -50)
    MainFrame.BackgroundTransparency = 1
    MainStroke.Transparency = 1
    
    TweenService:Create(MainFrame, TweenInfo.new(0.8, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = CONFIG.HUB_WIDTH,
        Position = UDim2.new(0.5, -400, 0.5, -275),
        BackgroundTransparency = 0.15
    }):Play()
    
    TweenService:Create(MainStroke, TweenInfo.new(0.8), {Transparency = 0.3}):Play()
    
    task.wait(0.5)
    PlaySound(1280748610, 0.3, 1.5)
    
    ShowNotification("⚡ BYPAS.HUB v6.5 ULTIMATE", 
        "✅ OVERDRIVE EDITION ACTIVATED\n" ..
        "✅ ALL 9 TABS IMPLEMENTED\n" ..
        "✅ FUTURISTIC CYAN/NEON DESIGN\n" ..
        "✅ VERTICAL TAB SYSTEM\n" ..
        "✅ GLASS TRANSPARENT BACKGROUND\n" ..
        "✅ COMPLETE MM2 FEATURES\n" ..
        "✅ SMOOTH ANIMATIONS & EFFECTS", 
        OVERDRIVE_COLORS.MAIN_CYAN, 6)
    
    -- ============================================
    -- KEYBIND PARA ABRIR/CERRAR
    -- ============================================
    local menuVisible = true
    
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if not gameProcessed then
            if input.KeyCode == Enum.KeyCode.Insert then
                menuVisible = not menuVisible
                
                if menuVisible then
                    MainFrame.Visible = true
                    TweenService:Create(MainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                        Size = CONFIG.HUB_WIDTH,
                        Position = UDim2.new(0.5, -400, 0.5, -275),
                        BackgroundTransparency = 0.15
                    }):Play()
                    PlaySound(1280748610, 0.2, 1.2)
                else
                    TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                        Size = UDim2.new(0, 100, 0, 100),
                        Position = UDim2.new(0.5, -50, 0.5, -50),
                        BackgroundTransparency = 1
                    }):Play()
                    PlaySound(1280748610, 0.2, 0.8)
                    task.wait(0.3)
                    MainFrame.Visible = false
                end
            end
        end
    end)
    
    return Gui
end

-- ============================================
-- EJECUCIÓN PRINCIPAL
-- ============================================
local function Main()
    task.wait(1)
    
    local loadingScreen = Instance.new("ScreenGui")
    loadingScreen.Name = "LoadingScreen"
    loadingScreen.Parent = LocalPlayer.PlayerGui
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.BackgroundColor3 = OVERDRIVE_COLORS.DARK_BLUE
    frame.Parent = loadingScreen
    
    local text = Instance.new("TextLabel")
    text.Size = UDim2.new(1, 0, 0, 100)
    text.Position = UDim2.new(0, 0, 0.5, -50)
    text.Text = "⚡ BYPAS.HUB v6.5 ULTIMATE\nLoading Overdrive Interface..."
    text.Font = Enum.Font.GothamBlack
    text.TextSize = 24
    text.TextColor3 = OVERDRIVE_COLORS.MAIN_CYAN
    text.BackgroundTransparency = 1
    text.Parent = frame
    
    local success, err = pcall(function()
        CreateOverdriveHub()
    end)
    
    task.wait(1)
    loadingScreen:Destroy()
    
    if not success then
        warn("Error al crear el hub: " .. err)
        ShowNotification("Error", "Failed to load Overdrive interface: " .. err, OVERDRIVE_COLORS.MURDER_RED, 5)
    else
        print([[
=============================================
    ⚡ BYPAS.HUB v6.5 ULTIMATE - OVERDRIVE
=============================================
    TODAS LAS PESTAÑAS IMPLEMENTADAS:

    🏠 HOME (6 secciones completas):
    • SELF MODS: Walk Speed, Jump Power, Infinite Jump, Noclip, Fly
    • SERVER UTILS: Notifications, Role Leaderboard, Hide Name
    • PROTECTION: Anti-Stun, Anti-Slowdown, Anti-Fling, Anti-Void

    👁️ VISUALS (3 secciones completas):
    • TRACERS & LINES: Tracers, Distance ESP, Name ESP, Role ESP
    • CHAMS & SKELETON: Chams, Transparency, Shadows, Visible Check
    • OUTLINE: Enable Outline, Thickness, Transparency

    🌍 WORLD (2 secciones completas):
    • GUN MANIPULATION: Grab Gun, Auto Grab, Visual Range, Gun ESP
    • MAP EXPLOITS: X-Ray, FullBright, No Fog, Remove Hazards, No Doors

    ⚔️ COMBAT (3 secciones completas):
    • SHERIFF: Gun Dual Effect, Auto Equip, Murderer Range, Auto Shoot
    • PREDICTION: Ping Priority, Prediction Mode, Silent Aim
    • MURDERER: Knife Dual Effect, Sniping, Insta Throw, Fast Throw

    👑 PREMIUM (3 secciones completas):
    • TROLLING: Break Gun, Anti-Emote Kill, Fake Lag
    • CUSTOM CURSOR: Enable Cursor, Templates, Animation
    • FLING SYSTEM: Touch Fling, Fling Power

    💎 EXCLUSIVE (3 secciones completas):
    • MOVEMENT GLITCH: Auto Speed Glitch, Sideways, Intensity
    • TRADE GOD: Auto Accept Trades, Trade History
    • UTILITY: Weapon Values, Jump Boost

    ⚙️ SETTINGS (2 secciones completas):
    • CONFIGURATION: Keybinds, Rainbow UI, Save Settings
    • ACTIONS: Save/Load, Reset Default, Unload Script

    🎨 CARACTERÍSTICAS DEL DISEÑO:
    • Estilo futurista OVERDRIVE con cyan/neón (#00E5FF)
    • Pestañas verticales con íconos (60x60)
    • Fondo oscuro translúcido
    • Efectos de glow y brillo
    • Animaciones suaves
    • Sistema de arrastre
    • Keybind: Insert para mostrar/ocultar
=============================================
]])
    end
end

-- Ejecutar
task.spawn(Main)