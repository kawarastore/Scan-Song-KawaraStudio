-- =============================================
--   SCAN SONG BY KAWARASTUDIO
--   Komprehensif Audio Scanner Roblox
-- =============================================

local Workspace = game:GetService("Workspace")
local SoundService = game:GetService("SoundService")
local Players = game:GetService("Players")

local foundSounds = {}
local uniqueIds = {}

print("Scan Song By KawaraStudio\n")

local function scanMusic(folder, location)
    if not folder then return end
    
    for _, obj in ipairs(folder:GetDescendants()) do
        if obj:IsA("Sound") and obj.IsPlaying == true then
            local soundId = obj.SoundId
            if soundId and soundId ~= "" then
                local id = soundId:match("rbxassetid://(%d+)") or soundId:match("(%d+)")
                if id and not uniqueIds[id] then
                    uniqueIds[id] = true
                    
                    table.insert(foundSounds, {
                        Title = obj.Name,
                        Id = id,
                        Location = location
                    })
                end
            end
        end
    end
end

-- Scan berbagai lokasi
scanMusic(SoundService, "SoundService")
scanMusic(Workspace, "Workspace")

local commonFolders = {"Music", "Sounds", "Audio", "MusicSystem", "Radio", "Boombox", "SoundSystem", "MapMusic", "Jukebox"}
for _, folderName in ipairs(commonFolders) do
    local folder = Workspace:FindFirstChild(folderName, true)
    if folder then
        scanMusic(folder, folderName)
    end
end

-- Scan player (boombox/radio)
for _, player in ipairs(Players:GetPlayers()) do
    pcall(function()
        if player.Character then
            scanMusic(player.Character, player.Name .. "'s Music")
        end
    end)
end

-- Output bersih
if #foundSounds == 0 then
    print("Tidak ada audio yang sedang diputar.")
else
    for _, s in ipairs(foundSounds) do
        local title = s.Title
        if title == "Sound" or title == "" or title == "Audio" then
            title = "Untitled"
        end
        
        print(title)
        print("ID: " .. s.Id)
        print("────────────────────────")
    end
end

-- Auto copy ke clipboard
local copyText = ""
for _, s in ipairs(foundSounds) do
    local title = s.Title
    if title == "Sound" or title == "" or title == "Audio" then
        title = "Untitled"
    end
    copyText = copyText .. title .. "\nID: " .. s.Id .. "\n\n"
end

pcall(function()
    setclipboard(copyText)
    print("✅ Semua ID lagu sudah dicopy ke clipboard!")
end)
