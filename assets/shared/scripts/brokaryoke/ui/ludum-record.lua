--script by @cordium_ on twitter omg (cordium on gamebanana)

--credit me if u use this script if u want!!! thanks :3

local dadJsonText = getTextFromFile('characters/' .. dadName .. '.json')
local bfJsonText = getTextFromFile('characters/' .. boyfriendName .. '.json')

function onCreatePost()
    addHaxeLibrary('FlxPieDial', 'flixel.addons.display')

	setProperty('timeBar.visible', false);
	setProperty('timeTxt.visible', false);
	setProperty('scoreTxt.visible', false);
	setProperty('healthBar.visible', false);

	if downscroll then
		setProperty('healthBar.y', tonumber(77));
		setProperty('iconP1.y', tonumber(2));
		setProperty('iconP2.y', tonumber(2));
	else
		setProperty('healthBar.y', tonumber(653));
		setProperty('iconP1.y', tonumber(578));
		setProperty('iconP2.y', tonumber(578));
	end

	-- setHealthBarColors('F32A16', '16FF26');
	setTimeBarColors('white', 'gray');

    MakeHudImage('ZagBarCT2', 'brokaryoke/ui/ludum-record/zag-bar', nil, downscroll and -135 or 640, 1.09, 1);
	screenCenter('ZagBarCT2', 'x');
    setProperty('ZagBarCT2.color', getColorFromHex(to_hex(getProperty('dad.healthColorArray'))));

    MakeHudImage('ZagBarCT1', 'brokaryoke/ui/ludum-record/zag-bar', nil, getProperty('ZagBarCT2.y'), getProperty('ZagBarCT2.scale.x'), 1);
	screenCenter('ZagBarCT1', 'x');
    setProperty('ZagBarCT1.color', getColorFromHex(to_hex(getProperty('boyfriend.healthColorArray'))));

    for key, item in pairs({'CT1', 'CT2'}) do 
		setProperty('ZagBar'..item..'.flipY', downscroll);
	end

    makeLuaSprite('opponentDisc', 'brokaryoke/ui/ludum-record/broken-record', -290, downscroll and -295 or 470);
    setObjectCamera('opponentDisc', 'hud');
    scaleObject('opponentDisc', 0.65, 0.65);
    addLuaSprite('opponentDisc', false);

    makeLuaSprite('playerDisc', 'brokaryoke/ui/ludum-record/broken-record', 1045, downscroll and -295 or 470);
    setObjectCamera('playerDisc', 'hud');
    scaleObject('playerDisc', 0.65, 0.65);
    addLuaSprite('playerDisc', false);

	runHaxeCode([[
            var scoreAlphabet = new Alphabet(0, 0, "Score: ]]..score..[[", true);
            scoreAlphabet.setScale(0.5, 0.5);
            scoreAlphabet.updateHitbox();
            scoreAlphabet.cameras = [camHUD];
            scoreAlphabet.x = 700;
            scoreAlphabet.y = ]]..getProperty('healthBar.y')..[[ + 25;
            game.add(scoreAlphabet);
			setVar('scoreAlphabet', scoreAlphabet);
	]]);

	if timeBarType ~= "Disabled" then
		createInstance('timePie', 'flixel.addons.display.FlxPieDial', {0, 0, 40, FlxColor('WHITE'), nil, 40, true, 24});
		callMethod('timePie.replaceColor', {FlxColor('BLACK'), FlxColor('TRANSPARENT')});
		setObjectCamera('timePie', 'camHUD');
		addLuaSprite('timePie');
		screenCenter('timePie', 'x');
		setProperty('timePie.y', defaultPlayerStrumY0);
		setProperty('timePie.amount', 0);
	
		runHaxeCode([[
				var timeAlphabet = new Alphabet(0, 0, "Score: 0:00", true);
				timeAlphabet.setScale(0.5, 0.5);
				timeAlphabet.updateHitbox();
				timeAlphabet.cameras = [camHUD];
				timeAlphabet.x = 600;
				timeAlphabet.y = ]]..getProperty('timePie.y')..[[ + 20;
				game.add(timeAlphabet);
				setVar('timeAlphabet', timeAlphabet);
		]]);
	end
end

