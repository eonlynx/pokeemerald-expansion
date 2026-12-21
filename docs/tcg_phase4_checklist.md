# TCG Overhaul Phase 4 Checklist (H4.4 Reference Baseline)

This checklist records the Phase 0 cross-check against both reference
decompilations, `poketcg` (TCG 1) and `poketcg2-en` (TCG 2). The mechanical
inventory is versioned in `test/tcg/reference_crosscheck_baseline.json`
(version 2, resolved by H4.4); `tools/audit_tcg_reference_baseline.py` verifies
that the catalog and both references still match the frozen baseline. Every
Phase 4 item is resolved below or recorded as an explicit design exception.

## 1. Reference coverage

| Reference | Raw card blocks | Non-Energy cards | Unique card names |
|:--|--:|--:|--:|
| `poketcg` (TCG 1) | 228 | 221 | 186 |
| `poketcg2-en` (TCG 2) | 445 | 434 | 251 |

- The catalog has **431 base cards** in TCG 2 source order plus **32 species
  surrogate cards** for FireRed trainer parties (total **463**). Surrogates are
  generated from donor cards and are not part of either original set.
- The 21 Bench/switch attacks are frozen in
  `test/tcg/bench_attack_allowlist.json`. **H4.4 resolved all 21**, so the
  allowlist is version 2 with **0 pending entries**;
  `tools/audit_tcg_effect_parity.py` now fails if any of those slots stops
  using `EFFECT_TCG_RULE_POST` or if a multi-target/switch attack falls back to
  `EFFECT_TCG_BENCH_SNIPER`.
- TCG 1 has one spelling-only name difference (`Ninetails` vs TCG 2
  `Ninetales`). TCG 2 adds 66 unique names: Dark/Team Rocket-era Pokémon, later
  Trainers (`Bill's PC`, `Bill's Teleporter`, `Challenge`, `Computer Error`,
  `Digger`, `Fossil Excavation`, `Goop Gas Attack`, `Here Comes Team Rocket!`,
  `Imposter Oak's Revenge`, `Master Ball`, `Max Revive`, `Moon Stone`, `Nightly
  Garbage Run`, `Pokémon Retransfer`, `Rocket's Sneak Attack`, `Sleep!`, `Super
  Scoop Up`, `The Boss's Way`, `The Rocket's Trap`), and promo cards
  (`Cool Porygon`, `Hungry Snorlax`, `Lugia`, `Marill`, `Team GR's Mewtwo`,
  `Togepi`). The exact list is in the JSON baseline.
- **Variant policy (confirmed in H4.4):** the catalog follows TCG 2 by default.
  No runtime TCG 1 variant switch is exposed; TCG 1-only differences are
  documented here and in `variant_policy` of baseline v2. The 12 frozen UI
  names (section 3) are preserved as documented display names.

## 2. TCG 1 vs TCG 2 data and animation differences

Exact-label differences found by the cross-check:

| Card label | Field | TCG 1 | TCG 2 | Catalog (H4.4) |
|:--|:--|:--|:--|:--|
| `MoltresLv37` | HP | 100 | 80 | 80 (TCG 2) |
| `MoltresLv37` | Retreat cost | 2 | 1 | 1 (TCG 2) |
| `MoltresLv37` | Attacks | Dive Bomb | Dry Up, Fire Wing | Dry Up, Fire Wing (TCG 2) |
| `MoltresLv37` | Pokémon Power | present | absent | absent (TCG 2) |
| `MagnemiteLv15` | Attacks | Tackle, Magnetic Storm | Superconductivity | Superconductivity (TCG 2) |
| `MagnemiteLv15` | Pokémon Power | absent | present | Magnet present (TCG 2) |
| `MeowthLv14` | Attacks | Cat Punch | Scratch, Clear Profit | Scratch 10 + Clear Profit (TCG 2) |

The TCG 1-style Moltres layout remains in the catalog as the separate
`MoltresLv40` card (`Firegiver` + `Dive Bomb`, 100 HP, retreat 2).

Same-label attack animation differences:

