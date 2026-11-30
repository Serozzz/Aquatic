-- DialogueLib: the library. You never edit this, you just load it.
-- Usage: local Dialogue = loadstring(game:HttpGet("YOUR_RAW_URL"))()

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local TextService = game:GetService("TextService")
local Debris = game:GetService("Debris")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Dialogue = {}

-- Defaults for every block. Change them with Dialogue.Defaults.X = ...
Dialogue.Defaults = {
	Name = nil,              -- name shown on the box (nil = your Roblox name)
	CustomName = nil,        -- alt name, only used when UseCustomName = true
	UseCustomName = false,
	Icon = "rbxassetid://6192162228",
	Text = "",
	Color = Color3.new(1, 0, 0),
	Font = nil,              -- optional: Enum.Font.Arcade or just "Arcade" (nil = default font)
	Shake = 0,               -- 0 = no shake, 1-6 = shake strength
	Speed = 0.04,            -- seconds per letter (lower = faster)
	Hold = 1.5,              -- seconds the text stays after typing
	Sound = nil,             -- optional asset id played when the line starts
	Wait = true,             -- false = don't wait for this line to finish
}

local guiTemplate -- loaded once, on first use

local function merge(base, over)
	local out = {}
	for k, v in pairs(base) do out[k] = v end
	for k, v in pairs(over or {}) do out[k] = v end
	return out
end

local function resolveName(cfg)
	if cfg.UseCustomName and cfg.CustomName then
		return cfg.CustomName
	end
	return cfg.Name or player.Name
end

local function run(cfg)
	if not guiTemplate then
		guiTemplate = game:GetObjects("rbxassetid://74714833540240")[1].CUSTOM_DIALOGUE
	end

	local ui = guiTemplate:Clone()
	local template = ui.Holder.Template
	template.ImageLabel.Image = cfg.Icon
	template.Name.Text = resolveName(cfg)
	ui.Parent = playerGui
	ui.Enabled = true

	if cfg.Sound then
		local s = Instance.new("Sound")
		s.SoundId = cfg.Sound
		s.Parent = workspace
		s:Play()
		Debris:AddItem(s, 15)
	end

	local font = cfg.Font
	if type(font) == "string" then
		local ok, res = pcall(function() return Enum.Font[font] end)
		font = ok and res or nil
	end
	font = font or Enum.Font.SourceSans

	local chars = string.split(cfg.Text, "")
	local shake = math.floor(cfg.Shake)

	local width = 0
	for _, c in chars do
		width += TextService:GetTextSize(c, 25, font, Vector2.new(100, 100)).X
	end

	local x, labels = 0, {}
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
		label.TextColor3 = cfg.Color
		label.TextStrokeColor3 = Color3.new(0, 0, 0)
		label.BackgroundTransparency = 1
		label.TextTransparency = 1
		label.TextStrokeTransparency = 1
		label.Parent = template
		table.insert(labels, label)

		local basePos = label.Position
		task.delay((i - 1) * cfg.Speed, function()
			TweenService:Create(label, TweenInfo.new(0.3), { TextTransparency = 0, TextStrokeTransparency = 0 }):Play()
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

	task.wait(#chars * cfg.Speed + cfg.Hold)
	for _, label in labels do
		TweenService:Create(label, TweenInfo.new(0.4), { TextTransparency = 1, TextStrokeTransparency = 1 }):Play()
	end
	task.wait(0.5)
	ui:Destroy()
end

-- Dialogue.Say({ ...block... })  plays one line
function Dialogue.Say(block)
	local cfg = merge(Dialogue.Defaults, block)
	if cfg.Wait == false then
		task.spawn(run, cfg)
	else
		run(cfg)
	end
end

-- Dialogue.Sequence({ {block}, {block}, ... })  plays blocks in order
function Dialogue.Sequence(list)
	for _, block in ipairs(list) do
		Dialogue.Say(block)
	end
end

-- Dialogue.Template({ Name=..., Icon=..., ... })  makes a reusable character
-- local Kid = Dialogue.Template({ Name = "random kid" })
-- Kid:Say("who is this kid")
-- Kid:Say("AAAA", { Shake = 5 })   -- second arg overrides just for this line
local Template = {}
Template.__index = Template

function Template:Say(text, overrides)
	Dialogue.Say(merge(merge(self.base, overrides), { Text = text }))
end

function Dialogue.Template(base)
	return setmetatable({ base = base or {} }, Template)
end

return Dialogue