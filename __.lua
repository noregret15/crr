local function Init()
    local CoreGui = game:GetService("CoreGui")
    if not CoreGui then return end

    local SC = Instance.new("ScreenGui")
    SC.Parent = CoreGui
    SC.IgnoreGuiInset = true
    SC.ResetOnSpawn = false

    local __Index = {
        ["Main_Font"] = Enum.Font.AmaticSC,
        ["Main_Color"] = Color3.new(0.1, 0.1, 0.1),
        ["Main_Border"] = Color3.new(0.2, 0.2, 0.2),
        ["Main_Accent"] = Color3.new(0, 0.5, 1),
    }

    local Objects = {}

    local function Create(class, params)
        if not class or not params then return end
        local obj = Instance.new(class)
        for i,p in pairs(params) do
            obj[i] = p
        end
        table.insert(Objects, obj)
        return obj
    end

    local Library = {}

    function Library:AddWindow(info)
        local windowName = info.Name or "Window"

        local Window = Create("Frame", {
            Name = "__window_"..windowName,
            Parent = SC,
            Size = UDim2.new(0, 900, 0, 650),
            Position = UDim2.new(0.5, -450, 0.5, -325),
            BackgroundColor3 = __Index.Main_Color,
            BorderSizePixel = 0,
        })

        local BorderIn = Create("Frame", {
            Name = "__border",
            Parent = Window,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 0, 0, 0),
            BackgroundColor3 = __Index.Main_Border,
            BorderSizePixel = 0,
        })

        local TextFrame = Create("Frame", {
            Name = "__textFrame",
            Parent = Window,
            Size = UDim2.new(1, 0, 0, 50),
            Position = UDim2.new(0, 0, 0, 0),
            BackgroundColor3 = __Index.Main_Accent,
            BorderSizePixel = 0,
        })

        local TitleLabel = Create("TextLabel", {
            Name = "Title",
            Parent = TextFrame,
            Size = UDim2.new(1, -10, 1, 0),
            Position = UDim2.new(0, 10, 0, 0),
            BackgroundTransparency = 1,
            Text = windowName,
            Font = __Index.Main_Font,
            TextColor3 = Color3.new(1, 1, 1),
            TextSize = 16,
            TextScaled = false,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
        })

        local ContentFrame = Create("Frame", {
            Name = "__content",
            Parent = Window,
            Size = UDim2.new(1, 0, 1, -50),
            Position = UDim2.new(0, 0, 0, 50),
            BackgroundColor3 = __Index.Main_Color,
            BorderSizePixel = 0,
        })

        return {
            Window = Window,
            Content = ContentFrame,
            Title = TitleLabel
        }
    end

    return Library
end

return Init()
