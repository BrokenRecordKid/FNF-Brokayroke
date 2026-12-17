-- luaDebugMode = true
local baseScale = 0.85

function onCreate()
	-- Triggered when the lua file is started, some variables weren't created yet
    setProperty('isCameraOnForcedPos', false)
    setProperty('introSoundsSuffix', '-brokaryoke')
    -- addLuaScript('scripts/brokaryoke/misc/icon-jump.lua', false)

	addHaxeLibrary('FlxBackdrop', 'flixel.addons.display')

    makeLuaSprite('blackBG', '', -400, -400)
	setScrollFactor('blackBG', 0, 0)
	makeGraphic('blackBG', 5000, 5000, '000000')
	addLuaSprite('blackBG', false)
	setProperty('blackBG.alpha', 0)

	runHaxeCode([[
		var checkers:FlxBackdrop = new FlxBackdrop(Paths.image('brokaryoke/checkersbored'), 0x01);
		checkers.antialiasing = ClientPrefs.globalAntialiasing;
		game.insert(game.members.indexOf(game.getLuaObject('ground')) + 1, checkers);
		setVar('checkers', checkers);
	]]);
	setProperty('checkers.velocity.x', playbackRate * 175)
    setProperty('checkers.alpha', 0)
	setScrollFactor('checkers', 0.95, 0.95)

	makeLuaSprite('title', 'brokaryoke/songs/garrulous/title', 0, 0)
	setScrollFactor('title', 0, 0)
	scaleObject('title', 1, 1)
	addLuaSprite('title', true)
    setProperty('title.visible', false)
	setObjectCamera('title', 'game')

    triggerEvent('Toggle Trail', '0', '0')
end

function onDestroy()
	-- Triggered when the lua file is ended
end

-- Gameplay/Song interactions
function onSectionHit()
	-- Triggered after it goes to the next section
end

