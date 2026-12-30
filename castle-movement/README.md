# Castle and lobby movement

ChouxZi3's movements between levels: from one star's exit (or an Exit Course) to the next level's warp, and from
power-on to the first course. The "Castle Movement" tab of the sheet lists them in the same order, with a re-entry for
every course the route enters more than once (Playful Palace, Gelato Beach, Bob-omb Temple and The White Abyss; the
first three are Kieran's). Its Count column says how often each movement is used. Metal Cap Sewers needs no
re-entry of its own: both cap stars exit to the Dream Realm's 0x90, so 08 (Vanishcap → Metal Cap) is also the way back
into Metal Cap after its first star, and it counts 2.

- **Time:** from the first controllable frame to the first frame of the warp action (the door walk, DISAPPEARED,
  TELEPORT_FADE_OUT, or the frame of an Exit Course / look-up / warp floor), in input frames / 30. **Real** is the
  VIs between the same two frames / 60: it adds the lag of the level loads inside a movement.
- **Boundaries:** `NN.st` is the last frame before the movement's first level loads (for 02, the frame before B1's
  star exit puts Mario at node 0x7B). The movie ends where the next course's standard state starts: the act select's
  first frame for Playful Palace, Bob-omb Temple, Gelato Beach and The White Abyss, the last frame before the level
  loads for the others. Every state is gzip and every pair plays in every Mupen version.
- **Checked:** each movie was played from its `NN.st` in Mupen and matches the original run on every frame (level,
  action, action timer, position, warp).
- **Two are cut from longer runs:** `00` from a power-on run that goes on into Playful Palace, and `re_wa` from a full
  White Abyss run. All six of that run's re-entries are 137 frames, and `re_wa` was the first; since 2026-12-05 it is
  that re-entry in 136 frames, changed from frame 203 on (the 4.57 is in `archive/castle-movement/`). `00` plays from
  power-on (no state). Its first controllable frame is the hub's load frame, whose input already moves the file-load spawn.

