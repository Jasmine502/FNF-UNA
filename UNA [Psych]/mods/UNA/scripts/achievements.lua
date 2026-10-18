-- achievements and song cards

local storyFinaleAchievements = {
    ['hap']       = 'emotions',
    ['pizzawurk'] = 'beans',
    ['mori']      = 'dysphoria',
    ['h-to-o']    = 'blry',
    ['h to o']    = 'blry',
    ['genesis']   = 'reality',
    ['khaos']     = 'diabolical',
    ['kooky']     = 'error',
    ['illumina']  = 'death'
}

-- canonical locations for song intro card
local songLoreMeta = {
    ['hap']           = { title = 'hap (joyful Remix)',                  world = 'UNDEAD Dive Bar • Kolanekros',             color = 'FF3B5C' },
    ['bipubeep']      = { title = 'Bipubeep (It Just Keeps Remix)',      world = 'Xerberus Records HQ • Kolanekros',         color = '1E4B9E' },
    ['cupid']         = { title = 'Cupid (Valentines Interlude Remix)',  world = 'Xerberus Records HQ • Kolanekros',         color = 'FF85B3' },
    ['pizzawurk']     = { title = 'PIZZAWURK (Piece of Work Remix)',     world = 'Xerberus Records HQ • Kolanekros',         color = '1E4B9E' },
    ['ghostling']     = { title = 'ghostling (little ghost Remix)',      world = 'Unmbra • Dusphoros',                       color = 'A3B8B0' },
    ['rapture']       = { title = "rapture (world's final reality Remix)", world = 'Unmbra • Dusphoros',                     color = 'A3B8B0' },
    ['mori']          = { title = 'mori (woodland Remix)',               world = 'Unmbra • Dusphoros',                       color = 'A3B8B0' },
    ['woah']          = { title = 'Woah (Bucket Remix)',                 world = 'The Graveyard • Kolanekros',               color = 'B7BED8' },
    ['xp']            = { title = 'XP (Lapis Lazuli Remix)',             world = 'The Graveyard • Kolanekros',               color = '3C57DF' },
    ['arroz']         = { title = 'ARROZ (RICE Remix)',                  world = 'The Graveyard • Kolanekros',               color = 'D4D4D4' },
    ['h-to-o']        = { title = 'H to O (You Are My Fish Remix)',      world = 'The Docks • Kolanekros',                   color = 'FFF244' },
    ['h to o']        = { title = 'H to O (You Are My Fish Remix)',      world = 'The Docks • Kolanekros',                   color = 'FFF244' },
    ['miracle']       = { title = 'Miracle (god Remix)',                 world = 'The Anthos • Pathos',                      color = 'E6C86E' },
    ['exomorphosis']  = { title = 'Exomorphosis (etheforma Remix)',      world = 'Synergasia • Pathos',                      color = '6EE6B8' },
    ['genesis']       = { title = "Genesis (world's first reality Remix)", world = 'The Void',                               color = 'FFFFFF' },
    ['somadios']      = { title = "Somadios (Catchin' Bodies/femadios)", world = 'KHAOS! Studio • Kolanekros',               color = 'E61938' },
    ['lilith']        = { title = 'Lilith (FEMADIAVOLOS/Snakes Remix)',  world = 'KHAOS! Studio • Kolanekros',               color = 'E61938' },
    ['khaos']         = { title = 'Khaos (Anarchy/intruthem Remix)',     world = 'KHAOS! Studio • Kolanekros',               color = 'E61938' },
    ['hotter-than-u'] = { title = 'Hotter Than U (Hawt Gurl SumR Remix)', world = 'A.F. Mezmer Road • Kolanekros',           color = 'FF42B8' },
    ['hotter than u'] = { title = 'Hotter Than U (Hawt Gurl SumR Remix)', world = 'A.F. Mezmer Road • Kolanekros',           color = 'FF42B8' },
    ['cute-byteexe']  = { title = 'CUTE-BYTE.EXE (Be Cute Remix)',       world = 'A.F. Mezmer Road • Kolanekros',           color = 'FF1E8E' },
    ['cute-byte.exe'] = { title = 'CUTE-BYTE.EXE (Be Cute Remix)',       world = 'A.F. Mezmer Road • Kolanekros',           color = 'FF1E8E' },
    ['kooky']         = { title = 'Kooky (Kyok.ee Remix)',               world = 'A.F. Mezmer Road • Kolanekros',           color = 'C4005A' },
    ['pain']          = { title = 'pain (everything hurts Remix)',       world = 'The Book',                                 color = '719CBF' },
    ['twilight']      = { title = 'twilight (blue hour interlude Remix)', world = 'The Book',                                color = '5B78C7' },
    ['illumina']      = { title = 'illumina (cyberlapse Remix)',         world = 'The Book',                                 color = '99D6FF' },
    ['ryno']          = { title = 'RYNO',                                world = 'The South Lands • Dusphoros',              color = '939393' },
    ['serus']         = { title = 'SERUS',                               world = 'The South Lands • Dusphoros',              color = 'B8B8B8' },
    ['void']          = { title = 'void (my lost soul Remix)',           world = 'The Void',                                 color = 'D9B3FF' },
    ['un-pato-loco']  = { title = 'un pato loco (El Pato Guerrero Remix)', world = 'E.Y.E.S. Precinct • Kolanekros',         color = '27A22D' },
    ['un pato loco']  = { title = 'un pato loco (El Pato Guerrero Remix)', world = 'E.Y.E.S. Precinct • Kolanekros',         color = '27A22D' },
    ['hello']         = { title = 'HELLO (WELCOME TO UNA Remix)',        world = 'Hypnogene',                                color = 'E0E8FF' }
}

