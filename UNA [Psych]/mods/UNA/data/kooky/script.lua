local allowCountdown = false
local breachTriggered = false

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
		removeLuaSprite('bkyu_breach', true)
		runHaxeCode([[
			if (FlxG.sound.music != null) {
				FlxG.sound.music.volume = 1.0;
				FlxG.sound.music.resume();
			}
		]])
	end
end

function onNextDialogue(count)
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

	local anims = { 'idle', 'singDOWN', 'singUP', 'singLEFT', 'singRIGHT' }
	if anims[count] then
		characterPlayAnim('dad', anims[count], true)
	end

	if count == 4 and not breachTriggered then
		breachTriggered = true
		runHaxeCode([[
			if (FlxG.sound.music != null) {
				FlxG.sound.music.volume = 0;
				FlxG.sound.music.pause();
			}
		]])

		makeLuaSprite('bkyu_breach', 'dialogue/bkyu_dia_temp', 320, 30)
		scaleObject('bkyu_breach', 1.7, 1.7)
		setObjectCamera('bkyu_breach', 'other')
		addLuaSprite('bkyu_breach', true)

		cameraShake('other', 0.02, 0.35)
		runTimer('bkyuBreachEnd', 3.0)
		return
	end

	cameraShake('hud', 0.014, 0.18)
	if flashingLights and (count == 3 or count == 5) then
		cameraFlash('hud', 'FF00FF', 0.15, true)
	end
end
