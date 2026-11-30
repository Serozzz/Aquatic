-- EXAMPLE: this is the only script you write.
-- 1) Put DialogueLib.lua on GitHub (raw link) OR save it in your executor's workspace folder
-- 2) Load it with ONE of these:

local Dialogue = loadstring(game:HttpGet("https://raw.githubusercontent.com/Serozzz/Aquatic/refs/heads/main/LibV1.lua"))()
-- local Dialogue = loadstring(readfile("DialogueLib.lua"))()

----------------------------------------------------------------
-- BLOCK 1: one line, everything spelled out
----------------------------------------------------------------
Dialogue.Say({
	CustomName = "you want a ps5?",
	UseCustomName = false,          -- false = ignores CustomName and uses Name below
	Name = "random kid",
	Icon = "rbxassetid://6192162228",
	Text = "who is this kid",
	Color = Color3.new(1, 1, 1),
	Shake = 0,
})

----------------------------------------------------------------
-- BLOCK 2: same thing but the custom name is ON
----------------------------------------------------------------
Dialogue.Say({
	CustomName = "you want a ps5?",
	UseCustomName = true,           -- true = shows "you want a ps5?"
	Name = "random kid",
	Text = "yo wsp",
})

----------------------------------------------------------------
-- BLOCK 3: character template (set it up once, then just write lines)
----------------------------------------------------------------
local Kid = Dialogue.Template({
	Name = "random kid",
	Icon = "rbxassetid://6192162228",
	Color = Color3.new(1, 1, 1),
})

Kid:Say("who is this kid")
Kid:Say("bro what the hell", { Shake = 3 })        -- override for just this line
Kid:Say("...", { Speed = 0.2, Hold = 3 })

----------------------------------------------------------------
-- MULTIPLE CHARACTERS: one template each, different name/color/font
-- Font is optional. Leave it out and you get the normal font.
----------------------------------------------------------------
local Chara = Dialogue.Template({
	Name = "Chara",
	Color = Color3.fromRGB(255, 0, 0),
	Font = Enum.Font.Arcade,         -- or just "Arcade"
	Icon = "rbxassetid://6192162228",
})

local Sans = Dialogue.Template({
	Name = "sans",
	Color = Color3.fromRGB(80, 160, 255),
	Font = "Code",
	Icon = "rbxassetid://0",         -- put his icon id here
})

local Kid2 = Dialogue.Template({
	Name = "random kid",
	Color = Color3.new(1, 1, 1),     -- no Font = default font
})

-- they talk in order, each in their own style
Chara:Say("Since WHEN were you in control??", { Shake = 5 })
Sans:Say("heh. you're gonna have a bad time.")
Kid2:Say("who is this kid")
Chara:Say("...", { Speed = 0.2 })

----------------------------------------------------------------
-- BLOCK 4: a whole conversation in one list
----------------------------------------------------------------
Dialogue.Sequence({
	{ Name = "Chara", Text = "Imm...", Shake = 4 },
	{ Name = "Chara", Text = "Baaaaaaacck~", Shake = 2, Speed = 0.06 },
	{ Name = "Chara", Text = "Let us send this world back into the abyss.", Shake = 5 },
})

----------------------------------------------------------------
-- BLOCK 5: change defaults for EVERYTHING after this
----------------------------------------------------------------
Dialogue.Defaults.Color = Color3.fromRGB(255, 200, 0)
Dialogue.Defaults.Speed = 0.02
Dialogue.Say({ Text = "now every line is yellow and fast" })
