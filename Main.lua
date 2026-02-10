--[[
    ≠ GHOST HUB HELL v14 | THE OMNI EDITION
    "Onde o código encontra a divindade."
    Full Support: Sea 1, 2, 3 | Auto Quest | Auto Stats | Auto Raid | Bosses
]]

local S = {
    Players = game:GetService("Players"),
    RS = game:GetService("ReplicatedStorage"),
    TS = game:GetService("TweenService"),
    UIS = game:GetService("UserInputService"),
    CoreGui = game:GetService("CoreGui"),
    VUser = game:GetService("VirtualUser")
}

local LP = S.Players.LocalPlayer
local CommF = S.RS:WaitForChild("Remotes"):WaitForChild("CommF_")

-- [ CONFIGURAÇÕES DE ELITE ] --
_G.GhostSettings = { 
    AutoFarm = false, 
    FastAttack = true, 
    Weapon = "Melee", 
    Distance = 10,
    AutoStats = false,
    StatsTarget = "Melee",
    AutoRaid = false,
    AutoAwaken = false
}

-- [ DATABASE MESTRA ] --
local TitanData = {
    Quests = {
        -- Sea 1
        {Lvl = 0, Name = "Bandit", Q = "BanditQuest1", NPC = "Bandit Quest Giver", Pos = CFrame.new(1060, 16, 1547)},
        {Lvl = 10, Name = "Monkey", Q = "JungleQuest", NPC = "Adventurer", Pos = CFrame.new(-1601, 37, 153)},
        -- Sea 2
        {Lvl = 700, Name = "Raider", Q = "Area1Quest", NPC = "Quest Giver", Pos = CFrame.new(-424, 73, 1836)},
        {Lvl = 1100, Name = "Swan Pirate", Q = "SwanQuest", NPC = "Quest Giver", Pos = CFrame.new(1038, 121, 3290)},
        -- Sea 3
        {Lvl = 1500, Name = "Pirate Millionaire", Q = "PortQuest", NPC = "Quest Giver", Pos = CFrame.new(-5389, 316, -2729)},
        {Lvl = 2450, Name = "Sun-kissed Warrior", Q = "PuddleQuest", NPC = "Quest Giver", Pos = CFrame.new(-13274, 331, -7684)}
    },
    Bosses = {
        {"Rip Indra", CFrame.new(-5325, 425, -2825)},
        {"Dough King", CFrame.new(-11750, 330, -7850)},
        {"Katakuri", CFrame.new(-11500, 315, -7500)},
        {"Tushita Boss", CFrame.new(-5389, 350, -2729)}
    }
}

-- [ INTERFACE TITAN ] --
local ScreenGui = Instance.new("ScreenGui", S.CoreGui)
ScreenGui.DisplayOrder = 999; ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.fromOffset(600, 420); MainFrame.Position = UDim2.new(0.5, -300, 0.5, -210)
MainFrame.BackgroundColor3 = Color3.fromRGB(5, 5, 5); MainFrame.Visible = false
Instance.new("UICorner", MainFrame); Instance.new("UIStroke", MainFrame).Color = Color3.fromRGB(255, 0, 0)

-- Sidebar
local Sidebar = Instance.new("Frame", MainFrame)
Sidebar.Size = UDim2.new(0, 140, 1, -40); Sidebar.Position = UDim2.new(0, 0, 0, 40); Sidebar.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
local SidebarLayout = Instance.new("UIListLayout", Sidebar); SidebarLayout.Padding = UDim.new(0, 4); SidebarLayout.HorizontalAlignment = 1

-- Content
local ContentHolder = Instance.new("Frame", MainFrame)
ContentHolder.Size = UDim2.new(1, -150, 1, -50); ContentHolder.Position = UDim2.new(0, 145, 0, 45); ContentHolder.BackgroundTransparency = 1

local Tabs = {}
local function NewTab(name)
    local btn = Instance.new("TextButton", Sidebar)
    btn.Size = UDim2.new(0.95, 0, 0, 38); btn.Text = name; btn.BackgroundColor3 = Color3.fromRGB(20,20,20); btn.TextColor3 = Color3.fromRGB(180,180,180)
    Instance.new("UICorner", btn)
    local page = Instance.new("ScrollingFrame", ContentHolder)
    page.Size = UDim2.new(1, 0, 1, 0); page.BackgroundTransparency = 1; page.Visible = false; page.ScrollBarThickness = 1
    Instance.new("UIListLayout", page).Padding = UDim.new(0, 6)
    btn.MouseButton1Click:Connect(function()
        for _, t in pairs(Tabs) do t.p.Visible = false; t.b.TextColor3 = Color3.fromRGB(180, 180, 180) end
        page.Visible = true; btn.TextColor3 = Color3.fromRGB(255, 0, 0)
    end)
    Tabs[name] = {p = page, b = btn}; return page
end