| # | Movement | Movie | Time | Frames | Real | Starts from | Ends: exit warp node → level |
|---|---|---|---|---|---|---|---|
| 00 | Power-on → Playful Palace | `00.poweron_to_pp.4_70.m64` | 4.70 | 141 | 5.02 | power-on; the hub's file-load spawn | hub door 0x02 → BOB (9), the act select |
| re_pp | Playful Palace re-entry (used 4 times) | `re_pp.pp_reentry.0_73.m64` | 0.73 | 22 | 0.73 | Playful Palace's star exit: hub 0x1A | hub door 0x02 → BOB (9), the act select |
| 01 | Playful Palace → B1. In the Ghost House | `01.pp_to_b1.6_50.m64` | 6.50 | 195 | 6.50 | a Dream Realm star exit: hub node 0x04, the hub's centre | hub door 0x06 → BITDW (17), node 0x0A |
| 02 | B1. In the Ghost House → Gelato Beach | `02.b1_to_gb.8_10.m64` | 8.10 | 243 | 8.38 | B1's star exit: BITDW node 0x7B | Exit Course → hub 0x8D, then hub pipe 0x07 → JRB (12), the act select |
| re_gb | Gelato Beach re-entry (used 6 times) | `re_gb.gb_reentry.0_63.m64` | 0.63 | 19 | 0.63 | Gelato Beach's star exit: hub 0x3A | hub pipe 0x07 → JRB (12), the act select |
| 03 | Gelato Beach → Tick Tock Chaos | `03.gb_to_ttc.5_97.m64` | 5.97 | 179 | 5.97 | a Dream Realm star exit: hub 0x04 | hub pipe 0x88 → RR (15), node 0x0A |
| 04 | Tick Tock Chaos → Bob-omb Temple | `04.ttc_to_bt.3_20.m64` | 3.20 | 96 | 3.20 | Tick Tock Chaos's star exit: hub 0x6A | hub pipe 0x05 → WF (24), the act select |
| re_bt | Bob-omb Temple re-entry (used 5 times) | `re_bt.bt_reentry.0_93.m64` | 0.93 | 28 | 0.93 | Bob-omb Temple's star exit: hub 0x2A | hub pipe 0x05 → WF (24), the act select |
| 05 | Bob-omb Temple → The White Abyss | `05.bt_to_wa.6_80.m64` | 6.80 | 204 | 6.80 | a Dream Realm star exit: hub 0x04 | hub door 0x08 → CCM (5), the act select |
| re_wa | The White Abyss re-entry (used 6 times) | `re_wa.wa_reentry.4_53.m64` | 4.53 | 136 | 4.53 | The White Abyss's star exit: hub 0x4A | hub door 0x08 → CCM (5), the act select |
| 06 | The White Abyss → Rainbow Road | `06.wa_to_rr.11_80.m64` | 11.80 | 354 | 11.80 | a Dream Realm star exit: hub 0x04 | hub warp 0x0D → hub node 0x0E, then the look-up warp 0xF2 → PSS (27), node 0x0A |
| 07 | Rainbow Road → Vanishcap Ghostly Puzzle | `07.rr_to_vc.28_07.m64` | 28.07 | 842 | 29.43 | Rainbow Road's star exit: hub 0x1E | Dream Realm door 0x00 → VCUTM (18), node 0x0A |
| 08 | Vanishcap Ghostly Puzzle → Metal Cap Sewers | `08.vc_to_mc.4_60.m64` | 4.60 | 138 | 4.60 | Vanishcap's star exit: Dream Realm 0x90 | Dream Realm door 0x01 → COTMC (28), node 0x0A |
| 09 | Metal Cap Sewers → Wing Cap Windy Towers | `09.mc_to_wc.4_77.m64` | 4.77 | 143 | 4.77 | a Vanishcap star exit: Dream Realm 0x90, where Metal Cap's exit lands too | Dream Realm door 0x02 → TOTWC (29), node 0x0A |
| 10 | The Dream Realm Toad → Mountain of Serenity | `10.toad_to_mos.4_73.m64` | 4.73 | 142 | 4.73 | the Toad star's no-exit dance | Dream Realm pipe 0x03 → TTM (36), node 0x0A |
| 11 | B2. Into the Mountain Temple - Battle → B3. The Nightmare Realm | `11.b2battle_to_b3.19_23.m64` | 19.23 | 577 | 19.67 | B2's star exit: Mountain of Serenity 0x0E | level 6 door 0x0E → BITS (21), node 0x0A |
| 12 | B3. The Nightmare Realm → Goombas Lair | `12.b3_to_gl.30_03.m64` | 30.03 | 901 | 31.25 | the B3 stage with Exit Course under way | courtyard pipe 0x02 → SA (20), node 0x0A |
| 13 | Goombas Lair → Cyberwave Trial | `13.gl_to_cwt.4_10.m64` | 4.10 | 123 | 4.10 | Goombas Lair's star exit: courtyard 0x1C | courtyard fading warp 0x45 → SSL (8), node 0x0A |
| 14 | Cyberwave Trial → B3. The Nightmare Realm - Battle | `14.cwt_to_b3battle.16_73.m64` | 16.73 | 502 | 17.87 | Cyberwave Trial's star exit: courtyard 0x1C | level 6 fading warp 0x45 → BOWSER_3 (34), node 0x0A |

An unfinished variant of 04 is in `wip/`: `wip/castle04.ttc_to_bt.1.m64` with `wip/castle04.st`, which ends short
of the Bob-omb Temple pipe.

## Notes

- **13 is 4.10 since 2026-12-30: Hugex's -1 frame on the 4.13.**
  - The inputs are the 4.13's up to frame 155. After that the walk and the jump kick onto the pad are new, and the pad
    takes Mario on 269 instead of 270.
  - The 4.13 is in `archive/castle-movement/`.
- **00 is 4.70 since 2026-12-26: Hugex's -4 frames and -8 VIs on the 4.83.**
  - Three saves of 1, 2 and 1 frames. The inputs are the 4.83's up to frame 150.
  - Mupen from power-on: control on 148, the door on 289, the warp's trigger on 305: 141 frames and 301 VIs. Playful
    Palace loads on 327, one frame after the movie's last.
  - The 4.83 is in `archive/castle-movement/`.
