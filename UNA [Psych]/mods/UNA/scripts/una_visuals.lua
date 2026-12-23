local curSongKey = ''
local baseDadX = 0
local baseDadY = 0
local baseBfX = 0
local baseBfY = 0
local baseBfScaleX = 1
local baseBfScaleY = 1
local bfHeight = 350
local baseIconP2X = 0
local baseIconP2Y = 0
local oppStrumX = {}
local oppStrumY = {}
local plrStrumY = {}
local strumsCached = false

local ghostAlpha = 0.20
local bkyuGlitch = 0.0
local bkyuTeleported = false
local serusChargeTriggered = false
local kookyDropReached = false
local vaporiaScale = 0.4
local isOpponentSection = true
local bkyuColorInverted = false
local bkyuCrashTriggered = false

local function pulseEdge(side, colorHex, startAlpha, duration)
	if lowQuality or not flashingLights then return end
	local tag = (side == 'left') and 'una_edge_left' or ((side == 'right') and 'una_edge_right' or 'una_edge_full')
	makeGraphic(tag, (side == 'full') and 1280 or 200, 720, colorHex)
	setProperty(tag .. '.alpha', startAlpha)
	doTweenAlpha(tag .. '_tw', tag, 0, duration, 'quadOut')
end

local function centerAura(tag, target, yOffset)
	local midX = getGraphicMidpointX(target)
	local midY = getGraphicMidpointY(target)
	local aW = getProperty(tag .. '.width')
	local aH = getProperty(tag .. '.height')
	setProperty(tag .. '.x', midX - (aW * 0.5))
	setProperty(tag .. '.y', midY - (aH * 0.5) + yOffset)
end

local function resetBkyuPos()
	bkyuTeleported = false
	runHaxeCode([[
		game.dad.camera = game.camGame;
	]])
	setProperty('dad.x', baseDadX)
	setProperty('dad.y', baseDadY)
	setProperty('dad.alpha', 1.0)
	setObjectOrder('dadGroup', getObjectOrder('boyfriendGroup') - 1)
end

