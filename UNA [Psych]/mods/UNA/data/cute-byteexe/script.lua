local allowCountdown = false

function onStartCountdown()
	if not allowCountdown and isStoryMode and not seenCutscene then
		setProperty('inCutscene', true)
		runTimer('startDialogue', 0.6)
		allowCountdown = true
		return Function_Stop
	end
	return Function_Continue
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'startDialogue' then
		startDialogue('dialogue', 'cutebyteexeDialogue')
	end
end

function onNextDialogue(count)
	-- DDLC dialogue music fuckeries & portrait jitter
	if count >= 2 then
		cameraShake('hud', 0.012, 0.15)
		if flashingLights and math.random(1, 2) == 1 then
			cameraFlash('hud', (math.random(1, 2) == 1) and '00FFFF' or 'FF00FF', 0.12, true)
		end

		runHaxeCode([[
			var r = FlxG.random.int(0, 4);
			if (r == 0) {
				// pitch drop
				FlxG.sound.music.pitch = 0.4;
				new flixel.util.FlxTimer().start(0.35, function(tmr) { FlxG.sound.music.pitch = 1.0; });
			} else if (r == 1) {
				// high-pitched speedup stutter
				FlxG.sound.music.pitch = 1.7;
				new flixel.util.FlxTimer().start(0.3, function(tmr) { FlxG.sound.music.pitch = 1.0; });
			} else if (r == 2) {
				// sudden silence / dropout
				FlxG.sound.music.volume = 0;
				FlxG.sound.music.fadeIn(0.4, 0, 1.0);
			} else if (r == 3) {
				// left ear pan
				FlxG.sound.music.pan = -0.95;
				new flixel.util.FlxTimer().start(0.4, function(tmr) { FlxG.sound.music.pan = 0; });
			} else {
				// right ear pan
				FlxG.sound.music.pan = 0.95;
				new flixel.util.FlxTimer().start(0.4, function(tmr) { FlxG.sound.music.pan = 0; });
			}
		]])
	end
end