function onBeatHit()
	-- Triggered 4 times per section
    if curBeat == 0 then
        setProperty('isCameraOnForcedPos', true)
        cameraSetTarget('opponent')
        triggerEvent('Toggle Trail', 0, 0)
    end
    if curBeat == 4 then
        setProperty('isCameraOnForcedPos', true)
        forcePan('boyfriend', 0.5, 'quadOut')
        -- cameraSetTarget('bf')
    end
    if curBeat == 8 then
        forcePan('dad', 0.2, 'quadInOut')
        doTweenZoom('cameraZoom1', 'game', 1.25, 4.0, 'cubeOut')
    end
    if curBeat == 12 then
        forcePan('boyfriend', 0.001, 'quadInOut')
    end
    if curBeat == 14 then
        doTweenAlpha('hud_lowerAlpha1', 'camHUD', 0.5, 0.5, 'quadOut')
		setProperty('title.visible', true)
    end
    if curBeat == 16 then
        doTweenAlpha('hud_showerAlpha1', 'camHUD', 1, 0.5, 'quadOut')
        cameraFlash('game', 'FFFFFF', 0.5, true)
		setProperty('title.visible', false)
        forcePan('dad', 0.65, 'quadInOut')
        doTweenZoom('cameraZoom2', 'game', 0.85, 1, 'backOut')
    end
    if curBeat == 20 then
        forcePan('boyfriend', 0.65, 'quadInOut')
    end
    if curBeat == 24 then
        forcePan('dad', 0.65, 'quadInOut')
        doTweenZoom('cameraZoom3', 'game', 1.05, 4, 'linear')
    end
    if curBeat == 32 then
        cameraFlash('game', 'FFFFFF', 0.5, true)
        forcePan('boyfriend', 0.65, 'quadInOut')
        doTweenZoom('cameraZoom4', 'game', 1, 1, 'backOut')
    end
    if curBeat == 36 then
        cameraSetTarget('opponent')
    end
    if curBeat == 40 then
        forcePan('boyfriend', 0.0005, 'quadInOut')
        doTweenZoom('cameraZoom5', 'game', 1.15, 1, 'sineIn')
    end
    if curBeat == 42 then
        forcePan('dad', 0.0005, 'quadInOut')
    end
    if curBeat == 44 then
        forcePan('boyfriend', 0.0005, 'quadInOut')
    end
    if curBeat == 46 then
        forcePan('boyfriend', 0.0005, 'quadInOut')
    end
    if curBeat == 48 then
        cameraFlash('game', 'FFFFFF', 0.5, true)
        cameraSetTarget('opponent')
        doTweenZoom('cameraZoom6', 'game', 1, 1, 'backOut')
    end
    if curBeat == 56 then
        cameraSetTarget('bf')
    end
    if curBeat == 64 then
        cameraSetTarget('opponent')
    end
    if curBeat == 72 then
        cameraSetTarget('bf')
    end
    if curBeat == 80 then
        cameraFlash('game', 'FFFFFF', 0.5, true)
        forcePan('dad', 0.65, 'quadInOut')
        doTweenZoom('cameraZoom7', 'game', 0.85, 4, 'quadOut')
    end
    if curBeat == 84 then
        forcePan('boyfriend', 0.65, 'quadInOut')
    end
    if curBeat == 88 then
        forcePan('dad', 0.65, 'quadInOut')
    end
    if curBeat == 92 then
        forcePan('boyfriend', 0.65, 'quadInOut')
    end
    if curBeat == 96 then
        forcePan('dad', 0.65, 'quadInOut')
    end
    if curBeat == 100 then
        forcePan('boyfriend', 0.65, 'quadInOut')
    end
    if curBeat == 104 then
        doTweenZoom('cameraZoom8', 'game', 4, 0.95, 'quadIn')
        forcePan('dad', 0.65, 'quadInOut')
    end
    if curBeat == 108 then
        cameraSetTarget('bf')
    end
    if curBeat == 110 then
        cameraSetTarget('opponent')
    end
    if curBeat == 112 then
        cameraFlash('game', 'FFFFFF', 0.5, true)
        doTweenZoom('cameraZoom9', 'game', 1.10, 4, 'quadInOut')
        cameraSetTarget('opponent')
    end
    if curBeat == 120 then
        cameraSetTarget('bf')
    end
    if curBeat == 144 then
        -- black background
        doTweenZoom('cameraZoom10', 'game', 0.85, 4, 'backOut')
        forcePan('dad', 4, 'quadInOut')

        doTweenAlpha('blackAppear', 'blackBG', 1, 2.5, 'quadOut')
    end
    if curBeat == 146 then
        doTweenZoom('cameraZoom11', 'game', 1.25, 24, 'sineInOut')
    end
    if curBeat == 160 then
        forcePan('boyfriend', 4, 'quadInOut')
    end
    if curBeat == 176 then
        forcePan('dad', 4, 'quadInOut')
    end
    if curBeat == 208 then
        cameraFlash('game', 'FFFFFF', 0.5, true)
        doTweenZoom('cameraZoom12', 'game', 0.85, 1, 'backOut')
        cameraSetTarget('opponent')

        doTweenAlpha('blackDisappear', 'blackBG', 0, 0.5, 'backOut')
    end
    if curBeat == 212 then
        cameraSetTarget('bf')
    end
    if curBeat == 216 then
        cameraSetTarget('opponent')
    end
    if curBeat == 220 then
        cameraSetTarget('bf')
    end
    if curBeat == 224 then
        cameraSetTarget('opponent')
    end
    if curBeat == 228 then
        cameraSetTarget('bf')
    end
    if curBeat == 232 then
        cameraSetTarget('opponent')
    end
    if curBeat == 236 then
        cameraSetTarget('bf')
    end
    if curBeat == 244 then
        cameraSetTarget('opponent')
    end
    if curBeat == 248 then
        cameraSetTarget('bf')
    end
    if curBeat == 252 then
        cameraSetTarget('opponent')
    end
    if curBeat == 256 then
        cameraSetTarget('bf')
    end
    if curBeat == 260 then
        doTweenZoom('cameraZoom13', 'game', 1.15, 5, 'sineInOut')
        cameraSetTarget('opponent')
    end
    if curBeat == 265 then
        cameraSetTarget('bf')
    end
    if curBeat == 268 then
        cameraSetTarget('opponent')
    end
    if curBeat == 272 then
        cameraFlash('game', 'FFFFFF', 0.5, true)
        doTweenZoom('cameraZoom14', 'game', 0.85, 1, 'backOut')
        cameraSetTarget('opponent')

        doTweenAlpha('checkersAppear', 'checkers', 1, 0.5, 'quadOut')
    end
    if curBeat == 276 then
        cameraSetTarget('bf')
    end
    if curBeat == 280 then
        cameraSetTarget('opponent')
    end
    if curBeat == 284 then
        cameraSetTarget('bf')
    end
    if curBeat == 288 then
        cameraFlash('game', 'FFFFFF', 0.5, true)
        cameraSetTarget('opponent')
    end
    if curBeat == 296 then
        cameraSetTarget('bf')
    end
    if curBeat == 304 then
        cameraFlash('game', 'FFFFFF', 0.5, true)
        cameraSetTarget('opponent')
        doTweenZoom('cameraZoom15', 'game', 1.15, 5, 'sineInOut')
    end
    if curBeat == 312 then
        cameraSetTarget('bf')
    end
    if curBeat == 320 then
        cameraSetTarget('opponent')
    end
    if curBeat == 328 then
        cameraSetTarget('bf')
    end
    if curBeat == 336 then
        cameraSetTarget('opponent')
        triggerEvent('Toggle Trail', 1, 0)
    end
    if curBeat == 352 then
        cameraSetTarget('bf')
        triggerEvent('Toggle Trail', 0, 1)
    end
    if curBeat == 336 then
        cameraSetTarget('opponent')
        triggerEvent('Toggle Trail', 0, 0)
    end
    if curBeat == 376 then
        cameraSetTarget('bf')
    end
    if curBeat == 384 then
        cameraFlash('game', 'FFFFFF', 0.5, true)
        cameraSetTarget('opponent')
    end
    if curBeat == 392 then
        cameraSetTarget('bf')
    end
    if curBeat == 400 then
        cameraFlash('game', 'FFFFFF', 0.5, true)
        doTweenAlpha('checkersDisappear', 'checkers', 0, 0.5, 'quadOut')

        cameraSetTarget('opponent')
    end
    if curBeat == 408 then
        cameraSetTarget('bf')
    end
    if curBeat == 416 then
        cameraFlash('game', 'FFFFFF', 0.5, true)
        doTweenZoom('cameraZoom16', 'game', 1.25, 11, 'sineInOut')

        cameraSetTarget('opponent')
    end
    if curBeat == 420 then
        cameraSetTarget('bf')
    end
    if curBeat == 424 then
        cameraSetTarget('opponent')
    end
    if curBeat == 428 then
        cameraSetTarget('bf')
    end
    if curBeat == 424 then
        cameraSetTarget('opponent')
        doTweenZoom('cameraZoom17', 'game', 0.85, 4, 'sineInOut')
    end
