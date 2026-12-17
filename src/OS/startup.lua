settings = {
    playStartSound = true,
    playStopSound = true,
}
if not fs.exists("/data/settings.json") then
    if not fs.isDir("/data/") then
        fs.makeDir("/data")
    end
    local file = fs.open("/data/settings.json","w")
    file.write(textutils.serialiseJSON(settings))
    file.close()
end

function load_settings()
    local file = fs.open("/data/settings.json","r")
    settings = textutils.unserialiseJSON(file.readAll())
    file.close()
end

load_settings()

function save_settings(importSettings)
    if importSettings then
        settings = importSettings
    end
    local file = fs.open("/data/settings.json","w")
    file.write(textutils.serialiseJSON(settings))
    file.close()
end


runfile = function(f)
  return loadfile(f, "t", _ENV)()
end

userName = ""
osVersion = "v1.0.0"



system = "/system/"
userDataHandler = require(system.."userDataHandler")
appDirectory = "/apps/"

runfile(system.."speaker.lua") -- Gets all speaker functions

local apps = fs.list(appDirectory)

for i,v in pairs(apps) do
    if fs.isDir(appDirectory..v) then
        table.remove(apps,i)
    end
end

local selection = 0
local scrollOffset = 0

local currentApp = nil

local runningFile = false

local function handleEvent(event, a, b)
    if event == "key" then
        if a == keys.q then
            return "quit"
        elseif a == keys.up then
            selection = selection - 1
            if selection < 0 then
                selection = 0
            end
        elseif a == keys.down then
            selection = selection + 1
            if selection > #apps-1 then
                selection = #apps-1
            end
        elseif a == keys.enter then
            if #apps > 0 then
                currentApp = appDirectory..apps[selection+1]
            end
        elseif a == keys.s then
            speaker_shutdown()
            os.shutdown()
        end
    end
    scrollOffset = math.floor(selection/7)
end



local function writeOptions()
    if #apps > 0 then
        term.setCursorPos(3,6)
        term.setTextColor(colors.lime)
        for i1,v in pairs(apps) do
            local i = (i1+scrollOffset)%7
            term.setCursorPos(3,6+i1)
            if (i1+scrollOffset*7) > #apps or i1 > 7 then
                break
            end
            term.write(tostring(i1+scrollOffset*7)..". "..apps[i1+scrollOffset*7])
        end

        term.setCursorPos(1,7+(selection%7))
        term.setTextColor(colors.yellow)
        term.write(">")
    else
        term.setCursorPos(3,6)
        term.setTextColor(colors.red)
        term.write("No apps found, add apps ")
        term.setCursorPos(3,7)
        term.write("to use this system")
    end
end

runfile(system.."bars.lua") -- Gets functions for the top and bottom bars of screen



local function drawHome()
    while true do
        term.clear()

        if currentApp then
            runningFile = true
            runfile(currentApp)
            runningFile = false
            currentApp = nil
        end


        writeOptions()
        writeTopBar()
        writeBottomBar()
        os.sleep(0.1)
    end
end


local function eventCaller()
    while true do
        if not runningFile then
            local event, a, b = os.pullEvent()

            if event == "key" then
                local result = handleEvent(event, a, b)
                if result == "quit" then
                    break
                end
            end
        else
            os.sleep(0.1)
        end
    end
end

local function nameCheck()
    if not userDataHandler.nameExists() then
        speaker_alert()
        print("No name set, please enter your name.")
        local name = read()
        userDataHandler.setName(name)
    end
end


term.clear()


nameCheck()
userName = userDataHandler.getName()

parallel.waitForAll(speaker_startup,function ()
    parallel.waitForAny(drawHome,eventCaller)
end)


term.clear()
term.setCursorPos(1,1)
speaker_shutdown()