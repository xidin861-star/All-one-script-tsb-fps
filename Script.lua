-- โหลดสคริปหลักของมึง
loadstring(game:HttpGet("https://raw.githubusercontent.com/xidin861-star/Script-tsb-fps-v2/main/Script.lua"))()

-- ปรับ Lighting
local Lighting = game:GetService("Lighting")

-- ตั้งเวลา 17:50 (17.83 = 17:50)
Lighting.ClockTime = 17.83

-- ปรับให้มืดๆ
Lighting.Brightness = 1.5
Lighting.OutdoorAmbient = Color3.fromRGB(120,120,120)
Lighting.Ambient = Color3.fromRGB(90,90,90)
Lighting.FogEnd = 1000

-- ทำให้ตัวละครสว่างขึ้น
local function makeCharacterBright(char)
	for _,v in pairs(char:GetDescendants()) do
		if v:IsA("BasePart") then
			v.Material = Enum.Material.Neon -- ทำให้เรืองแสง
		end
	end
end

-- ใช้กับตัวเรา
if game.Players.LocalPlayer.Character then
	makeCharacterBright(game.Players.LocalPlayer.Character)
end

-- ตอนเกิดใหม่ก็ยังสว่าง
game.Players.LocalPlayer.CharacterAdded:Connect(function(char)
	wait(1)
	makeCharacterBright(char)
end)
