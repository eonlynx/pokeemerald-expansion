# TCG Overhaul Phase 4 Checklist (H4.4 Reference Baseline)

This checklist records the Phase 0 cross-check against both reference
decompilations, `poketcg` (TCG 1) and `poketcg2-en` (TCG 2). The mechanical
inventory is versioned in `test/tcg/reference_crosscheck_baseline.json`
(version 1, frozen by H4.0); `tools/audit_tcg_reference_baseline.py` verifies
that the catalog and both references still match the frozen baseline. Phase 4
must resolve each item or explicitly document a chosen variant, then bump the
baseline version in the same change.

## 1. Reference coverage

| Reference | Raw card blocks | Non-Energy cards | Unique card names |
|:--|--:|--:|--:|
| `poketcg` (TCG 1) | 228 | 221 | 186 |
| `poketcg2-en` (TCG 2) | 445 | 434 | 251 |

- The catalog has **431 base cards** in TCG 2 source order plus **32 species
  surrogate cards** for FireRed trainer parties (total **463**). Surrogates are
  generated from donor cards and are not part of either original set.
- The 21 pending Bench attacks are frozen separately in
  `test/tcg/bench_attack_allowlist.json` version 1.
- TCG 1 has one spelling-only name difference (`Ninetails` vs TCG 2
  `Ninetales`). TCG 2 adds 66 unique names: Dark/Team Rocket-era Pokémon, later
  Trainers (`Bill's PC`, `Bill's Teleporter`, `Challenge`, `Computer Error`,
  `Digger`, `Fossil Excavation`, `Goop Gas Attack`, `Here Comes Team Rocket!`,
  `Imposter Oak's Revenge`, `Master Ball`, `Max Revive`, `Moon Stone`, `Nightly
  Garbage Run`, `Pokémon Retransfer`, `Rocket's Sneak Attack`, `Sleep!`, `Super
  Scoop Up`, `The Boss's Way`, `The Rocket's Trap`), and promo cards
  (`Cool Porygon`, `Hungry Snorlax`, `Lugia`, `Marill`, `Team GR's Mewtwo`,
  `Togepi`). The exact list is in the JSON baseline.
- **Variant policy to confirm in Phase 4:** the catalog follows TCG 2 by
  default. Every TCG 1-only behavior or differing exact-label card below needs
  either a TCG 2-aligned rule (documented) or an explicit TCG 1/mode selector;
  it must not be an accidental generator choice.

## 2. TCG 1 vs TCG 2 data and animation differences

Exact-label differences found by the cross-check:

| Card label | Field | TCG 1 | TCG 2 |
|:--|:--|:--|:--|
| `MoltresLv37` | HP | 100 | 80 |
| `MoltresLv37` | Retreat cost | 2 | 1 |
| `MoltresLv37` | Attacks | Dive Bomb | Dry Up, Fire Wing |
| `MoltresLv37` | Pokémon Power | present | absent |
| `MagnemiteLv15` | Attacks | Tackle, Magnetic Storm | Superconductivity |
| `MagnemiteLv15` | Pokémon Power | absent | present |
| `MeowthLv14` | Attacks | Cat Punch | Scratch, Clear Profit |

Same-label attack animation differences:

| Card | Move | TCG 1 animation | TCG 2 animation |
|:--|:--|:--|:--|
| `ElectrodeLv35` | Sonicboom | `ATK_ANIM_SONICBOOM` | `ATK_ANIM_TEAR` |
| `Exeggutor` | Teleport | `ATK_ANIM_GLOW_EFFECT` | `ATK_ANIM_TELEPORT` |
| `JolteonLv24` | Double Kick | `ATK_ANIM_HIT` | `ATK_ANIM_LEG_SWEEP` |
| `Kabutops` | Sharp Sickle | `ATK_ANIM_SONICBOOM` | `ATK_ANIM_TEAR` |
| `MagnetonLv35` | Sonicboom | `ATK_ANIM_SONICBOOM` | `ATK_ANIM_TEAR` |
| `Nidoqueen` | Mega Punch | `ATK_ANIM_HIT` | `ATK_ANIM_MEGA_PUNCH` |

### Animation mapping audit

