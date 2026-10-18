-- ============================================================
-- Stage: The Book (XR-001) - Week 7 (Asteria Sketch Stage)
-- ============================================================
local x = -900
local y = -1500
local scale = 1.5

function onCreate()
    -- Lined notebook paper background
    makeLuaSprite('paper_bg', 'thebook_stage/lined_paper', x, y)
    scaleObject('paper_bg', scale, scale)
    addLuaSprite('paper_bg', false)
end