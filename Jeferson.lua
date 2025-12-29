local Window = Library.CreateLib("Simple Farm", "Ocean")

-- Crear la sección "Main Farm"
local MainFarm = Window:NewTab("Main Farm")
local MainSection = MainFarm:NewSection("Auto Farm")

-- Variable para controlar el estado del autofarm
local autoFarmEnabled = false

-- Función principal de autofarm
local function autoFarm()
    while autoFarmEnabled do
        -- Obtener el jugador
        local player = game.Players.LocalPlayer
        local character = player.Character
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        
        -- Buscar enemigos cercanos
        for _, enemy in pairs(workspace.Enemies:GetChildren()) do
            if enemy:FindFirstChildOfClass("Humanoid") and enemy:FindFirstChildOfClass("Humanoid").Health > 0 then
                -- Moverse hacia el enemigo
                humanoid:MoveTo(enemy.PrimaryPart.Position)
                
                -- Atacar al enemigo
                local tool = player.Backpack:FindFirstChildOfClass("Tool")
                if tool then
                    tool.Parent = character
                    tool:Activate()
                    wait(0.5)
                    tool.Parent = player.Backpack
                end
                
                -- Esperar un momento antes de continuar
                wait(0.1)
            end
        end
        
        -- Pequeña pausa para no sobrecargar el script
        wait(0.2)
    end
end

-- Crear el toggle para activar/desactivar el autofarm
MainSection:NewToggle("Auto Farm", "Activa o desactiva el autofarm", function(state)
    autoFarmEnabled = state
    if state then
        -- Iniciar el autofarm en un hilo separado
        spawn(autoFarm)
        game.StarterGui:SetCore("ChatMakeSystemMessage", {
            Text = "[Simple Farm] Auto Farm activado";
            Color = Color3.new(0, 1, 0);
        })
    else
        -- El bucle se detendrá automáticamente cuando la variable sea false
        game.StarterGui:SetCore("ChatMakeSystemMessage", {
            Text = "[Simple Farm] Auto Farm desactivado";
            Color = Color3.new(1, 0, 0);
        })
    end
end)

-- Mensaje de bienvenida
game.StarterGui:SetCore("ChatMakeSystemMessage", {
    Text = "[Simple Farm] Script cargado correctamente. Usa la interfaz para activar el autofarm.";
    Color = Color3.new(0, 1, 1);
})