- **Attack animations:** the catalog does not store the original `ATK_ANIM_*`
  id per attack. `tools/generate_tcg_data.py` assigns a vanilla move by attack
  name and the move table supplies the animation. Phase 4 must audit each move
  family against both references and confirm that every chosen script has the
  intended visual language and is in `TcgAnim_ChangesBackground()` when it
  loads a background.
- **Pokémon Powers:** `TcgPowerAnimation()` is a thematic 60-entry table using
  40 distinct general animations; it does not preserve the original per-card
  Power `anim` field (`ATK_ANIM_PKMN_POWER_*` or attack-specific ids). Audit all
  60 ids, especially the seven H3.93 corrected behaviour Powers.
- **Trainer cards:** `TcgTrainerRules` assigns a general `B_ANIM_*` per Trainer;
  the originals use effect-command scripts rather than one animation field.
  Phase 4 must confirm every Trainer animation matches its effect family
  (including both TCG 1 and TCG 2 Trainer effects), never requests Safari or
  Substitute scripts, and restores sprites/palettes without locking.
- **Named cards to re-check while fixing animations:** Exeggutor Teleport,
  Hitmonchan Special Punch, Hitmonlee High Jump Kick, Jolteon/Nidorina Double
  Kick, Kabutops Sharp Sickle, Electrode/Magneton Sonicboom, Nidoqueen Mega
  Punch, Pinsir Guillotine, Poliwhirl Doubleslap, Staryu Slap and Weepinbell
  Razor Leaf (the matched-name/reprint audit also reports animation changes in
  these families).

## 3. Catalog text and naming discrepancies

The base card names use 12 differences from TCG 2 source labels. Four are
symbol/format compatibility (`NidoranF`/`NidoranM`), five are abbreviation or
spacing (`Super Energy Rem.`, `Imposter Revenge`, `Imposter Prof Oak`,
`Mr. Fuji`, `Rocket Sneak Atk`, `Team Rocket!`), and three are intentional
FireRed item-name renames (`Master Receiver` for Master Ball, `Poké Receiver`
for Poké Ball). All 12 are frozen by card id in the JSON baseline; Phase 4
must either preserve these as documented UI names or restore the printed card
names if the UI permits.

All 644 occupied attack slots and 50 Trainer descriptions were regenerated as
short standardized rules text rather than copied verbatim from the reference
descriptions. Phase 4 must audit the generated descriptions for semantic
accuracy alongside the effect fixes (in particular any description that says
"flip a coin" or "deals +N" where the actual rule differs), while keeping the
FireRed UI naming and pixel-width contracts from H3.93 (`POKéMON` convention,
no rendered `PKMN`, line budgets).

## 4. Confirmed effect discrepancies to resolve in Phase 4

These 32 slots are frozen in `reference_crosscheck_baseline.json`. Each table
row is one printed rule that the current generated effect/description loses or
misstates.