| Card | Move | TCG 1 animation | TCG 2 animation | Port animation (H4.4) |
|:--|:--|:--|:--|:--|
| `ElectrodeLv35` | Sonicboom | `ATK_ANIM_SONICBOOM` | `ATK_ANIM_TEAR` | `gBattleAnimMove_TearfulLook` via `MOVE_TEARFUL_LOOK` |
| `Exeggutor` | Teleport | `ATK_ANIM_GLOW_EFFECT` | `ATK_ANIM_TELEPORT` | `gBattleAnimMove_Teleport` (`MOVE_TELEPORT`) |
| `JolteonLv24` | Double Kick | `ATK_ANIM_HIT` | `ATK_ANIM_LEG_SWEEP` | `gBattleAnimMove_LowSweep` via `MOVE_THUNDEROUS_KICK` |
| `Kabutops` | Sharp Sickle | `ATK_ANIM_SONICBOOM` | `ATK_ANIM_TEAR` | `gBattleAnimMove_TearfulLook` via repurposed `MOVE_MEMENTO` row |
| `MagnetonLv35` | Sonicboom | `ATK_ANIM_SONICBOOM` | `ATK_ANIM_TEAR` | `gBattleAnimMove_TearfulLook` via `MOVE_TEARFUL_LOOK` |
| `Nidoqueen` | Mega Punch | `ATK_ANIM_HIT` | `ATK_ANIM_MEGA_PUNCH` | `gBattleAnimMove_MegaPunch` (`MOVE_MEGA_PUNCH`) |

Additional Phase 4 remap: Dark Machamp's `Fling` uses `MOVE_NIGHT_SLASH`
(`gBattleAnimMove_NightSlash`) because the shared `Fling` move row belongs to
other cards and its previous script did not read as the card's discard/switch
effect.

### Animation mapping audit

- **Attack animations:** the catalog does not store the original `ATK_ANIM_*`
  id per attack. `tools/generate_tcg_data.py` assigns a vanilla move by attack
  name and the move table supplies the animation. H4.4 audited the differing
  families and recorded the chosen scripts above; the repurposed rows keep
  their card-facing name/description in `src/data/moves_info.h` so the battle
  text matches the TCG attack.
- **Pokémon Powers:** `TcgPowerAnimation()` is a thematic 60-entry table using
  40 distinct general animations; it does not preserve the original per-card
  Power `anim` field (`ATK_ANIM_PKMN_POWER_*` or attack-specific ids). H4.4
  audited all 60 ids (one animation id per Power, `B_ANIM_STATS_CHANGE` only
  for Frenzy 31) and fixed the player Power animation path that was feeding the
  already-mapped animation id through `TcgPowerAnimation()` a second time.
- **Trainer cards:** `TcgTrainerRules` assigns a general `B_ANIM_*` per Trainer;
  the originals use effect-command scripts rather than one animation field.
  H4.3/H4.4 audits confirm every Trainer animation matches its effect family,
  never requests Safari or Substitute scripts, and restores sprites/palettes
  without locking (`test/tcg/tcg_trainers.c`, NR-25/NR-26/NR-31).
- **Named cards re-checked:** Exeggutor Teleport, Hitmonchan Special Punch,
  Hitmonlee High Jump Kick, Jolteon/Nidorina Double Kick, Kabutops Sharp
  Sickle, Electrode/Magneton Sonicboom, Nidoqueen Mega Punch, Pinsir Guillotine,
  Poliwhirl Doubleslap, Staryu Slap and Weepinbell Razor Leaf.

## 3. Catalog text and naming discrepancies

The base card names use 12 differences from TCG 2 source labels. Four are
symbol/format compatibility (`NidoranF`/`NidoranM`), five are abbreviation or
spacing (`Super Energy Rem.`, `Imposter Revenge`, `Imposter Prof Oak`,
`Mr. Fuji`, `Rocket Sneak Atk`, `Team Rocket!`), and three are intentional
FireRed item-name renames (`Master Receiver` for Master Ball, `Poké Receiver`
for Poké Ball). All 12 are frozen by card id in the JSON baseline and are
**preserved as documented UI names** in H4.4 because they fit the card-label
width budget and the existing FireRed item naming. They are verified by
`tcg_catalog.c` and `audit_tcg_reference_baseline.py`.

All 644 occupied attack slots and 50 Trainer descriptions were regenerated as
short standardized rules text rather than copied verbatim from the reference
descriptions. H4.4 updated the 21 Bench/switch rows, the 32 discrepancy rows,
the 6 surrogate/Jigglypuff rows and the affected Power descriptions so the
printed text matches the implemented rule; the remaining descriptions were
audited for semantic accuracy alongside the effect fixes, while keeping the
FireRed UI naming and pixel-width contracts from H3.93 (`POKéMON` convention,
no rendered `PKMN`, line budgets in `audit_tcg_card_text.py`).

