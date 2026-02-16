-- [[ SCRIPT NAME: BOMDUONGGR | OWNER: DUONG | FIXED 100% ]] --

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local HttpService = game:GetService("HttpService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local function safeDestroy(name)
	local g = playerGui:FindFirstChild(name) if g then g:Destroy() end
end

safeDestroy("AutoTypingOverlay")
safeDestroy("BomDuonggrGui")

local SaveFileName = "BomDuonggrLang.json"
local function loadLang()
	local data = {lang = "vn"}
	pcall(function()
		if readfile and isfile and isfile(SaveFileName) then
			data = HttpService:JSONDecode(readfile(SaveFileName))
		end
	end)
	return data
end
local savedLang = loadLang()
local currentLanguage = savedLang.lang or "vn"

-- 1. HIỆU ỨNG LOADING (GIỐNG BẢN GỐC)
local gui = Instance.new("ScreenGui", playerGui)
gui.Name = "AutoTypingOverlay"
gui.IgnoreGuiInset = true

local bg = Instance.new("Frame", gui)
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)

local textLabel = Instance.new("TextLabel", bg)
textLabel.Size = UDim2.new(1, -40, 1, -40)
textLabel.Position = UDim2.new(0, 20, 0, 20)
textLabel.BackgroundTransparency = 1
textLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
textLabel.Font = Enum.Font.Code
textLabel.TextSize = 18
textLabel.TextXAlignment = Enum.TextXAlignment.Left
textLabel.TextYAlignment = Enum.TextYAlignment.Top
textLabel.TextWrapped = true

local textContents = {
[[
BomDuonggr/lua Script Gui
[NETWORK] Connecting to data node...
[NETWORK] Node found: 192.168.4.12
[AUTH] Session key granted.
[DOWNLOAD] Retrieving user memory package...
[INFO] Transfer finished. Ready for execution.
[DATA] Loading functions...
]],
[[
BomDuonggr/lua Script Gui
[LOADING]: 0101001010010101011010101010010111100101010100101010010101011010101
101010100101010010011010101010010111100101010100101010010101011010101
101010100101010010101011010101010010111100101010100101010010101011
]]
}