| Card id | Card | Move | Current effect | Printed rule / issue |
|--:|:--|:--|:--|:--|
| 19 | Beedrill | Twineedle | `EFFECT_TCG_MULTI_COIN_HIT` | Flip 2 coins, 30 per head; engine flips 3. |
| 23 | Arbok | Deadly Poison | `EFFECT_TCG_COIN_DAMAGE_BONUS` | Always Poisoned, +10 if already Poisoned; generated as coin bonus. |
| 24 | Dark Arbok | Poison Vapor | `EFFECT_TCG_BENCH_SNIPER` | Poison Active plus 10 to each opposing Benched Pokémon; single target only. |
| 53 | Venomoth | Rainbow Powder | `EFFECT_TCG_INFLICT_POISON` | Heads Paralyzed, tails Poisoned; only Poison generated. |
| 54 | Venomoth | Venom Powder | `EFFECT_TCG_INFLICT_POISON` | Heads Confused and Poisoned; only Poison generated. |
| 60 | Grimer | Sticky Hands | `EFFECT_TCG_COIN_DAMAGE_BONUS` | Heads +20 damage and Paralyzed, tails base damage; bonus only. |
| 65 | Exeggutor | Big Eggsplosion | `EFFECT_TCG_MULTI_COIN_HIT` | Flip coins equal to attached Energy; engine flips 3. |
| 67 | Koffing | Foul Gas | `EFFECT_TCG_INFLICT_POISON` | Heads Poisoned, tails Confused; only Poison generated. |
| 71 | Dark Weezing | Mass Explosion | `EFFECT_TCG_MULTI_COIN_HIT` | Damage scales with Koffing/Weezing/Dark Weezing in play, not coins. |
| 71 | Dark Weezing | Stun Gas | `EFFECT_TCG_INFLICT_POISON` | Heads Poisoned, tails Paralyzed; only Poison generated. |
| 94 | Arcanine | Flames of Rage | `EFFECT_TCG_ENERGY_BOOST` | Discard 2 Fire Energy cost and +10 per damage counter; engine scales with attached Energy. |
| 109 | Dark Flareon | Playing with Fire | `EFFECT_TCG_ENERGY_BOOST` | Heads discard 1 Fire Energy for +20, tails 30 with no discard; engine scales with Energy. |
| 122 | Dark Blastoise | Rocket Tackle | `EFFECT_TCG_SELF_DAMAGE_COIN` | 10 self-damage and heads prevent all damage next turn; recoil only. |
| 131 | Poliwhirl | Twiddle | `EFFECT_TCG_INFLICT_SLEEP` | Heads Confused, tails Asleep; only Asleep generated. |
| 150 | Seadra | Water Bomb | `EFFECT_TCG_BENCH_SNIPER` | 10 per extra Water Energy up to 20 to opposing Bench; flat single-target 10. |
| 159 | Magikarp | Dragon Rage | `EFFECT_HIT` | Flip 2 coins, either tails means no damage; unconditional damage generated. |
| 171 | Omastar | Tentacle Grip | `EFFECT_TCG_DRAW_CARD` | Flip coins equal to Water Energy, draw 2 per head; fixed draw used. |
| 212 | Zapdos | Thunderstorm | `EFFECT_TCG_SELF_DAMAGE_COIN` | Coin per opposing Benched Pokémon for 20, then 10 self per tails; generic recoil only. |
| 218 | Sandslash | Sand Veil | `EFFECT_TCG_BLIND_TARGET` | Heads prevent all damage next turn; generated as attack-lock blind. |
| 218 | Sandslash | Rolling Needle | `EFFECT_TCG_COIN_DAMAGE_BONUS` | Flip 3 coins, +10 per head, then 10 self per head; fixed +20 only. |
| 237 | Machamp | Seething Anger | `EFFECT_TCG_RAGE_DAMAGE_BOOST` | Flip coins equal to damage counters, +10 per head; deterministic scaling. |
| 259 | Rhydon | Mountain Breaker | `EFFECT_HIT` | Discard top 5 cards and add any Fighting Energy to hand; plain damage generated. |
| 260 | Rhydon | Ram | `EFFECT_TCG_SELF_DAMAGE_COIN` | 20 self-damage plus forced Bench switch even if Rhydon is KOed; switch missing. |
| 287 | Haunter | Poltergeist | `EFFECT_TCG_MULTI_COIN_HIT` | Damage scales with Trainer cards in opponent hand; generated as coin attack. |
| 287 | Haunter | Bad Dreams | `EFFECT_TCG_INFLICT_SLEEP` | Heads Asleep, tails Confused; only Asleep generated. |
| 290 | Gengar | Psy Horror | `EFFECT_TCG_INFLICT_SLEEP` | Heads Asleep, tails Confused; only Asleep generated. |
| 303 | Mewtwo | Barrier | `EFFECT_TCG_DISCARD_USER_ENERGY` | Discard Psychic Energy to prevent all attack effects next turn; protection missing. |
| 308 | Team GR's Mewtwo | Dark Amplification | `EFFECT_TCG_COIN_DAMAGE_BONUS` | Flip coins equal to Dark Pokémon on Bench, +20 per head; fixed +20 on one coin. |
| 355 | Chansey | Double-edge | `EFFECT_TCG_SELF_DAMAGE_COIN` | Always does 80 damage to itself; engine applies 20 recoil on tails. |
| 356 | Kangaskhan | Tail Drop | `EFFECT_HIT` | Flip 2 coins, either tails means no damage; unconditional damage generated. |
| 360 | Tauros | Kicking and Stamping | `EFFECT_TCG_COIN_DAMAGE_BONUS` | Heads +10, tails forces opponent Bench switch; fixed +20 and no switch. |
| 381 | Lugia | Aeroblast | `EFFECT_TCG_COIN_DAMAGE_BONUS` | Flip 2 coins, +20 per head; fixed +20 on one coin. |

