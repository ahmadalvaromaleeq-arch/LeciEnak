-- LeciEnak 1.0 - South Bronx Hitbox Expander + ANTI-BAN + UI TOGGLE
-- 🌸 PREMIUM SCRIPT BY LECIENAK
-- ⚠️ PERINGATAN: Penggunaan berisiko ban permanen

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- ============================================================
-- KONFIGURASI LECIENAK 1.0
-- ============================================================
local EXPAND_FACTOR = 1.5
local ENABLED = true
local TOGGLE_KEY = Enum.KeyCode.X -- Tombol untuk toggle hitbox
local UI_TOGGLE_KEY = Enum.KeyCode.Z -- Tombol untuk minimize/maximize UI
local UI_VISIBLE = true -- Status UI

-- ============================================================
-- WARNA UI (PINK SALMON) - LECIENAK EDITION
-- ============================================================
local COLORS = {
    Primary = Color3.fromRGB(255, 160, 160),    -- Pink Salmon utama
    PrimaryDark = Color3.fromRGB(200, 100, 100), -- Pink Salmon gelap
    PrimaryLight = Color3.fromRGB(255, 200, 200), -- Pink Salmon terang
    Background = Color3.fromRGB(30, 20, 25),    -- Background gelap dengan sentuhan pink
    BackgroundDark = Color3.fromRGB(20, 15, 20),
    Text = Color3.fromRGB(255, 255, 255),
    TextDark = Color3.fromRGB(200, 180, 180),
    Success = Color3.fromRGB(0, 255, 100),
    Danger = Color3.fromRGB(255, 80, 80),
    Accent = Color3.fromRGB(255, 120, 120),
}

-- ============================================================
-- MEMBUAT UI SCRIPT LECIENAK 1.0
-- ============================================================