task.spawn(function()
    local content = textContents[math.random(1, #textContents)]
    for i = 1, #content do
        textLabel.Text = string.sub(content, 1, i)
        task.wait(0.001)
    end
    task.wait(0.5)
    gui:Destroy()
    createMainGui()
end)

-- 2. DỮ LIỆU CHỨC NĂNG (GIỮ NGUYÊN 100% CỦA BẠN)
local functions = {
    {Text = {vn = "Trang Chủ", en = "Home"}, Scripts = {
        {Text = {vn = "God Mode", en = "God Mode"}, Script = [[loadstring(game:HttpGet("https://pastefy.app/uJKCSGwX/raw", true))()]]},
        {Text = {vn = "Tàng Hình", en = "Invisible"}, Script = [[loadstring(game:HttpGet("https://pastefy.app/h7O5XuRP/raw", true))()]]},
        {Text = {vn = "Bay", en = "Fly"}, Script = [[loadstring(game:HttpGet("https://pastefy.app/zWpAwh67/raw", true))()]]},
        {Text = {vn = "Tốc Độ", en = "Speed"}, Script = [[loadstring(game:HttpGet("https://pastefy.app/ZOi0QMH2/raw", true))()]]},
        {Text = {vn = "Nhảy Cao", en = "JumpPower"}, Script = [[loadstring(game:HttpGet("https://pastefy.app/vDBZKpKI/raw", true))()]]},
        {Text = {vn = "Nhảy Vô Hạn", en = "Infinite Jump"}, Script = [[loadstring(game:HttpGet("https://pastefy.app/R6y0zbne/raw", true))()]]},
        {Text = {vn = "Xuyên Tường", en = "No clips"}, Script = [[loadstring(game:HttpGet("https://pastefy.app/HY9KGtZv/raw", true))()]]},
    }},
    {Text = {vn = "Bầu Trời", en = "Sky"}, Scripts = {
        {Text = {vn = "Tím(Client)", en = "Purple(Client)"}, Script = [[loadstring(game:HttpGet("https://pastefy.app/XnZVP6W1/raw", true))()]]},
        {Text = {vn = "Đỏ(Client)", en = "Red(Client)"}, Script = [[loadstring(game:HttpGet("https://pastefy.app/1iRzA0hr/raw", true))()]]},
    }},
    {Text = {vn = "Người Chơi", en = "Player"}, Scripts = {
        {Text = {vn = "Amibot", en = "Aimbot"}, Script = [[loadstring(game:HttpGet("https://pastefy.app/Hugq6ZK3/raw", true))()]]},
        {Text = {vn = "Định Vị", en = "ESP"}, Script = [[loadstring(game:HttpGet("https://pastefy.app/FQptEskO/raw", true))()]]},
    }},
    {Text = {vn = "Tổng Hợp", en = "Synthetic"}, Scripts = {
        {Text = {vn = "Infinite Yield", en = "Infinity Yield"}, Script = [[loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()]]},
        {Text = {vn = "TÉO HUB", en = "TÉO HUB"}, Script = [[loadstring(game:HttpGet("https://raw.githubusercontent.com/teoscrvn/T-ng-h-p-/refs/heads/main/teovip.txt"))()]]},
    }},
    {Text = {vn = "Ngôn Ngữ", en = "Language"}, Scripts = {
        {Text = {vn = "Tiếng Việt", en = "Vietnamese"}, Script = "vn"},
        {Text = {vn = "Tiếng Anh", en = "English"}, Script = "en"},
    }},
}

-- 3. GIAO DIỆN CHÍNH (THIẾT KẾ GIỐNG BẢN GỐC)
function createMainGui()
    local mainGui = Instance.new("ScreenGui", playerGui)
    mainGui.Name = "BomDuonggrGui"

    local frame = Instance.new("Frame", mainGui)
    frame.Size = UDim2.new(0, 500, 0, 350)
    frame.Position = UDim2.new(0.5, -250, 0.5, -175)
    frame.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
    frame.Active = true
    frame.Draggable = true
    Instance.new("UICorner", frame)

    local title = Instance.new("TextLabel", frame)
    title.Size = UDim2.new(1, 0, 0, 40)
    title.Text = "BOMDUONGGR HUB"
    title.TextColor3 = Color3.fromRGB(255, 0, 0)
    title.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 20

    -- Menu bên trái (Categories)
    local categoryFrame = Instance.new("ScrollingFrame", frame)
    categoryFrame.Size = UDim2.new(0, 120, 1, -50)
    categoryFrame.Position = UDim2.new(0, 5, 0, 45)
    categoryFrame.BackgroundTransparency = 1
    categoryFrame.CanvasSize = UDim2.new(0, 0, 1.5, 0)
    local catLayout = Instance.new("UIListLayout", categoryFrame)
    catLayout.Padding = UDim.new(0, 5)

    -- Khu vực chứa nút bấm bên phải
    local contentFrame = Instance.new("ScrollingFrame", frame)
    contentFrame.Size = UDim2.new(1, -140, 1, -50)
    contentFrame.Position = UDim2.new(0, 130, 0, 45)
    contentFrame.BackgroundTransparency = 1
    contentFrame.CanvasSize = UDim2.new(0, 0, 5, 0)
    local contentLayout = Instance.new("UIGridLayout", contentFrame)
    contentLayout.CellSize = UDim2.new(0, 110, 0, 40)
    contentLayout.Padding = UDim2.new(0, 10, 0, 10)

    -- Hàm hiển thị nút khi chọn Category
    local function showCategory(catData)
        for _, child in pairs(contentFrame:GetChildren()) do
            if child:IsA("TextButton") then child:Destroy() end
        end
        for _, s in pairs(catData.Scripts) do
            local btn = Instance.new("TextButton", contentFrame)
            btn.Text = (currentLanguage == "vn") and s.Text.vn or s.Text.en
            btn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            btn.Font = Enum.Font.GothamBold
            btn.TextSize = 12
            btn.TextWrapped = true
            Instance.new("UICorner", btn)

            -- Viền đổi màu (Rainbow Stroke)
            local stroke = Instance.new("UIStroke", btn)
            stroke.Thickness = 2
            task.spawn(function()
                local h = 0
                while btn.Parent do
                    stroke.Color = Color3.fromHSV(h, 1, 1)
                    h = (h + 0.01) % 1
                    task.wait(0.05)
                end
            end)

            btn.MouseButton1Click:Connect(function()
                if catData.Text.en == "Language" then
                    currentLanguage = s.Script
                    if writefile then writefile(SaveFileName, HttpService:JSONEncode({lang = s.Script})) end
                    mainGui:Destroy()
                    createMainGui()
                else
                    loadstring(s.Script)()
                end
            end)
        end
    end

    -- Tạo các nút Category bên trái
    for _, cat in pairs(functions) do
        local catBtn = Instance.new("TextButton", categoryFrame)
        catBtn.Size = UDim2.new(1, -5, 0, 35)
        catBtn.Text = (currentLanguage == "vn") and cat.Text.vn or cat.Text.en
        catBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
        catBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        Instance.new("UICorner", catBtn)
        
        catBtn.MouseButton1Click:Connect(function()
            showCategory(cat)
        end)
    end

    -- Mặc định hiện trang đầu tiên
    showCategory(functions[1])
end
