local currentUI = getPropertyFromClass('states.PlayState', 'stageUI')
local psliceStickers = (type(changeTransStickers) == "function")

function thatModSeting(Set)
    return getModSetting(Set, "Broken Record Kid's Karaoke Night")
end

function onCreate()    
    addLuaScript('scripts/brokaryoke/ui/ludum-record.lua', false)

    if not psliceStickers then
        -- addHScript('scripts/brokaryoke/transitions/stickers.hx', false)
    end

    if songPath == 'garrulous' then
        setPropertyFromClass('substates.PauseSubState', 'songName', 'Stay In Your Lane')
    end
end