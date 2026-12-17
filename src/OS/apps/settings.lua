local runningFile = false

local showBars = true

local settingOptions = {
    {name="Startup Sound = "..tostring(settings.playStartSound),func=function ()
        settings.playStartSound = not settings.playStartSound
    end},
    {name="Shutdown Sound = "..tostring(settings.playStopSound),func=function ()
        settings.playStopSound = not settings.playStopSound
    end},
    {name="Change name",func=function ()
        showBars = false
        term.clear()
        term.setCursorPos(1,5)
        term.write("Please type new name for name, or back to go back.")
        term.setCursorPos(1,6)
        term.clearLine()
        term.setTextColor(colors.yellow)
        term.write("> ")
        term.setTextColor(colors.white)
        local userInput = read()
        showBars = true
        if userInput == "back" then
            return
        end
        userName = userInput
        userDataHandler.setName(userName)
    end},
}
local selected = nil
local selection = 0
local scrollOffset = 0

local function handleEvent(event, a, b)
    if event == "key" then
        if a == keys.backspace then
            return "quit"
        elseif a == keys.up then
            selection = selection - 1
            if selection < 0 then
                selection = 0
            end
        elseif a == keys.down then
            selection = selection + 1
            if selection > #settingOptions-1 then
                selection = #settingOptions-1
            end
        elseif a == keys.enter then
            if #settingOptions > 0 then
                selected = settingOptions[selection+1].func
            end
        end
    end
    scrollOffset = math.floor(selection/7)
end

local function writeOptions()
    if #settingOptions > 0 then
        term.setCursorPos(3,6)
        term.setTextColor(colors.lime)
        for i1,v in pairs(settingOptions) do
            local i = (i1+scrollOffset)%7
            term.setCursorPos(3,6+i1)
            if (i1+scrollOffset*7) > #settingOptions or i1 > 7 then
                break
            end
            term.write(tostring(i1+scrollOffset*7)..". "..settingOptions[i1+scrollOffset*7].name)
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
local function drawer()
    if selected then
        runningFile = true
        selected()
        runningFile = false
        selected = nil
    end


    writeOptions()
    writeTopBar()
    writeBottomBar("backspace: back, enter: choose selection","up/down arrow: change selection")
    os.sleep(0.1)
end

local function draw_bars()
    while true do
        settingOptions = {
            {name="Startup Sound = "..tostring(settings.playStartSound),func=function ()
                settings.playStartSound = not settings.playStartSound
            end},
            {name="Shutdown Sound = "..tostring(settings.playStopSound),func=function ()
                settings.playStopSound = not settings.playStopSound
            end},
            {name="Change name",func=function ()
                showBars = false
                term.clear()
                term.setCursorPos(1,5)
                term.write("Please type new name for name, or back to go back.")
                term.setCursorPos(1,6)
                term.clearLine()
                term.setTextColor(colors.yellow)
                term.write("> ")
                term.setTextColor(colors.white)
                local userInput = read()
                showBars = true
                if userInput == "back" then
                    return
                end
                userName = userInput
                userDataHandler.setName(userName)
            end},
        }
        if showBars then
            writeTopBar()
            writeBottomBar("backspace: back, enter: choose selection","up/down arrow: change selection")
            
        end
        os.sleep(0.05)
    end
end




local function main()
    
    while true do
        term.clear()
        parallel.waitForAny(function ()
            while true do
                draw_bars()
            end
        end,function ()
            term.clear()
            drawer()
        end)
    end
end

parallel.waitForAny(main,eventCaller)
save_settings()