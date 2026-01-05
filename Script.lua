local point = workspace.Point;
local stem = workspace.Stem;
local module = require(game:GetService("ReplicatedStorage").ModuleScript)
local remote = game:GetService("ReplicatedStorage").RemoteEvent
local invertRotation = game:GetService("ReplicatedStorage"):WaitForChild("InvertRotation")
local updateScore = game:GetService("ReplicatedStorage").UpdateScore
local score = 0

remote.onServerEvent:Connect(function(plr, key) 
	local parts = workspace:GetPartsInPart(point);

	if key == Enum.KeyCode.E then
		for index, value in parts do
			print(value)
			if value == stem then
				local positions: Vector3 = { 
					Vector3.new(-6.737, 37.5, -11.289), 
					Vector3.new(-29.737, 37.5, -11.289),
					Vector3.new(-17.737, 48.5, -11.289),
					Vector3.new(-17.737, 26, -11.289)
				}

				local randomIndex = math.random(1, #positions)
				local randomPosition = positions[randomIndex]
				
				print(randomPosition)
				while randomPosition == point.Position  do
					randomIndex = math.random(1, #positions)
					randomPosition = positions[randomIndex]
					task.wait()
				end
				
				score = score + 1
				updateScore:FireAllClients(score)
				point.Position = randomPosition
				invertRotation:Fire()
				print("hit point")
				
				--point:Destroy()
				--point = nil
				
			end
		end
	end
end)



