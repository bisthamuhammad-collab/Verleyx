-- ==============================================
-- OLLIE'S UNIVERSAL GLIDE TP TEMPLATE
-- ==============================================
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

-- ==========================================
-- UBAH BAGIAN INI SESUAI KEBUTUHAN LU
-- ==========================================
local TARGET_NAME = "TrailsShop" -- Nama objek yang mau dituju (bisa kosongin kalo pake posisi)
local TARGET_POS = nil            -- Kalo mau pake posisi manual, isi Vector3.new(X, Y, Z)
local GLIDE_SPEED = 1.0           -- Durasi (makin kecil makin cepet)

-- Bikin UI Tombol
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.Name = "OllieGlideTP"
ScreenGui.ResetOnSpawn = false

local Btn = Instance.new("TextButton")
Btn.Parent = ScreenGui
Btn.Size = UDim2.new(0, 120, 0, 50)
Btn.Position = UDim2.new(0, 20, 0.5, -25)
Btn.BackgroundColor3 = Color3.fromRGB(0, 150, 200)
Btn.Text = "GLIDE TP"
Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
Btn.Font = Enum.Font.SourceSansBold
Btn.TextSize = 12
Btn.BorderSizePixel = 2
Btn.Active = true
Btn.Draggable = true

-- Fungsi Nyari Target
local function findTargetPos()
    if TARGET_POS then return TARGET_POS end
    if TARGET_NAME then
        local target = Workspace:FindFirstChild(TARGET_NAME, true) -- Nyari ke semua folder
        if target and (target:IsA("Model") or target:IsA("BasePart")) then
            return target:GetPivot().Position
        end
    end
    return nil
end

-- Fungsi Glide
local function doGlide()
    local targetPos = findTargetPos()
    if not targetPos then
        Btn.Text = "TARGET GA ADA"
        task.wait(2)
        Btn.Text = "GLIDE TP"
        return
    end

    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local hrp = char.HumanoidRootPart
    local humanoid = char:FindFirstChildOfClass("Humanoid")

    humanoid.PlatformStand = true
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then part.CanCollide = false end
    end

    local startPos = hrp.Position
    local midPos = startPos:Lerp(targetPos, 0.5) + Vector3.new(0, 20, 0)
    local endPos = targetPos + Vector3.new(0, 5, 0)

    Btn.Text = "MELUNCUR..."
    Btn.BackgroundColor3 = Color3.fromRGB(200, 100, 0)

    local tweenInfo = TweenInfo.new(GLIDE_SPEED, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    
    -- Fase 1
    local t1 = TweenService:Create(hrp, tweenInfo, {CFrame = CFrame.new(midPos)})
    t1:Play(); t1.Completed:Wait()
    
    -- Fase 2
    local t2 = TweenService:Create(hrp, tweenInfo, {CFrame = CFrame.new(endPos)})
    t2:Play(); t2.Completed:Wait()

    humanoid.PlatformStand = false
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then part.CanCollide = true end
    end

    Btn.Text = "MENDARAT!"
    Btn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    task.wait(1)
    Btn.Text = "GLIDE TP"
    Btn.BackgroundColor3 = Color3.fromRGB(0, 150, 200)
end

Btn.MouseButton1Click:Connect(doGlide)
print("Universal Glide Loaded!")