function onCreatePost()
	curSongKey = string.gsub(string.gsub(string.lower(songName), ' ', '-'), '%.', '')

	baseDadX = getProperty('dad.x')
	baseDadY = getProperty('dad.y')
	baseBfX = getProperty('boyfriend.x')
	baseBfY = getProperty('boyfriend.y')
	baseBfScaleX = getProperty('boyfriend.scale.x')
	baseBfScaleY = getProperty('boyfriend.scale.y')
	bfHeight = getProperty('boyfriend.height')
	baseIconP2X = getProperty('iconP2.x')
	baseIconP2Y = getProperty('iconP2.y')

	setProperty('showRating', false)
	setProperty('showComboNum', false)
	setProperty('showCombo', false)
	runHaxeCode([[
		game.showRating = false;
		game.showComboNum = false;
		game.showCombo = false;
	]])

	if curSongKey == 'hotter-than-u' or curSongKey == 'cute-byteexe' or curSongKey == 'kooky' then
		setPropertyFromClass('substates.GameOverSubstate', 'deathSoundName', 'bkyu_laugh')
	else
		setPropertyFromClass('substates.GameOverSubstate', 'deathSoundName', 'fnf_loss_sfx')
	end

	if not lowQuality then
		makeLuaSprite('una_edge_left', '', 0, 0)
		makeGraphic('una_edge_left', 200, 720, 'FFFFFF')
		setObjectCamera('una_edge_left', 'hud')
		setProperty('una_edge_left.alpha', 0)
		setBlendMode('una_edge_left', 'add')
		addLuaSprite('una_edge_left', false)

		makeLuaSprite('una_edge_right', '', 1080, 0)
		makeGraphic('una_edge_right', 200, 720, 'FFFFFF')
		setObjectCamera('una_edge_right', 'hud')
		setProperty('una_edge_right.alpha', 0)
		setBlendMode('una_edge_right', 'add')
		addLuaSprite('una_edge_right', false)

		makeLuaSprite('una_edge_full', '', 0, 0)
		makeGraphic('una_edge_full', 1280, 720, 'FFFFFF')
		setObjectCamera('una_edge_full', 'hud')
		setProperty('una_edge_full.alpha', 0)
		setBlendMode('una_edge_full', 'add')
		addLuaSprite('una_edge_full', false)

		makeLuaSprite('una_bar_top', '', 0, -80)
		makeGraphic('una_bar_top', 1280, 64, '000000')
		setObjectCamera('una_bar_top', 'hud')
		setProperty('una_bar_top.alpha', 0.85)
		addLuaSprite('una_bar_top', false)

		makeLuaSprite('una_bar_bot', '', 0, 730)
		makeGraphic('una_bar_bot', 1280, 64, '000000')
		setObjectCamera('una_bar_bot', 'hud')
		setProperty('una_bar_bot.alpha', 0.85)
		addLuaSprite('una_bar_bot', false)
	end

	-- pj starlight aura
	if curSongKey == 'woah' or curSongKey == 'exomorphosis' or curSongKey == 'illumina' then
		makeLuaSprite('pj_starlight_aura', 'effects/starlight_aura', baseBfX, baseBfY)
		scaleObject('pj_starlight_aura', 1.85, 1.85)
		setProperty('pj_starlight_aura.alpha', 0)
		addLuaSprite('pj_starlight_aura', false)
		setObjectOrder('pj_starlight_aura', getObjectOrder('boyfriendGroup') - 1)
	end

	-- asteria aura
	if curSongKey == 'illumina' then
		makeLuaSprite('asteria_aura', 'effects/starlight_aura', baseDadX, baseDadY)
		scaleObject('asteria_aura', 2.3, 2.3)
		setProperty('asteria_aura.color', getColorFromHex('0088FF'))
		setProperty('asteria_aura.alpha', 0)
		addLuaSprite('asteria_aura', false)
		setObjectOrder('asteria_aura', getObjectOrder('dadGroup') - 1)
	end

	if curSongKey == 'arroz' and not lowQuality then
		doTweenY('una_bar_top_in', 'una_bar_top', 0, 1.2, 'quartOut')
		doTweenY('una_bar_bot_in', 'una_bar_bot', 656, 1.2, 'quartOut')
	elseif curSongKey == 'miracle' or curSongKey == 'exomorphosis' then
		if not lowQuality then
			doTweenY('una_bar_top_in', 'una_bar_top', 0, 1.5, 'sineOut')
			doTweenY('una_bar_bot_in', 'una_bar_bot', 656, 1.5, 'sineOut')
		end
		if curSongKey == 'miracle' then
			runHaxeCode([[
				var matrix:Array<Float> = [
					0.299, 0.587, 0.114, 0, 0,
					0.299, 0.587, 0.114, 0, 0,
					0.299, 0.587, 0.114, 0, 0,
					0,     0,     0,     1, 0
				];
				var filter = new openfl.filters.ColorMatrixFilter(matrix);
				game.camGame.setFilters([filter]);
				game.camHUD.setFilters([filter]);
			]])
		else
			runHaxeCode([[
				game.camGame.setFilters([]);
				game.camHUD.setFilters([]);
			]])
		end
	elseif curSongKey == 'ghostling' or curSongKey == 'rapture' or curSongKey == 'mori' then
		ghostAlpha = 0.20
		setProperty('dad.alpha', 0.20)
	elseif curSongKey == 'void' then
		setProperty('boyfriend.alpha', 0.50)
	elseif curSongKey == 'twilight' and not lowQuality then
		runHaxeCode([[
			var matrix:Array<Float> = [
				0.58, 0.00, 0.08, 0, -22,
				0.05, 0.62, 0.12, 0, -18,
				0.12, 0.22, 1.28, 0,  20,
				0,    0,    0,    1,   0
			];
			var filter = new openfl.filters.ColorMatrixFilter(matrix);
			game.camGame.setFilters([filter]);
		]])
	elseif (curSongKey == 'ryno' or curSongKey == 'serus') and not hideHud then
		makeLuaText('dust_comms_hud', '[D.U.S.T COMMS // ASSET #015]', 500, 24, 20)
		setTextSize('dust_comms_hud', 15)
		setTextAlignment('dust_comms_hud', 'left')
		setTextColor('dust_comms_hud', '66FF99')
		setObjectCamera('dust_comms_hud', 'hud')
		setProperty('dust_comms_hud.alpha', 0.85)
		addLuaText('dust_comms_hud')
	elseif curSongKey == 'xp' and not lowQuality then
		makeLuaSprite('xp_lapis_tint', '', -200, -200)
		makeGraphic('xp_lapis_tint', 1680, 1120, '1E40AF')
		setObjectCamera('xp_lapis_tint', 'hud')
		setProperty('xp_lapis_tint.alpha', 0)
		setBlendMode('xp_lapis_tint', 'add')
		addLuaSprite('xp_lapis_tint', false)
	end