## 4. Confirmed effect discrepancies resolved in Phase 4

These 32 slots are frozen in `reference_crosscheck_baseline.json` v2 with their
`resolved_effect`. Each row is one printed rule that the old generated
effect/description lost or misstated.

| Card id | Card | Move | Old effect | Printed rule / issue | H4.4 resolved effect |
|--:|:--|:--|:--|:--|:--|
| 19 | Beedrill | Twineedle | `EFFECT_TCG_MULTI_COIN_HIT` | Flip 2 coins, 30 per head; engine flipped 3. | `EFFECT_TCG_RULE_DAMAGE` |
| 23 | Arbok | Deadly Poison | `EFFECT_TCG_COIN_DAMAGE_BONUS` | Always Poisoned, +10 if already Poisoned. | `EFFECT_TCG_RULE_DAMAGE` |
| 24 | Dark Arbok | Poison Vapor | `EFFECT_TCG_BENCH_SNIPER` | Poison Active plus 10 to each opposing Benched Pokémon. | `EFFECT_TCG_RULE_POST` |
| 53 | Venomoth | Rainbow Powder | `EFFECT_TCG_INFLICT_POISON` | Heads Paralyzed, tails Poisoned. | `EFFECT_TCG_RULE_POST` |
| 54 | Venomoth | Venom Powder | `EFFECT_TCG_INFLICT_POISON` | Heads Confused and Poisoned. | `EFFECT_TCG_RULE_POST` |
| 60 | Grimer | Sticky Hands | `EFFECT_TCG_COIN_DAMAGE_BONUS` | Heads +20 damage and Paralyzed, tails base damage. | `EFFECT_TCG_RULE_DAMAGE` |
| 65 | Exeggutor | Big Eggsplosion | `EFFECT_TCG_MULTI_COIN_HIT` | Flip coins equal to attached Energy. | `EFFECT_TCG_RULE_DAMAGE` |
| 67 | Koffing | Foul Gas | `EFFECT_TCG_INFLICT_POISON` | Heads Poisoned, tails Confused. | `EFFECT_TCG_RULE_POST` |
| 71 | Dark Weezing | Mass Explosion | `EFFECT_TCG_MULTI_COIN_HIT` | Damage scales with Koffing/Weezing/Dark Weezing in play. | `EFFECT_TCG_RULE_DAMAGE` |
| 71 | Dark Weezing | Stun Gas | `EFFECT_TCG_INFLICT_POISON` | Heads Poisoned, tails Paralyzed. | `EFFECT_TCG_RULE_POST` |
| 94 | Arcanine | Flames of Rage | `EFFECT_TCG_ENERGY_BOOST` | Discard 2 Fire Energy cost and +10 per damage counter. | `EFFECT_TCG_RULE_DAMAGE` |
| 109 | Dark Flareon | Playing with Fire | `EFFECT_TCG_ENERGY_BOOST` | Heads discard 1 Fire Energy for +20, tails 30 with no discard. | `EFFECT_TCG_RULE_DAMAGE` |
| 122 | Dark Blastoise | Rocket Tackle | `EFFECT_TCG_SELF_DAMAGE_COIN` | 10 self-damage and heads prevent all damage next turn. | `EFFECT_TCG_RULE_POST` |
| 131 | Poliwhirl | Twiddle | `EFFECT_TCG_INFLICT_SLEEP` | Heads Confused, tails Asleep. | `EFFECT_TCG_RULE_POST` |
| 150 | Seadra | Water Bomb | `EFFECT_TCG_BENCH_SNIPER` | 10 per extra Water Energy up to 20 to opposing Bench. | `EFFECT_TCG_RULE_POST` |
| 159 | Magikarp | Dragon Rage | `EFFECT_HIT` | Flip 2 coins, either tails means no damage. | `EFFECT_TCG_RULE_DAMAGE` |
| 171 | Omastar | Tentacle Grip | `EFFECT_TCG_DRAW_CARD` | Flip coins equal to Water Energy, draw 2 per head. | `EFFECT_TCG_RULE_POST` |
| 212 | Zapdos | Thunderstorm | `EFFECT_TCG_SELF_DAMAGE_COIN` | Coin per opposing Benched Pokémon for 20, then 10 self per tails. | `EFFECT_TCG_RULE_POST` |
| 218 | Sandslash | Sand Veil | `EFFECT_TCG_BLIND_TARGET` | Heads prevent all damage next turn. | `EFFECT_TCG_RULE_POST` |
| 218 | Sandslash | Rolling Needle | `EFFECT_TCG_COIN_DAMAGE_BONUS` | Flip 3 coins, +10 per head, then 10 self per head. | `EFFECT_TCG_RULE_DAMAGE` |
| 237 | Machamp | Seething Anger | `EFFECT_TCG_RAGE_DAMAGE_BOOST` | Flip coins equal to damage counters, +10 per head. | `EFFECT_TCG_RULE_DAMAGE` |
| 259 | Rhydon | Mountain Breaker | `EFFECT_HIT` | Discard top 5 cards and add any Fighting Energy to hand. | `EFFECT_TCG_RULE_POST` |
| 260 | Rhydon | Ram | `EFFECT_TCG_SELF_DAMAGE_COIN` | 20 self-damage plus forced Bench switch even if Rhydon is KOed. | `EFFECT_TCG_RULE_POST` |
| 287 | Haunter | Poltergeist | `EFFECT_TCG_MULTI_COIN_HIT` | Damage scales with Trainer cards in opponent hand. | `EFFECT_TCG_RULE_DAMAGE` |
| 287 | Haunter | Bad Dreams | `EFFECT_TCG_INFLICT_SLEEP` | Heads Asleep, tails Confused. | `EFFECT_TCG_RULE_POST` |
| 290 | Gengar | Psy Horror | `EFFECT_TCG_INFLICT_SLEEP` | Heads Asleep, tails Confused. | `EFFECT_TCG_RULE_POST` |
| 303 | Mewtwo | Barrier | `EFFECT_TCG_DISCARD_USER_ENERGY` | Discard Psychic Energy to prevent all attack effects next turn. | `EFFECT_TCG_RULE_POST` |
| 308 | Team GR's Mewtwo | Dark Amplification | `EFFECT_TCG_COIN_DAMAGE_BONUS` | Flip coins equal to Dark Pokémon on Bench, +20 per head. | `EFFECT_TCG_RULE_DAMAGE` |
| 355 | Chansey | Double-edge | `EFFECT_TCG_SELF_DAMAGE_COIN` | Always does 80 damage to itself. | `EFFECT_TCG_RULE_POST` |
| 356 | Kangaskhan | Tail Drop | `EFFECT_HIT` | Flip 2 coins, either tails means no damage. | `EFFECT_TCG_RULE_DAMAGE` |
| 360 | Tauros | Kicking and Stamping | `EFFECT_TCG_COIN_DAMAGE_BONUS` | Heads +10, tails forces opponent Bench switch. | `EFFECT_TCG_RULE_DAMAGE` |
| 381 | Lugia | Aeroblast | `EFFECT_TCG_COIN_DAMAGE_BONUS` | Flip 2 coins, +20 per head. | `EFFECT_TCG_RULE_DAMAGE` |

