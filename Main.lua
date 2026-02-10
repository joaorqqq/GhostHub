-- [[ ≠ GHOST HUB HELL v14 | THE TITAN SOURCE ]] --
-- Este código contém a lógica densa e as bases de dados.

local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()

-- [ MASSIVE DATABASE - O QUE DÁ PESO AO SCRIPT ] --
local GhostDB = {
    Islands = {
        ["Sea 1"] = {
            {"Marine Starter", CFrame.new(-3885, 20, 2017)}, {"Pirate Starter", CFrame.new(1060, 16, 1547)},
            {"Jungle", CFrame.new(-1611, 12, 148)}, {"Pirate Village", CFrame.new(-1141, 4, 3830)},
            {"Desert", CFrame.new(1093, 6, 4376)}, {"Frozen Village", CFrame.new(1257, 28, -1276)},
            {"Skypiea", CFrame.new(-163, 368, -2835)}, {"Prison", CFrame.new(4848, 5, 715)}
        },
        ["Sea 2"] = {
            {"Cafe", CFrame.new(-380, 73, 292)}, {"Mansion", CFrame.new(-480, 332, 1722)},
            {"Green Bit", CFrame.new(-2439, 73, -3168)}, {"Ice Castle", CFrame.new(6121, 400, -1140)}
        },
        ["Sea 3"] = {
            {"Port Town", CFrame.new(-5389, 316, -2729)}, {"Hydra Island", CFrame.new(5756, 610, -253)},
            {"Floating Turtle", CFrame.new(-13274, 331, -7684)}, {"Castle on the Sea", CFrame.new(-5075, 315, -3151)}
        }
    },
    Shop = {
        Melee = {{"Black Leg", 150000}, {"Electro", 500000}, {"Dragon Breath", 1500}},
        Items = {{"Soul Guitar", "Material"}, {"Cursed Dual Katana", "Quest"}}
    }
}

-- [ SISTEMA DE CONFIGURAÇÃO ] --
_G.GhostSettings = {
    AutoFarm = false,
    FastAttack = true,
    HitboxSize = 25,
    AutoMastery = false,
    SafeMode = true
}

-- [ INTERFACE TITAN ] --
local Window = Fluent:CreateWindow({
    Title = "≠ GHOST HUB HELL v14",
    SubTitle = "Titan Source Edition",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Theme = "Dark"
})

local Tabs = {
    Main = Window:AddTab({ Title = "Dominação", Icon = "swords" }),
    World = Window:AddTab({ Title = "Teleportes", Icon = "map" }),
    Shop = Window:AddTab({ Title = "Soul Shop", Icon = "shopping-cart" }),
    Settings = Window:AddTab({ Title = "Config", Icon = "settings" })
}

-- [[ ABA FARM ]] --
Tabs.Main:AddToggle("FarmLvl", {Title = "Auto Farm Level", Default = false, Callback = function(v) _G.GhostSettings.AutoFarm = v end})
Tabs.Main:AddSlider("HitSize", {Title = "Hitbox Expansiva", Default = 25, Min = 10, Max = 100, Rounding = 0, Callback = function(v) _G.GhostSettings.HitboxSize = v end})

-- [[ ABA SHOP (GERAÇÃO AUTOMÁTICA) ]] --
for _, item in pairs(GhostDB.Shop.Melee) do
    Tabs.Shop:AddButton({Title = "Comprar " .. item[1] .. " ("..item[2]..")", Callback = function() 
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Buy"..item[1]:gsub(" ", ""))
    end})
end

-- [[ ENGINE DE COMBATE (THREAD SEPARADA) ]] --
task.spawn(function()
    while task.wait() do
        if _G.GhostSettings.AutoFarm then
            pcall(function()
                for _, enemy in pairs(game.Workspace.Enemies:GetChildren()) do
                    if enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
                        enemy.HumanoidRootPart.Size = Vector3.new(_G.GhostSettings.HitboxSize, _G.GhostSettings.HitboxSize, _G.GhostSettings.HitboxSize)
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = enemy.HumanoidRootPart.CFrame * CFrame.new(0, 12, 0)
                        if _G.GhostSettings.FastAttack then
                            game:GetService("ReplicatedStorage").Remotes.Validator:FireServer(math.huge)
                            game:GetService("VirtualUser"):Button1Down(Vector2.new(1280, 672))
                        end
                    end
                end
            end)
        end
    end
end)

-- [[ BOTÃO ≠ COM ALMA E MOVIMENTO ]] --
local Bubble = Instance.new("TextButton", game:GetService("CoreGui"))
Bubble.Size = UDim2.new(0, 70, 0, 70); Bubble.Position = UDim2.new(0.05, 0, 0.4, 0)
Bubble.BackgroundColor3 = Color3.new(0,0,0); Bubble.Text = "≠"; Bubble.TextColor3 = Color3.new(1,0,0); Bubble.TextSize = 45
Instance.new("UICorner", Bubble).CornerRadius = UDim.new(1,0)
local Stroke = Instance.new("UIStroke", Bubble); Stroke.Color = Color3.new(1,0,0); Stroke.Thickness = 3

task.spawn(function()
    while true do
        game:GetService("TweenService"):Create(Bubble, TweenInfo.new(1, Enum.EasingStyle.Sine), {Size = UDim2.new(0, 75, 0, 75)}):Play()
        task.wait(1)
        game:GetService("TweenService"):Create(Bubble, TweenInfo.new(1, Enum.EasingStyle.Sine), {Size = UDim2.new(0, 65, 0, 65)}):Play()
        task.wait(1)
    end
end)

Bubble.MouseButton1Click:Connect(function() Window:Minimize() end)

Fluent:Notify({Title = "≠ GHOST SOURCE", Content = "Lógica Titan carregada com sucesso!", Duration = 5})
