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
		startDialogue('dialogue', 'kookyDialogue')
	end
end

function onNextDialogue(count)
	-- More intense DDLC dialogue music fuckeries & flashes
	cameraShake('hud', 0.016, 0.2)
	if flashingLights then
		cameraFlash('hud', (count % 2 == 0) and '00FFFF' or 'FF00FF', 0.15, true)
	end

	runHaxeCode([[
		var r = FlxG.random.int(0, 4);
		if (r == 0) {
			// slowed down to insane amount
			FlxG.sound.music.pitch = 0.3;
			new flixel.util.FlxTimer().start(0.4, function(tmr) { FlxG.sound.music.pitch = 1.0; });
		} else if (r == 1) {
			// high pitched sped up
			FlxG.sound.music.pitch = 1.85;
			new flixel.util.FlxTimer().start(0.35, function(tmr) { FlxG.sound.music.pitch = 1.0; });
		} else if (r == 2) {
			// sudden silence
			FlxG.sound.music.volume = 0;
			FlxG.sound.music.fadeIn(0.5, 0, 1.0);
		} else if (r == 3) {
			// pan hard left
			FlxG.sound.music.pan = -0.98;
			new flixel.util.FlxTimer().start(0.45, function(tmr) { FlxG.sound.music.pan = 0; });
		} else {
			// pan hard right
			FlxG.sound.music.pan = 0.98;
			new flixel.util.FlxTimer().start(0.45, function(tmr) { FlxG.sound.music.pan = 0; });
		}
	]])
end
