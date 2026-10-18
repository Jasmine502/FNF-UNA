-- Secret 100% Ending: HELLO
local allowCountdown = false

function onStartCountdown()
	if not allowCountdown then
		setProperty('inCutscene', true)
		runTimer('startDialogue', 0.8)
		allowCountdown = true
		return Function_Stop
	end
	return Function_Continue
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'startDialogue' then
		startDialogue('dialogue', 'helloDialogue')
	end
end

function onCreatePost()
	-- Pitch black background for ambient listening
	makeLuaSprite('pitch_black_space', '', -1200, -1200)
	makeGraphic('pitch_black_space', 4000, 3500, '000000')
	setScrollFactor('pitch_black_space', 0, 0)
	addLuaSprite('pitch_black_space', false)

	-- Hide characters to leave the player face-to-hand with UNA
	setProperty('boyfriend.visible', false)
	setProperty('dad.visible', false)
	setProperty('gf.visible', false)

	-- Hide health bar, icon tug-of-war and score text
	setProperty('healthBar.visible', false)
	setProperty('healthBarBG.visible', false)
	setProperty('iconP1.visible', false)
	setProperty('iconP2.visible', false)
	setProperty('scoreTxt.visible', false)

	-- Subtle translucent opponent strums
	for i = 0, 3 do
		setPropertyFromGroup('opponentStrums', i, 'alpha', 0.25)
	end
end

function onUpdate(elapsed)
	-- Ensure health bar and icons stay hidden throughout
	setProperty('healthBar.visible', false)
	setProperty('healthBarBG.visible', false)
	setProperty('iconP1.visible', false)
	setProperty('iconP2.visible', false)
	setProperty('scoreTxt.visible', false)
end