end

function onSongStart()
	for i = 0, 3 do
		oppStrumX[i] = getPropertyFromGroup('opponentStrums', i, 'x')
		oppStrumY[i] = getPropertyFromGroup('opponentStrums', i, 'y')
		plrStrumY[i] = getPropertyFromGroup('playerStrums', i, 'y')
	end
	strumsCached = true

	if curSongKey == 'kooky' then
		setProperty('camHUD.visible', false)
		setProperty('camGame.zoom', 1.0)
		setProperty('defaultCamZoom', 1.0)
		setProperty('cameraSpeed', 0.5)
		setProperty('camFollow.x', baseDadX + 180)
		setProperty('camFollow.y', baseDadY + 220)
		setProperty('dad.animation.curAnim.paused', true)
		setProperty('dad.specialAnim', true)
	end
end

function onDestroy()
	runHaxeCode([[
		if (game.camGame != null) game.camGame.setFilters([]);
		if (game.camHUD != null) game.camHUD.setFilters([]);
		if (game.dad != null) game.dad.setColorTransform();
	]])
end

function onUpdate(elapsed)
	local songPos = getSongPosition()
	local curBeatFloat = (songPos / 1000) * (curBpm / 60)

	if luaSpriteExists('pj_starlight_aura') and (curSongKey == 'woah' or curSongKey == 'exomorphosis' or curSongKey == 'illumina') then
		centerAura('pj_starlight_aura', 'boyfriend', -40)
	end
	if luaSpriteExists('asteria_aura') and curSongKey == 'illumina' then
		centerAura('asteria_aura', 'dad', -60)
	end

	-- starlight aura intensity per song
	if curSongKey == 'woah' and curStep >= 496 then
		local pulse = 0.45 + 0.12 * math.sin(curBeatFloat * 2.0)
		setProperty('pj_starlight_aura.alpha', pulse)
	elseif curSongKey == 'exomorphosis' and curStep >= 608 then
		local pulse = 0.70 + 0.15 * math.sin(curBeatFloat * 2.5)
		setProperty('pj_starlight_aura.alpha', pulse)
	elseif curSongKey == 'illumina' then
		if curStep >= 368 and curStep < 608 then
			local pulse = 0.85 + 0.15 * math.sin(curBeatFloat * 3.0)
			setProperty('pj_starlight_aura.alpha', pulse)
			setProperty('asteria_aura.alpha', pulse * 0.8)
		elseif curStep >= 608 then
			local pulse = 0.95 + 0.05 * math.sin(curBeatFloat * 3.0)
			setProperty('pj_starlight_aura.alpha', pulse)
			setProperty('asteria_aura.alpha', 0)
			local fade = math.max(0.0, 1.0 - ((curStep - 608) / 148))
			setProperty('dad.alpha', fade)
		end
	end

	-- week 2 ghost float + fade
	if curSongKey == 'ghostling' or curSongKey == 'rapture' or curSongKey == 'mori' then
		setProperty('dad.y', baseDadY + 22 * math.sin(curBeatFloat * math.pi * 0.5))
		if curSongKey == 'mori' and curStep >= 320 then
			ghostAlpha = math.max(0.0, ghostAlpha - elapsed * 0.35)
			setProperty('dad.alpha', ghostAlpha)
		elseif ghostAlpha > 0.20 then
			ghostAlpha = math.max(0.20, ghostAlpha - elapsed * 0.40)
			setProperty('dad.alpha', ghostAlpha)
		end
	end

	if curSongKey == 'void' then
		setProperty('boyfriend.alpha', 0.50)
	end

	if curSongKey == 'xp' and strumsCached and not lowQuality and curStep >= 448 and curStep < 576 then
		for i = 0, 3 do
			local bob = 4 * math.sin((curBeatFloat + i * 0.5) * math.pi)
			setPropertyFromGroup('opponentStrums', i, 'y', oppStrumY[i] + bob)
			setPropertyFromGroup('playerStrums', i, 'y', plrStrumY[i] + bob * 0.5)
		end
	end

	if curSongKey == 'cute-byteexe' or curSongKey == 'kooky' then
		if bkyuGlitch > 0 then
			bkyuGlitch = math.max(0, bkyuGlitch - elapsed * 0.6)
			if bkyuGlitch <= 0.02 and not bkyuTeleported then
				setProperty('dad.x', baseDadX)
				setProperty('dad.y', baseDadY)
				if curSongKey == 'kooky' then
					setProperty('iconP2.x', baseIconP2X)
					setProperty('iconP2.y', baseIconP2Y)
				end
			end
		end
	end

	if curSongKey == 'kooky' and curStep < 128 then
		local progress = math.min(1.0, curStep / 127)
		local targetZoom = 1.0 + (1.45 * (progress * progress))
		setProperty('camGame.zoom', targetZoom)
		setProperty('defaultCamZoom', targetZoom)
		setProperty('camFollow.x', baseDadX + 180)
		setProperty('camFollow.y', baseDadY + 220 - (30 * progress))
		setProperty('dad.animation.curAnim.paused', true)
	elseif curSongKey == 'kooky' and not kookyDropReached and curStep >= 128 then
		kookyDropReached = true
		setProperty('camHUD.visible', true)
		setProperty('defaultCamZoom', 0.9)
		setProperty('camGame.zoom', 0.9)
		setProperty('cameraSpeed', 1.0)
		setProperty('dad.animation.curAnim.paused', false)
		setProperty('dad.specialAnim', false)
		if flashingLights then
			cameraFlash('hud', 'FFFFFF', 0.8, true)
		end
	end

	if curSongKey == 'pain' then
		if curStep >= 384 and curStep < 448 then
			setProperty('camFollow.y', getProperty('dad.y') + 200)
		elseif curStep >= 448 and curStep < 512 then
			setProperty('camFollow.y', getProperty('boyfriend.y') + 200)
		end
	end

	if curSongKey == 'serus' and curStep >= 560 and not serusChargeTriggered then
		if curStep < 580 then
			cameraShake('camGame', 0.012, 0.08)
		else
			serusChargeTriggered = true
			doTweenX('ryno_charge', 'dad', getProperty('boyfriend.x') + 220, 0.36, 'expoIn')
			runTimer('rynoImpact', 0.34)
		end
	end
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'rynoImpact' then
		cameraShake('camGame', 0.045, 0.6)
		playSound('missnote1', 1.0)
		playSound('missnote2', 1.0)
		if flashingLights then
			cameraFlash('hud', 'FFFFFF', 0.4, true)
		end
		scaleObject('boyfriend', baseBfScaleX * 1.85, baseBfScaleY * 0.22)
		setProperty('boyfriend.y', baseBfY + 65)
		characterPlayAnim('boyfriend', 'singDOWNmiss', true)
		setProperty('boyfriend.specialAnim', true)
		runTimer('endSerusAfterCharge', 2.0)
	elseif tag == 'endSerusAfterCharge' then
		endSong()
	elseif tag == 'restoreBkyuAlpha' then
		setProperty('dad.alpha', 1.0)
	elseif tag == 'bkyuReturnPos' then
		resetBkyuPos()
	elseif tag == 'revertBkyuInvert' then
		bkyuColorInverted = false
		runHaxeCode([[
			game.dad.setColorTransform();
		]])
	elseif tag == 'bkyuFakeCrash' then
		runHaxeCode([[
			import lime.app.Application;
			import Sys;
			Application.current.window.alert(
				"AHAHAHA! MY FANS DIE FOR ME!\nYOU JUST DIED FOR NOTHING!",
				"MY_LOST_ERROR"
			);
			Sys.exit(0);
		]])
	end
