function writeTopBar()
    term.setCursorPos(1,1)
    term.setBackgroundColor(colors.blue)
    term.clearLine()
    term.setTextColor(colors.white)
    local clock = textutils.formatTime(os.time())
    local day = os.day()
    term.write("Soverign OS "..osVersion.." || "..clock..", Day: "..tostring(day))
    term.setCursorPos(1,2)
    term.setBackgroundColor(colors.blue)
    term.clearLine()
    term.write("Welcome "..userName..".")
    term.setCursorPos(1,3)
    term.setBackgroundColor(colors.black)
end

function writeBottomBar(firstLine,SecondLine)
    if not firstLine then
        firstLine = "q: quit, up/down arrow: change selection"
    end
    if not SecondLine then
        SecondLine = "enter: choose selection, s: shutdown"
    end
    term.setCursorPos(1,19)
    term.setBackgroundColor(colors.gray)
    term.clearLine()
    term.setCursorPos(1,20)
    term.clearLine()
    term.setTextColor(colors.white)
    
    term.setCursorPos(1,19)

    term.write(firstLine)
    
    term.setCursorPos(1,20)
    term.write(SecondLine)


    term.setBackgroundColor(colors.black)
end