local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local AirEvent = ReplicatedStorage:WaitForChild("AirSuspensionEvent")

local car = script.Parent
local seat = car:FindFirstChildWhichIsA("VehicleSeat", true)
local MIN_HEIGHT = 0.5 -- Yere en yakın (basık) seviye
local MAX_HEIGHT = 3.0 -- En yüksek seviye
local TWEEN_TIME = 0.8 -- İnme/kalkma hızı (saniye)

local function setSuspensionHeight(targetHeight)
	for _, descendant in pairs(car:GetDescendants()) do
		if descendant:IsA("SpringConstraint") then
			local tweenInfo = TweenInfo.new(TWEEN_TIME, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			local tween = TweenService:Create(descendant, tweenInfo, {FreeLength = targetHeight})
			tween:Play()
		end
	end
end

AirEvent.OnServerEvent:Connect(function(player, action)
	-- Sadece aracın sürücüsü kontrol edebilsin
	if seat and seat.Occupant and seat.Occupant.Parent == player.Character then
		if action == "Up" then
			setSuspensionHeight(MAX_HEIGHT)
		elseif action == "Down" then
			setSuspensionHeight(MIN_HEIGHT)
		end
	end
end)
