# Lanternmoss: Design

**Pitch:** Grow a glowing garden in a dark cave, and discover the creatures it attracts.

| | |
|---|---|
| Genre | Cozy builder / idle |
| Session | 2-5 minutes |
| Platform | Android phone, portrait, one hand |
| Fun comes from | Getting stronger, collecting |
| Art | Pixel art later, placeholder shapes first |

The name is a working title. Check that it is free before any public release.
All numbers here are starting guesses, to be tuned by playing.

## Core loop

Every 30 seconds or so, the player:

1. **Harvests:** swipes across plants to collect the light they have made.
2. **Spends:** buys a plant, or saves up for more cave space.
3. **Arranges:** places or moves plants so that neighbours boost each other.
4. **Discovers:** some arrangements attract a new creature, which gives a
   permanent bonus. More light, so back to step 1.

The question that should keep the player thinking: *"Do I arrange for the most
light, or try something odd to find a new creature?"*

## Rules

- The cave is a grid: 3x3 at the start, then 4x4 (200 light), then 5x5 (2,500).
- "Touching" means directly above, below, left or right. Diagonals don't count.
- Each plant fills up with light in about 5 seconds, then waits to be harvested.
- Each copy of a plant costs 15% more than the last one.
- Moving a plant is free. Selling refunds what its latest copy cost. Trying out
  layouts must never feel like a mistake.
- The player starts with 40 light, enough for three Glowcaps.

### Plants (MVP: 6)

| Plant | Cost | Light per fill | Neighbour rule |
|---|---|---|---|
| Glowcap | 10 | 5 | None. The simple starter. |
| Dewfern | 60 | 5 | Plants touching it make +50%. |
| Emberbulb | 250 | 60 | Makes double if nothing touches it. |
| Chimevine | 900 | 120 | +25% for each different kind of plant touching it. |
| Mirrorpool | 3,000 | 0 | Makes as much as the best plant touching it, before boosts. |
| Starroot | 10,000 | 1,000 | +20% for each other plant in its row. |

Boosts on one plant add together: two +50% boosts make +100%.

### Creatures (MVP: 8)

A creature arrives when its arrangement has stayed in place for 5 seconds. Once
found, it is found for good, even if the garden changes.

| Creature | Arrangement | Permanent bonus |
|---|---|---|
| Flickermoth | 3 Glowcaps in a line | All light +10% |
| Dewsnail | A Dewfern touching 2 Glowcaps | Glowcaps x2 |
| Cinder Newt | An Emberbulb with nothing touching it | Emberbulbs +50% |
| Mossback Toad | 4 Dewferns in a 2x2 square | Light earned while away x2 |
| Humbeetle | A Chimevine touching 3 different kinds of plant | Plants fill 20% faster |
| Pondwisp | A Mirrorpool touching an Emberbulb | Mirrorpools +50% |
| Lantern Bat | Starroots in two corners | All light +25% |
| Gloamstag | At least one of every plant, and no empty tile | Finishes the journal |

Undiscovered creatures appear in the journal as a silhouette with a short hint,
such as "Likes three little lights in a line."

## Touch controls

| Action | Touch |
|---|---|
| Harvest | Tap a plant, or swipe across several |
| Buy and place | Drag a plant card from the bottom shop onto an empty tile |
| Move | Hold a plant until it lifts, then drag. Dropping on another plant swaps them |
| Sell | Hold, then drag down onto the shop |
| See a plant's rule | Tap its shop card |

- Everything used often sits in the lower two thirds of the screen.
- Touch targets are at least 96 px on the 720x1280 base screen.
- While dragging, tiles that would be boosted light up.
- A drop in an invalid place puts the plant back. Nothing is lost.
- The Android back button closes the open screen.

## Win, lose and progression

- **Win:** complete the journal by finding all 8 creatures. An ending message
  plays, and the player can keep gardening.
- **Lose:** not possible. Nothing dies, expires or gets taken away.
- **Within a session:** enough light for a new plant or a better layout.
- **Across sessions:** new plants, a bigger cave, creatures and their bonuses.
- **While away:** the garden earns 25% of its normal rate, for up to 4 hours.
- **Pace to aim for:** first creature within 1 minute, something new in every
  session, and a full journal in about a week of short sessions.

## Screens and menus

1. **Garden** (main screen; the game opens straight into it)
   - Top: light total, light per second, journal button, settings button
   - Middle: the cave grid
   - Bottom: shop with plant cards and the cave expansion
2. **Journal:** a page of 8 creatures. Tap one for its hint, or its bonus if found.
3. **Settings:** sound on/off, and reset progress with a confirmation.
4. **Pop-ups:** "New creature!" and "While you were away...".

There is no title screen, so a short session starts immediately.

## MVP features

- Cave grid with two expansions
- 6 plants with neighbour rules
- Tap and swipe harvesting
- Buy, place, move, swap and sell
- 8 creatures with permanent bonuses
- Journal with hints
- Automatic saving and earnings while away
- Settings, simple sounds and a short first-time guide
- Pixel art for plants, creatures and cave

## Later (not in the MVP)

- More plants, creatures and journal pages
- New caves with their own rules, such as water or crystal
- Starting a fresh cave in return for a lasting bonus
- Decorations
- Rare colour versions of creatures
- Small daily goals
- Music, vibration and other languages
- Play Store release

Ideas that come up during development go here, not into the current milestone.

## Milestones

Each one is playable on the phone and ends with feedback before the next starts.

1. **Plant and harvest.** Portrait 3x3 grid with Glowcaps only. Buy, place, tap
   and swipe to harvest. *Question: does swiping up light feel good?*
2. **Neighbours.** Add Dewfern and Emberbulb, boosts, and moving, swapping and
   selling. *Question: is arranging plants interesting?*
3. **Creatures.** Add the journal, hints and the first 3 creatures. *Question: is
   finding one exciting?*
4. **Come back later.** Add saving, away earnings and the 4x4 cave. *Question: do
   you want to reopen it?*
5. **Full garden.** Add the remaining plants and creatures, the 5x5 cave and the
   ending. *Question: is the pace right over a few days?*
6. **Friendly and finished.** Add settings, sounds and the first-time guide.
   *Question: can someone else play it without help?*
7. **Pixel art.** Replace the placeholder shapes, once the gameplay is fun.
   *Question: does it feel like a glowing cave?*

If milestone 2 or 3 isn't fun, we change the rules before adding content.

## Technical notes

- Godot 4, GDScript, Compatibility renderer, portrait, 720x1280 base size.
- Plants and creatures are small data files, so adding one needs little code.
- Garden rules are kept separate from what is drawn, so art can be swapped later.
- Planned sprite size: 16x16, shown at 8x. Five 128 px tiles fit the 720 px width.
- No ads, purchases, accounts or internet connection.
