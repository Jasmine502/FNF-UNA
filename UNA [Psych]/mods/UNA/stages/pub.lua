-- pub stage (Week 0)
local x = -575
local y = -250
local scale = 0.8
local eyeClicked = false
local eyeAlreadyUnlocked = false
local isJumpscaring = false

function onCreate()
    makeLuaSprite('pub_BG', 'bar_stage/pub_background', x, y)
    scaleObject('pub_BG', scale, scale)
    addLuaSprite('pub_BG', false)

    makeAnimatedLuaSprite('sign', 'bar_stage/pub_sign', x, y)
    addAnimationByPrefix('sign', 'sign', 'sign', 24, true)
    playAnim('sign', 'sign', true)
    scaleObject('sign', scale, scale)
    addLuaSprite('sign', false)

    -- third eye interactive prop
    makeAnimatedLuaSprite('eye', 'bar_stage/eye_anim', x, y)
    addAnimationByPrefix('eye', 'eye', 'eye', 24, true)
    playAnim('eye', 'eye', true)
    scaleObject('eye', scale, scale)
    addLuaSprite('eye', false)

    makeLuaSprite('pub_MG', 'bar_stage/pub_midground', x, y)
    scaleObject('pub_MG', scale, scale)
    setScrollFactor('pub_MG', 0.9, 0.9)
    addLuaSprite('pub_MG', true)

    makeAnimatedLuaSprite('lamp', 'bar_stage/lamp_anim', x + 1770, y)
    addAnimationByPrefix('lamp', 'lamp', 'lamp', 24, true)
    playAnim('lamp', 'lamp', true)
    scaleObject('lamp', scale, scale)
    addLuaSprite('lamp', false)

    makeAnimatedLuaSprite('sonia', 'bar_stage/sonia_anim', x, y)
    addAnimationByPrefix('sonia', 'sonia', 'sonia', 24, false)
    playAnim('sonia', 'sonia', true)
    scaleObject('sonia', scale, scale)
    addLuaSprite('sonia', false)

    makeAnimatedLuaSprite('bfpico', 'bar_stage/bf_pico_anim', x, y)
    addAnimationByPrefix('bfpico', 'bfpico', 'bfpico', 24, false)
    playAnim('bfpico', 'bfpico', true)
    scaleObject('bfpico', scale, scale)
    addLuaSprite('bfpico', false)

    makeAnimatedLuaSprite('bartender', 'bar_stage/bartender_anim', x, y)
    addAnimationByPrefix('bartender', 'bar_anim', 'bar_anim', 24, true)
    playAnim('bartender', 'bar_anim', true)
    scaleObject('bartender', scale, scale)
    addLuaSprite('bartender', true)

    setPropertyFromClass('flixel.FlxG', 'mouse.visible', true)
end

function onDestroy()
    setPropertyFromClass('flixel.FlxG', 'mouse.visible', false)
end

function onBeatHit()
    if curBeat % 4 == 0 then
        playAnim('bfpico', 'bfpico', true)
    end
    if curBeat % 2 == 0 then
        playAnim('sonia', 'sonia', true)
    end
end

function onUpdate(elapsed)
    if not isJumpscaring and mouseClicked('left') then
        local mx = getMouseX('game')
        local my = getMouseY('game')
        if (mx >= 850 and mx <= 1180 and my >= 90 and my <= 330) then
            local unlocked = false
            if isAchievementUnlocked then
                unlocked = isAchievementUnlocked('eye3')
            end
            if eyeClicked or eyeAlreadyUnlocked then
                unlocked = true
            end

            if not unlocked then
                -- first click: unlock eye3
                eyeClicked = true
                eyeAlreadyUnlocked = true
                playSound('confirmMenu', 1.0)
                if flashingLights then
                    cameraFlash('hud', 'FF0033', 0.6, true)
                end
                if unlockAchievement then
                    unlockAchievement('eye3')
                end
            else
                -- subsequent clicks: freeze jumpscare
                isJumpscaring = true
                runHaxeCode([[
                    FlxG.sound.music.pause();
                    if (game.vocals != null) game.vocals.pause();
                ]])

                playSound('Lights_Shut_off', 1.0, 'eyeJumpscareSfx')

                makeLuaSprite('eyeJumpscareBg', '', -100, -100)
                makeGraphic('eyeJumpscareBg', 1480, 920, '000000')
                setObjectCamera('eyeJumpscareBg', 'other')
                addLuaSprite('eyeJumpscareBg', true)

                makeLuaSprite('eyeJumpscareSprite', 'achievements/eye3', 565, 285)
                scaleObject('eyeJumpscareSprite', 1.6, 1.6)
                setObjectCamera('eyeJumpscareSprite', 'other')
                addLuaSprite('eyeJumpscareSprite', true)

                setProperty('dad.specialAnim', true)
                setProperty('boyfriend.specialAnim', true)

                runTimer('eyeJumpscareEnd', 1.3)
            end
        end
    end
end

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'eyeJumpscareEnd' then
        removeLuaSprite('eyeJumpscareSprite', true)
        removeLuaSprite('eyeJumpscareBg', true)

        runHaxeCode([[
            FlxG.sound.music.resume();
            if (game.vocals != null) game.vocals.resume();
        ]])

        setProperty('dad.specialAnim', false)
        setProperty('boyfriend.specialAnim', false)
        isJumpscaring = false
    end
end