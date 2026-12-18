local currentUI = getPropertyFromClass('states.PlayState', 'stageUI')
local psliceStickers = (type(changeTransStickers) == "function")

function thatModSeting(Set)
    return getModSetting(Set, "Broken Record Kid's Karaoke Night")
end

function onCreate()    
    if moddedHUD then
        addLuaScript('scripts/brokaryoke/ui/ludum-record.lua', false)
    end

    if songPath == 'garrulous' then
        -- setPropertyFromClass('substates.PauseSubState', 'songName', 'Stay In Your Lane')
    end
end