### Systemic effect-model limits

The engine currently fixes several generic effect values. Phase 4 should
replace the heuristic mapping with rule data that carries the printed values
and resolution order for each attack:

- `EFFECT_TCG_MULTI_COIN_HIT`: always 3 coins and 20 per head. Printed rules
  vary by 2/3 coins, Energy count, damage counters, or board count, and by the
  per-head bonus (for example Beedrill, Exeggutor, Machamp, Sandslash, Haunter,
  Dark Weezing and Lugia).
- `EFFECT_TCG_COIN_DAMAGE_BONUS`: fixed +20 on heads; printed bonuses and
  tails penalties vary (Arbok, Grimer, Dark Flareon, Tauros, Lugia).
- `EFFECT_TCG_ENERGY_BOOST`: +10 per attached Energy including cost payment;
  printed rules can exclude cost, cap damage, or use damage counters instead
  (Arcanine, Dark Flareon, Mewtwo, Seadra, Dark Blastoise).
- `EFFECT_TCG_RAGE_DAMAGE_BOOST`: deterministic damage-counter scaling, while
  some cards flip a coin per damage counter (Machamp).
- `EFFECT_TCG_SELF_DAMAGE_COIN`: fixed recoil on tails; printed recoil
  amounts, unconditional self-damage and shield riders vary (Dark Blastoise,
  Rhydon, Zapdos, Chansey).
- `EFFECT_TCG_DRAW_CARD`: fixed draw count despite printed coin/Energy scaling
  (Omastar).
- `EFFECT_TCG_INFLICT_*`: one fixed status; dual-status or choice-of-status
  attacks are collapsed to one branch (Venomoth, Koffing, Dark Weezing,
  Poliwhirl, Haunter, Gengar).
- `EFFECT_TCG_BLIND_TARGET`: attack-lock effect used for cards that print a
  damage shield (Sandslash Sand Veil). Any further description/flag mismatch
  found while implementing the 32 rows belongs in this baseline.

## 5. Conditions, targets and resolution-order checklist

- [ ] Freeze the 21 Bench families from `bench_attack_allowlist.json`: resolve
      forced-switch targets, all-Bench damage, own-Bench damage and switch
      resolution order, including `B` cancel semantics for player choices.
- [ ] Resolve all 32 confirmed effect discrepancies and move variable values
      (coin counts, per-head bonuses, costs, caps, discard timing, board
      counts) out of fixed engine constants into card rule data.
- [ ] Verify attack preconditions and coin order against both references:
      printed attack costs (including discard costs such as Arcanine, Mewtwo,
      Playing with Fire), status immunity, Go Underground/Aurora Veil, and
      attack-lock/shield timing.
- [ ] Verify resolution order for combined effects: damage first versus status
      versus switch, discard, self-damage even when the opponent is KOed, Bench
      damage ignoring Weakness/Resistance, and faint/Prize handling after the
      full effect resolves.
- [ ] Verify Power and Trainer cards whose TCG 1/TCG 2 variants differ, and
      confirm whether the port follows TCG 2 by default or exposes an explicit
      variant rule for the changed cards (MoltresLv37, MagnemiteLv15,
      MeowthLv14 and the 66 TCG 2-only names).
- [ ] Add regression tests for every resolved discrepancy and update
      `reference_crosscheck_baseline.json` / `bench_attack_allowlist.json`
      versions deliberately; never silently delete an entry.
- [ ] Keep the Phase 0 animation/layer audit list in
      `docs/tcg_phase0_baseline.md` section 5 in the Phase 4 animation review.
- [ ] Re-run `py -3 tools/run_tcg_tests.py` and confirm the H4.1/H4.3/H4.4
      baseline failures are gone without regressing any NR-xx guard.