end

function onSectionHit()
	isOpponentSection = not mustHitSection
	if curSongKey == 'kooky' and mustHitSection then
		resetBkyuPos()
	end
end

function onBeatHit()
	if lowQuality then return end

	if curSongKey == 'hap' and curBeat % 2 == 0 then
		pulseEdge((curBeat % 4 == 0) and 'left' or 'right', 'FF389C', 0.12, (crochet / 1000) * 0.9)
	end

	if curSongKey == 'woah' and curBeat % 4 == 0 then
		triggerEvent('Add Camera Zoom', '0.025', '0.02')
		pulseEdge('left', '5CE1E6', 0.14, (crochet / 1000) * 0.8)
	end

	if curSongKey == 'xp' and curStep >= 448 and curStep < 576 then
		setProperty('xp_lapis_tint.alpha', 0.28)
		pulseEdge('full', '00FFFF', flashingLights and 0.25 or 0.12, (crochet / 1000) * 0.4)
	elseif curSongKey == 'xp' and curStep >= 576 and luaSpriteExists('xp_lapis_tint') then
		setProperty('xp_lapis_tint.alpha', 0)
	end

	if curSongKey == 'arroz' and curBeat % 4 == 0 then
		triggerEvent('Add Camera Zoom', '0.02', '0.015')
		pulseEdge('full', 'A0A0A0', 0.06, (crochet / 1000) * 0.7)
	end

	if curSongKey == 'genesis' and curStep >= 320 then
		if vaporiaScale < 2.0 then
			vaporiaScale = vaporiaScale + 0.025
		end
		setProperty('vaporia_bg.alpha', 0.85)
		scaleObject('vaporia_bg', vaporiaScale * 1.08, vaporiaScale * 1.08)
		doTweenX('vap_x', 'vaporia_bg.scale', vaporiaScale, (crochet / 1000) * 0.5, 'sineOut')
		doTweenY('vap_y', 'vaporia_bg.scale', vaporiaScale, (crochet / 1000) * 0.5, 'sineOut')
	end

	if curSongKey == 'somadios' or curSongKey == 'lilith' or curSongKey == 'khaos' then
		if curBeat % 2 == 0 then
			local col = (curSongKey == 'lilith' and curBeat >= 64 and curBeat <= 96) and '66E0FF' or 'FF1A3C'
			pulseEdge((curBeat % 4 == 0) and 'left' or 'right', col, 0.16, (crochet / 1000) * 0.85)
			if curBeat % 4 == 0 then
				triggerEvent('Add Camera Zoom', '0.025', '0.02')
			end
		end
	end

	if curSongKey == 'cute-byteexe' and curStep >= 432 and curStep < 576 then
		local strobeCol = (curBeat % 2 == 0) and '00FFFF' or 'FF00FF'
		pulseEdge('full', strobeCol, flashingLights and 0.24 or 0.12, (crochet / 1000) * 0.45)
		if curBeat % 4 == 0 and not mustHitSection then
			cameraShake('camGame', 0.038, 0.22)
			cameraShake('camHUD', 0.012, 0.16)
		else
			cameraShake('camGame', 0.012, 0.1)
		end
	end
