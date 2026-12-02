--[[
    𝐏𝐎𝐓𝐓𝐀𝐒𝐈𝐔𝐌.𝐆𝐆
    𝐕𝟓 𝐏𝐑𝐄𝐌𝐈𝐔𝐌
    Premium UI Edition
    Roblox Studio LocalScript
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("PottasiumV5")
if old then old:Destroy() end

local purple = Color3.fromRGB(155, 95, 255)
local cyan = Color3.fromRGB(70, 195, 255)
local dark = Color3.fromRGB(13, 15, 23)
local panel = Color3.fromRGB(23, 26, 37)
local white = Color3.fromRGB(240, 240, 250)
local muted = Color3.fromRGB(155, 160, 180)

local gui = Instance.new("ScreenGui")
gui.Name = "PottasiumV5"
gui.ResetOnSpawn = false
gui.DisplayOrder = 100
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(760, 510)
main.Position = UDim2.new(.5, -380, .5, -255)
main.BackgroundColor3 = dark
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

local outline = Instance.new("UIStroke")
outline.Color = purple
outline.Thickness = 1.5
outline.Parent = main

-- DRAGGABLE WINDOW
local dragging = false
local dragStart, startPos

main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and
    (input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 78)
header.BackgroundColor3 = Color3.fromRGB(25, 22, 38)
header.BorderSizePixel = 0
header.Parent = main

Instance.new("UICorner", header).CornerRadius = UDim.new(0, 14)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -110, 0, 40)
title.Position = UDim2.fromOffset(20, 7)
title.BackgroundTransparency = 1
title.RichText = true
title.Text = '<u>𝐩𝐨𝐭𝐭𝐚𝐬𝐢𝐮𝐦</u><font color="#FFFFFF">.𝐠𝐠</font>'
title.TextColor3 = cyan
title.TextSize = 27
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -40, 0, 20)
subtitle.Position = UDim2.fromOffset(20, 48)
subtitle.BackgroundTransparency = 1
subtitle.Text = "𝐕𝟓 𝐏𝐑𝐄𝐌𝐈𝐔𝐌  •  𝐑𝐁 𝐄𝐃𝐈𝐓𝐈𝐎𝐍"
subtitle.TextColor3 = muted
subtitle.TextSize = 11
subtitle.Font = Enum.Font.GothamBold
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = header

local function makeButton(parent, text, size, position, color)
    local button = Instance.new("TextButton")
    button.Size = size
    button.Position = position
    button.BackgroundColor3 = color or panel
    button.BorderSizePixel = 0
    button.Text = text
    button.TextColor3 = white
    button.TextSize = 13
    button.Font = Enum.Font.GothamBold
    button.AutoButtonColor = false
    button.Parent = parent

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(.15), {
            BackgroundColor3 = Color3.fromRGB(65, 65, 100)
        }):Play()
    end)

    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(.15), {
            BackgroundColor3 = color or panel
        }):Play()
    end)

    return button
end

local close = makeButton(
    header, "✕",
    UDim2.fromOffset(36, 34),
    UDim2.new(1, -48, 0, 20),
    Color3.fromRGB(105, 40, 65)
)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- SIDEBAR
local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 175, 1, -98)
sidebar.Position = UDim2.fromOffset(12, 88)
sidebar.BackgroundColor3 = panel
sidebar.BorderSizePixel = 0
sidebar.Parent = main

Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 10)

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0, 7)
sideLayout.SortOrder = Enum.SortOrder.LayoutOrder
sideLayout.Parent = sidebar

local sidePadding = Instance.new("UIPadding")
sidePadding.PaddingTop = UDim.new(0, 12)
sidePadding.PaddingLeft = UDim.new(0, 9)
sidePadding.PaddingRight = UDim.new(0, 9)
sidePadding.Parent = sidebar

-- CONTENT PANEL
local content = Instance.new("ScrollingFrame")
content.Size = UDim2.new(1, -205, 1, -98)
content.Position = UDim2.fromOffset(193, 88)
content.BackgroundColor3 = panel
content.BorderSizePixel = 0
content.ScrollBarThickness = 4
content.ScrollBarImageColor3 = cyan
content.CanvasSize = UDim2.new(0, 0, 0, 0)
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.Parent = main

