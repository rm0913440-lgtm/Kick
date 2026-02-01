local Players = game:GetService("Players")

local ADMIN_NAME = "Skskllllly"
local PREFIX = ".kkick"

local function onPlayerAdded(player)
	player.Chatted:Connect(function(message)
		-- Only allow the admin to use the command
		if player.Name ~= ADMIN_NAME then
			return
		end

		local args = string.split(message, " ")
		
		if string.lower(args[1]) == PREFIX and args[2] then
			local targetName = args[2]
			local targetPlayer = Players:FindFirstChild(targetName)

			if targetPlayer then
				targetPlayer:Kick("You were kicked by an admin.")
			end
		end
	end)
end

-- For players already in game
for _, player in ipairs(Players:GetPlayers()) do
	onPlayerAdded(player)
end

Players.PlayerAdded:Connect(onPlayerAdded)