end

function onStepHit()
	if curSongKey == 'pain' then
		if curStep == 384 then
			cameraSetTarget('dad')
			doTweenY('asteria_levitate', 'dad', baseDadY - 200, 1.2, 'quartOut')
		elseif curStep == 448 then
			cameraSetTarget('boyfriend')
			doTweenY('asteria_descend', 'dad', baseDadY, 1.0, 'quartOut')
			doTweenY('pj_levitate', 'boyfriend', baseBfY - 200, 1.2, 'quartOut')
		elseif curStep == 512 then
			doTweenY('pj_descend', 'boyfriend', baseBfY, 1.0, 'quartOut')
		end
	end

	if curSongKey == 'illumina' then
		if curStep == 576 or curStep == 592 then
			if flashingLights then
				cameraFlash('hud', 'D6EFFF', 1.2, true)
			end
		end
	end
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
	if lowQuality then return end

	if (curSongKey == 'bipubeep' or curSongKey == 'pizzawurk') and not isSustainNote then
		if direction == 0 or direction == 1 then
			pulseEdge('left', '00E5FF', 0.14, 0.25)
		else
			pulseEdge('left', 'FF2A2A', 0.14, 0.25)
		end
	end

	if curSongKey == 'ghostling' or curSongKey == 'rapture' or curSongKey == 'mori' then
		local boost = isSustainNote and 0.04 or 0.18
		ghostAlpha = math.min(1.0, ghostAlpha + boost)
		setProperty('dad.alpha', ghostAlpha)
	end

	if curSongKey == 'hotter-than-u' or curSongKey == 'cute-byteexe' or curSongKey == 'kooky' then
		local glitchBoost = (curSongKey == 'kooky') and 0.22 or 0.14
		bkyuGlitch = math.min(1.0, bkyuGlitch + glitchBoost)

		if not isSustainNote then
			if direction == 0 or direction == 1 then
				pulseEdge('left', '00FFFF', 0.16 * bkyuGlitch, 0.2)
			else
				pulseEdge('right', 'FF00FF', 0.16 * bkyuGlitch, 0.2)
			end
		end

		if not bkyuTeleported then
			local jx = math.random(-16, 16) * bkyuGlitch
			local jy = math.random(-16, 16) * bkyuGlitch
			setProperty('dad.x', baseDadX + jx)
			setProperty('dad.y', baseDadY + jy)
		end

		if (curSongKey == 'cute-byteexe' or curSongKey == 'kooky') and not bkyuColorInverted and not isSustainNote and math.random(1, 8) == 1 then
			bkyuColorInverted = true
			runHaxeCode([[
				game.dad.setColorTransform(-1, -1, -1, 1, 255, 255, 255, 0);
			]])
			runTimer('revertBkyuInvert', 0.12)
		end

		if curSongKey == 'kooky' then
			local ijx = math.random(-12, 12) * bkyuGlitch
			local ijy = math.random(-12, 12) * bkyuGlitch
			setProperty('iconP2.x', baseIconP2X + ijx)
			setProperty('iconP2.y', baseIconP2Y + ijy)

			if isOpponentSection and not bkyuTeleported and not isSustainNote and math.random(1, 7) == 1 then
				bkyuTeleported = true
				local teleportType = math.random(1, 5)
				if teleportType == 1 then
					setProperty('dad.x', getProperty('boyfriend.x') + 90)
					setProperty('dad.y', getProperty('boyfriend.y') - 30)
					setObjectOrder('dadGroup', getObjectOrder('boyfriendGroup') - 1)
					runTimer('bkyuReturnPos', 0.35)
				elseif teleportType == 2 then
					setProperty('dad.x', getProperty('boyfriend.x') - 80)
					setProperty('dad.y', getProperty('boyfriend.y'))
					setObjectOrder('dadGroup', getObjectOrder('boyfriendGroup') + 1)
					runTimer('bkyuReturnPos', 0.35)
				elseif teleportType == 3 then
					setProperty('dad.x', getProperty('gf.x') + 40)
					setProperty('dad.y', getProperty('gf.y') - 40)
					runTimer('bkyuReturnPos', 0.35)
				elseif teleportType == 4 then
					runHaxeCode([[
						game.dad.camera = game.camHUD;
						game.dad.x = 240;
						game.dad.y = 80;
					]])
					runTimer('bkyuReturnPos', 0.30)
				else
					setProperty('dad.alpha', 0.0)
					runTimer('restoreBkyuAlpha', 0.12)
					bkyuTeleported = false
				end
			end
		end
	end

	if (curSongKey == 'ryno' or curSongKey == 'serus') and not isSustainNote and (direction == 0 or direction == 1) then
		cameraShake('camGame', 0.004, 0.08)
	end

	if curSongKey == 'un-pato-loco' and not isSustainNote and direction == 2 then
		pulseEdge('left', 'E6FFFF', 0.12, 0.18)
	end