Instance.new("UICorner", content).CornerRadius = UDim.new(0, 10)

local contentPadding = Instance.new("UIPadding")
contentPadding.PaddingTop = UDim.new(0, 15)
contentPadding.PaddingLeft = UDim.new(0, 15)
contentPadding.PaddingRight = UDim.new(0, 15)
contentPadding.PaddingBottom = UDim.new(0, 15)
contentPadding.Parent = content

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 10)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = content

-- PAGE SYSTEM
local tabs = {
    "𝐇𝐨𝐦𝐞",
    "𝐂𝐨𝐦𝐛𝐚𝐭",
    "𝐕𝐢𝐬𝐮𝐚𝐥𝐬",
    "𝐑𝐚𝐠𝐞 𝐋𝐚𝐛",
    "𝐌𝐨𝐯𝐞𝐦𝐞𝐧𝐭",
    "𝐒𝐥𝐞𝐞𝐩𝐲 𝐇𝐮𝐛",
    "𝐀𝐱𝐢𝐬 𝐇𝐮𝐛",
    "𝐌𝐚𝐭𝐜𝐡𝐚 𝐇𝐮𝐛",
    "𝐖𝐨𝐫𝐥𝐝",
    "𝐔𝐭𝐢𝐥𝐢𝐭𝐢𝐞𝐬",
    "𝐋𝐮𝐚 𝐒𝐭𝐮𝐝𝐢𝐨",
    "𝐀𝐮𝐝𝐢𝐨",
    "𝐌𝐨𝐛𝐢𝐥𝐞",
    "𝐀𝐈 𝐀𝐬𝐬𝐢𝐬𝐭𝐚𝐧𝐭",
    "𝐒𝐞𝐭𝐭𝐢𝐧𝐠𝐬"
}

