--------------------------------------------------
-- TOGGLE
--------------------------------------------------
getgenv().FULL_AUTO = not getgenv().FULL_AUTO

--------------------------------------------------

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local player = Players.LocalPlayer

--------------------------------------------------
-- FUNCION
--------------------------------------------------

local function applyFullAuto(char)

	for _,tool in pairs(char:GetChildren()) do
		if tool:IsA("Tool") then

			local stats = tool:FindFirstChild("ToolStats")
			if stats then
				local v = stats:FindFirstChild("FullAuto")

				if v and v:IsA("BoolValue") then
					v.Value = getgenv().FULL_AUTO -- 🔥 true o false automático
				end
			end

		end
	end

end

--------------------------------------------------
-- LOOP CONTROLADO
--------------------------------------------------

task.spawn(function()
	while true do

		if player.Character then
			applyFullAuto(player.Character)
		end

		task.wait(0.2)
	end
end)

--------------------------------------------------
-- CUANDO RESPAWN
--------------------------------------------------

player.CharacterAdded:Connect(function(char)
	task.wait(1)
	applyFullAuto(char)
end)