- **00 was 4.83 from 2026-12-16: -7 frames and -14 VIs on ChouxZi3's 5.07.**
  - It borrows movement 14's double long jump: a long jump onto the strip between the hub pit's two halves, and a
    second long jump straight off that landing onto the slope.
  - Kieran's 4.93 and 4.87 came first; the 4.87 is the one with the double long jump.
  - The 4.83 keeps the 4.87 through input 208. A strained cliff slide, rollout and jump then walk into the door on 293
    instead of 294.
  - Mupen from power-on: control on 148, the door on 293, the warp's trigger on 309: 145 frames and 309 VIs.
  - Its C-left press on 287 is camera only: with or without it, Mupen logs Mario's position, action and timers the
    same on all 330 frames.
  - The 5.07, 4.93 and 4.87 are in `archive/castle-movement/`; all three play from power-on.
- **01 and 02 come from one movie** with the B1 stage in between. That stage is not the published one; the published
  stage is in `bowser-levels/`.
- **01, 03, 05 and 06 start from a Dream Realm star exit** (hub node 0x04, the hub's centre), with the save set to that
  point of the route. Each main course's Dream Realm course (Course 1 to 4) is entered through that course's act
  select, and its star exits to hub 0x04. So a course whose last star is its Dream Realm course hands over at the
  hub's centre; the course's own stars exit beside its entrance (hub 0x1A, 0x2A, 0x3A, 0x4A), which is what the
  re-entry rows start from.
- **The routes through other levels:**
  - 07: the look-up warp into Rainbow Road, Exit Course back to the hub, through The White Abyss's warp 0x06 into
    the Dream Realm.
  - 11: Exit Course to the hub, then the hub's key door 0x00 into level 6. 11 unlocks that door, which costs
    148 frames.
  - 14: Save & Quit from the star exit's save menu, the file loaded again (the hub's file-load spawn), then the
    hub's key door 0x00 into level 6.
  - 12: The White Abyss's warp into the Dream Realm, then a fall through its floor: the death node 0xF1 leads to
    the courtyard's pipe 0x03.
- **There is no Wing Cap → Toad movement:** the Toad star's file (`dream-realm/dr.toad.19_60.m64`) starts from a
  Vanishcap star exit, which lands on the same Dream Realm node 0x90 as Wing Cap's. Its time runs to the star dance,
  so a Wing Cap exit goes straight into the Toad star.
- **Movement 10 is that file's tail:** from the first frame of the no-exit dance, where the star's time stops, to the
  pipe, with Kieran's exit (frames 124 to 282 of this movie). The Toad
  file itself ends where this movement begins since 2026-12-13. Its rerecords are counted on the Toad row.
- **The first movement 10 was replaced:** ChouxZi3's Wing Cap → Mountain of Serenity is now in
  `archive/castle-movement/`. Up to the star it was the same run as the Toad file, and its exit was 9 frames slower.