local descriptions = {
    ["𝐇𝐨𝐦𝐞"] = {
        "𝐖𝐞𝐥𝐜𝐨𝐦𝐞 𝐭𝐨 𝐏𝐨𝐭𝐭𝐚𝐬𝐢𝐮𝐦.𝐠𝐠 𝐕𝟓",
        "𝐘𝐨𝐮𝐫 𝐩𝐫𝐞𝐦𝐢𝐮𝐦 𝐑𝐨𝐛𝐥𝐨𝐱 𝐝𝐞𝐯𝐞𝐥𝐨𝐩𝐦𝐞𝐧𝐭 𝐡𝐮𝐛."
    },
    ["𝐂𝐨𝐦𝐛𝐚𝐭"] = {
        "𝐀𝐢𝐦 𝐓𝐫𝐚𝐢𝐧𝐢𝐧𝐠",
        "𝐅𝐎𝐕 𝐂𝐮𝐬𝐭𝐨𝐦𝐢𝐳𝐞𝐫",
        "𝐑𝐞𝐚𝐜𝐭𝐢𝐨𝐧 𝐓𝐞𝐬𝐭",
        "𝐅𝐥𝐢𝐜𝐤 𝐓𝐫𝐚𝐢𝐧𝐢𝐧𝐠",
        "𝐓𝐚𝐫𝐠𝐞𝐭 𝐃𝐮𝐦𝐦𝐢𝐞𝐬",
        "𝐑𝐞𝐜𝐨𝐢𝐥 𝐓𝐫𝐚𝐢𝐧𝐞𝐫",
        "𝐇𝐢𝐭 𝐀𝐜𝐜𝐮𝐫𝐚𝐜𝐲 𝐓𝐫𝐚𝐜𝐤𝐞𝐫"
    },
    ["𝐕𝐢𝐬𝐮𝐚𝐥𝐬"] = {
        "𝐂𝐮𝐬𝐭𝐨𝐦 𝐂𝐫𝐨𝐬𝐬𝐡𝐚𝐢𝐫",
        "𝐇𝐞𝐚𝐥𝐭𝐡 𝐁𝐚𝐫𝐬",
        "𝐃𝐢𝐬𝐭𝐚𝐧𝐜𝐞 𝐃𝐢𝐬𝐩𝐥𝐚𝐲",
        "𝐓𝐞𝐚𝐦 𝐂𝐨𝐥𝐨𝐫𝐬",
        "𝐄𝐒𝐏 𝐏𝐫𝐞𝐯𝐢𝐞𝐰",
        "𝐇𝐢𝐭𝐦𝐚𝐫𝐤𝐞𝐫𝐬",
        "𝐁𝐮𝐥𝐥𝐞𝐭 𝐓𝐫𝐚𝐜𝐞𝐫𝐬"
    },
    ["𝐑𝐚𝐠𝐞 𝐋𝐚𝐛"] = {
        "𝐓𝐫𝐚𝐢𝐧𝐢𝐧𝐠 𝐁𝐨𝐭𝐬",
        "𝐃𝐚𝐦𝐚𝐠𝐞 𝐒𝐢𝐦𝐮𝐥𝐚𝐭𝐨𝐫",
        "𝐇𝐢𝐭𝐛𝐨𝐱 𝐕𝐢𝐬𝐮𝐚𝐥𝐢𝐳𝐞𝐫",
        "𝐏𝐫𝐨𝐣𝐞𝐜𝐭𝐢𝐥𝐞 𝐃𝐞𝐦𝐨",
        "𝐖𝐞𝐚𝐩𝐨𝐧 𝐒𝐭𝐚𝐭𝐬"
    },
    ["𝐌𝐨𝐯𝐞𝐦𝐞𝐧𝐭"] = {
        "𝐒𝐩𝐫𝐢𝐧𝐭 𝐒𝐞𝐭𝐭𝐢𝐧𝐠𝐬",
        "𝐒𝐥𝐢𝐝𝐞 𝐓𝐫𝐚𝐢𝐧𝐢𝐧𝐠",
        "𝐉𝐮𝐦𝐩 𝐏𝐫𝐚𝐜𝐭𝐢𝐜𝐞",
        "𝐌𝐨𝐯𝐞𝐦𝐞𝐧𝐭 𝐓𝐢𝐦𝐞𝐫",
        "𝐏𝐚𝐫𝐤𝐨𝐮𝐫 𝐂𝐡𝐞𝐜𝐤𝐩𝐨𝐢𝐧𝐭𝐬"
    },
    ["𝐒𝐥𝐞𝐞𝐩𝐲 𝐇𝐮𝐛"] = {
        "𝐇𝐢𝐭 𝐒𝐨𝐮𝐧𝐝𝐬",
        "𝐊𝐢𝐥𝐥 𝐒𝐨𝐮𝐧𝐝𝐬",
        "𝐑𝐞𝐥𝐨𝐚𝐝 𝐒𝐨𝐮𝐧𝐝𝐬",
        "𝐂𝐫𝐨𝐬𝐬𝐡𝐚𝐢𝐫 𝐏𝐫𝐞𝐬𝐞𝐭𝐬",
        "𝐃𝐚𝐦𝐚𝐠𝐞 𝐄𝐟𝐟𝐞𝐜𝐭𝐬"
    },
    ["𝐀𝐱𝐢𝐬 𝐇𝐮𝐛"] = {
        "𝐓𝐡𝐞𝐦𝐞 𝐒𝐰𝐢𝐭𝐜𝐡𝐞𝐫",
        "𝐂𝐨𝐧𝐟𝐢𝐠 𝐌𝐚𝐧𝐚𝐠𝐞𝐫",
        "𝐈𝐦𝐩𝐨𝐫𝐭 𝐂𝐨𝐧𝐟𝐢𝐠",
        "𝐄𝐱𝐩𝐨𝐫𝐭 𝐂𝐨𝐧𝐟𝐢𝐠",
        "𝐔𝐈 𝐒𝐜𝐚𝐥𝐢𝐧𝐠"
    },
    ["𝐌𝐚𝐭𝐜𝐡𝐚 𝐇𝐮𝐛"] = {
        "𝐖𝐞𝐚𝐩𝐨𝐧 𝐋𝐨𝐚𝐝𝐨𝐮𝐭𝐬",
        "𝐂𝐚𝐦𝐞𝐫𝐚 𝐅𝐎𝐕",
        "𝐓𝐡𝐢𝐫𝐝 𝐏𝐞𝐫𝐬𝐨𝐧 𝐂𝐚𝐦𝐞𝐫𝐚",
        "𝐒𝐩𝐞𝐜𝐭𝐚𝐭𝐨𝐫 𝐂𝐚𝐦𝐞𝐫𝐚"
    },
    ["𝐖𝐨𝐫𝐥𝐝"] = {
        "𝐁𝐫𝐢𝐠𝐡𝐭𝐧𝐞𝐬𝐬",
        "𝐀𝐦𝐛𝐢𝐞𝐧𝐭 𝐋𝐢𝐠𝐡𝐭𝐢𝐧𝐠",
        "𝐂𝐥𝐨𝐜𝐤 𝐓𝐢𝐦𝐞",
        "𝐀𝐭𝐦𝐨𝐬𝐩𝐡𝐞𝐫𝐞 𝐄𝐝𝐢𝐭𝐨𝐫",
        "𝐂𝐨𝐥𝐨𝐫 𝐂𝐨𝐫𝐫𝐞𝐜𝐭𝐢𝐨𝐧"
    },
    ["𝐔𝐭𝐢𝐥𝐢𝐭𝐢𝐞𝐬"] = {
        "𝐅𝐏𝐒 𝐌𝐨𝐧𝐢𝐭𝐨𝐫",
        "𝐏𝐢𝐧𝐠 𝐃𝐢𝐬𝐩𝐥𝐚𝐲",
        "𝐒𝐞𝐬𝐬𝐢𝐨𝐧 𝐓𝐢𝐦𝐞𝐫",
        "𝐄𝐫𝐫𝐨𝐫 𝐋𝐨𝐠𝐠𝐞𝐫",
        "𝐍𝐨𝐭𝐢𝐟𝐢𝐜𝐚𝐭𝐢𝐨𝐧𝐬"
    },
    ["𝐋𝐮𝐚 𝐒𝐭𝐮𝐝𝐢𝐨"] = {
        "𝐋𝐮𝐚 𝐄𝐝𝐢𝐭𝐨𝐫",
        "𝐂𝐨𝐝𝐞 𝐓𝐞𝐦𝐩𝐥𝐚𝐭𝐞𝐬",
        "𝐂𝐨𝐝𝐞 𝐅𝐨𝐫𝐦𝐚𝐭𝐭𝐞𝐫",
        "𝐄𝐫𝐫𝐨𝐫 𝐂𝐡𝐞𝐜𝐤𝐞𝐫",
        "𝐒𝐜𝐫𝐢𝐩𝐭 𝐋𝐢𝐛𝐫𝐚𝐫𝐲"
    },
    ["𝐀𝐮𝐝𝐢𝐨"] = {
        "𝐌𝐮𝐬𝐢𝐜 𝐏𝐥𝐚𝐲𝐞𝐫",
        "𝐏𝐥𝐚𝐲𝐥𝐢𝐬𝐭",
        "𝐕𝐨𝐥𝐮𝐦𝐞 𝐂𝐨𝐧𝐭𝐫𝐨𝐥",
        "𝐀𝐮𝐝𝐢𝐨 𝐕𝐢𝐬𝐮𝐚𝐥𝐢𝐳𝐞𝐫"
    },
    ["𝐌𝐨𝐛𝐢𝐥𝐞"] = {
        "𝐌𝐨𝐛𝐢𝐥𝐞 𝐋𝐚𝐲𝐨𝐮𝐭",
        "𝐓𝐨𝐮𝐜𝐡 𝐂𝐨𝐧𝐭𝐫𝐨𝐥𝐬",
        "𝐂𝐨𝐦𝐩𝐚𝐜𝐭 𝐌𝐨𝐝𝐞",
        "𝐏𝐞𝐫𝐟𝐨𝐫𝐦𝐚𝐧𝐜𝐞 𝐌𝐨𝐝𝐞"
    },
    ["𝐀𝐈 𝐀𝐬𝐬𝐢𝐬𝐭𝐚𝐧𝐭"] = {
        "𝐋𝐮𝐚 𝐇𝐞𝐥𝐩",
        "𝐂𝐨𝐝𝐞 𝐄𝐱𝐩𝐥𝐚𝐢𝐧𝐞𝐫",
        "𝐃𝐞𝐛𝐮𝐠 𝐀𝐬𝐬𝐢𝐬𝐭𝐚𝐧𝐭",
        "𝐏𝐫𝐨𝐣𝐞𝐜𝐭 𝐍𝐨𝐭𝐞𝐬"
    },
    ["𝐒𝐞𝐭𝐭𝐢𝐧𝐠𝐬"] = {
        "𝐔𝐈 𝐒𝐜𝐚𝐥𝐢𝐧𝐠",
        "𝐀𝐧𝐢𝐦𝐚𝐭𝐢𝐨𝐧𝐬",
        "𝐒𝐨𝐮𝐧𝐝 𝐄𝐟𝐟𝐞𝐜𝐭𝐬",
        "𝐊𝐞𝐲𝐛𝐢𝐧𝐝𝐬"
    }
}

