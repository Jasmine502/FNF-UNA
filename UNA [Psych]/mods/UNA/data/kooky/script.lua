local allowCountdown = false
local breachTriggered = false
local breachActive = false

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
	elseif tag == 'bkyuBreachEnd' then
		-- Revert jumpscare: remove foremost sprite and resume music like nothing happened
		removeLuaSprite('bkyu_breach', true)
		breachActive = false
		runHaxeCode([[
			if (FlxG.sound.music != null) {
				FlxG.sound.music.volume = 1.0;
				FlxG.sound.music.resume();
			}
		]])
	end
end

function onNextDialogue(count)
	-- Hide the dialogue box bubble and UI character portraits
	-- Leaving the scene empty so B. Kyu on stage is visibly speaking her 5 lines
	runHaxeCode([[
		if (game.psychDialogue != null) {
			if (game.psychDialogue.box != null) game.psychDialogue.box.visible = false;
			if (game.psychDialogue.bgFade != null) game.psychDialogue.bgFade.visible = false;
			if (game.psychDialogue.arrayCharacters != null) {
				for (char in game.psychDialogue.arrayCharacters) {
					char.visible = false;
				}
			}
		}
	]])

	-- Trigger B. Kyu's on-stage singing/speaking gestures for each of her 5 lines
	if count == 1 then
		characterPlayAnim('dad', 'idle', true)
	elseif count == 2 then
		characterPlayAnim('dad', 'singDOWN', true)
	elseif count == 3 then
		characterPlayAnim('dad', 'singUP', true)
	elseif count == 4 then
		characterPlayAnim('dad', 'singLEFT', true)
	elseif count == 5 then
		characterPlayAnim('dad', 'singRIGHT', true)
	end

	-- Jumpscare: triggers on line 4 ("BITE! CHEW! DEVOUR!")
	if count == 4 and not breachTriggered then
		breachTriggered = true
		breachActive = true

		-- Completely cut off music for 3 seconds
		runHaxeCode([[
			if (FlxG.sound.music != null) {
				FlxG.sound.music.volume = 0;
				FlxG.sound.music.pause();
			}
		]])

		-- B. Kyu sprite breaches the foremost layer (camOther) directly in front of the dialogue UI
		makeLuaSprite('bkyu_breach', 'dialogue/bkyu_dia_temp', 320, 30)
		scaleObject('bkyu_breach', 1.7, 1.7)
		setObjectCamera('bkyu_breach', 'other')
		addLuaSprite('bkyu_breach', true)

		cameraShake('other', 0.02, 0.35)

		-- Hold dead silence and foremost stare for 3 seconds
		runTimer('bkyuBreachEnd', 3.0)
		return
	end

	-- Unsettling camera shake during B. Kyu's speech
	cameraShake('hud', 0.014, 0.18)
	if flashingLights and (count == 3 or count == 5) then
		cameraFlash('hud', 'FF00FF', 0.15, true)
	end
end
