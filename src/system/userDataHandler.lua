local userDataHandler = {}

local data = "/data/"

function userDataHandler.nameExists()
    return fs.exists(data.."name.txt")
end

function userDataHandler.setName(name)
    local file = fs.open(data.."name.txt","w")
    file.write(name)
    file.close()
end

function userDataHandler.getName()
    local file = fs.open(data.."name.txt","r")
    local name = file.readAll()
    file.close()
    return name
end

return userDataHandler