end

function onStepHit()
	-- Triggered 16 times per section
end

function onUpdate(elapsed)
	-- Start of "update", some variables weren't updated yet
	-- Also gets called while in the game over screen

    local hudZoom = getProperty('camHUD.zoom')
    setProperty('title.scale.x', baseScale * hudZoom)
    setProperty('title.scale.y', baseScale * hudZoom)
end

function onSongStart()
	-- Inst and Vocals start playing, songPosition = 0
end

function onEndSong()
	-- Song ended/starting transition (Will be delayed if you're unlocking an achievement)
	-- return Function_Stop to stop the song from ending for playing a cutscene or something.
	return Function_Continue;
end

function onMoveCamera(focus)
	--Called when the camera focuses to a character

	if focus == 'boyfriend' then
		-- Called when the camera focuses on boyfriend
	elseif focus == 'dad' then
		-- Called when the camera focuses on dad
	elseif focus == 'gf' then
		-- Called when the camera focuses on girlfriend
	end
end

-- Tween/Timer/Sound hooks
function onTweenCompleted(tag, vars)
	-- A tween you called has been completed, value "tag" is it's tag
	-- vars = the tag of the sprite that was tweened
end

function onTimerCompleted(tag, loops, loopsLeft)
	-- A loop from a timer you called has been completed, value "tag" is it's tag
	-- loops = how many loops it will have done when it ends completely
	-- loopsLeft = how many are remaining
end

function forcePan(char, time,tween)
    -- thank you TheStinkern for this
    -- camX = (getGraphicMidpointX(char .. '') + 240 + getProperty(char .. '.camera.x'));
    -- camY = (getGraphicMidpointY(char .. '') - 100 + getProperty(char .. '.camera.y'));

    camX = getCameraPositions(char)[1];
    camY = getCameraPositions(char)[2];

    if luaDebugMode then
        debugPrint('Selected X value: ' .. camX .. ' || Selected Y value: ' .. camY);
    end
    if time > 0 then
        doTweenX('penis', 'camFollow', camX, time, tween .. '');
        doTweenY('penis2', 'camFollow', camY, time, tween .. '');
    else
        doTweenX('penis', 'camFollow', camX, getProperty('cameraSpeed'), tween .. '');
        doTweenY('penis2', 'camFollow', camY, getProperty('cameraSpeed'), tween .. '');
    end
end

-- function that fully replicates how PlayState gets the camera positions so tweens work
function getCameraPositions(char)
	-- playstate just has hardcoded offsets for some fucking reason
	local defaultOffset = {0, 0}
	if char == "dad" then
		defaultOffset = {150, -100}
	elseif char == "boyfriend" then
		defaultOffset = {-100, -100}
	end

	local stageOffset = char
	stageOffset = stageOffset:gsub("boyfriend", "boyfriendCameraOffset")
	stageOffset = stageOffset:gsub("dad", "opponentCameraOffset")
	stageOffset = stageOffset:gsub("gf", "girlfriendCameraOffset")
	stageOffset = getProperty(stageOffset)
	-- deal with nulls (also allows for any sprite to be targetted LOL)
	if stageOffset[1] == nil then stageOffset[1] = 0 end
	if stageOffset[2] == nil then stageOffset[2] = 0 end
	-- reverse offset if character is bf
	if char == "boyfriend" then stageOffset[1] = stageOffset[1]*-1 end

	local charOffset = getProperty(char .. ".cameraPosition")
	-- deal with nulls (also allows for any sprite to be targetted LOL)
	if charOffset[1] == nil then charOffset[1] = 0 end
	if charOffset[2] == nil then charOffset[2] = 0 end
	-- reverse offset if character is bf
	if char == "boyfriend" then charOffset[1] = charOffset[1]*-1 end

	return {
		getMidpointX(char)+defaultOffset[1] + stageOffset[1] + charOffset[1],
		getMidpointY(char)+defaultOffset[2] + stageOffset[2] + charOffset[2]
	}
end