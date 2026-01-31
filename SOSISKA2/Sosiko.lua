-- Sausage Roll Sentinel Logic (for your own game)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local tool = script.Parent
local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- Настройки нашей "Сосиски"
local FOV_RADIUS = 200 -- Радиус захвата в пикселях
local MAX_DISTANCE = 500 -- Дистанция работы

function getClosestPlayer()
	local closestPlayer = nil
	local shortestDistance = math.huge
	local screenCenter = Vector2.new(mouse.ViewSizeX / 2, mouse.ViewSizeY / 2)

	for _, otherPlayer in pairs(Players:GetPlayers()) do
		if otherPlayer ~= player and otherPlayer.Character and otherPlayer.Character:FindFirstChild("HumanoidRootPart") then
			local hrp = otherPlayer.Character.HumanoidRootPart
			local screenPos, onScreen = workspace.CurrentCamera:WorldToViewportPoint(hrp.Position)
			
			if onScreen then
				-- Считаем расстояние от центра экрана до игрока (FOV check)
				local mag = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
				if mag < FOV_RADIUS and mag < shortestDistance then
					closestPlayer = hrp
					shortestDistance = mag
				end
			end
		end
	end
	return closestPlayer
end

-- Функция выстрела
tool.Activated:Connect(function()
	local target = getClosestPlayer()
	local origin = tool.Handle.Position
	local direction
	
	if target then
		-- ВОТ ОН, SILENT AIM: пуля летит в цель, а не куда смотрит мышь
		direction = (target.Position - origin).Unit * MAX_DISTANCE
		print("🌭 Сосиска захватила цель: " .. target.Parent.Name)
	else
		-- Обычный выстрел, если цели нет
		direction = (mouse.Hit.p - origin).Unit * MAX_DISTANCE
	end

	-- Тут твоя логика луча (Raycast)
	local raycastParams = RaycastParams.new()
	local raycastResult = workspace:Raycast(origin, direction, raycastParams)

	if raycastResult then
		print("Попадание в: " .. raycastResult.Instance.Name)
		-- Нанеси урон или создай эффект здесь
	end
end)
