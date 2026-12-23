package states;

import flixel.effects.FlxFlicker;
import flixel.addons.transition.FlxTransitionSprite.GraphicTransTileDiamond;
import flixel.addons.transition.FlxTransitionableState;
import flixel.addons.transition.TransitionData;
import states.TitleState;
import states.FlashingState;

#if MODS_ALLOWED
import sys.FileSystem;
import sys.io.File;
#end
import openfl.utils.AssetType;
import openfl.utils.Assets;

// Credit to DSFan2 for some startup stuff!

class ScreamingJarmineProductionsIntro extends MusicBeatState
{
	public static var leftState:Bool = false;

	var screamingCarmine:FlxSprite;
	var fadetoblack:FlxSprite;

	var skipJarmineIntro:Bool = false;

	override function create()
	{
		Paths.clearStoredMemory();
		Paths.clearUnusedMemory();

		#if LUA_ALLOWED
		Mods.pushGlobalMods();
		#end
		Mods.loadTopMod();
		
		FlxG.mouse.visible = false;
		super.create();
		FlxG.save.bind('funkin', CoolUtil.getSavePath());
		ClientPrefs.loadPrefs();

		#if MODS_ALLOWED
		if (FileSystem.exists(Paths.modFolders('data/skipcarmineintro.txt')))
		#else
		if (Assets.exists(Paths.getPreloadPath('data/skipcarmineintro.txt')))
		#end
		{
			skipJarmineIntro = true;
		}
			
		if(FlxG.save.data.flashing == null && !FlashingState.leftState) {
			FlxTransitionableState.skipNextTransIn = true;
			FlxTransitionableState.skipNextTransOut = true;
			MusicBeatState.switchState(new FlashingState());
		}
		else
		{
			if (skipJarmineIntro)
			{
				leftState = true;
				FlxTransitionableState.skipNextTransIn = true;
				FlxTransitionableState.skipNextTransOut = true;
				MusicBeatState.switchState(new TitleState());
			}
			else
			{
				new FlxTimer().start(1, function(tmr:FlxTimer) {
					var bg:FlxSprite = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
					add(bg);

					screamingCarmine = new FlxSprite(0, 0);
					screamingCarmine.frames = Paths.getSparrowAtlas('Carmine');
					screamingCarmine.animation.addByPrefix('idle', 'carmineIdle0', 24, false);
					screamingCarmine.animation.addByPrefix('scream', 'carmineScream0', 24, true);
					screamingCarmine.updateHitbox();
					screamingCarmine.screenCenter();
					screamingCarmine.antialiasing = true;
					add(screamingCarmine);

					fadetoblack = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
					fadetoblack.alpha = 0;
					add(fadetoblack);

					FlxG.sound.play(Paths.sound('screamingJarmineProd'));
					FlxG.sound.play(Paths.sound('scream' + FlxG.random.int(1, 3)));
					screamingCarmine.animation.play('idle');

					if(!leftState) {
						new FlxTimer().start(5, function(tmr:FlxTimer) {
							FlxTween.tween(fadetoblack, {alpha: 1}, 2, {onComplete: function(twn:FlxTween)
							{
								leftState = true;
								FlxTransitionableState.skipNextTransIn = true;
								FlxTransitionableState.skipNextTransOut = true;
								MusicBeatState.switchState(new TitleState());
							}});
						});
						/* 
						new FlxTimer().start(1.851, function(tmr:FlxTimer) {
							if (FlxG.save.data.flashing)
								FlxG.camera.flash(FlxColor.WHITE, 0.2);
							// textThing.visible = true;
						});
						*/
						new FlxTimer().start(2.478, function(tmr:FlxTimer) {
							screamingCarmine.animation.play('scream');
						});
					}
				});
			}
		}
	}

	override function update(elapsed:Float)
	{
		if(controls.ACCEPT) {
			if(FlxG.save.data.flashing == null && !FlashingState.leftState) {
				FlxTransitionableState.skipNextTransIn = true;
				FlxTransitionableState.skipNextTransOut = true;
				MusicBeatState.switchState(new FlashingState());
			}
			else
			{
				leftState = true;
				FlxTransitionableState.skipNextTransIn = true;
				FlxTransitionableState.skipNextTransOut = true;
				MusicBeatState.switchState(new TitleState());
			}
		}

		super.update(elapsed);
	}
}