local function createUI()
    -- Hapus UI lama jika ada
    local oldUI = player.PlayerGui:FindFirstChild("LeciEnakUI")
    if oldUI then oldUI:Destroy() end
    
    -- Buat ScreenGui
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "LeciEnakUI"
    screenGui.Parent = player.PlayerGui
    screenGui.ResetOnSpawn = false
    
    -- Buat Frame utama dengan warna pink salmon
    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "MainFrame"
    mainFrame.Parent = screenGui
    mainFrame.Size = UDim2.new(0, 300, 0, 220)
    mainFrame.Position = UDim2.new(0.02, 0, 0.5, -110)
    mainFrame.BackgroundColor3 = COLORS.Background
    mainFrame.BackgroundTransparency = 0.1
    mainFrame.BorderSizePixel = 2
    mainFrame.BorderColor3 = COLORS.Primary
    mainFrame.ClipsDescendants = true
    
    -- Buat sudut melengkung (UICorner)
    local corner = Instance.new("UICorner")
    corner.Parent = mainFrame
    corner.CornerRadius = UDim.new(0, 12)
    
    -- Buat Stroke (garis tepi glow) dengan warna pink salmon
    local stroke = Instance.new("UIStroke")
    stroke.Parent = mainFrame
    stroke.Color = COLORS.Primary
    stroke.Thickness = 2
    stroke.Transparency = 0.2
    
    -- Gradient efek di bagian atas
    local gradient = Instance.new("UIGradient")
    gradient.Parent = mainFrame
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, COLORS.PrimaryDark),
        ColorSequenceKeypoint.new(0.3, COLORS.Background),
        ColorSequenceKeypoint.new(1, COLORS.BackgroundDark)
    })
    gradient.Rotation = 90
    
    -- Judul UI dengan background pink salmon - LECIENAK
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Parent = mainFrame
    titleLabel.Size = UDim2.new(1, 0, 0, 35)
    titleLabel.Position = UDim2.new(0, 0, 0, 0)
    titleLabel.BackgroundColor3 = COLORS.Primary
    titleLabel.BackgroundTransparency = 0.15
    titleLabel.Text = "🌸 LECIENAK 1.0"
    titleLabel.TextColor3 = COLORS.Text
    titleLabel.TextSize = 16
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextScaled = false
    
    -- Subtitle
    local subTitle = Instance.new("TextLabel")
    subTitle.Parent = titleLabel
    subTitle.Size = UDim2.new(1, 0, 0, 15)
    subTitle.Position = UDim2.new(0, 0, 0, 20)
    subTitle.BackgroundTransparency = 1
    subTitle.Text = "⚡ South Bronx Hitbox Expander"
    subTitle.TextColor3 = COLORS.TextDark
    subTitle.TextSize = 9
    subTitle.Font = Enum.Font.Gotham
    
    -- Tombol Close (X) di pojok kanan atas
    local closeButton = Instance.new("TextButton")
    closeButton.Parent = titleLabel
    closeButton.Size = UDim2.new(0, 28, 0, 28)
    closeButton.Position = UDim2.new(1, -30, 0, 3)
    closeButton.BackgroundColor3 = COLORS.Danger
    closeButton.BackgroundTransparency = 0.3
    closeButton.Text = "✕"
    closeButton.TextColor3 = COLORS.Text
    closeButton.TextSize = 14
    closeButton.Font = Enum.Font.GothamBold
    closeButton.BorderSizePixel = 0
    
    local closeCorner = Instance.new("UICorner")
    closeCorner.Parent = closeButton
    closeCorner.CornerRadius = UDim.new(0, 4)
    
    -- Tombol Minimize (_) di pojok kanan
    local minimizeButton = Instance.new("TextButton")
    minimizeButton.Parent = titleLabel
    minimizeButton.Size = UDim2.new(0, 28, 0, 28)
    minimizeButton.Position = UDim2.new(1, -60, 0, 3)
    minimizeButton.BackgroundColor3 = COLORS.Primary
    minimizeButton.BackgroundTransparency = 0.3
    minimizeButton.Text = "─"
    minimizeButton.TextColor3 = COLORS.Text
    minimizeButton.TextSize = 14
    minimizeButton.Font = Enum.Font.GothamBold
    minimizeButton.BorderSizePixel = 0
    
    local minCorner = Instance.new("UICorner")
    minCorner.Parent = minimizeButton
    minCorner.CornerRadius = UDim.new(0, 4)
    
    -- Status Label (ON/OFF) - LECIENAK
    local statusLabel = Instance.new("TextLabel")
    statusLabel.Parent = mainFrame
    statusLabel.Name = "StatusLabel"
    statusLabel.Size = UDim2.new(1, 0, 0, 25)
    statusLabel.Position = UDim2.new(0, 0, 0, 38)
    statusLabel.BackgroundColor3 = COLORS.BackgroundDark
    statusLabel.BackgroundTransparency = 0.5
    statusLabel.Text = ENABLED and "🌸 STATUS: ✅ ACTIVE" or "🌸 STATUS: ❌ INACTIVE"
    statusLabel.TextColor3 = ENABLED and COLORS.Success or COLORS.Danger
    statusLabel.TextSize = 12
    statusLabel.Font = Enum.Font.GothamBold
    statusLabel.TextScaled = false
    
    -- Frame untuk konten
    local contentFrame = Instance.new("Frame")
    contentFrame.Parent = mainFrame
    contentFrame.Name = "ContentFrame"
    contentFrame.Size = UDim2.new(1, 0, 1, -66)
    contentFrame.Position = UDim2.new(0, 0, 0, 66)
    contentFrame.BackgroundColor3 = COLORS.Background
    contentFrame.BackgroundTransparency = 0.3
    
    -- Label Expand Factor - LECIENAK
    local factorLabel = Instance.new("TextLabel")
    factorLabel.Parent = contentFrame
    factorLabel.Size = UDim2.new(0.5, -10, 0, 20)
    factorLabel.Position = UDim2.new(0, 5, 0, 5)
    factorLabel.BackgroundTransparency = 1
    factorLabel.Text = "🌸 Expand: " .. EXPAND_FACTOR .. "x"
    factorLabel.TextColor3 = COLORS.TextDark
    factorLabel.TextSize = 11
    factorLabel.Font = Enum.Font.Gotham
    factorLabel.TextXAlignment = Enum.TextXAlignment.Left
    
    -- Slider untuk mengatur EXPAND_FACTOR dengan warna pink salmon
    local sliderFrame = Instance.new("Frame")
    sliderFrame.Parent = contentFrame
    sliderFrame.Size = UDim2.new(0.5, -10, 0, 16)
    sliderFrame.Position = UDim2.new(0.5, 5, 0, 5)
    sliderFrame.BackgroundColor3 = COLORS.PrimaryDark
    sliderFrame.BackgroundTransparency = 0.4
    
    local sliderCorner = Instance.new("UICorner")
    sliderCorner.Parent = sliderFrame
    sliderCorner.CornerRadius = UDim.new(0, 8)
    
    -- Slider fill (menunjukkan posisi) dengan warna pink salmon
    local sliderFill = Instance.new("Frame")
    sliderFill.Parent = sliderFrame
    sliderFill.Name = "SliderFill"
    sliderFill.Size = UDim2.new((EXPAND_FACTOR - 1) / 3, 0, 1, 0)
    sliderFill.BackgroundColor3 = COLORS.Primary
    sliderFill.BackgroundTransparency = 0.2
    
    local fillCorner = Instance.new("UICorner")
    fillCorner.Parent = sliderFill
    fillCorner.CornerRadius = UDim.new(0, 8)
    
    -- Glow effect pada slider fill
    local glow = Instance.new("UIGradient")
    glow.Parent = sliderFill
    glow.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, COLORS.PrimaryLight),
        ColorSequenceKeypoint.new(1, COLORS.Primary)
    })
    glow.Rotation = 0
    
    -- Tombol - dengan warna pink salmon - LECIENAK
    local minusButton = Instance.new("TextButton")
    minusButton.Parent = contentFrame
    minusButton.Size = UDim2.new(0, 32, 0, 28)
    minusButton.Position = UDim2.new(0, 5, 0, 32)
    minusButton.BackgroundColor3 = COLORS.PrimaryDark
    minusButton.BackgroundTransparency = 0.3
    minusButton.Text = "−"
    minusButton.TextColor3 = COLORS.Text
    minusButton.TextSize = 18
    minusButton.Font = Enum.Font.GothamBold
    minusButton.BorderSizePixel = 0
    
    local minusCorner = Instance.new("UICorner")
    minusCorner.Parent = minusButton
    minusCorner.CornerRadius = UDim.new(0, 6)
    
    -- Display factor dengan warna pink salmon - LECIENAK
    local factorDisplay = Instance.new("TextLabel")
    factorDisplay.Parent = contentFrame
    factorDisplay.Name = "FactorDisplay"
    factorDisplay.Size = UDim2.new(0.22, 0, 0, 28)
    factorDisplay.Position = UDim2.new(0.33, 0, 0, 32)
    factorDisplay.BackgroundColor3 = COLORS.BackgroundDark
    factorDisplay.BackgroundTransparency = 0.3
    factorDisplay.Text = string.format("%.1f", EXPAND_FACTOR) .. "x"
    factorDisplay.TextColor3 = COLORS.PrimaryLight
    factorDisplay.TextSize = 13
    factorDisplay.Font = Enum.Font.GothamBold
    
    local factorCorner = Instance.new("UICorner")
    factorCorner.Parent = factorDisplay
    factorCorner.CornerRadius = UDim.new(0, 6)
    
    -- Tombol + dengan warna pink salmon - LECIENAK
    local plusButton = Instance.new("TextButton")
    plusButton.Parent = contentFrame
    plusButton.Size = UDim2.new(0, 32, 0, 28)
    plusButton.Position = UDim2.new(0.57, 0, 0, 32)
    plusButton.BackgroundColor3 = COLORS.PrimaryDark
    plusButton.BackgroundTransparency = 0.3
    plusButton.Text = "+"
    plusButton.TextColor3 = COLORS.Text
    plusButton.TextSize = 18
    plusButton.Font = Enum.Font.GothamBold
    plusButton.BorderSizePixel = 0
    
    local plusCorner = Instance.new("UICorner")
    plusCorner.Parent = plusButton
    plusCorner.CornerRadius = UDim.new(0, 6)
    
    -- Tombol Toggle dengan warna pink salmon - LECIENAK
    local toggleButton = Instance.new("TextButton")
    toggleButton.Parent = contentFrame
    toggleButton.Name = "ToggleButton"
    toggleButton.Size = UDim2.new(0.38, -10, 0, 28)
    toggleButton.Position = UDim2.new(0.62, 5, 0, 32)
    toggleButton.BackgroundColor3 = ENABLED and COLORS.Success or COLORS.Danger
    toggleButton.BackgroundTransparency = 0.2
    toggleButton.Text = ENABLED and "🌸 TURN OFF" or "🌸 TURN ON"
    toggleButton.TextColor3 = COLORS.Text
    toggleButton.TextSize = 11
    toggleButton.Font = Enum.Font.GothamBold
    toggleButton.BorderSizePixel = 0
    
    local toggleCorner = Instance.new("UICorner")
    toggleCorner.Parent = toggleButton
    toggleCorner.CornerRadius = UDim.new(0, 6)
    
    -- Credit LECIENAK
    local creditLabel = Instance.new("TextLabel")
    creditLabel.Parent = contentFrame
    creditLabel.Size = UDim2.new(1, 0, 0, 15)
    creditLabel.Position = UDim2.new(0, 0, 0, 65)
    creditLabel.BackgroundTransparency = 1
    creditLabel.Text = "🌸 LeciEnak 1.0 | X: Toggle | Z: Hide UI"
    creditLabel.TextColor3 = COLORS.TextDark
    creditLabel.TextSize = 9
    creditLabel.Font = Enum.Font.Gotham
    
    -- ============================================================
    -- ANIMASI UI (PINK SALMON THEME) - LECIENAK
    -- ============================================================
    
    -- Animasi hover untuk tombol
    local function addHoverEffect(button, hoverColor, normalColor)
        button.MouseEnter:Connect(function()
            button.BackgroundTransparency = 0.1
            if hoverColor then
                button.BackgroundColor3 = hoverColor
            end
        end)
        button.MouseLeave:Connect(function()
            button.BackgroundTransparency = 0.3
            if normalColor then
                button.BackgroundColor3 = normalColor
            end
        end)
    end
    
    -- Terapkan efek hover
    addHoverEffect(closeButton, COLORS.Danger, COLORS.Danger)
    addHoverEffect(minimizeButton, COLORS.Primary, COLORS.Primary)
    addHoverEffect(plusButton, COLORS.Primary, COLORS.PrimaryDark)
    addHoverEffect(minusButton, COLORS.Primary, COLORS.PrimaryDark)
    addHoverEffect(toggleButton, ENABLED and COLORS.Success or COLORS.Danger, ENABLED and COLORS.Success or COLORS.Danger)
    
    -- ============================================================
    -- UI FUNCTIONS - LECIENAK
    -- ============================================================
    
    -- Fungsi untuk toggle UI
    local function toggleUI()
        UI_VISIBLE = not UI_VISIBLE
        mainFrame.Visible = UI_VISIBLE
        print("[LeciEnak] UI Visible:", UI_VISIBLE)
    end
    
    -- Fungsi untuk toggle hitbox
    local function toggleHitbox()
        ENABLED = not ENABLED
        
        -- Update UI
        statusLabel.Text = ENABLED and "🌸 STATUS: ✅ ACTIVE" or "🌸 STATUS: ❌ INACTIVE"
        statusLabel.TextColor3 = ENABLED and COLORS.Success or COLORS.Danger
        toggleButton.Text = ENABLED and "🌸 TURN OFF" or "🌸 TURN ON"
        toggleButton.BackgroundColor3 = ENABLED and COLORS.Success or COLORS.Danger
        
        -- Jalankan expand
        if ENABLED then
            print("[LeciEnak] Hitbox EXPANDER: ON")
            expandHitboxes()
            expandWeaponHitboxes()
        else
            print("[LeciEnak] Hitbox EXPANDER: OFF")
            expandHitboxes()
            expandWeaponHitboxes()
        end
    end
    
    -- Fungsi untuk update expand factor
    local function updateFactor(newFactor)
        EXPAND_FACTOR = math.clamp(newFactor, 1.0, 4.0)
        factorDisplay.Text = string.format("%.1f", EXPAND_FACTOR) .. "x"
        sliderFill.Size = UDim2.new((EXPAND_FACTOR - 1) / 3, 0, 1, 0)
        
        -- Update jika sedang aktif
        if ENABLED then
            expandHitboxes()
            expandWeaponHitboxes()
        end
    end
    
    -- ============================================================
    -- UI EVENTS - LECIENAK
    -- ============================================================
    
    -- Close button
    closeButton.MouseButton1Click:Connect(function()
        screenGui:Destroy()
        print("[LeciEnak] UI ditutup")
    end)
    
    -- Minimize button (sama dengan toggle UI)
    minimizeButton.MouseButton1Click:Connect(toggleUI)
    
    -- Toggle button
    toggleButton.MouseButton1Click:Connect(toggleHitbox)
    
    -- Plus button
    plusButton.MouseButton1Click:Connect(function()
        updateFactor(EXPAND_FACTOR + 0.1)
    end)
    
    -- Minus button
    minusButton.MouseButton1Click:Connect(function()
        updateFactor(EXPAND_FACTOR - 0.1)
    end)
    
    -- Keybind untuk toggle UI (Z)
    game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.KeyCode == UI_TOGGLE_KEY then
            toggleUI()
        end
        if input.KeyCode == TOGGLE_KEY then
            toggleHitbox()
        end
    end)
    
    -- Return UI elements yang diperlukan
    return {
        ScreenGui = screenGui,
        MainFrame = mainFrame,
        StatusLabel = statusLabel,
        ToggleButton = toggleButton,
        ToggleUI = toggleUI,
        ToggleHitbox = toggleHitbox,
        UpdateFactor = updateFactor
    }
