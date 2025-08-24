-- Script Darah Kebal
local player = game.Players.LocalPlayer

local function Kebal(char)
    local humanoid = char:WaitForChild("Humanoid")
    humanoid.HealthChanged:Connect(function()
        humanoid.Health = humanoid.MaxHealth
    end)
end

-- aktifin buat karakter sekarang
if player.Character then
    Kebal(player.Character)
end

-- kalau respawn, aktif lagi
player.CharacterAdded:Connect(Kebal)

print("✅ Darah Kebal Aktif!")