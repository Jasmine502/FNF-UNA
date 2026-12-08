function onCreate()
	makeLuaSprite('EyesPrecint', 'eyes_precint/eyes_precint', -1200, -500)
	addLuaSprite('EyesPrecint', false)

	if not lowQuality then
		makeLuaSprite('siren_overlay', '', -1200, -500)
		makeGraphic('siren_overlay', 3200, 1800, 'FF0033')
		setScrollFactor('siren_overlay', 0, 0)
		setProperty('siren_overlay.alpha', 0)
		setBlendMode('siren_overlay', 'add')
		addLuaSprite('siren_overlay', true)
	end
end

function onBeatHit()
	if not lowQuality and flashingLights and curBeat >= 16 then
		local col = (curBeat % 2 == 0) and 'FF1E38' or '1E6BFF'
		makeGraphic('siren_overlay', 3200, 1800, col)
		setProperty('siren_overlay.alpha', 0.08)
		doTweenAlpha('siren_fade', 'siren_overlay', 0, (crochet / 1000) * 0.85, 'quadOut')
	end
end