end

-- ============================================================
-- ANTI BAN BYPASS – STABLE VERSION - LECIENAK
-- ============================================================

-- 1. Matikan prompt kick/error
local function disableClientFileCheck()
    pcall(function()
        local gui = game:GetService("CoreGui"):FindFirstChild("RobloxPromptGui")
        if gui then gui:Destroy() end
        local kick = game:GetService("CoreGui"):FindFirstChild("KickMessage")
        if kick then kick:Destroy() end
    end)
end

-- 2. Anti AFK manual
local function manualAntiAFK()
    local function simulateMove()
        local char = player.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.CFrame = hrp.CFrame + Vector3.new(0.01, 0, 0)
            task.wait(0.05)
            hrp.CFrame = hrp.CFrame - Vector3.new(0.01, 0, 0)
        end
    end
    player.Idled:Connect(function()
        simulateMove()
    end)
end

-- 3. Handler Error 267
local function handleError267()
    pcall(function()
        local msg = game:GetService("CoreGui"):FindFirstChild("RobloxPromptGui")
        if msg then msg:Destroy() end
    end)
end

-- 4. Safe FireServer
local function safeFireServer(remote, itemName)
    local success, err = pcall(function()
        remote:FireServer(itemName)
    end)
    if not success then
        pcall(function()
            remote:InvokeServer(itemName)
        end)
    end
