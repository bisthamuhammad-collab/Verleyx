-- ==============================================
-- OLLIE'S FAST AESTHETIC GLIDE TP
-- ==============================================
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

local TARGET_PATH = {"LaneMap", "Lobby", "Shops", "TrailsShop"}

-- UI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game:GetService("CoreGui")

local Btn = Instance.new("TextButton")
Btn.Parent = ScreenGui
Btn.Size = UDim2.new(0, 150, 0, 50)
Btn.Position = UDim2.new(0, 20, 0.5, -25)
Btn.BackgroundColor3 = Color3.fromRGB(0, 150, 200)
Btn.Text = "GLIDE KENCENG"
Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
Btn.Font = Enum.Font.SourceSansBold
Btn.TextSize = 12
Btn.BorderSizePixel = 2
Btn.Active = true
Btn.Draggable = true

local function findTarget()
    local current = Workspace
    for _, name in ipairs(TARGET_PATH) do
        current = current:FindFirstChild(name)
        if not current then return nil end
    end
    return current
end

local function glideTeleport()
    local target = findTarget()
    if not target then
        Btn.Text = "TOKO GA ADA"
        task.wait(2)
        Btn.Text = "GLIDE KENCENG"
        return
    end

    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local hrp = char.HumanoidRootPart
    local humanoid = char:FindFirstChildOfClass("Humanoid")

    -- Kunci pergerakan fisik
    humanoid.PlatformStand = true
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = false 
        end
    end

    local startPos = hrp.Position
    local targetPos = target:GetPivot().Position

    -- Titik Tengah (Naik dikit 20 studs buat terbang lurus)
    local midPos = startPos:Lerp(targetPos, 0.5) + Vector3.new(0, 20, 0)
    -- Titik Akhir (5 studs di atas atap toko biar mendarat mulus)
    local endPos = targetPos + Vector3.new(0, 5, 0)

    Btn.Text = "MELUNCUR..."
    Btn.BackgroundColor3 = Color3.fromRGB(200, 100, 0)

    -- KECEPATAN DIUBAH DI SINI (1.2 detik)
    local tweenInfo = TweenInfo.new(
        1.2, -- Dari 2.5 jadi 1.2 (Lebih cepet)
        Enum.EasingStyle.Quad, 
        Enum.EasingDirection.Out
    )

    -- Tween 1: Naik & Meluncur ke Titik Tengah
    local tween1 = TweenService:Create(hrp, tweenInfo, {CFrame = CFrame.new(midPos)})
    tween1:Play()
    tween1.Completed:Wait()

    -- Tween 2: Turun & Mendarat ke Toko
    local tween2 = TweenService:Create(hrp, tweenInfo, {CFrame = CFrame.new(endPos)})
    tween2:Play()
    tween2.Completed:Wait()

    -- Balikin kondisi normal
    humanoid.PlatformStand = false
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = true
        end
    end

    Btn.Text = "MENDARAT!"
    Btn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    task.wait(1)
    Btn.Text = "GLIDE KENCENG"
    Btn.BackgroundColor3 = Color3.fromRGB(0, 150, 200)
end

Btn.MouseButton1Click:Connect(glideTeleport)
print("Fast Glide TP Loaded!")
