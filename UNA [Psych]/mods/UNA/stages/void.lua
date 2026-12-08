function onCreate()
	makeLuaSprite('void_bg', '', -1800, -1200)
	makeGraphic('void_bg', 4600, 3200, '000000')
	setScrollFactor('void_bg', 0, 0)
	addLuaSprite('void_bg', false)

	makeLuaSprite('vaporia_bg', 'effects/vaporia', 280, -40)
	setScrollFactor('vaporia_bg', 0.2, 0.2)
	setBlendMode('vaporia_bg', 'add')

	local songKey = string.lower(songName)
	if songKey == 'void' then
		scaleObject('vaporia_bg', 2.0, 2.0)
		setProperty('vaporia_bg.alpha', 0.85)
		addLuaSprite('vaporia_bg', false)
	elseif songKey == 'genesis' then
		scaleObject('vaporia_bg', 0.2, 0.2)
		setProperty('vaporia_bg.alpha', 0)
		addLuaSprite('vaporia_bg', false)
	end
end

function onCreatePost()
	local songKey = string.lower(songName)
	if songKey == 'void' then
		setProperty('gf.visible', false)
	elseif songKey == 'genesis' then
		setProperty('gf.visible', true)
	end
end
