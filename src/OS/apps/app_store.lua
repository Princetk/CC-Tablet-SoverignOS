if not fs.isDir("/temp") then
    fs.makeDir("/temp")
end

local function ClearToBottom()
    for x=6,19 do
        term.setCursorPos(1,x)
        term.clearLine()
    end
end
local message = ""
local function getUserInput()
    while true do
        term.clear()
        term.setCursorPos(1,5)
        term.clearLine()
        term.write(message)
        if fs.exists("/temp/tempApp.lua") then
            fs.delete("/temp/tempApp.lua")
        end
        writeBottomBar("type \"back\" to go back or type a","pastebin/raw git link to install")
        term.setCursorPos(1,6)
        term.clearLine()
        term.setTextColor(colors.yellow)
        term.write("> ")
        term.setTextColor(colors.white)
        local userInput = read()
        if userInput == "back" then
            return
        end

        local success,result = pcall(function ()
            return shell.run("pastebin get",userInput," /temp/tempApp.lua")
        end)
        ClearToBottom()
        if not fs.exists("/temp/tempApp.lua") then
            local success,result = pcall(function ()
                return shell.run("wget",userInput," /temp/tempApp.lua")
            end)
            ClearToBottom()
        end
        if not success or not fs.exists("/temp/tempApp.lua") then
            term.setCursorPos(1,5)
            term.clearLine()
            message ="Sorry, the pastebin/git did not work."
        else 
            print(result)
            local file = fs.open("/temp/tempApp.lua","r")
            local fileSignature = file.readLine()
            file.close()
            if fileSignature ~= "--SoverignOS App" then
                term.setCursorPos(1,5)
                term.clearLine()
                message = "Sorry, the app specified was missing its signature, could not install."
            else
                local file = fs.open("/temp/tempApp.lua","r")
                local code = file.readAll()
                file.close()
                local installFunc = load(code)
                local success = pcall(function ()
                    installFunc()
                end)
                if not success then
                    term.setCursorPos(1,5)
                    term.clearLine()
                    message = "Sorry, the installer failed."
                else
                    term.setCursorPos(1,5)
                    term.clearLine()
                    message = "Successfully installed program."
                end
            end
        end
        
    end
end

parallel.waitForAny(getUserInput)