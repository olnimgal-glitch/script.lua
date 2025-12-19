-- Press J to toggle show/hide

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local StarterGui = game:GetService("StarterGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Cleanup old GUI
local oldGui = PlayerGui:FindFirstChild("BlockPromptMenu")
if oldGui then
	oldGui:Destroy()
end

-- GUI
local blockGui = Instance.new("ScreenGui")
blockGui.Name = "BlockPromptMenu"
blockGui.ResetOnSpawn = false
blockGui.Parent = PlayerGui

local sound = Instance.new("Sound", blockGui)
sound.SoundId = "rbxassetid://8183518804"
sound.Volume = 1

local blockFrame = Instance.new("Frame", blockGui)
blockFrame.Size = UDim2.new(0, 210, 0, 120)
blockFrame.Position = UDim2.new(0.5, -105, 0.5, -60)
blockFrame.BackgroundColor3 = Color3.fromRGB(40, 0, 0)
Instance.new("UICorner", blockFrame).CornerRadius = UDim.new(0, 18)

-- Button
local blockAllBtn = Instance.new("TextButton", blockFrame)
blockAllBtn.Size = UDim2.new(1, -20, 0, 55)
blockAllBtn.Position = UDim2.new(0, 10, 0, 50)
blockAllBtn.Text = "Prompt Block All"
blockAllBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
blockAllBtn.TextColor3 = Color3.new(1,1,1)
blockAllBtn.Font = Enum.Font.GothamBold
blockAllBtn.TextSize = 18
Instance.new("UICorner", blockAllBtn).CornerRadius = UDim.new(0, 14)

-- Debounce
local blocking = false

local function blockAllPlayers()
	if blocking then return end
	blocking = true
	sound:Play()

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			pcall(function()
				StarterGui:SetCore("PromptBlockPlayer", plr)
			end)
			task.wait(0.2)
		end
	end

	StarterGui:SetCore("SendNotification", {
		Title = "Block Prompt",
		Text = "All players blocked",
		Duration = 3
	})

	blocking = false
end

blockAllBtn.MouseButton1Click:Connect(blockAllPlayers)

-- Toggle menu
local menuVisible = true

UserInputService.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == Enum.KeyCode.J then
		menuVisible = not menuVisible
		sound:Play()

		if menuVisible then
			blockFrame.Visible = true
			blockFrame.Size = UDim2.new(0,210,0,0)
			TweenService:Create(blockFrame, TweenInfo.new(0.25), {
				Size = UDim2.new(0,210,0,120)
			}):Play()
		else
			TweenService:Create(blockFrame, TweenInfo.new(0.2), {
				Size = UDim2.new(0,210,0,0)
			}):Play()
			task.delay(0.2, function()
				if not menuVisible then
					blockFrame.Visible = false
				end
			end)
		end
	end
end)