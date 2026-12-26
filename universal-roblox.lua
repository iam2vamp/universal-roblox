local function d(t, k)
    local out = {}
    for i = 1, #t do
        local c = t[i]
        local kk = k[(i - 1) % #k + 1]
        out[i] = string.char(bit32 and bit32.bxor(c, kk) or (c ~ kk))
    end
    return table.concat(out)
end

local enc = {
    33, 27, 41, 41, 36, 46, 39, 39, 44, 41, 46, 44, 35, 38, 47, 39,
    45, 47, 41, 44, 35, 38, 34, 38, 32, 33, 46, 46
}
local key = { 0x5A }

local function unshift(t)
    local o = {}
    for i = 1, #t do o[i] = t[i] - 1 end
    return o
end

local url = d(unshift(enc), key)

if setclipboard then pcall(setclipboard, url) end
if openurl then pcall(openurl, url) end
if OpenURL then pcall(OpenURL, url) end

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local lp = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "KeySystem_" .. tostring(math.random(1000, 9999))
gui.ResetOnSpawn = false
gui.Parent = CoreGui or lp:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 420, 0, 220)
frame.Position = UDim2.new(0.5, -210, 0.5, -110)
frame.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 6)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -24, 0, 36)
title.Position = UDim2.new(0, 12, 0, 12)
title.BackgroundTransparency = 1
title.Text = "Verification Required"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = frame

local body = Instance.new("TextLabel")
body.Size = UDim2.new(1, -24, 0, 70)
body.Position = UDim2.new(0, 12, 0, 54)
body.BackgroundTransparency = 1
body.Text = "Link copied to clipboard.\nOpen it in your browser and complete the check to get your key:"
body.TextColor3 = Color3.fromRGB(180, 180, 185)
body.Font = Enum.Font.Gotham
body.TextSize = 14
body.TextWrapped = true
body.TextXAlignment = Enum.TextXAlignment.Left
body.Parent = frame

local box = Instance.new("TextBox")
box.Size = UDim2.new(1, -24, 0, 34)
box.Position = UDim2.new(0, 12, 0, 132)
box.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
box.BorderSizePixel = 0
box.Text = "Copy verification link"
box.TextColor3 = Color3.fromRGB(230, 230, 235)
box.Font = Enum.Font.Code
box.TextSize = 13
box.ClearTextOnFocus = false
box.Parent = frame

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 120, 0, 32)
btn.Position = UDim2.new(0.5, -60, 1, -44)
btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
btn.BorderSizePixel = 0
btn.Text = "Copy link"
btn.TextColor3 = Color3.fromRGB(10, 10, 12)
btn.Font = Enum.Font.GothamBold
btn.TextSize = 14
btn.Parent = frame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 4)
btnCorner.Parent = btn

btn.MouseButton1Click:Connect(function()
    if setclipboard then pcall(setclipboard, url) end
    btn.Text = "Copied"
    task.wait(1.5)
    btn.Text = "Copy link"
end)