end

-- 5. Cegah detection
local function preventDetection()
    pcall(function()
        for _, obj in pairs(getgc(true)) do
            if type(obj) == "table" then
                local detectFuncs = {"Detected", "Kill", "Ban", "Check", "Validate", "IsCheater"}
                for _, name in ipairs(detectFuncs) do
                    local func = rawget(obj, name)
                    if type(func) == "function" then
                        hookfunction(func, newcclosure(function(...)
                            return false
                        end))
                    end
                end
            end
        end
    end)
end

-- 6. Nonaktifkan remote mencurigakan
local function disableSuspiciousRemotes()
    pcall(function()
        for _, obj in pairs(getgc(true)) do
            if type(obj) == "table" and obj.Name and type(obj.Name) == "string" then
                if obj.Name:lower():find("detect") or 
                   obj.Name:lower():find("ban") or 
                   obj.Name:lower():find("anti") or
                   obj.Name:lower():find("cheat") then
                    
                    if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
                        obj.OnServerEvent:Connect(function()
                            return
                        end)
                    end
                end
            end
        end
    end)
end

-- 7. Prevent kick
local function preventKick()
    pcall(function()
        game:GetService("Players").LocalPlayer.Kick = function() 
            print("[LeciEnak] Mencegah kick!") 
            return false 
        end
    end)