local function AddToggle(p, t, c)
    local tgl = Instance.new("TextButton", p)
    tgl.Size = UDim2.new(0.96, 0, 0, 38); tgl.BackgroundColor3 = Color3.fromRGB(15,15,15); tgl.Text = "  "..t.." [OFF]"; tgl.TextColor3 = Color3.fromRGB(200,200,200); tgl.TextXAlignment = 0
    Instance.new("UICorner", tgl)
    local a = false
    tgl.MouseButton1Click:Connect(function() a = not a; tgl.Text = "  "..t..(a and " [ON]" or " [OFF]"); tgl.TextColor3 = a and Color3.fromRGB(255,0,0) or Color3.fromRGB(200,200,200); c(a) end)
end

-- [ INSTANCIAÇÃO DAS ABAS ] --
local FarmTab = NewTab("Auto Farm")
local CombatTab = NewTab("Combate")
local RaidTab = NewTab("Raids")
local BossTab = NewTab("Bosses")
local StatsTab = NewTab("Status")

-- [ LOGICA DE FARM COMPLETA ] --
AddToggle(FarmTab, "Farm Lvl (All Seas)", function(v) _G.GhostSettings.AutoFarm = v end)
AddToggle(FarmTab, "Fast Attack ⚡", function(v) _G.GhostSettings.FastAttack = v end)

-- [ LOGICA DE RAIDS (AUTO-AWAKEN) ] --
AddToggle(RaidTab, "Auto Raid (Kills All)", function(v) _G.GhostSettings.AutoRaid = v end)
AddToggle(RaidTab, "Auto Awakening", function(v) _G.GhostSettings.AutoAwaken = v end)

-- [ LOGICA DE BOSSES ] --
for _, b in pairs(TitanData.Bosses) do
    AddToggle(BossTab, "Auto " .. b[1], function(v) _G.GhostSettings.BossTarget = v and b[1] or nil end)
end

-- [ LOGICA DE STATUS ] --
AddToggle(StatsTab, "Auto Stats", function(v) _G.GhostSettings.AutoStats = v end)
local statsOpts = {"Melee", "Defense", "Sword", "Gun", "Demon Fruit"}
for _, s in pairs(statsOpts) do
    local btn = Instance.new("TextButton", StatsTab)
    btn.Size = UDim2.new(0.96, 0, 0, 30); btn.Text = "Focus: "..s; btn.BackgroundColor3 = Color3.fromRGB(25,25,25); btn.TextColor3 = Color3.new(1,1,1)
    Instance.new("UICorner", btn)
    btn.MouseButton1Click:Connect(function() _G.GhostSettings.StatsTarget = s; print("Focus set to "..s) end)
end

-- [ ENGINE DE COMBATE RAGNARÖK ] --
task.spawn(function()
    while task.wait() do
        pcall(function()
            if _G.GhostSettings.AutoFarm or _G.GhostSettings.AutoRaid then
                local target = nil
                -- Seleção de Alvo (Raid ou Farm)
                if _G.GhostSettings.AutoRaid then
                    for _, v in pairs(game.Workspace.Enemies:GetChildren()) do
                        if v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then target = v; break end
                    end
                else
                    local q = nil; local lvl = LP.Data.Level.Value
                    for _, data in pairs(TitanData.Quests) do if lvl >= data.Lvl then q = data end end
                    if not LP.PlayerGui.Main.Quest.Visible then
                        LP.Character.HumanoidRootPart.CFrame = q.Pos
                        CommF:InvokeServer("StartQuest", q.Q, 1)
                    else
                        for _, v in pairs(game.Workspace.Enemies:GetChildren()) do
                            if v.Name == q.Name and v.Humanoid.Health > 0 then target = v; break end
                        end
                    end
                end

                if target then
                    local tool = LP.Backpack:FindFirstChild(_G.GhostSettings.Weapon) or LP.Character:FindFirstChild(_G.GhostSettings.Weapon)
                    if tool then LP.Character.Humanoid:EquipTool(tool) end
                    LP.Character.HumanoidRootPart.CFrame = target.HumanoidRootPart.CFrame * CFrame.new(0, _G.GhostSettings.Distance, 0)
                    if _G.GhostSettings.FastAttack then
                        S.RS.Remotes.Validator:FireServer(math.huge)
                        S.VUser:Button1Down(Vector2.new(1280, 672))
                    end
                end
            end
            
            -- Auto Stats Logic
            if _G.GhostSettings.AutoStats and LP.Data.StatsPoints.Value > 0 then
                CommF:InvokeServer("AddPoint", _G.GhostSettings.StatsTarget, 3)
            end
            
            -- Auto Awaken Logic
            if _G.GhostSettings.AutoAwaken then
                CommF:InvokeServer("AwakeningCheck")
            end
        end)
    end
end)

-- [ BOLA ≠ FLUTUANTE ] --
local Bubble = Instance.new("TextButton", ScreenGui)
Bubble.Size = UDim2.fromOffset(65, 65); Bubble.Position = UDim2.new(0, 20, 0.5, 0); Bubble.BackgroundColor3 = Color3.new(0,0,0); Bubble.Text = "≠"; Bubble.TextColor3 = Color3.new(1,0,0); Bubble.TextSize = 45
Instance.new("UICorner", Bubble).CornerRadius = UDim.new(1,0); Instance.new("UIStroke", Bubble).Color = Color3.new(1,0,0)
Bubble.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)

Tabs["Auto Farm"].p.Visible = true; Tabs["Auto Farm"].b.TextColor3 = Color3.new(1,0,0)
