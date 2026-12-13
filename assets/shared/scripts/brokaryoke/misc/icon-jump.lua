function onUpdatePost()
    setProperty('iconP1.flipY', downscroll)
    setProperty('iconP2.flipY', downscroll)

    setProperty('scoreTxt.y', downscroll and 10 or 690)
end

function onBeatHit()
    if curBeat % 1 == 0 then turn =  20 end
    if curBeat % 2 == 0 then turn = -20 end

    setProperty('iconP2.angle',-turn) doTweenAngle('iconTween2','iconP2',0,0.5,'circOut')
    setProperty('iconP1.angle', turn) doTweenAngle('iconTween1','iconP1',0,0.5,'circOut')

    for id = 1,2 do doTweenY('iconP'..id..'In', 'iconP'..id, downscroll and 75 or 500, 0.05, 'circOut') end 
end

function onTweenCompleted(tag, vars)
    for id = 1,2 do if tag == 'iconP'..id..'In' then doTweenY('iconP'..id..'Out', 'iconP'..id, getProperty('healthBar.y')-75, 0.5, 'sineInOut') end end
end