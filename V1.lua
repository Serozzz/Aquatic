-- SIMPLE DIALOGUE
-- Scroll to the bottom, that's the only part you edit.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local TextService = game:GetService("TextService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local DialogueGui = game:GetObjects("rbxassetid://74714833540240")[1].CUSTOM_DIALOGUE

----------------------------------------------------------------
-- SETTINGS (change these)
----------------------------------------------------------------
local USE_CUSTOM_NAME = true   -- true = show CUSTOM_NAME, false = show your Roblox name
local CUSTOM_NAME = "Chara"
local ICON = "rbxassetid://6192162228"
local SPEED = 0.04             -- lower = faster typing

----------------------------------------------------------------
-- ENGINE (don't touch)
----------------------------------------------------------------
-- Say("text", color, shake)
--   color = Color3 (optional, default red)
--   shake = number like 3 (optional, 0 or empty = no shake)
-- It waits until the line is done, so lines play one after another.
local function Say(text, color, shake)
	color = color or Color3.new(1, 0, 0)
	shake = shake or 0

	local ui = DialogueGui:Clone()
	local template = ui.Holder.Template
	template.ImageLabel.Image = ICON
	template.Name.Text = USE_CUSTOM_NAME and CUSTOM_NAME or player.Name
	ui.Parent = playerGui
	ui.Enabled = true

	local chars = string.split(text, "")
	local font = Enum.Font.SourceSans

	-- figure out total width so the text is centered
	local width = 0
	for _, c in chars do
		width += TextService:GetTextSize(c, 25, font, Vector2.new(100, 100)).X
	end

	local x = 0
	local labels = {}
	for i, c in chars do
		local size = TextService:GetTextSize(c, 25, font, Vector2.new(100, 100))
		local label = Instance.new("TextLabel")
		label.Name = "letter"
		label.AnchorPoint = Vector2.new(0, 0.5)
		label.Size = UDim2.new(0, size.X, 0, size.Y)
		label.Position = UDim2.new(0.5, x - width / 2, 0.5, 0)
		label.Text = c
		label.Font = font
		label.TextSize = 25
		label.TextColor3 = color
		label.TextStrokeColor3 = Color3.new(0, 0, 0)
		label.BackgroundTransparency = 1
		label.TextTransparency = 1
		label.TextStrokeTransparency = 1
		label.Parent = template
		table.insert(labels, label)

		local basePos = label.Position
		task.delay((i - 1) * SPEED, function()
			-- fade the letter in
			TweenService:Create(label, TweenInfo.new(0.3), { TextTransparency = 0, TextStrokeTransparency = 0 }):Play()
			-- shake for a bit
			if shake > 0 then
				local start = os.clock()
				while os.clock() - start < 0.4 and label.Parent do
					label.Position = basePos + UDim2.new(0, math.random(-shake, shake), 0, math.random(-shake, shake))
					task.wait()
				end
				label.Position = basePos
			end
		end)
		x += size.X
	end

	-- wait for typing, hold a sec, fade out, delete
	task.wait(#chars * SPEED + 1.5)
	for _, label in labels do
		TweenService:Create(label, TweenInfo.new(0.4), { TextTransparency = 1, TextStrokeTransparency = 1 }):Play()
	end
	task.wait(0.5)
	ui:Destroy()
end

----------------------------------------------------------------
-- YOUR DIALOGUES (edit this part)
----------------------------------------------------------------
Say("Imm...")
Say("Baaaaaaacck~", Color3.new(1, 0, 0), 2)
Say("You really thought this was over?", Color3.new(1, 1, 1))
Say("Let us send this world back into the abyss.", Color3.fromRGB(255, 0, 0), 5)