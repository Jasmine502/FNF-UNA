local allowCountdown = false

function onStartCountdown()
	if not allowCountdown and isStoryMode and not seenCutscene then
		setProperty('inCutscene', true)

		-- Jumpscare sting: Full-scaled B. Kyu dialogue portrait fills screen before first dialogue
		makeLuaSprite('bkyu_jump_bg', '', -200, -200)
		makeGraphic('bkyu_jump_bg', 1680, 1120, '000000')
		setObjectCamera('bkyu_jump_bg', 'other')
		addLuaSprite('bkyu_jump_bg', true)

		makeLuaSprite('bkyu_jump_face', 'dialogue/bkyu_dia_temp', 384, 104)
		scaleObject('bkyu_jump_face', 1.5, 1.5)
		setObjectCamera('bkyu_jump_face', 'other')
		addLuaSprite('bkyu_jump_face', true)

		playSound('Lights_Turn_On', 1.0)
		cameraShake('other', 0.02, 0.4)

		runTimer('bkyuJumpscareDone', 0.85)
		allowCountdown = true
		return Function_Stop
	end
	return Function_Continue
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'bkyuJumpscareDone' then
		removeLuaSprite('bkyu_jump_face', true)
		removeLuaSprite('bkyu_jump_bg', true)
		if flashingLights then
			cameraFlash('hud', 'FFFFFF', 0.4, true)
		end
		startDialogue('dialogue', 'hotterthanuDialogue')
	end
end