local function tryUnlock(achName)
    if achievementExists and unlockAchievement and isAchievementUnlocked then
        if achievementExists(achName) and not isAchievementUnlocked(achName) then
            unlockAchievement(achName)
        end
    end
end

function onSongStart()
    local key = string.lower(songName or '')
    local meta = songLoreMeta[key] or songLoreMeta[string.gsub(key, ' ', '-')]
    if meta and not hideHud then
        local cardW = 520
        local cardH = 68
        makeLuaSprite('unaCardBg', '', -cardW - 40, 520)
        makeGraphic('unaCardBg', cardW, cardH, '0D0B14')
        setObjectCamera('unaCardBg', 'hud')
        setProperty('unaCardBg.alpha', 0.88)
        addLuaSprite('unaCardBg', true)

        makeLuaSprite('unaCardBar', '', -cardW - 40, 520)
        makeGraphic('unaCardBar', 6, cardH, meta.color)
        setObjectCamera('unaCardBar', 'hud')
        addLuaSprite('unaCardBar', true)

        local tSize = (string.len(meta.title) > 28) and 15 or 17
        makeLuaText('unaCardTitle', '♪ ' .. meta.title, cardW - 30, -cardW - 20, 527)
        setTextSize('unaCardTitle', tSize)
        setTextAlignment('unaCardTitle', 'left')
        setTextColor('unaCardTitle', meta.color)
        setObjectCamera('unaCardTitle', 'hud')
        addLuaText('unaCardTitle')

        makeLuaText('unaCardWorld', meta.world, cardW - 30, -cardW - 20, 555)
        setTextSize('unaCardWorld', 14)
        setTextAlignment('unaCardWorld', 'left')
        setTextColor('unaCardWorld', 'E0E0E0')
        setObjectCamera('unaCardWorld', 'hud')
        addLuaText('unaCardWorld')

        doTweenX('unaCardBgIn', 'unaCardBg', 20, 0.6, 'quartOut')
        doTweenX('unaCardBarIn', 'unaCardBar', 20, 0.6, 'quartOut')
        doTweenX('unaCardTitleIn', 'unaCardTitle', 36, 0.6, 'quartOut')
        doTweenX('unaCardWorldIn', 'unaCardWorld', 36, 0.6, 'quartOut')
        runTimer('unaCardHide', 4.5)
    end
end

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'unaCardHide' then
        doTweenX('unaCardBgOut', 'unaCardBg', -560, 0.6, 'quartIn')
        doTweenX('unaCardBarOut', 'unaCardBar', -560, 0.6, 'quartIn')
        doTweenX('unaCardTitleOut', 'unaCardTitle', -544, 0.6, 'quartIn')
        doTweenX('unaCardWorldOut', 'unaCardWorld', -544, 0.6, 'quartIn')
    end
end

function onEndSong()
    if botPlay or practice then
        return Function_Continue
    end

    local key = string.lower(songName or '')
    local normKey = string.gsub(key, ' ', '-')
    local diff = string.lower(difficultyName or '')

    -- story mode finale unlocks
    if isStoryMode then
        local ach = storyFinaleAchievements[key] or storyFinaleAchievements[normKey]
        if ach then
            tryUnlock(ach)
        end
    end

    -- beat serus in any mode
    if key == 'serus' or normKey == 'serus' then
        tryUnlock('udex')
    end

    -- fc on hard
    if diff == 'hard' then
        local m = getProperty('songMisses') or 0
        local b = getProperty('bads') or 0
        local s = getProperty('shits') or 0
        if m == 0 and b == 0 and s == 0 then
            tryUnlock('levelup')
        end
    end

    -- xp hard high rating
    if (key == 'xp' or normKey == 'xp') and diff == 'hard' then
        local acc = getProperty('ratingPercent') or 0
        if acc >= 0.90 then
            tryUnlock('drugs')
        end
    end

    -- check all main clears
    local allReq = { 'emotions', 'beans', 'dysphoria', 'blry', 'reality', 'diabolical', 'error', 'death', 'udex' }
    local allDone = true
    for _, req in ipairs(allReq) do
        if isAchievementUnlocked and not isAchievementUnlocked(req) then
            allDone = false
            break
        end
    end
    if allDone then
        tryUnlock('welcome')
    end

    return Function_Continue
end
