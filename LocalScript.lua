local remote = game:GetService("ReplicatedStorage").RemoteEvent
local updateScore = game:GetService("ReplicatedStorage").UpdateScore
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local keys = UserInputService:GetKeysPressed()
local textBox = Players.LocalPlayer.PlayerGui:WaitForChild("ScreenGui").TextLabel;
local point = workspace.Point
local meHuman = Players.LocalPlayer.Character:FindFirstChild("Humanoid")
local player = Players.LocalPlayer

textBox.Text = "0"
print("this is the local scirpt")

local inputEnded = UserInputService.InputEnded:Connect(function(input, isProcessed)
	if input.KeyCode == Enum.KeyCode.E then
		remote:FireServer(input.KeyCode)
	end
end)

updateScore.OnClientEvent:Connect(function(score)
	textBox.Text = tostring(score)
end)


function rebindEvents(meHuman: Humanoid)
	meHuman.Touched:Connect(function(touchingpart, humanpart)
		local divineEight = workspace.NPCS.DivineEight

		if touchingpart.Parent == divineEight then
			meHuman:TakeDamage(1)
			task.wait(1)
		end
	end)

	meHuman.Died:Connect(function()
		task.wait(0.1)
		print("fucking died")
	end)
end



-- Initial bind
local hum = player.Character:WaitForChild("Humanoid")
rebindEvents(hum)

-- Rebind EVERY respawn
player.CharacterAdded:Connect(function(char)
	local newHum = char:WaitForChild("Humanoid")
	rebindEvents(newHum)
end)