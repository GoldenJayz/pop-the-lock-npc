local npc = workspace.NPCS:WaitForChild("DivineEight")
local pathFinding = game:GetService("PathfindingService")

local randRadius = 10
local minDistance = 5
local originPosition = npc.HumanoidRootPart.Position

local wandering = true
local me = game:GetService("Players"):WaitForChild("jayboss980")
-- Get random cordinate within a sphere?

print(me)

function wander() 
	local randomPos = Vector3.new(
		math.random(-randRadius, randRadius),
		0,
		math.random(-randRadius, randRadius)
	)
	
	npc:FindFirstChild("Humanoid"):MoveTo(randomPos)
end


function findMe()
	local path = pathFinding:CreatePath()
	local npcPOS = npc.HumanoidRootPart.Position
	local myPos = me.Character.HumanoidRootPart.Position
	
	
	print(myPos)
	print(npcPOS)
	path:ComputeAsync(npcPOS, myPos)
	
	if path.Status == Enum.PathStatus.Success then
		local waypoints = path:GetWaypoints()
		print("here")
		
		path.Blocked:Connect(function(blockedWaypointIdx: number) 
			print(blockedWaypointIdx)
		end)
		
		for _, waypoint in waypoints do
			npc:FindFirstChild("Humanoid"):MoveTo(waypoint.Position)
			task.wait(0.1)
			
		end
	end
end

task.wait(3)

while wandering == true do
	local meX = me.Character.HumanoidRootPart.Position.X
	local npcX = npc.HumanoidRootPart.Position.X
	local meZ = me.Character.HumanoidRootPart.Position.Z
	local npcZ = npc.HumanoidRootPart.Position.Z
	
	if math.abs(meX - npcX) < randRadius and math.abs(meZ - npcZ) < randRadius then
		findMe()

	else
		wander()
	end
	
	task.wait(1)
end
