-- [[ ≠ GHOST HUB HELL | OFFICIAL LOADER ]] --
-- Use este script no seu executor.

local _ENV = (getgenv or getrenv or getfenv)()

-- [ PROTEÇÃO DE EXECUÇÃO ] --
do
    if _ENV.ghost_loaded then return end
    _ENV.ghost_loaded = true
    _ENV.ghost_exec_tick = tick()
end

-- [ SISTEMA DE FILA DE TELEPORTE ] --
local function add_to_queue()
    local queue = queue_on_teleport or (syn and syn.queue_on_teleport)
    if queue then
        queue([[loadstring(game:HttpGet("https://raw.githubusercontent.com/SEU_GITHUB/main/loader.lua"))()]])
    end
end
pcall(add_to_queue)

-- [ IDENTIFICAÇÃO DO AMBIENTE ] --
local executor = identifyexecutor and identifyexecutor() or "Unknown"
print("≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠")
print("≠ GHOST HUB LOADER v14")
print("≠ EXECUTOR: " .. executor)
print("≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠ ≠")

-- [ CARREGAMENTO DO MAIN SCRIPT ] --
-- Aqui ele simula a busca do código principal
local success, response = pcall(function()
    -- Em um cenário real, aqui seria o link do seu RAW no GitHub
    -- Para teste imediato, estou executando o código principal.
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/SUA_URL_AQUI/main.lua"))()
end)

if not success then
    -- Se falhar o download, ele avisa (igual ao Redz)
    warn("≠ Ghost Hub Error: Falha ao carregar o Source. Verifique sua conexão.")
    _ENV.ghost_loaded = nil
else
    print("≠ Source injetado com sucesso!")
end