- **The three re-entries are Kieran's, all optimised.** Bob-omb Temple's straight line was checked against every
  combination of its moves on the exact sim (the kick or walking starts, the landing frame, the double jump's A
  frames, the dive's frame and stick, and the facing): 3.5 million lines, none under its 29 frames. The movies were
  converted from extended header version 4 to version 1 so they open in every Mupen version; the inputs are
  unchanged.
- **re_gb's state and inputs are edited.** Kieran's run was recorded with the 1-star text box after the save menu.
  `re_gb.st` sets `prevNumStarsForDialog` to Mario's star count (0 to 1), so the box does not play, and the 82
  inputs it took are cut. Every frame after the cut matches the original run 82 frames later, and nothing else in
  the state changed.
- **06's state has an edited save.** The look-up warp into Rainbow Road needs 30 stars, and it counts the save file
  in use (`gCurrSaveFileNum`): file B, which had 2 (file A in the same state has 50).
  - `06.st` gives file B 30: all seven stars of Playful Palace, Bob-omb Temple, Gelato Beach and The White Abyss,
    one of Tick Tock Chaos, and the Dream Realm star it already had.
  - Mario's star count, the HUD and `prevNumStarsForDialog` are set to 30. Without the last, the save menu plays
    the star-count dialog (96 frames) and the movie desyncs.
  - Nothing else in the state changed, and the run matches the 2-star one on every frame until the warp fires.
  - Kieran finished the draft: ChouxZi3's first 430 inputs, then his.
  - The 12.97 is Kieran's improvement of the 13.10 from frame 471: the look-up warp on frame 539 instead of 543.
    The 13.10 is in `archive/castle-movement/`, with a copy of `06.st` beside it.
- **12 is a join of two drafts:** the full movement to the courtyard, then a pipe BLJ there from the courtyard's pipe
  arrival, which is 193 frames faster than the full movement's own courtyard leg. A neutral input pads it during the
  final warp's fade to its boundary. Rerecords are the two drafts' together.
  - The 33.23 is the 33.30 with the pipe BLJ re-timed for time, not speed: the tenth press a frame later, hovering
    under the lip instead of rising, lands pinned on frame 913 instead of 915, and the same walk enters pipe 0x02 on
    frame 998 instead of 1000. The 33.30 is in `archive/castle-movement/`, with a copy of `12.st` beside it.
- **14 enters the B3 battle through level 6's fading warp**, not the B3 stage's pipe, which `bowser-levels/`'s battle
  state comes from.
- **14 is 16.73 since 2026-12-29, by Save & Quit: -88 frames and -145 VIs on the 19.67.**
  - The route is Kieran's: the save menu after Cyberwave Trial's star ends on Save & Quit, and the file loads again at
    the hub's file-load spawn.
  - The 16.73 is Hugex's too, 8 frames and 16 VIs on his 17.00, whose inputs it keeps up to 391. At the same BLJ spot the
    pinned presses start on 418 instead of 428, so the escape long jump leaves on 438 at -343 (444 at -265) and the
    presses on its landing end at -479. Mario walks off the walkway on 468 and falls all the way down to the key door's
    floor, with no jump on 482. He lands on 491 and reaches the key door on 496 instead of 504. Level 6 is unchanged,
    and TELEPORT_FADE_OUT is on 703.
  - The 17.00 is Hugex's timesaves on the 17.23, 7 frames and 14 VIs. The double jump after the jump kick comes a
    frame sooner, and Mario idles at ChouxZi3's BLJ spot on 408 instead of 410. The escape's landing then takes three
    presses instead of two, so Mario walks off at -807 instead of -557. He jumps on 482 and reaches the key door on 504
    instead of 511. Level 6 is the 17.23's, and TELEPORT_FADE_OUT is on 711 (VI 1530).
  - **The 17.00's jump on 482 keeps its y speed through its landing.** It lands on its first quarter step inside a post at the
    walkway's edge (x 1768-1824, z 1664-1752). The post's faces are each in the collision twice, so the landing step's
    wall checks find 6 walls. The Lost Dreams keeps no 4-wall cap, and with 5 or more walls the step does not move
    Mario out. On the next frame the wall push loses its x part the same way and moves him only along z, 59 units,
    to 34 units past the walkway's edge. The floor under him there is 922 units lower, so the jump land turns into
    freefall before the code that zeroes the y speed runs, and Mario falls at -85 from the start.
  - The 17.23 is Kieran's 17.27 with level 6 a frame sooner. The 17.27 is his line from the file-load spawn: a new
    spawn fall, two long jumps onto the slope, a dive slide, one double jump over the river pit, and an idle at
    ChouxZi3's BLJ spot on 410. Then come the BLJ, a straighter long jump, the hub jump on 483, and a decelerating
    line into the key door on 511.
  - In level 6 the dive grind ends on a freefall land on 626 instead of 627 (since the 17.23), so the long jump-dive
    starts a frame sooner. The slide kick and rollout are strained toward the pad to stay in its reach.
  - **The times before it:**
    - The 17.00: 8 frames and 16 VIs slower.
    - The 17.23: 15 frames and 30 VIs slower.
    - The 17.27: 16 frames and 32 VIs slower.
    - The 17.80: ChouxZi3's line from the file load, with his faster BLJ spot, to the key door on 527, and the 19.67's
      level 6.
    - The 18.47: Kieran's first Save & Quit line. It took the valley to the Playful Palace platform's east face and a
      BLJ of eight presses to -270, whose landing frames slide off the platform's corner onto the slope. A U-turn and
      the hub walk led to the key door on 547.
    - All five are in `archive/castle-movement/`.
  - **It skips the 50-star text box.** The 19.67 plays it on frames 146-200 (55 frames, 110 VIs), before its first
    controllable frame. Loading the file sets the dialog's star count to the stars Mario has (`mario.c:1889`), so no
    later save menu shows it either. The savings include it: from the save menu's confirm (frame 143) to the warp, the
    16.73 takes 560 frames and 1188 VIs against the 19.67's 648 and 1333.
  - **How it is timed:** Mario gets no control in the courtyard on this route, so the time runs from frame 201, the
    19.67's first controllable frame, and the real time from the 19.67's VI on that frame (442). Both columns then
    change by the true difference from the same state. By the rule's own start, the hub's load frame (232), it would
    read 15.97.
  - The older movies in `archive/castle-movement/` play from the `14.st` beside them.
- **Seven endings are faster since 2026-12-05** (Kieran's optimisation pass; each movie is the old one up to a few
  frames before its warp, a new ending found on the exact sim and checked in Mupen, and the old fade after the warp,
  so each still ends on its standard boundary; all seven are marked optimised since then, on the sheet and in
  the manifest):
  - 06, 12.93 (-1): from the pipe exit a punch, a jump, a dive and a rollout that land on the look-up floor a frame
    sooner, with C-up on the landing; the camera's zoom-in press stays on 494, as in the 12.97. The 12.97 plays from
    the `06.st` already in `archive/castle-movement/`.
  - 02, 9.40 (-8): the hyperspeed walk to the pipe's step, a crouch that kills the speed, and a backflip onto the step,
    then one walking frame into the pipe. The 9.67 stopped, jumped and kicked.
  - 03, 7.17 (-1): the stop in the pipe's column a frame sooner, a jump, and A+B into the hole.
  - 04, 3.80 (-2), 10, 5.17 (-3) and 14, 19.97 (-4): a jump with no kick that lands or drops into the pipe (04 and
    10 also reach the wall a frame sooner; 14's is the courtyard pipe, and its level-6 leg is unchanged).
  - 12, 33.13 (-3): after the pipe BLJ, the jump a frame sooner and the kick on its fourth frame.
  - **04 is 3.53 since the same day (-8 on the 3.80, -10 on ChouxZi3's 3.87):** Kieran's faster BLJ exit, from his
    draft of 2026-11-18 (`04.ttc_to_bt.3_87 - Copy (2)`, recovered from Mupen's backups): one more press (-717
    against -483), the pocket left on 209, then a jump kick, a dive and a backward rollout up the slope, stopping at
    the wall under the pipe on 231 (the 3.80: 234). His draft ended there; the jump straight into the pipe on 241
    (no punch, no kick) was found on the exact sim and checked in Mupen. Rerecords 381 (his draft's header).
  - **01, 03, 05 and 06 are a frame faster since the same day** (7.47, 7.13, 7.97, 12.90): the four share the
    centre spawn's bridge-BLJ setup (inputs 150-296), whose long jump onto the bridge step now lands where the
    Exit Course one does (x 4983.8 against 4973.8), so the wall push puts Mario in the BLJ corner a frame sooner
    and the first press comes on input 282 (its stick (11,127) keeps the chain's state: the chain, the pinned
    frames and the walk out replay a frame sooner). Checked in Mupen; all marked optimised.
  - **13 is 5.37 since 2026-12-06 (-4 on ChouxZi3's 5.50), Kieran's:** the C-up stop (first person waits out the
    camera's 16-frame transition) is replaced by a stop the fading warp takes sooner: a jump at hyperspeed to cut the
    speed once, a crouch slide (its speed capped at 100), A+B from the slide (a punch that A held turns into the jump
    kick at once, keeping the speed), the kick over the pad's edge, the freefall land stop on the pad, a walking frame
    and Z (crouching), the fade on 307. It ends on the same boundary as the 5.50 (the last frame before Cyberwave
    Trial loads). 08, 09 and 13 are marked optimised (Kieran's call), on the sheet and in the manifest.
  - **07 is 30.67 since 2026-12-07 (-21 on ChouxZi3's 31.37), Kieran's:** 5 frames on the hub walk to The White Abyss
    and 16 in the Dream Realm. The hub walk is Kieran's line, annealed in the exact sim: the door on
    513 instead of 518. In the Dream Realm, the jump kick off the spawn lands for a turn by the low rim, a side flip dive
    along the rim faces Mario along it at once, the rollout cancels on the rim, and the long jump comes straight out
    of the crouch slide, held forward about four frames and then back. Ten BLJ presses of one quarter step each reach
    -404, all six landing frames stay on the rim, and a walking frame turns off it into freefall, the old crossing 16
    frames sooner. Checked in Mupen; it ends on the same boundary as the 31.37 (the last frame before Vanishcap
    Ghostly Puzzle loads). Marked optimised (Kieran's call), on the sheet and in the manifest.
  - **02 is 9.30 since 2026-12-07 (-3 on the 9.40), Kieran's:** at the Gelato Beach pipe the crouch comes a frame sooner,
    the backflip lands on its second air frame on the lid's corner (-1488, -5092), where neither side wall pushes, and
    the walking frame off the rim is pushed into the warp at once by two inner walls at the hole's corner (-1520, -5144).
    The hub walk takes the arch on a diagonal, so the turn round the hill to the gate starts sooner (a frame). Checked
    in Mupen; it ends on the same boundary as the 9.40. The 9.40 plays from the `02.st` in `archive/castle-movement/`.
  - **Twelve movements are faster since 2026-12-07, 77 frames over the route,** from Kieran's ideas, each checked in Mupen and
    ending on the old movie's boundary:
    - **The way to the bridge BLJ** (01 7.33, 03, 05, 06 12.77, 4 frames each): a punch, four walking frames and a long jump
      straight into the jump dive, then the rollout at once off the bush's long arm (its front edge slopes up into the run and
      stops a rollout), idle on 242 at (4936, -2597), the first BLJ press on 278.
    - **07's BLJ and hub walk in 05 and 12** (7.50: 9 of its 14 frames; 32.60: 5 of its 16), and a frame in that walk for the
      three of them (07 30.63): one standing frame fewer at the C4 corner.
    - **A backflip into every pipe entered from hyperspeed,** as in 02: 03 6.77 (7 frames), 04 3.40 (2, and 2 in its run-up),
      10 4.93 (7, its side BLJ rebuilt at facing 49081), 12 (6, and 4 in the courtyard walk), 14 19.80 (5). A crouch slide
      stops dead at the pipe, and the backflip lands on the lid at a corner where neither wall pushes.
    - **08 4.60 and 09 4.77** (2 each): 08's ledge grab a frame sooner and a last 3.664 units at its door; 09 turns at the wall
      with C-up and takes 08's backward kick instead of a jump, dive and rollout.
    - **Bob-omb Temple's re-entry is 0.93** (a frame, used 5 times): the dive is pushed through the pipe's lip into the warp, by
      the seam of two inner walls (z 7208) and the outer wall on one quarter step.
  - **06 is 12.30 since 2026-12-07** (14 frames): the C-up slide climbs the hill at up to about -290, so two jumps slow Mario down
    instead of three, and he leaves the hill over its side edge, lower, straight into the pipe's fall.
  - **04 is 3.30 since 2026-12-07** (3 frames): idle in the tunnel and the first landing a frame sooner each, so the BLJ ends on 201, and the
    backflip's seven-frame way into the pipe. R on 201 is only for the camera.
  - **10 is 4.73 since 2026-12-07** (6 frames): a punch and a long jump to the side BLJ, whose first landing is on the floor instead of the rim.
    C-right on 250 is only for the camera.
  - The old movies are in `archive/castle-movement/` with copies of their states. The 5.27, 5.17 and 4.93 of 10 are
    `10toad.toad_to_mos.*.m64` with `10toad.st` there, since `10.st` there is the Wing Cap movie's; the 33.23 of 12
    plays from the `12.st` already there.
- **03 is 5.97 and 06 is 11.80 since 2026-12-29, Hugex's.** Both keep the movie before them up to the last hyperspeed walk.
  - 03 (-4 frames): he jump kicks off the slope straight into the pipe's warp on 327, at -720, instead of a crouch and a backflip onto the lid.
    The warp takes Mario on 329 instead of 333.
  - 06 (-1): the walk over the hill leaves its edge a frame sooner, on 364, so the pipe takes him on 374 instead of 375.
  - The 6.10 and the 11.83 are in `archive/castle-movement/`.
