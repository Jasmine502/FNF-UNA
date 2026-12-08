local allowCountdown = false
local pulseTime = 0.0
local handFading = false

function onStartCountdown()
	if not allowCountdown then
		setProperty('inCutscene', true)
		runTimer('startDialogue', 0.8)
		allowCountdown = true
		return Function_Stop
	else
		if not handFading then
			handFading = true
			cameraFlash('other', 'FFFFFF', 1.6, true)
			doTweenAlpha('unaHandFade', 'una_hand', 0, 0.9, 'sineOut')
			doTweenAlpha('unaGlowFade', 'una_hand_glow', 0, 0.9, 'sineOut')
		end
	end
	return Function_Continue
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'startDialogue' then
		startDialogue('dialogue', 'helloDialogue')
	end
end

function onSongStart()
	removeLuaSprite('una_hand', true)
	removeLuaSprite('una_hand_glow', true)
	runHaxeCode([[
		if (game.camGame != null) game.camGame.setFilters([]);
	]])
end

function onTweenCompleted(tag)
	if tag == 'unaHandFade' then
		removeLuaSprite('una_hand', true)
		removeLuaSprite('una_hand_glow', true)
		runHaxeCode([[
			if (game.camGame != null) game.camGame.setFilters([]);
		]])
	end
end

function onCreatePost()
	makeLuaSprite('pitch_black_space', '', -1200, -1200)
	makeGraphic('pitch_black_space', 4000, 3500, '000000')
	setScrollFactor('pitch_black_space', 0, 0)
	addLuaSprite('pitch_black_space', false)

	makeLuaSprite('una_hand', 'dialogue/we', -180, -180)
	scaleObject('una_hand', 1.45, 1.45)
	setScrollFactor('una_hand', 0, 0)
	addLuaSprite('una_hand', false)

	makeLuaSprite('una_hand_glow', 'dialogue/we', -180, -180)
	scaleObject('una_hand_glow', 1.45, 1.45)
	setScrollFactor('una_hand_glow', 0, 0)
	setProperty('una_hand_glow.alpha', 0.15)
	setBlendMode('una_hand_glow', 'add')
	addLuaSprite('una_hand_glow', false)

	setProperty('boyfriend.visible', false)
	setProperty('dad.visible', false)
	setProperty('gf.visible', false)

	setProperty('healthBar.visible', false)
	setProperty('healthBarBG.visible', false)
	setProperty('iconP1.visible', false)
	setProperty('iconP2.visible', false)
	setProperty('scoreTxt.visible', false)

	for i = 0, 3 do
		setPropertyFromGroup('opponentStrums', i, 'alpha', 0.25)
	end
end

function onNextDialogue(count)
	muteDialogueSounds()
end

function muteDialogueSounds()
	runHaxeCode([[
		if (game.psychDialogue != null) {
			game.psychDialogue.closeVolume = 0;
			if (game.psychDialogue.daText != null) {
				game.psychDialogue.daText.sound = '';
				game.psychDialogue.daText.volume = 0;
			}
		}
	]])
end

function onUpdate(elapsed)
	setProperty('healthBar.visible', false)
	setProperty('healthBarBG.visible', false)
	setProperty('iconP1.visible', false)
	setProperty('iconP2.visible', false)
	setProperty('scoreTxt.visible', false)

	if not allowCountdown or not handFading then
		muteDialogueSounds()

		pulseTime = pulseTime + elapsed
		local blurAmt = 3.0 + 4.5 * (0.5 + 0.5 * math.sin(pulseTime * 1.6))
		setProperty('una_hand_glow.alpha', 0.08 + 0.14 * (0.5 + 0.5 * math.sin(pulseTime * 1.6)))

		runHaxeCode([[
			var b = ]] .. tostring(blurAmt) .. [[;
			var filter = new openfl.filters.BlurFilter(b, b, 2);
			if (game.camGame != null) game.camGame.setFilters([filter]);
		]])
	end
end

function onDestroy()
	runHaxeCode([[
		if (game.camGame != null) game.camGame.setFilters([]);
	]])
end
