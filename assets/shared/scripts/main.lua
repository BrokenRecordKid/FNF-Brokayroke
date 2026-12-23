local currentUI = getPropertyFromClass('states.PlayState', 'stageUI')
local psliceStickers = (type(changeTransStickers) == "function")

function onCreate()    
    if moddedHUD then
        if luaHUD == 'ludum-record' then
            addLuaScript('scripts/brokaryoke/ui/ludum-record.lua', false)
        end
    end

    if songPath == 'garrulous' then
        -- setPropertyFromClass('substates.PauseSubState', 'songName', 'Stay In Your Lane')
    end
end