--script by @cordium_ on twitter omg (cordium on gamebanana)

--credit me if u use this script if u want!!! thanks :3

function onCreatePost()
	-- setProperty('timeBarBG.visible', false);
	-- setProperty('timeBar.visible', false);
	-- setProperty('timeTxt.visible', false);
	setProperty('scoreTxt.visible', false);

	makeLuaSprite('Bolded healthBar', 'Bolded healthBar', 335, 648);
	makeGraphic('Bolded healthBar', 609, 21, '000000');
	setObjectCamera('Bolded healthBar', 'hud');
	-- addLuaSprite('Bolded healthBar', false);

	makeLuaText('score', 'Score:', 0, 751, 677);
	setTextSize('score', 15);
	addLuaText('score');
	setTextAlignment('score', 'left');
	setTextBorder('score', 1, '000000');

	-- makeLuaText('misses', 'misses:', 0, 457, 677); -- (unblock the first two dashes on this line to enable misses
	setTextSize('misses', 17);
	addLuaText('misses');
	setTextAlignment('misses', 'left');
	setTextBorder('misses', 1, '000000');

	setProperty('healthBar.y', tonumber(653));
	setProperty('iconP1.y', tonumber(578));
	setProperty('iconP2.y', tonumber(578));

	setHealthBarColors('F32A16', '16FF26');
	setTimeBarColors('white', 'gray');
	
--DOWNSCROLL STUFF BELOW
--DOWNSCROLL STUFF BELOW
--DOWNSCROLL STUFF BELOW

	if downscroll then
		makeLuaSprite('Bolded healthBar', 'Bolded healthBar', 335, 72);
		makeGraphic('Bolded healthBar', 609, 21, '000000');
		setObjectCamera('Bolded healthBar', 'hud');
		-- addLuaSprite('Bolded healthBar', false);

		makeLuaText('score', 'Score:', 0, 751, 103);
		setTextSize('score', 15);
		addLuaText('score');
		setTextAlignment('score', 'left');
		setTextBorder('score', 1, '000000');

		--makeLuaText('misses', 'misses:', 0, 457, 103); -- (unblock the first two dashes on this line to enable misses
		setTextSize('misses', 17);
		addLuaText('misses');
		setTextAlignment('misses', 'left');
		setTextBorder('misses', 1, '000000');

		setProperty('healthBar.y', tonumber(77));
		setProperty('iconP1.y', tonumber(2));
		setProperty('iconP2.y', tonumber(2));
	end
end

--DOWNSCROLL STUFF ABOVE
--DOWNSCROLL STUFF ABOVE
--DOWNSCROLL STUFF ABOVE

function onUpdate()
	setTextString('score', string.format('Score:%s', score))
	setTextString('misses', string.format('Misses:%s', misses))
end

function onEvent(name, value1, value2)
	if name == 'Change Character' then
		setHealthBarColors('F32A16', '16FF26');
	end
end
