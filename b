-- Simple Client Executor UI
-- Works in executors (Delta / KRNL-like)

local player = game:GetService("Players").LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "SimpleExecutor"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Main frame
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 420, 0, 260)
frame.Position = UDim2.new(0.5, -210, 0.5, -130)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
frame.Active = true
frame.Draggable = true

-- Title
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, -40, 0, 30)
title.Position = UDim2.new(0, 10, 0, 0)
title.Text = "Lua Executor"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundTransparency = 1
title.TextXAlignment = Left
title.Font = Enum.Font.SourceSansBold
title.TextSize = 18

-- Minimize button
local min = Instance.new("TextButton", frame)
min.Size = UDim2.new(0, 30, 0, 30)
min.Position = UDim2.new(1, -35, 0, 0)
min.Text = "-"
min.BackgroundColor3 = Color3.fromRGB(50,50,50)
min.TextColor3 = Color3.new(1,1,1)

-- Script box
local box = Instance.new("TextBox", frame)
box.Size = UDim2.new(1, -20, 0, 150)
box.Position = UDim2.new(0, 10, 0, 40)
box.MultiLine = true
box.TextWrapped = false
box.ClearTextOnFocus = false
box.TextXAlignment = Left
box.TextYAlignment = Top
box.Font = Enum.Font.Code
box.TextSize = 14
box.TextColor3 = Color3.new(1,1,1)
box.BackgroundColor3 = Color3.fromRGB(40,40,40)
box.Text = "-- paste your script here\nprint('hello world')"

-- Run button
local run = Instance.new("TextButton", frame)
run.Size = UDim2.new(0.48, 0, 0, 35)
run.Position = UDim2.new(0.02, 0, 1, -40)
run.Text = "RUN"
run.BackgroundColor3 = Color3.fromRGB(0,170,0)
run.TextColor3 = Color3.new(1,1,1)

-- Clear button
local clear = Instance.new("TextButton", frame)
clear.Size = UDim2.new(0.48, 0, 0, 35)
clear.Position = UDim2.new(0.5, 0, 1, -40)
clear.Text = "CLEAR"
clear.BackgroundColor3 = Color3.fromRGB(170,0,0)
clear.TextColor3 = Color3.new(1,1,1)

-- Minimized bubble
local bubble = Instance.new("TextButton", gui)
bubble.Size = UDim2.new(0, 60, 0, 60)
bubble.Position = UDim2.new(0, 20, 0.5, -30)
bubble.BackgroundColor3 = Color3.fromRGB(30,30,30)
bubble.Text = "EXEC"
bubble.TextColor3 = Color3.new(1,1,1)
bubble.Visible = false
bubble.Active = true
bubble.Draggable = true

-- Logic
run.MouseButton1Click:Connect(function()
	local code = box.Text
	if code and code ~= "" then
		local f, err = loadstring(code)
		if f then
			task.spawn(function()
				pcall(f)
			end)
		else
			warn(err)
		end
	end
end)

clear.MouseButton1Click:Connect(function()
	box.Text = ""
end)

min.MouseButton1Click:Connect(function()
	frame.Visible = false
	bubble.Visible = true
end)

bubble.MouseButton1Click:Connect(function()
	frame.Visible = true
	bubble.Visible = false
end)