function onUpdate()
    setProperty('timePie.amount', getProperty('songPercent'));
	setProperty('scoreAlphabet.text', 'Score: '..addCommas(score));
	setProperty('timeAlphabet.text', fixTimer((songLength) - getSongPosition() + noteOffset));

	setProperty('timeAlphabet.alpha', getProperty('timeTxt.alpha'));
	setProperty('timePie.alpha', getProperty('timeBar.alpha'));

	setProperty('ZagBarCT1.alpha', getProperty('healthBar.alpha'));
	setProperty('ZagBarCT2.alpha', getProperty('healthBar.alpha'));

	setProperty('opponentDisc.alpha', getProperty('healthBar.alpha'));
	setProperty('playerDisc.alpha', getProperty('healthBar.alpha'));
end

function onUpdatePost(elapsed)
	if dadJsonText ~= nil and string.find(dadJsonText, "winning_icon") then
		if getProperty('healthBar.percent') < 20 then
			setProperty('iconP2.animation.curAnim.curFrame', 2);
		end
	end
	if bfJsonText ~= nil and string.find(bfJsonText, "winning_icon") then
		if getProperty('healthBar.percent') > 80 then
			setProperty('iconP1.animation.curAnim.curFrame', 2);
		end
	end
    
	doTweenAngle('rotateOpponentDisc', 'opponentDisc', getProperty('opponentDisc.angle') + (2 * (curBpm / 25)), 0.5, 'quadOut');
    doTweenAngle('rotatePlayerDisc', 'playerDisc', getProperty('playerDisc.angle') - (2 * (curBpm / 25)), 0.5, 'quadOut');

    setProperty('ZagBarCT2._frame.frame.width', lerp(2559, -3, (getProperty('health') / 4) + 0.25));
    
	for id = 1,2 do 
		setObjectOrder('ZagBarCT'..id, id);
	end
end

function onEvent(name, value1, value2)
	if name == 'Change Character' then
		setHealthBarColors('F32A16', '16FF26');
	end
end

-- Note miss/hit
function goodNoteHit(id, direction, noteType, isSustainNote)
	-- Function called when you hit a note (after note hit calculations)
	-- id: The note member id, you can get whatever variable you want from this note, example: "getPropertyFromGroup('notes', id, 'strumTime')"
	-- noteData: 0 = Left, 1 = Down, 2 = Up, 3 = Right
	-- noteType: The note type string/tag
	-- isSustainNote: If it's a hold note, can be either true or false

    if isSustainNote == false then
		cancelTween('scoreAlphabetBumpX');
		cancelTween('scoreAlphabetBumpY');

        -- Snap to larger scale
        setProperty('scoreAlphabet.scale.x', 0.55);
        setProperty('scoreAlphabet.scale.y', 0.55);
        
        -- Tween back to normal scale
        doTweenX('scoreAlphabetBumpX', 'scoreAlphabet.scale', 0.5, 0.5, 'cubeOut');
        doTweenY('scoreAlphabetBumpY', 'scoreAlphabet.scale', 0.5, 0.5, 'cubeOut');
    end
end

function MakeHudImage(tag, image, posX, posY, scaleX,scaleY)
    makeLuaSprite(tag, image, posX, posY);
    scaleObject(tag, scaleX, scaleY, false);
    setObjectCamera(tag, 'hud');
    addLuaSprite(tag);
end

function to_hex(rgb) -- IT WORKS, IT FUCKING SHITTY WORKS, YEAAAAAAAAAAAAAAAAAAAAAAAAAAH
    local RedCode = (rgb[1] <= 0 and '00' or string.format('%x', rgb[1]))
    local GrnCode = (rgb[2] <= 0 and '00' or string.format('%x', rgb[2]))
    local BluCode = (rgb[3] <= 0 and '00' or string.format('%x', rgb[3]))

    return RedCode..''..GrnCode..''..BluCode
end

function lerp(a, b, t)
	return a + t * (b - a)
end

function fixTimer(milliseconds)
	local secs = math.floor(milliseconds / 1000)
	local mins = math.floor(secs / 60)
    if secs > 59 then 
		return string.format("%01d:%02d", mins, secs%60)
    else 
		return string.format("%02d.%01d", secs, math.floor(milliseconds / 100)%10) 
	end
end

function addCommas(num)
    local formatted = tostring(math.floor(num or 0))
    while true do
        local k
        formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", "%1,%2")
        if k == 0 then
            break
        end
    end
    return formatted
end