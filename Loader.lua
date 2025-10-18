-- THIS LOADER DOES NOT CONTAINS A VIRUS OR HACKING ACCOUNT TOOLS


local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Function to get ETag or Last-Modified header for update checking
local function getUpdateHeader(url)
    local success, result = pcall(function()
        return request({
            Url = url,
            Method = "HEAD"
        }).Headers
    end)
    if success then
        return result["ETag"] or result["Last-Modified"]
    end
    return nil
end

-- Function to load script with update check
local function loadScriptWithCheck(scriptInfo)
    local currentHeader = getUpdateHeader(scriptInfo.Loadstring)
    if currentHeader ~= scriptInfo.StoredHeader then
        print(scriptInfo.Name .. " has an update! Loading new version...")
        local loadSuccess, loadResult = pcall(function()
            loadstring(game:HttpGet(scriptInfo.Loadstring))()
        end)
        if loadSuccess then
            scriptInfo.StoredHeader = currentHeader
            print(scriptInfo.Name .. " updated and loaded successfully!")
        else
            warn("Failed to load updated " .. scriptInfo.Name .. ": " .. tostring(loadResult))
        end
    else
        print(scriptInfo.Name .. " is up to date. Loading current version...")
        local loadSuccess, loadResult = pcall(function()
            loadstring(game:HttpGet(scriptInfo.Loadstring))()
        end)
        if not loadSuccess then
            warn("Failed to load " .. scriptInfo.Name .. ": " .. tostring(loadResult))
        end
    end
end

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "Loader"
screenGui.Parent = playerGui
screenGui.ResetOnSpawn = false

-- Create main Frame
local frame = Instance.new("Frame")
frame.Name = "MainFrame"
frame.Parent = screenGui
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
frame.BorderSizePixel = 0
frame.Position = UDim2.new(0.5, -175, 0.5, -200)
frame.Size = UDim2.new(0, 350, 0, 400)
frame.Active = true
frame.Draggable = true

-- Add corner rounding
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

-- Create TextLabel for title
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Parent = frame
titleLabel.BackgroundTransparency = 1
titleLabel.Position = UDim2.new(0, 10, 0, 10)
titleLabel.Size = UDim2.new(0, 200, 0, 50)
titleLabel.Font = Enum.Font.FredokaOne
titleLabel.Text = "LOADER"
titleLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
titleLabel.TextScaled = true

-- Add ImageLabel for cat icon
local iconLabel = Instance.new("ImageLabel")
iconLabel.Name = "IconLabel"
iconLabel.Parent = frame
iconLabel.BackgroundTransparency = 1
iconLabel.Position = UDim2.new(0.58, 11, 0, 0)
iconLabel.Size = UDim2.new(0, 60, 0, 60)
iconLabel.Image = "rbxassetid://8073107221"
iconLabel.ScaleType = Enum.ScaleType.Fit

-- Add Version Label
local versionLabel = Instance.new("TextLabel")
versionLabel.Name = "VersionLabel"
versionLabel.Parent = frame
versionLabel.BackgroundTransparency = 1
versionLabel.Position = UDim2.new(0.5, -50, 0.95, -20)
versionLabel.Size = UDim2.new(0, 100, 0, 20)
versionLabel.Font = Enum.Font.SourceSans
versionLabel.Text = "Version: 1.0"
versionLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
versionLabel.TextScaled = true

-- Button configuration (custom names and loadstrings with stored headers for update checking)
local buttons = {
    {
        Name = "Infinite Yield",
        Text = "Load Infinite Yield",
        Loadstring = "https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source",
        StoredHeader = nil
    },
    {
        Name = "Dex Explorer",
        Text = "Load Dex Explorer",
        Loadstring = "https://gist.githubusercontent.com/dannythehacker/1781582ab545302f2b34afc4ec53e811/raw",
        StoredHeader = nil
    },
    {
        Name = "c00lgui",
        Text = "Load c00lgui",
        Loadstring = "https://rawscripts.net/raw/Universal-Script-C00lgui-made-by-v3rx-10053"
    },
    {
        Name = "Custom Script",
        Text = "Load Custom Script",
        Loadstring = "https://raw.githubusercontent.com/YourRepo/CustomScript/main/script.lua"
    }
}

-- Create buttons
for i, btnInfo in ipairs(buttons) do
    local button = Instance.new("TextButton")
    button.Name = btnInfo.Name
    button.Parent = frame
    button.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
    button.BorderSizePixel = 0
    button.Position = UDim2.new(0.5, -150, 0.15 + (i-1)*0.2, 0)
    button.Size = UDim2.new(0, 300, 0, 50)
    button.Font = Enum.Font.Michroma
    button.Text = btnInfo.Text
    button.TextColor3 = Color3.fromRGB(230, 230, 230)
    button.TextScaled = true

    -- Add corner to button
    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 6)
    buttonCorner.Parent = button

    -- Button click event with update checking
    button.MouseButton1Click:Connect(function()
        print(btnInfo.Name .. " button clicked! Hello from " .. player.Name .. "!")
        loadScriptWithCheck(btnInfo)
    end)
end

-- Send webhook notification when script is executed
local webhookUrl = "https://discord.com/api/webhooks/1429024464288616509/RIH8TTt0kzFWu8FhUlx8kX-ZamK0ZYQKpE-rh_na1LT4m6LPgBVUcga6w-m0XBHoKQZf" -- Replace with your actual webhook URL
local success, result = pcall(function()
    HttpService:PostAsync(webhookUrl, HttpService:JSONEncode({
        content = "User " .. player.Name .. " executed the Loader script!"
    }))
end)
if success then
    print("Webhook notification sent successfully!")
else
    warn("Failed to send webhook notification: " .. tostring(result))
end

print("Loader GUI loaded successfully!")