end

function goodNoteHit(id, direction, noteType, isSustainNote)
	if lowQuality then return end

	if (curSongKey == 'cupid' or curSongKey == 'twilight' or curSongKey == 'illumina' or curSongKey == 'genesis') and isSustainNote then
		pulseEdge('right', '99E6FF', 0.10, 0.22)
	end
end

function onGameOver()
	if curSongKey == 'hotter-than-u' or curSongKey == 'cute-byteexe' or curSongKey == 'kooky' then
		if bkyuCrashTriggered then
			return Function_Stop
		end
		cameraShake('other', 0.02, 0.4)
		cameraShake('camHUD', 0.02, 0.4)
		cameraShake('camGame', 0.02, 0.4)
		if flashingLights then
			cameraFlash('other', 'FF0055', 0.3, true)
		end
		if not isStoryMode and math.random(1, 2) == 1 then
			bkyuCrashTriggered = true
			playSound('bkyu_laugh', 1.0)
			runHaxeCode([[
				if (FlxG.sound.music != null) FlxG.sound.music.stop();
				if (game.vocals != null) game.vocals.stop();
				if (game.opponentVocals != null) game.opponentVocals.stop();
			]])
			runTimer('bkyuFakeCrash', 0.35)
			return Function_Stop
		end
	end
	return Function_Continue
end

function onGameOverStart()
	if curSongKey == 'hotter-than-u' or curSongKey == 'cute-byteexe' or curSongKey == 'kooky' then
		runHaxeCode([[
			new flixel.util.FlxTimer().start(0.05, function(tmr:flixel.util.FlxTimer) {
				if (FlxG.sound.music != null) {
					FlxG.sound.music.volume = 0;
				}
			}, 38);
			new flixel.util.FlxTimer().start(2.0, function(tmr:flixel.util.FlxTimer) {
				if (FlxG.sound.music != null) {
					FlxG.sound.music.fadeIn(0.8, 0, 1);
				}
			});
		]])
	end
end
