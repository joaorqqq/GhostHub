--[[
    ≠ GHOST HUB HELL | OFFICIAL BOOTSTRAPPER
    Caminho: joaorqqq/GhostHub/Loader.lua
]]

local _ENV = (getgenv or getrenv or getfenv)()

-- [ 1. PREVENÇÃO DE EXECUÇÃO DUPLA ] --
if _ENV.Ghost_Loaded then 
    print("≠ GHOST HUB: O script já está a correr.")
    return 
end
_ENV.Ghost_Loaded = true

-- [ 2. CONFIGURAÇÃO DE URLS ] --
local Repo = "https://raw.githubusercontent.com/joaorqqq/GhostHub/refs/heads/main/"
local MainScript = Repo .. "Main.lua"

-- [ 3. PROTOCOLO DE TELEPORTE (PERSISTÊNCIA) ] --
-- Isto faz com que o script se auto-execute ao mudar de servidor (Server Hop)
local function SetQueue()
    local queueteleport = queue_on_teleport or (syn and syn.queue_on_teleport)
    if queueteleport then
        queueteleport([[loadstring(game:HttpGet("]] .. MainScript .. [["))()]])
    end
end
pcall(SetQueue)

-- [ 4. IDENTIFICAÇÃO DO AMBIENTE ] --
local identify = identifyexecutor or (function() return "Desconhecido" end)
local executor = identify()

print("≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠")
print("≠ GHOST HUB HELL v14")
print("≠ Executor: " .. executor)
print("≠ Status: A carregar Source...")
print("≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠")

-- [ 5. CARREGAMENTO DO SCRIPT PRINCIPAL ] --
local success, err = pcall(function()
    return loadstring(game:HttpGet(MainScript))()
end)

if not success then
    _ENV.Ghost_Loaded = nil
    warn("≠ GHOST ERROR: Falha ao carregar o script principal.")
    warn("≠ Erro: " .. tostring(err))
    
    -- Notificação Visual de Erro
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "≠ GHOST HUB ERROR",
        Text = "Falha no download do Main.lua",
        Duration = 10
    })
else
    print("≠ GHOST HUB: Injetado com Sucesso!")
end

