-- bt.high_room_100c.110_90.seeds.lua: the seed plan of bt.high_room_100c.110_90.m64 (C2 100 coins, The Lost Dreams v1.2h, Mupen64-rr-lua 1.5).
-- Start it from Mupen's Lua window, then play the movie from its state. On each frame listed below the RNG seed is
-- written as that input is read, so the movie meets the rolls it was made for. Without this script the movie does
-- not play back. It acts only while a movie plays or records, and only on these frames.
-- The state is bt.high_room_100c.st. Each line below is an input number, the seed written there and what it sets up.
local PLAN = {
    [315] = { 6414, "box 108's spill: nine coins by 335" },
    [752] = { 29962, "scuttlebug 36's spill: its three coins fall back to the platform, onto Mario's walk" },
    [1031] = { 31345, "slot 147: 3 coins by 1142 on this line (a20_refit, spill.py find, the old index 247 less 2)" },
    [1090] = { 43868, "slot 21: 10 coins by 1111 on this line (a20_refit: the old index 118 less 1; also gives scuttlebug 18 its two coins and box 16 its ten)" },
    [1197] = { 30217, "slot 146's spill: 3 coins by 1221 on this line, 36 object slots left (a20_refit coinfit)" },
    [1366] = { 17532, "slot 18's spill: 2 coins by 1381 on this line, 39 object slots left (a20_refit coinfit)" },
    [1487] = { 30707, "slot 16's spill: 10 coins by 1506 on this line, 18 object slots left (a20_refit coinfit)" },
    [1580] = { 63470, "grindel 170: action 0 on 1602 (a20_refit grfit, the re-fit two frames sooner)" },
    [1644] = { 51949, "grindel 170: action 2 on 1656 (a20_refit grfit, the re-fit two frames sooner)" },
    [1681] = { 63470, "grindel 170: action 0 on 1703 (a20_refit grfit, the re-fit two frames sooner)" },
    [1698] = { 30730, "box 85 spill (slot 85): 10 coins by 1719 on this line, 19 object slots left (a2_coins spill.py find) (chosen again by a2_coins trunkseeds after the grindel writes)" },
    [1745] = { 51949, "grindel 170: action 2 on 1757 (a20_refit grfit, the re-fit two frames sooner)" },
    [1782] = { 17711, "grindel 170: action 0 on 1813 (a20_refit grfit, the re-fit two frames sooner)" },
    [1786] = { 50550, "grindel 22: action 0 on 1810 (a20_refit grfit, the re-fit two frames sooner)" },
    [1858] = { 44122, "grindel 22: action 2 on 1894 (a20_refit grfit, the re-fit two frames sooner)" },
    [1919] = { 17711, "grindel 22: action 0 on 1950 (a20_refit grfit, the re-fit two frames sooner)" },
    [1933] = { 6273, "grindel 23: action 2 on 1955 (a20_refit grfit, the re-fit two frames sooner)" },
    [1980] = { 37178, "grindel 23: action 0 on 2005 (a20_refit grfit, the re-fit two frames sooner)" },
    [1992] = { 44122, "grindel 22: action 2 on 2028 (a20_refit grfit, the re-fit two frames sooner)" },
    [2047] = { 25363, "grindel 23: action 2 on 2086 (a20_refit grfit, the re-fit two frames sooner)" },
    [2053] = { 17711, "grindel 22: action 0 on 2084 (a20_refit grfit, the re-fit two frames sooner)" },
    [2111] = { 0, "grindel 23: action 0 on 2141 (a20_refit grfit, the re-fit two frames sooner)" },
    [2126] = { 17711, "grindel 22: action 2 on 2167 (a20_refit grfit, the re-fit two frames sooner)" },
    [2183] = { 31013, "grindel 23: action 2 on 2223 (a20_refit grfit, the re-fit two frames sooner)" },
    [2192] = { 17711, "grindel 22: action 0 on 2223 (a20_refit grfit, the re-fit two frames sooner)" },
    [2248] = { 3991, "grindel 23: action 0 on 2276 (a20_refit grfit, the re-fit two frames sooner)" },
    [2265] = { 17711, "grindel 22: action 2 on 2306 (a20_refit grfit, the re-fit two frames sooner)" },
    [2318] = { 43980, "grindel 23: action 2 on 2332 (a20_refit grfit, the re-fit two frames sooner)" },
    [2331] = { 17711, "grindel 22: action 0 on 2362 (a20_refit grfit, the re-fit two frames sooner)" },
    [2357] = { 3991, "grindel 23: action 0 on 2385 (a20_refit grfit, the re-fit two frames sooner)" },
    [2404] = { 17711, "grindel 22: action 2 on 2445 (a20_refit grfit, the re-fit two frames sooner)" },
    [2427] = { 57460, "grindel 23: action 2 on 2464 (a20_refit grfit, the re-fit two frames sooner)" },
    [2470] = { 17711, "grindel 22: action 0 on 2501 (a20_refit grfit, the re-fit two frames sooner)" },
    [2489] = { 14537, "grindel 23: action 0 on 2512 (a20_refit grfit, the re-fit two frames sooner)" },
    [2524] = { 59236, "a15_dssend: the clone explosion coin roll on line 45026 (a13 trunk index 45024 one step further, as a14 did for 20217)" },
    [2543] = { 46903, "grindel 22 for red 65 (a13 world, shifted by -58)" },
    [2710] = { 55882, "grindel 22: action 0 on 2739 (a20_refit grfit, the re-fit two frames sooner)" },
    [2781] = { 42896, "grindel 22: action 2 on 2799 (a20_refit grfit, the re-fit two frames sooner)" },
    [2824] = { 63470, "grindel 22: action 0 on 2846 (a20_refit grfit, the re-fit two frames sooner)" },
    [2888] = { 14537, "grindel 22: action 2 on 2903 (a20_refit grfit, the re-fit two frames sooner)" },
    [2928] = { 37178, "grindel 22: action 0 on 2953 (a20_refit grfit, the re-fit two frames sooner)" },
    [2995] = { 23201, "grindel 22: action 2 on 3012 (a20_refit grfit, the re-fit two frames sooner)" },
    [3081] = { 47587, "grindel 22: action 0 on 3108 (a20_refit grfit, the re-fit two frames sooner)" },
    [3165] = { 63470, "grindel 22: action 2 on 3178 (a20_refit grfit, the re-fit two frames sooner)" },
}
local SEED = 0x8038EEE0             -- gRandomSeed16
local done = {}
emu.atinput(function()
    local s = -1
    pcall(function() s = emu.samplecount() end)
    local p = PLAN[s + 0]
    if p then
        memory.writeword(SEED, p[1])
        if not done[s] then
            print(string.format("frame %d: seed %d  (%s)", s + 0, p[1], p[2]))
            done[s] = true
        end
    end
end)
print("bt.high_room_100c.110_90.seeds.lua: " .. 44 .. " seed writes loaded")
