# Lanternmoss

A cozy builder/idle mobile game in Godot 4. Read `DESIGN.md` for the full design.

## Working with the user

- They only have an Android phone: they merge on GitHub, sync with GitSync, and
  test in the Godot Android editor. Never ask for desktop tools or a terminal.
- Build one milestone at a time. Say in plain words what to test, then wait for
  feedback before starting the next.
- Update the progress and decisions below with every change.

## Technical rules

- GDScript, Compatibility renderer, portrait orientation.
- Placeholder shapes until the gameplay is fun.
- Original names and art only.
- Keep scenes and scripts small and organized.
- Commit `.uid` files. Never commit `.godot/`.

## Progress

- [x] Starter project: a square moved by a touch joystick. It is a landscape
      test, to be replaced in milestone 1.
- [x] `DESIGN.md` written
- [ ] Design approved by the user  <-- current step; no game code before this
- [ ] 1. Plant and harvest
- [ ] 2. Neighbours
- [ ] 3. Creatures
- [ ] 4. Come back later
- [ ] 5. Full garden
- [ ] 6. Friendly and finished
- [ ] 7. Pixel art

## Decisions

- 2026-12-28: Chose Lanternmoss over a robot workshop and a fort defence game. It
  fits what the user enjoys (getting stronger, collecting) and is the smallest.
- 2026-12-28: No losing, and selling refunds the latest copy's cost, so
  experimenting is always safe.
