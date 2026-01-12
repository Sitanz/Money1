local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local lp = Players.LocalPlayer

-- 1. SHOPPING INJECTOR UI
local screenGui = Instance.new("ScreenGui", lp.PlayerGui)
screenGui.Name = "ShopGodV38"

local main = Instance.new("Frame", screenGui)
main.Size = UDim2.new(0, 320, 0, 220)
main.Position = UDim2.new(0.4, 0, 0.4, 0)
main.BackgroundColor3 = Color3.fromRGB(0, 20, 40) -- Deep Blue Pro
main.Draggable = true
main.Active = true

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1, 0, 0, 40)
title.Text = "CURRENCY INJECTOR V38"
title.TextColor3 = Color3.new(0, 1, 1)
title.BackgroundTransparency = 1
title.Font = Enum.Font.Code

local inputMoney = Instance.new("TextBox", main)
inputMoney.Size = UDim2.new(0, 280, 0, 45)
inputMoney.Position = UDim2.new(0, 20, 0, 50)
inputMoney.PlaceholderText = "JUMLAH (Contoh: 500000000)"
inputMoney.Text = ""
inputMoney.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
inputMoney.TextColor3 = Color3.new(1, 1, 1)

local btnInject = Instance.new("TextButton", main)
btnInject.Size = UDim2.new(0, 280, 0, 50)
btnInject.Position = UDim2.new(0, 20, 0, 110)
btnInject.Text = "INJECT TO SERVER DATABASE"
btnInject.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
btnInject.TextColor3 = Color3.new(1, 1, 1)

local status = Instance.new("TextLabel", main)
status.Size = UDim2.new(1, 0, 0, 40)
status.Position = UDim2.new(0, 0, 0, 170)
status.Text = "STATUS: STANDBY"
status.TextColor3 = Color3.new(1, 1, 1)
status.BackgroundTransparency = 1

-- 2. SERVER-SIDE PENETRATION LOGIC
btnInject.MouseButton1Click:Connect(function()
    local amount = tonumber(inputMoney.Text)
    if not amount then return end
    
    status.Text = "SCANNING REMOTE EVENTS..."
    
    -- Mencari Remote yang biasanya digunakan untuk 'Reward' atau 'Sale'
    local events = {
        ReplicatedStorage:FindFirstChild("AddMoney", true),
        ReplicatedStorage:FindFirstChild("CompleteTransaction", true),
        ReplicatedStorage:FindFirstChild("GiveReward", true),
        ReplicatedStorage:FindFirstChild("ClaimGift", true)
    }
    
    local found = false
    for _, event in pairs(events) do
        if event and event:IsA("RemoteEvent") then
            -- Mencoba 'menipu' server seolah-olah kita memenangkan hadiah besar
            event:FireServer(amount)
            found = true
        end
    end
    
    if found then
        status.Text = "INJECTED! TRY BUYING SOMETHING."
        status.TextColor3 = Color3.new(0, 1, 0)
    else
        -- Jika tidak ada remote umum, gunakan metode Force Attribute
        lp:SetAttribute("Money", amount)
        lp:SetAttribute("RP", amount)
        status.Text = "REMOTE NOT FOUND. ATTRIBUTE FORCED."
        status.TextColor3 = Color3.new(1, 0.5, 0)
    end
end)