local function clearContent()
    for _, child in ipairs(content:GetChildren()) do
        if child ~= layout and child ~= contentPadding then
            child:Destroy()
        end
    end
end

local function makeSection(text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 30)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = cyan
    label.Font = Enum.Font.GothamBold
    label.TextSize = 17
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = content

    local underline = Instance.new("Frame")
    underline.Size = UDim2.new(0, 90, 0, 2)
    underline.BackgroundColor3 = cyan
    underline.BorderSizePixel = 0
    underline.Parent = label
    underline.Position = UDim2.new(0, 0, 1, -2)
end

local function makeToggle(text)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 48)
    row.BackgroundColor3 = Color3.fromRGB(31, 35, 48)
    row.BorderSizePixel = 0
    row.Parent = content

    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -85, 1, 0)
    label.Position = UDim2.fromOffset(12, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = white
    label.Font = Enum.Font.GothamBold
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = row

    local toggle = makeButton(
        row, "OFF",
        UDim2.fromOffset(52, 27),
        UDim2.new(1, -62, .5, -13),
        Color3.fromRGB(55, 58, 72)
    )

    local enabled = false

    toggle.MouseButton1Click:Connect(function()
        enabled = not enabled
        toggle.Text = enabled and "ON" or "OFF"

        TweenService:Create(toggle, TweenInfo.new(.18), {
            BackgroundColor3 = enabled and purple
                or Color3.fromRGB(55, 58, 72)
        }):Play()
    end)
end

local function makePage(tab)
    clearContent()

    makeSection(tab)

    local items = descriptions[tab]

    if not items then
        items = {"𝐂𝐨𝐦𝐢𝐧𝐠 𝐒𝐨𝐨𝐧"}
    end

    for _, item in ipairs(items) do
        makeToggle(item)
    end

    local note = Instance.new("TextLabel")
    note.Size = UDim2.new(1, 0, 0, 35)
    note.BackgroundTransparency = 1
    note.Text = "𝐏𝐎𝐓𝐓𝐀𝐒𝐈𝐔𝐌.𝐆𝐆  •  𝐕𝟓 𝐏𝐑𝐄𝐌𝐈𝐔𝐌"
    note.TextColor3 = muted
    note.Font = Enum.Font.GothamBold
    note.TextSize = 10
    note.Parent = content
end

for index, tab in ipairs(tabs) do
    local button = makeButton(
        sidebar,
        tab,
        UDim2.new(1, 0, 0, 36),
        UDim2.new(),
        Color3.fromRGB(31, 35, 48)
    )

    button.LayoutOrder = index

    local underline = Instance.new("Frame")
    underline.Size = UDim2.new(0, 0, 0, 2)
    underline.Position = UDim2.new(0, 10, 1, -3)
    underline.BackgroundColor3 = cyan
    underline.BorderSizePixel = 0
    underline.Parent = button

    button.MouseButton1Click:Connect(function()
        for _, child in ipairs(sidebar:GetChildren()) do
            if child:IsA("TextButton") then
                local line = child:FindFirstChildOfClass("Frame")
                if line then
                    TweenService:Create(line, TweenInfo.new(.15), {
                        Size = UDim2.new(0, 0, 0, 2)
                    }):Play()
                end
            end
        end

        TweenService:Create(underline, TweenInfo.new(.2), {
            Size = UDim2.new(1, -20, 0, 2)
        }):Play()

        makePage(tab)
    end)
end

makePage("𝐇𝐨𝐦𝐞")

print("𝐏𝐎𝐓𝐓𝐀𝐒𝐈𝐔𝐌.𝐆𝐆 𝐕𝟓 𝐏𝐑𝐄𝐌𝐈𝐔𝐌 𝐋𝐎𝐀𝐃𝐄𝐃")