end

-- Jalankan semua bypass
pcall(disableClientFileCheck)
pcall(manualAntiAFK)
pcall(preventDetection)
pcall(disableSuspiciousRemotes)
pcall(preventKick)

-- Loop untuk handle Error 267
task.spawn(function()
    while true do
        task.wait(15)
        pcall(handleError267)
    end
end)

print("[LeciEnak] Anti-Ban sistem perlindungan STABLE aktif!")

-- ============================================================
-- SISTEM HITBOX EXPANDER - LECIENAK
-- ============================================================

local function expandHitboxes()
    if not character or not character.Parent then return end
    
    local parts = character:GetDescendants()
    
    for _, part in ipairs(parts) do
        if part:IsA("BasePart") then
            if not part:GetAttribute("OriginalSize") then
                part:SetAttribute("OriginalSize", part.Size)
            end
            
            if ENABLED then
                local originalSize = part:GetAttribute("OriginalSize")
                if originalSize then
                    part.Size = originalSize * EXPAND_FACTOR
                end
            else
                local originalSize = part:GetAttribute("OriginalSize")
                if originalSize then
                    part.Size = originalSize
                end
            end
        end
    end
end

local function expandWeaponHitboxes()
    local tool = player.Character and player.Character:FindFirstChildOfClass("Tool")
    if not tool then return end
    
    local toolParts = tool:GetDescendants()
    for _, part in ipairs(toolParts) do
        if part:IsA("BasePart") then
            if not part:GetAttribute("OriginalSize") then
                part:SetAttribute("OriginalSize", part.Size)
            end
            
            if ENABLED then
                local originalSize = part:GetAttribute("OriginalSize")
                if originalSize then
                    part.Size = originalSize * EXPAND_FACTOR
                end
            else
                local originalSize = part:GetAttribute("OriginalSize")
                if originalSize then
                    part.Size = originalSize
                end
            end
        end
    end