### Implementation

- `include/tcg_attack_rules.h` and `src/tcg_attack_rules.c` hold the data-driven
  `TcgAttackRule` table: **58 entries** covering the 21 Bench/switch families,
  the 32 discrepancy slots (Poison Vapor is shared with the Bench list) and the
  6 species-surrogate/Jigglypuff slots (`Gyarados`, `Jigglypuff`, `Hoothoot`,
  `Houndoom`, `Noctowl`, `Tyranitar`).
- Damage-phase rules (`TCG_DMG_*`) compute base damage, coin counts, scaling
  counts and caps in `ApplyModifiersAfterDmgRoll()` **before** Weakness,
  PlusPower and passive modifiers. Post-phase rules (`TCG_POST_*`) run through
  `TcgAttackRules_ApplyPost()` in `TcgMove_ApplyPostAnimationEffect()`, before
  the legacy single-target Bench sniper fallback. `attackShield[]` models
  all-damage/all-effect shields (`Sand Veil`, `Rocket Tackle`, `Barrier`).
- `TcgAttackRules_CanUse()` enforces discarding preconditions (Barrier Psychic
  Energy, Flames of Rage 2 Fire Energy), wired into `TcgMove_CanUse()`.
- Legacy generic effects (`EFFECT_TCG_MULTI_COIN_HIT`, `…COIN_DAMAGE_BONUS`,
  `…ENERGY_BOOST`, `…RAGE_DAMAGE_BOOST`, `…SELF_DAMAGE_COIN`, `…DRAW_CARD`,
  `…INFLICT_*`, `…BLIND_TARGET`, `EFFECT_TCG_BENCH_SNIPER`) remain for the
  non-frozen rows that still fit those semantics; every frozen discrepancy slot
  above instead uses `EFFECT_TCG_RULE_DAMAGE` or `EFFECT_TCG_RULE_POST`.

