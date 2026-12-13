local bruh = {
    '-1',
    '-2',
    '-3'
}
function onUpdate()
    rand= math.random(1, 3)
end

function opponentNoteHit()
    Ye = bruh[rand]
triggerEvent('Alt Idle Animation', 'dad', Ye)
end