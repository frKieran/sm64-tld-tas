# Super Mario: The Lost Dreams TAS files

Input files (`.m64`) and savestates (`.st`) for the individual-star TASes of **Super Mario: The Lost Dreams**
(SM THE LOST DREAMS, TLD), archived from the sheet's Discord attachment links.

- **Source:** the Google Sheet "Super Mario: The Lost Dreams - TAS Times", tab "Star Times"
  (<https://docs.google.com/spreadsheets/d/1bXzwzvykQH8wmp1JIh1yZGuM0TnsMK4vSZsAwvThNEo/edit?gid=2052950279>),
  read on 2026-10-19. Updated then onward.
- **ROM:** Super Mario The Lost Dreams v1.2h (header name `SM THE LOST DREAMS`, CRC1 `FA5EE6EB`, savestate ROM MD5
  `8dc54ac604994d056d4a7cdaff393ba2`).
- **Where a movie starts and ends (since 2026-12-13, every current movie):** it starts on its standard state (the last frame
  before the level loads; for a course with an act select, the select's first frame) and ends on the last frame before
  the level its exit loads, the end of the star's fade-out. That is the frame the next movement's state is on, so the
  movies and the castle movements join with no frame missing or counted twice.
  - `dream-realm/dr.toad` ends on the first frame of the no-exit dance, where `castle-movement/10` starts.
  - `bowser-levels/b1.ghost_house` ends on the frame before the star exit puts Mario back at node 0x7B (the same level).
  - `bowser-levels/b3.nightmare_realm.st` sets its own random seed: the run needs seed 2 on the first frame after the
    load, so the state carries a one-time patch in unused low RAM that writes it there and then removes its call.
- **A movie that needs a Lua script:** `archive/2-bob-omb-temple/standard_state/bt.high_room_100c.110_90.m64` (superseded by the
  1:42.97, which needs none) is made on 44 RNG seed writes. Start `bt.high_room_100c.110_90.seeds.lua` (beside it) in Mupen's
  Lua window, then play the movie from its state.
- **Castle movement:** `castle-movement/` holds the movements between levels (star exit to the next level's warp), on the same boundaries as the course folders, so they append to the course movies; its README lists each one's start, exit warp node, destination and time. The sheet's "Castle Movement" tab links them.