## 5. Pokémon Powers and Trainer status fixes (H4.4)

| Area | Resolution |
|:--|:--|
| `Go Underground` + Powers | Removed the bench guard from `TcgPowerDamageSlot()`; `TcgCard_SetHp()`/attack resolution enforce Go Underground only for attack damage, so Power damage and damage-counter movement (`Curse`, `Damage Swap`, `Sneak Attack`, `Peal of Thunder`, `Strange Behavior`, etc.) reach Benched Diglett/Dugtrio. |
| Active Power status rule | Active/field Power queries fail while the owning Active is Asleep, Paralyzed or Confused; their printed Power descriptions note the restriction where relevant. |
| `Shift` (10) | Manually activatable with the existing field selector plus opponent non-Colorless fallback; stores `slotTypeOverride` (`type + 1`) used by `TcgSlotEffectiveType()` for Weakness and type checks; transfers on switch/return-to-hand. |
| `Peek` (30) | Manually activatable minimal hidden-card viewer (`TcgEffect_ShowText`): shows the top card of the deck, a random opponent hand card, or the opponent's top deck card. |
| `Trickery` (50) | Cycles the top card of the deck to the bottom instead of healing; requires at least 2 deck cards. |
| `Matter Exchange` (36) | Interactive Power picker (`TcgPower_SelectionRequired`, one stage) discards the chosen hand card then draws 1; no selection keeps the last-card discard fallback. |
| `Reel In` (39) | On-play Power with an interactive picker (up to 3 stages) that recovers the chosen Pokémon cards from the discard pile; deterministic newest-first fallback for AI/no selection. |
| `Special Delivery` (58) | Interactive picker (one stage) draws 1 card then puts the chosen hand card on top of the deck; fallback puts the last drawn card back. |
| `Peal of Thunder` (27) | Chooses a random living Pokémon other than Zapdos in play (both sides) for 30 damage. |
| `Final Beam` (20) | Scales 20 damage per attached Water Energy (capped at 255); requires at least 1 Water Energy to trigger. The flow test attaches Water Energy explicitly. |
| `Dark Wave` / `Darkness Veil` | Roll 0/10/20 bonus/reduction (deterministic 10 for AI); use field-wide Powers and effective types. |
| `Dampening Shield` / `Green Shield` | Weakness logic checks field-wide Powers and effective types (`TcgSlotEffectiveType`). |
| `Return to hand` | `TcgReturnSlotToHand()` returns the whole evolution stack with capacity checks and transfers the type override. |
| `Sleep!` / `Imakuni?` | Effects and `CanUse` preconditions check `TcgSideCanReceiveStatus()`; `TcgStatus_Set`/`TcgStatus_SetConfusion` refuse immune targets, and `Thick Skinned` respects Goop Gas/Toxic Gas. |

### Justified design exceptions

- **No runtime TCG 1 mode switch.** The catalog follows TCG 2; differing rows
  are documented in section 2 and `variant_policy`.
- **12 UI names preserved** (section 3) for FireRed width/readability.
- **`Firegiver` attaches 1 Fire Energy to Moltres** because the 20-card port
  deck model has no Energy cards to search from; this keeps the Power useful
  without inventing a hidden Energy deck.
- **`Trickery` cycles the top deck card** because Prizes are abstract points in
  this port (no Prize pile exists).
- **`Peek` is a minimal message viewer**, not a browsable card browser; the
  design brief allowed a minimal viewer.
- **Power picker for Matter Exchange / Reel In / Special Delivery** reuses the
  Trainer message-list UI (`Task_TcgPlayerPowerAnimation` state 3); if no card
  is selectable (or for AI), the deterministic fallback still resolves so the
  Power never stalls.
- **Animation surrogates:** Sonicboom -> Tearful Look script, Double Kick ->
  Low Sweep script, Sharp Sickle -> Tearful Look script via the repurposed
  Memento row, Dark Machamp Fling -> Night Slash script; Teleport and Mega
  Punch use their matching native scripts.
