package substates;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.math.FlxMath;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxTimer;

import flixel.FlxState;
import flixel.FlxSubState;

import haxe.Json;
import openfl.utils.Assets;

import sys.io.File;
import sys.FileSystem;

typedef StickerData = {
    var sticker_images:Array<String>;
}

class StickerTransitionSubState extends MusicBeatSubstate
{
	public static var nextState:FlxState;

	var stickers:FlxTypedGroup<FlxSprite>;
	var stickerNames:Array<String> = [];
	var popSounds:Array<String> = ['keyClick1', 'keyClick2', 'keyClick3', 'keyClick4', 'keyClick5', 'keyClick7', 'keyClick8', 'keyClick9'];

	var cols:Int = 8;
	var rows:Int = 5;
	var delayBetweenStickers:Float = 0.005;

	public function new(?targetState:FlxState)
	{
		super();
		if (targetState != null)
			nextState = targetState;

        cameras = [FlxG.cameras.list[FlxG.cameras.list.length - 1]];

	}

	override function create()
	{
		super.create();

		var path:String = Paths.getTextFromFile('images/transitionSwag/stickers-set-brk/stickers.json');
		if (FileSystem.exists(path)) {
			var rawJson:String = File.getContent(path);
			var parsedData:StickerData = cast Json.parse(rawJson);

			// Loop through every item in the array
			for (item in parsedData.sticker_images) {
				stickerNames.push(item);
			}
		} else {
			stickerNames = ['jacksonSticker1', 'jacksonSticker2', 'jacksonSticker3', 'snapSticker1', 'snapSticker2', 'snapSticker3', 'chopSticker1', 'chopSticker2', 'chopSticker3', 'stimpySticker1', 'stimpySticker2', 'stimpySticker3', 'renSticker1', 'renSticker2', 'renSticker3', 'gijinkaSticker1', 'gijinkaSticker2', 'gijinkaSticker3'];
		}


		stickers = new FlxTypedGroup<FlxSprite>();
		add(stickers);

		var positions:Array<{x:Float, y:Float}> = [];
		var cellW:Float = FlxG.width / cols;
		var cellH:Float = FlxG.height / rows;

		for (r in 0...rows)
		{
			for (c in 0...cols)
			{
				positions.push({
					x: c * cellW + FlxG.random.float(-18, 18),
					y: r * cellH + FlxG.random.float(-18, 18)
				});
			}
		}

		FlxG.random.shuffle(positions);

		for (i in 0...positions.length)
		{
			var pos = positions[i];
			var img = stickerNames[FlxG.random.int(0, stickerNames.length - 1)];

			var sticker = new FlxSprite(pos.x, pos.y);
			sticker.loadGraphic(Paths.image('transitionSwag/stickers-set-brk/' + img));
			sticker.setGraphicSize(Std.int(cellW * 1.25));
			sticker.updateHitbox();
			sticker.angle = FlxG.random.float(-22, 22);
			sticker.scale.set(0.01, 0.01);
			sticker.alpha = 0;
			stickers.add(sticker);

			var waitTime:Float = i * delayBetweenStickers;
			new FlxTimer().start(waitTime, function(_)
			{
				var sfx = popSounds[FlxG.random.int(0, popSounds.length - 1)];
				FlxG.sound.play(Paths.sound('stickersounds/keys/' + sfx), 0.7);

				sticker.alpha = 1;
				
				sticker.scale.x = sticker.scale.y = FlxG.random.float(0.97, 1.02);

				/*
				FlxTween.tween(sticker.scale, {x: 1, y: 1}, 0.14, {
					ease: FlxEase.backOut
				});
				*/
			});
		}

		var totalDuration:Float = positions.length * delayBetweenStickers + 0.35;
		new FlxTimer().start(totalDuration, function(_)
		{
			if (nextState != null)
				FlxG.switchState(nextState);
			else
				close();
		});
	}
}