end

-- ============================================================
-- EVENT HANDLERS - LECIENAK
-- ============================================================

-- Character change handler
player.CharacterAdded:Connect(function(newCharacter)
    character = newCharacter
    humanoid = character:WaitForChild("Humanoid")
    task.wait(0.5)
    expandHitboxes()
end)

-- Monitor new parts
local function onPartAdded(part)
    if part:IsA("BasePart") and ENABLED then
        task.wait(0.1)
        if not part:GetAttribute("OriginalSize") then
            part:SetAttribute("OriginalSize", part.Size)
        end
        part.Size = part.Size * EXPAND_FACTOR
    end
end

character.DescendantAdded:Connect(onPartAdded)

-- Weapon monitoring
local function onToolEquipped(tool)
    if tool then
        task.wait(0.2)
        expandWeaponHitboxes()
        tool.DescendantAdded:Connect(function(part)
            if part:IsA("BasePart") and ENABLED then
                task.wait(0.1)
                if not part:GetAttribute("OriginalSize") then
                    part:SetAttribute("OriginalSize", part.Size)
                end
                part.Size = part.Size * EXPAND_FACTOR
            end
        end)
    end
end

player.CharacterAdded:Connect(function(char)
    char:WaitForChild("Humanoid").Equipped:Connect(onToolEquipped)
end)

-- ============================================================
-- INISIALISASI - LECIENAK 1.0
-- ============================================================

-- Buat UI dengan warna pink salmon
local ui = createUI()

print("========================================")
print("  🌸 LECIENAK 1.0")
print("  ⚡ South Bronx Hitbox Expander")
print("  [Anti-Ban STABLE: ACTIVE]")
print("  [UI: ACTIVE - PINK SALMON THEME]")
print("  Press X to toggle hitbox expansion")
print("  Press Z to hide/show UI")
print("  Current state:", ENABLED and "ON" or "OFF")
print("  ⚠️ USE AT YOUR OWN RISK!")
print("  📌 Created by LeciEnak")
print("========================================")

-- Initial expansion
task.wait(1)
expandHitboxes()
