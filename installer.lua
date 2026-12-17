local function git_get(location,URL)
    shell.run("wget",URL,location)
end




git_get("/startup.lua","https://raw.githubusercontent.com/Princetk/CC-Tablet-SoverignOS/refs/heads/main/src/OS/startup.lua")
git_get("/system/bars.lua","https://github.com/Princetk/CC-Tablet-SoverignOS/raw/refs/heads/main/src/OS/system/bars.lua")
git_get("/system/speaker.lua","https://github.com/Princetk/CC-Tablet-SoverignOS/raw/refs/heads/main/src/OS/system/speaker.lua")
git_get("/system/userDataHandler.lua","https://github.com/Princetk/CC-Tablet-SoverignOS/raw/refs/heads/main/src/OS/system/userDataHandler.lua")

git_get("/apps/app_store.lua","https://github.com/Princetk/CC-Tablet-SoverignOS/raw/refs/heads/main/src/OS/apps/app_store.lua")