- **Card data patched directly in `src/data/tcg_cards.h` /
  `src/data/moves_info.h`.** `tools/generate_tcg_data.py` was intentionally
  left at HEAD in H4.4 because regenerating produced unrelated description and
  deck-name churn; the direct data edits are audited by the v2 baseline and
  catalog test.

**Post-H4.4 note (H4.5):** The limited-card behaviours above were superseded
by the original H4.5 redesigns: `Firegiver` (coin Burn + Fire Energy),
`Trickery` (top-2 Trainer filter), `Peek` (top-card Basic scout), `Matter
Exchange` (discard 1, draw 2 if Pokemon), `Special Delivery` (hand card to
deck top then draw 2), `Clairvoyance` (extra draw vs 5+ card foe hand),
`Challenge!`, `Team Rocket!`, `Pokedex` and `Pokemon Retransfer`. See
`docs/tcg.md` sections 7.1/7.3 and `docs/tcg_overhaul.md` section 104.

## 6. Conditions, targets and resolution-order checklist

- [x] Freeze the 21 Bench families from `bench_attack_allowlist.json`: resolve
      forced-switch targets, all-Bench damage, own-Bench damage and switch
      resolution order, including `B` cancel semantics for player choices.
      *Evidence: `TcgAttackRule` post kinds + `test/tcg/tcg_effects_attacks.c`
      (forced switch, multi-Bench, chosen/random Bench, own-Bench, Blizzard,
      Chain Lightning, Mass Explosion, Dark Starmie, Bone Headbutt, Zapdos).*
- [x] Resolve all 32 confirmed effect discrepancies and move variable values
      (coin counts, per-head bonuses, costs, caps, discard timing, board
      counts) out of fixed engine constants into card rule data.
      *Evidence: `src/tcg_attack_rules.c`, baseline v2
      `resolved_effect_discrepancies`, `test/tcg/tcg_catalog.c` and
      `test/tcg/tcg_effects_attacks.c`.*
- [x] Verify attack preconditions and coin order against both references:
      printed attack costs (including discard costs such as Arcanine, Mewtwo,
      Playing with Fire), status immunity, Go Underground/Aurora Veil, and
      attack-lock/shield timing.
      *Evidence: `TcgAttackRules_CanUse`, `TcgMove_CanUse`, `attackShield[]`,
      baseline H4.4 immunity tests, `tcg_powers.c` passive queries.*
- [x] Verify resolution order for combined effects: damage first versus status
      versus switch, discard, self-damage even when the opponent is KOed, Bench
      damage ignoring Weakness/Resistance, and faint/Prize handling after the
      full effect resolves.
      *Evidence: custom damage before Weakness in `ApplyModifiersAfterDmgRoll`,
      post effects in `TcgMove_ApplyPostAnimationEffect` even when the Active
      defender is KOed, Ram/KO flow test in `tcg_effects_attacks.c` and
      `tcg_flow.c`.*
- [x] Verify Power and Trainer cards whose TCG 1/TCG 2 variants differ, and
      confirm whether the port follows TCG 2 by default or exposes an explicit
      variant rule for the changed cards (MoltresLv37, MagnemiteLv15,
      MeowthLv14 and the 66 TCG 2-only names).
      *Evidence: section 2 policy, `tcg_catalog.c` TCG2 data test, baseline v2
      `variant_policy`.*
- [x] Add regression tests for every resolved discrepancy and update
      `reference_crosscheck_baseline.json` / `bench_attack_allowlist.json`
      versions deliberately; never silently delete an entry.
      *Evidence: baseline v2 (`resolved_effect_discrepancies` keeps every
      original entry with its `resolved_effect`), allowlist v2 with 0 pending,
      `tcg_effects_attacks.c`, `tcg_powers.c`, `tcg_catalog.c`, host harness.*
- [x] Keep the Phase 0 animation/layer audit list in
      `docs/tcg_phase0_baseline.md` section 5 in the Phase 4 animation review.
      *Evidence: section 2 animation audit, `tcg_catalog.c` remap test,
      `audit_tcg_trainer_animations.py`, NR-25/NR-26.*
- [x] Re-run `py -3 tools/run_tcg_tests.py` and confirm the H4.1/H4.3/H4.4
      baseline failures are gone without regressing any NR-xx guard.
      *Evidence: final H4.4 validation in `docs/tcg_overhaul.md` section 103:
      native 542 checks / 0 failures, 19/19 audits, all 8 ROM suites green.*
