-- .env helper function
local function loadEnv(file)
    local env = {}
    local f = io.open(file, "rb")
    if f then
        for line in f:lines() do
            -- Matches KEY=VALUE while ignoring spaces
            for k, v in string.gmatch(line, "([%w_]+)=([%S ]+)") do
                env[k] = v
            end
        end
        f:close()
    end
    return env
end

-- 1. load config
local projectPath = os.getenv("HOME") .. "/Documents/Developer/fahhhh-macos-notifcation-alert/"
local env = loadEnv(projectPath .. ".env")

-- fallbacks if .env is missing or keys are empty
local targetChannel = env.TARGET_CHANNEL or "app-errors"
local soundPath = env.SOUND_PATH or (projectPath .. "sound-effect.wav")
local lastScreamTime = 0
local cooldown = 5 

-- 2. Audio Setup (Global for console access)
scream = hs.sound.getByFile(soundPath)

if not scream then
    print("Screamer ERROR: Could not load sound file at " .. soundPath)
end

-- 3. mute toggle logic when you don't want the sound to go off during those important meetings.
local screamerEnabled = true
local menuBarItem = hs.menubar.new()

local function updateMenu()
    if screamerEnabled then
        menuBarItem:setTitle("📢")
        menuBarItem:setTooltip("GCP Screamer: ACTIVE")
    else
        menuBarItem:setTitle("🔇")
        menuBarItem:setTooltip("GCP Screamer: MUTED")
    end
end

menuBarItem:setClickCallback(function()
    screamerEnabled = not screamerEnabled
    updateMenu()
    hs.alert.show(screamerEnabled and "Screamer Armed" or "Screamer Muted")
end)

updateMenu()

-- 4. watcher - runs in the background and listens
local slackFilter = hs.window.filter.new('Slack')

slackFilter:subscribe(hs.window.filter.windowCreated, function(win, appName, event)
    -- Stop here if muted
    if not screamerEnabled then return end

    local title = win:title()
    
    -- Escape hyphens for Lua pattern matching (app-errors -> app%-errors)
    local pattern = targetChannel:gsub("%-", "%%-")
    
    if title and string.find(title:lower(), pattern:lower()) then
        local currentTime = os.time()
        
        if (currentTime - lastScreamTime) > cooldown then
            if scream then
                scream:play()
                lastScreamTime = currentTime
                print("Scream triggered by: " .. title)
            else
                print("Error: Sound object is nil.")
            end
        end
    end
end)

print("Screamer active: Monitoring Slack for " .. targetChannel)
hs.alert.show("Screamer Initialized 📢")