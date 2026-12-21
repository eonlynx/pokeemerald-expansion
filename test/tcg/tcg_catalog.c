#include "global.h"
#include "battle.h"
#include "battle_anim_scripts.h"
#include "move.h"
#include "string_util.h"
#include "test/test.h"
#include "tcg.h"
#include "tcg_attack_rules.h"
#include "constants/battle_move_effects.h"
#include "constants/species.h"
#include "constants/tcg_cards.h"

struct CatalogBenchSlot
{
    u16 cardId;
    u8 moveSlot;
    u16 move;
    u16 effect;
};

struct CatalogDiscrepancySlot
{
    u16 cardId;
    u8 moveSlot;
    u16 move;
    u16 effect;
};

static const struct CatalogBenchSlot sBenchSlots[] = {
    { 14, 0, MOVE_WHIRLWIND, EFFECT_TCG_RULE_POST },      // Butterfree / Whirlwind
    { 22, 0, MOVE_GRASS_WHISTLE, EFFECT_TCG_RULE_POST },  // Arbok / Terror Strike
    { 24, 1, MOVE_MAGICAL_LEAF, EFFECT_TCG_RULE_POST },   // Dark Arbok / Poison Vapor
    { 53, 0, MOVE_PETAL_BLIZZARD, EFFECT_TCG_RULE_POST }, // Venomoth / Stir Up Twister
    { 100, 1, MOVE_BIDE, EFFECT_TCG_RULE_POST },          // Rapidash / Kick Away
    { 156, 0, MOVE_SPARKLING_ARIA, EFFECT_TCG_RULE_POST },// Dark Starmie / Spinning Shower
    { 173, 1, MOVE_BLIZZARD, EFFECT_TCG_RULE_POST },      // Articuno / Blizzard
    { 189, 0, MOVE_MAGNET_RISE, EFFECT_TCG_RULE_POST },   // Raichu / Gigashock
    { 190, 0, MOVE_THUNDER_FANG, EFFECT_TCG_RULE_POST },  // Dark Raichu / Surprise Thunder
    { 203, 1, MOVE_ION_DELUGE, EFFECT_TCG_RULE_POST },    // Electrode / Chain Lightning
    { 222, 1, MOVE_EARTHQUAKE, EFFECT_TCG_RULE_POST },    // Dugtrio / Earthquake
    { 223, 0, MOVE_DETECT, EFFECT_TCG_RULE_POST },        // Dugtrio / Earth Wave
    { 236, 1, MOVE_SKY_UPPERCUT, EFFECT_TCG_RULE_POST },  // Dark Machoke / Knock Back
    { 237, 1, MOVE_FLING, EFFECT_TCG_RULE_POST },         // Machamp / Fling
    { 242, 0, MOVE_HAMMER_ARM, EFFECT_TCG_RULE_POST },    // Graveler / Boulder Smash
    { 243, 1, MOVE_EARTHQUAKE, EFFECT_TCG_RULE_POST },    // Graveler / Earthquake
    { 253, 0, MOVE_STORM_THROW, EFFECT_TCG_RULE_POST },   // Dark Marowak / Bone Headbutt
    { 312, 0, MOVE_WHIRLWIND, EFFECT_TCG_RULE_POST },     // Pidgey / Whirlwind
    { 314, 0, MOVE_WHIRLWIND, EFFECT_TCG_RULE_POST },     // Pidgeotto / Whirlwind
    { 316, 1, MOVE_BELLY_DRUM, EFFECT_TCG_RULE_POST },    // Pidgeot / Gale
    { 332, 0, MOVE_FALSE_SWIPE, EFFECT_TCG_RULE_POST },   // Dark Clefable / Dark Song
};

static const struct CatalogDiscrepancySlot sDiscrepancySlots[] = {
    { 19, 0, MOVE_TWINEEDLE, EFFECT_TCG_RULE_DAMAGE },    // Beedrill / Twineedle
    { 23, 1, MOVE_BULLET_SEED, EFFECT_TCG_RULE_DAMAGE },  // Arbok / Deadly Poison
    { 24, 1, MOVE_MAGICAL_LEAF, EFFECT_TCG_RULE_POST },   // Dark Arbok / Poison Vapor
    { 53, 1, MOVE_GRASSY_TERRAIN, EFFECT_TCG_RULE_POST }, // Venomoth / Rainbow Powder
    { 54, 0, MOVE_SPIKY_SHIELD, EFFECT_TCG_RULE_POST },   // Venomoth / Venom Powder
    { 60, 1, MOVE_TROP_KICK, EFFECT_TCG_RULE_DAMAGE },    // Grimer / Sticky Hands
    { 65, 1, MOVE_MIMIC, EFFECT_TCG_RULE_DAMAGE },        // Exeggutor / Big Eggsplosion
    { 67, 0, MOVE_DRUM_BEATING, EFFECT_TCG_RULE_POST },   // Koffing / Foul Gas
    { 71, 0, MOVE_GRAV_APPLE, EFFECT_TCG_RULE_DAMAGE },   // Dark Weezing / Mass Explosion
    { 71, 1, MOVE_GRASSY_GLIDE, EFFECT_TCG_RULE_POST },   // Dark Weezing / Stun Gas
    { 94, 1, MOVE_FLARE_BLITZ, EFFECT_TCG_RULE_DAMAGE },  // Arcanine / Flames of Rage
    { 109, 1, MOVE_INFERNO, EFFECT_TCG_RULE_DAMAGE },     // Dark Flareon / Playing with Fire
    { 122, 1, MOVE_DIVE, EFFECT_TCG_RULE_POST },          // Dark Blastoise / Rocket Tackle
    { 131, 0, MOVE_WATER_SPORT, EFFECT_TCG_RULE_POST },   // Poliwhirl / Twiddle
    { 150, 0, MOVE_WATER_PLEDGE, EFFECT_TCG_RULE_POST },  // Seadra / Water Bomb
    { 159, 1, MOVE_DRAGON_RAGE, EFFECT_TCG_RULE_DAMAGE }, // Magikarp / Dragon Rage
    { 171, 0, MOVE_BOUNCY_BUBBLE, EFFECT_TCG_RULE_POST }, // Omastar / Tentacle Grip
    { 212, 0, MOVE_NUZZLE, EFFECT_TCG_RULE_POST },        // Zapdos / Thunderstorm
    { 218, 0, MOVE_JUMP_KICK, EFFECT_TCG_RULE_POST },     // Sandslash / Sand Veil
    { 218, 1, MOVE_COUNTER, EFFECT_TCG_RULE_DAMAGE },     // Sandslash / Rolling Needle
    { 237, 0, MOVE_BULK_UP, EFFECT_TCG_RULE_DAMAGE },     // Machamp / Seething Anger
    { 259, 0, MOVE_FINAL_GAMBIT, EFFECT_TCG_RULE_POST },  // Rhydon / Mountain Breaker
    { 260, 1, MOVE_SECRET_SWORD, EFFECT_TCG_RULE_POST },  // Rhydon / Ram
    { 287, 0, MOVE_POLTERGEIST, EFFECT_TCG_RULE_DAMAGE }, // Haunter / Poltergeist
    { 287, 1, MOVE_HEAL_BLOCK, EFFECT_TCG_RULE_POST },    // Haunter / Bad Dreams
    { 290, 0, MOVE_GUARD_SWAP, EFFECT_TCG_RULE_POST },    // Gengar / Psy Horror
    { 303, 1, MOVE_BARRIER, EFFECT_TCG_RULE_POST },       // Mewtwo / Barrier
    { 308, 0, MOVE_ALLY_SWITCH, EFFECT_TCG_RULE_DAMAGE }, // Team GR's Mewtwo / Dark Amplification
    { 355, 1, MOVE_DOUBLE_EDGE, EFFECT_TCG_RULE_POST },   // Chansey / Double-edge
    { 356, 1, MOVE_RAPID_SPIN, EFFECT_TCG_RULE_DAMAGE },  // Kangaskhan / Tail Drop
    { 360, 0, MOVE_HIDDEN_POWER, EFFECT_TCG_RULE_DAMAGE },// Tauros / Kicking and Stamping
    { 381, 0, MOVE_AEROBLAST, EFFECT_TCG_RULE_DAMAGE },   // Lugia / Aeroblast
};

static u16 Catalog_SlotMove(const struct TcgCardInfo *info, u8 slot)
{
    return (slot == 0) ? info->move1 : info->move2;
}

static u16 Catalog_SlotEffect(const struct TcgCardInfo *info, u8 slot)
{
    return (slot == 0) ? info->move1Effect : info->move2Effect;
}

static const u8 *Catalog_SlotName(const struct TcgCardInfo *info, u8 slot)
{
    return (slot == 0) ? info->move1Name : info->move2Name;
}

TEST("TCG catalog: 463 cards, 48 Trainers and 60 Power ids")
{
    u16 baseCards = 0, surrogates = 0, items = 0, supporters = 0, pokemonCards = 0;
    bool8 powerSeen[61] = {0};

    EXPECT_EQ(gTcgCardCount, 463);
    EXPECT_EQ(NUM_TCG_CARDS, 463);

    for (u16 cardId = 1; cardId <= gTcgCardCount; cardId++)
    {
        const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
        u8 nameLen;

        EXPECT_NE(info, NULL);
        if (info == NULL)
            continue;
        EXPECT_EQ(info->cardId, cardId);
        EXPECT_NE(info->name, NULL);
        if (info->name != NULL)
        {
            nameLen = StringLength(info->name);
            EXPECT(nameLen > 0 && nameLen <= 24);
        }
        EXPECT_NE(info->description, NULL);
        EXPECT_EQ(info->species, gTcgCards[cardId].species);

        if (cardId <= 431)
            baseCards++;
        else
            surrogates++;

        switch (info->cardType)
        {
        case CARD_TYPE_POKEMON_BASIC:
        case CARD_TYPE_POKEMON_STAGE1:
        case CARD_TYPE_POKEMON_STAGE2:
            pokemonCards++;
            // Mysterious Fossil and Clefairy Doll are Pokemon cards with no
            // species (they act as Trainer-like placeholders in play).
            if (cardId == CARD_MYSTERIOUS_FOSSIL || cardId == CARD_CLEFAIRY_DOLL)
                EXPECT_EQ(info->species, SPECIES_NONE);
            else
                EXPECT(info->species > SPECIES_NONE && info->species < SPECIES_EGG);
            EXPECT(info->maxHp > 0);
            EXPECT(info->retreatCost <= 4);
            if (info->pokemonPowerId != 0)
            {
                EXPECT(info->pokemonPowerId <= 60);
                if (info->pokemonPowerId <= 60)
                    powerSeen[info->pokemonPowerId] = TRUE;
                EXPECT_NE(info->powerName, NULL);
                EXPECT_NE(info->powerDescription, NULL);
            }
            if (info->move1 != MOVE_NONE)
            {
                EXPECT(info->move1 < MOVES_COUNT_ALL);
                EXPECT(info->move1Name != NULL);
                EXPECT(info->move1Description != NULL);
            }
            if (info->move2 != MOVE_NONE)
            {
                EXPECT(info->move2Name != NULL);
                EXPECT(info->move2Description != NULL);
            }
            break;
        case CARD_TYPE_TRAINER_ITEM:
            items++;
            EXPECT_NE(info->description, NULL);
            break;
        case CARD_TYPE_TRAINER_SUPPORTER:
            supporters++;
            break;
        default:
            EXPECT(FALSE);
            break;
        }
    }

    EXPECT_EQ(baseCards, 431);
    EXPECT_EQ(surrogates, 32);
    EXPECT_EQ(pokemonCards, 415);
    EXPECT_EQ(items, 34);
    EXPECT_EQ(supporters, 14);
    EXPECT_EQ(items + supporters, 48);

    for (u8 pid = 1; pid <= 60; pid++)
        EXPECT(powerSeen[pid]);

    // The catalog follows TCG2 source order: card 1 is Bulbasaur and the
    // species-surrogate block starts at 432 (Bellossom).
    EXPECT_EQ(StringCompare(GetTcgCardInfo(1)->name, COMPOUND_STRING("Bulbasaur")), 0);
    EXPECT_EQ(GetTcgCardInfo(CARD_BELLOSSOM)->species, SPECIES_BELLOSSOM);
    EXPECT_EQ(GetTcgCardInfo(CARD_URSARING)->species, SPECIES_URSARING);
    EXPECT_EQ(GetTcgCardInfo(463)->species, SPECIES_YANMA);

    // Surrogates reuse donor moves/effects and remain playable.
    for (u16 cardId = 432; cardId <= 463; cardId++)
    {
        const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
        EXPECT(info->move1 != MOVE_NONE);
        EXPECT(info->maxHp > 0);
        EXPECT(info->species != SPECIES_NONE);
    }
}

TEST("TCG catalog: TCG2 data differences for Moltres, Magnemite and Meowth")
{
    const struct TcgCardInfo *moltres37 = GetTcgCardInfo(CARD_MOLTRES_LV37);
    const struct TcgCardInfo *moltres40 = GetTcgCardInfo(CARD_MOLTRES_LV40);
    const struct TcgCardInfo *magnemite = GetTcgCardInfo(CARD_MAGNEMITE_LV15);
    const struct TcgCardInfo *meowth = GetTcgCardInfo(CARD_MEOWTH_LV14);

    // Moltres Lv37: TCG2 has 80 HP, 1 retreat, Dry Up + Fire Wing and no Power.
    EXPECT_EQ(moltres37->maxHp, 80);
    EXPECT_EQ(moltres37->retreatCost, 1);
    EXPECT_EQ(moltres37->pokemonPowerId, 0);
    EXPECT_EQ(moltres37->powerName, NULL);
    EXPECT_EQ(StringCompare(moltres37->move1Name, COMPOUND_STRING("Dry Up")), 0);
    EXPECT_EQ(moltres37->move1Effect, EFFECT_TCG_SHIELD_NEXT_TURN);
    EXPECT_EQ(StringCompare(moltres37->move2Name, COMPOUND_STRING("Fire Wing")), 0);
    EXPECT_EQ(moltres37->move2Effect, EFFECT_HIT);
    EXPECT_EQ(moltres37->move2Damage, 50);

    // Moltres Lv40 keeps the TCG1-style Firegiver / Dive Bomb layout.
    EXPECT_EQ(moltres40->maxHp, 100);
    EXPECT_EQ(moltres40->retreatCost, 2);
    EXPECT_EQ(moltres40->pokemonPowerId, 16);
    EXPECT_EQ(StringCompare(moltres40->powerName, COMPOUND_STRING("Firegiver")), 0);
    EXPECT_EQ(StringCompare(moltres40->move1Name, COMPOUND_STRING("Dive Bomb")), 0);

    // Magnemite Lv15: TCG2 swaps Tackle/Magnetic Storm for Magnet/Superconductivity.
    EXPECT_EQ(magnemite->pokemonPowerId, 26);
    EXPECT_EQ(StringCompare(magnemite->powerName, COMPOUND_STRING("Magnet")), 0);
    EXPECT_EQ(StringCompare(magnemite->move1Name, COMPOUND_STRING("Superconductivity")), 0);
    EXPECT_EQ(magnemite->move1Effect, EFFECT_TCG_BENCH_SNIPER);
    EXPECT_EQ(magnemite->move2, MOVE_NONE);

    // Meowth Lv14: TCG2 has Scratch 10 + Clear Profit instead of Cat Punch.
    EXPECT_EQ(meowth->pokemonPowerId, 0);
    EXPECT_EQ(StringCompare(meowth->move1Name, COMPOUND_STRING("Scratch")), 0);
    EXPECT_EQ(meowth->move1Effect, EFFECT_HIT);
    EXPECT_EQ(meowth->move1Damage, 10);
    EXPECT_EQ(StringCompare(meowth->move2Name, COMPOUND_STRING("Clear Profit")), 0);
    EXPECT_EQ(meowth->move2Effect, EFFECT_TCG_DRAW_CARD);
}

TEST("TCG catalog: all 21 Bench/switch attacks use rule effects and table entries")
{
    EXPECT_EQ(ARRAY_COUNT(sBenchSlots), 21);

    for (u32 i = 0; i < ARRAY_COUNT(sBenchSlots); i++)
    {
        const struct CatalogBenchSlot *entry = &sBenchSlots[i];
        const struct TcgCardInfo *info = GetTcgCardInfo(entry->cardId);
        const struct TcgAttackRule *rule = TcgAttackRules_Get(entry->cardId, entry->moveSlot);

        EXPECT_NE(info, NULL);
        EXPECT_NE(rule, NULL);
        EXPECT_EQ(Catalog_SlotEffect(info, entry->moveSlot), entry->effect);
        EXPECT_EQ(Catalog_SlotMove(info, entry->moveSlot), entry->move);
        EXPECT_NE(Catalog_SlotName(info, entry->moveSlot), NULL);
        if (rule != NULL)
        {
            EXPECT(rule->postKind != TCG_POST_NONE || rule->damageKind != TCG_DMG_NONE);
            EXPECT_EQ(rule->moveSlot, entry->moveSlot);
        }
    }

    // No frozen Bench/switch slot still points at the single-target sniper.
    for (u32 i = 0; i < ARRAY_COUNT(sBenchSlots); i++)
    {
        const struct TcgCardInfo *info = GetTcgCardInfo(sBenchSlots[i].cardId);
        EXPECT_NE(Catalog_SlotEffect(info, sBenchSlots[i].moveSlot), EFFECT_TCG_BENCH_SNIPER);
    }
}

TEST("TCG catalog: all 32 resolved discrepancies match baseline v2 and table entries")
{
    EXPECT_EQ(ARRAY_COUNT(sDiscrepancySlots), 32);

    for (u32 i = 0; i < ARRAY_COUNT(sDiscrepancySlots); i++)
    {
        const struct CatalogDiscrepancySlot *entry = &sDiscrepancySlots[i];
        const struct TcgCardInfo *info = GetTcgCardInfo(entry->cardId);
        const struct TcgAttackRule *rule = TcgAttackRules_Get(entry->cardId, entry->moveSlot);

        EXPECT_NE(info, NULL);
        EXPECT_NE(rule, NULL);
        EXPECT_EQ(Catalog_SlotEffect(info, entry->moveSlot), entry->effect);
        EXPECT_EQ(Catalog_SlotMove(info, entry->moveSlot), entry->move);
        if (rule != NULL)
        {
            if (entry->effect == EFFECT_TCG_RULE_DAMAGE)
                EXPECT(rule->damageKind != TCG_DMG_NONE);
            else
                EXPECT(rule->postKind != TCG_POST_NONE);
        }
    }

    // Species surrogates inherit the Phase 4 rule rows from their donors.
    EXPECT_EQ(GetTcgCardInfo(CARD_GYARADOS)->move1Effect, EFFECT_TCG_RULE_DAMAGE);
    EXPECT_NE(TcgAttackRules_Get(CARD_GYARADOS, 0), NULL);
    EXPECT_EQ(GetTcgCardInfo(CARD_JIGGLYPUFF_LV12)->move2Effect, EFFECT_TCG_RULE_POST);
    EXPECT_NE(TcgAttackRules_Get(CARD_JIGGLYPUFF_LV12, 1), NULL);
    EXPECT_EQ(GetTcgCardInfo(CARD_HOOTHOOT)->move1Effect, EFFECT_TCG_RULE_POST);
    EXPECT_NE(TcgAttackRules_Get(CARD_HOOTHOOT, 0), NULL);
    EXPECT_EQ(GetTcgCardInfo(CARD_HOUNDOOM)->move2Effect, EFFECT_TCG_RULE_DAMAGE);
    EXPECT_NE(TcgAttackRules_Get(CARD_HOUNDOOM, 1), NULL);
    EXPECT_EQ(GetTcgCardInfo(CARD_NOCTOWL)->move2Effect, EFFECT_TCG_RULE_POST);
    EXPECT_NE(TcgAttackRules_Get(CARD_NOCTOWL, 1), NULL);
    EXPECT_EQ(GetTcgCardInfo(CARD_TYRANITAR)->move1Effect, EFFECT_TCG_RULE_POST);
    EXPECT_NE(TcgAttackRules_Get(CARD_TYRANITAR, 0), NULL);
}

TEST("TCG catalog: effect slot counts match baseline v2")
{
    u16 counts[NUM_BATTLE_MOVE_EFFECTS] = {0};
    u16 total = 0;

    for (u16 cardId = 1; cardId <= 431; cardId++)
    {
        const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
        for (u8 slot = 0; slot < 2; slot++)
        {
            if (Catalog_SlotName(info, slot) == NULL)
                continue;
            EXPECT(Catalog_SlotEffect(info, slot) < ARRAY_COUNT(counts));
            if (Catalog_SlotEffect(info, slot) < ARRAY_COUNT(counts))
                counts[Catalog_SlotEffect(info, slot)]++;
            total++;
        }
    }

    EXPECT_EQ(total, 644);
    EXPECT_EQ(counts[EFFECT_HIT], 153);
    EXPECT_EQ(counts[EFFECT_TCG_BENCH_SNIPER], 30);
    EXPECT_EQ(counts[EFFECT_TCG_RULE_DAMAGE], 16);
    EXPECT_EQ(counts[EFFECT_TCG_RULE_POST], 38);
    EXPECT_EQ(counts[EFFECT_TCG_MULTI_COIN_HIT], 43);
    EXPECT_EQ(counts[EFFECT_TCG_COIN_DAMAGE_BONUS], 50);
    EXPECT_EQ(counts[EFFECT_TCG_SHIELD_NEXT_TURN], 80);
    EXPECT_EQ(counts[EFFECT_TCG_INFLICT_POISON], 31);
    EXPECT_EQ(counts[EFFECT_TCG_INFLICT_PARALYSIS], 52);
    EXPECT_EQ(counts[EFFECT_TCG_INFLICT_CONFUSION], 21);
    EXPECT_EQ(counts[EFFECT_TCG_INFLICT_SLEEP], 19);
    EXPECT_EQ(counts[EFFECT_TCG_HEAL_USER], 19);
    EXPECT_EQ(counts[EFFECT_TCG_DRAW_CARD], 18);
    EXPECT_EQ(counts[EFFECT_TCG_ENERGY_BOOST], 19);
    EXPECT_EQ(counts[EFFECT_TCG_RAGE_DAMAGE_BOOST], 7);
    EXPECT_EQ(counts[EFFECT_TCG_BLIND_TARGET], 5);
    // Every rule slot has a matching table entry.
    EXPECT_EQ(counts[EFFECT_TCG_RULE_DAMAGE] + counts[EFFECT_TCG_RULE_POST], 54);
    EXPECT(TcgAttackRules_Count() >= 54);
}

TEST("TCG catalog: animation remaps for Sonicboom, Double Kick, Sharp Sickle and Fling")
{
    const struct MoveInfo *move;

    // Sonicboom uses the Tearful Look script (TCG2 ATK_ANIM_TEAR).
    move = &gMovesInfo[MOVE_TEARFUL_LOOK];
    EXPECT(move->battleAnimScript == gBattleAnimMove_TearfulLook);
    EXPECT_EQ(StringCompare(move->name, COMPOUND_STRING("Sonicboom")), 0);
    EXPECT_EQ(GetTcgCardInfo(CARD_MAGNETON_LV35)->move1, MOVE_TEARFUL_LOOK);
    EXPECT_EQ(GetTcgCardInfo(CARD_DARK_MAGNETON)->move1, MOVE_TEARFUL_LOOK);
    EXPECT_EQ(GetTcgCardInfo(CARD_ELECTRODE_LV35)->move1, MOVE_TEARFUL_LOOK);

    // Double Kick uses the Low Sweep script (TCG2 ATK_ANIM_LEG_SWEEP).
    move = &gMovesInfo[MOVE_THUNDEROUS_KICK];
    EXPECT(move->battleAnimScript == gBattleAnimMove_LowSweep);
    EXPECT_EQ(StringCompare(move->name, COMPOUND_STRING("Double Kick")), 0);
    EXPECT_EQ((u32)move->effect, EFFECT_TCG_MULTI_COIN_HIT);
    EXPECT_EQ(GetTcgCardInfo(CARD_NIDORINA_LV24)->move2, MOVE_THUNDEROUS_KICK);
    EXPECT_EQ(GetTcgCardInfo(CARD_NIDORINO_LV25)->move1, MOVE_THUNDEROUS_KICK);
    EXPECT_EQ(GetTcgCardInfo(CARD_JOLTEON_LV24)->move1, MOVE_THUNDEROUS_KICK);
    EXPECT_EQ(GetTcgCardInfo(CARD_HITMONLEE_LV23)->move1, MOVE_THUNDEROUS_KICK);

    // Sharp Sickle uses the Tearful Look script as well (TCG2 ATK_ANIM_TEAR).
    move = &gMovesInfo[MOVE_MEMENTO];
    EXPECT(move->battleAnimScript == gBattleAnimMove_TearfulLook);
    EXPECT_EQ(StringCompare(move->name, COMPOUND_STRING("Sharp Sickle")), 0);
    EXPECT_EQ(GetTcgCardInfo(CARD_KABUTOPS)->move1, MOVE_MEMENTO);

    // Dark Machamp's Fling uses the Night Slash script.
    move = &gMovesInfo[MOVE_NIGHT_SLASH];
    EXPECT_EQ(StringCompare(move->name, COMPOUND_STRING("Fling")), 0);
    EXPECT_EQ(GetTcgCardInfo(CARD_DARK_MACHAMP)->move2, MOVE_NIGHT_SLASH);

    // Teleport and Mega Punch keep their matching vanilla animation scripts.
    EXPECT(gMovesInfo[MOVE_TELEPORT].battleAnimScript == gBattleAnimMove_Teleport);
    EXPECT(gMovesInfo[MOVE_MEGA_PUNCH].battleAnimScript == gBattleAnimMove_MegaPunch);
    EXPECT_EQ(GetTcgCardInfo(CARD_EXEGGUTOR)->move1, MOVE_TELEPORT);
    EXPECT_EQ(GetTcgCardInfo(CARD_NIDOQUEEN)->move2, MOVE_MEGA_PUNCH);
    EXPECT_EQ(GetTcgCardInfo(CARD_DARK_MACHAMP)->move1, MOVE_MEGA_PUNCH);
}
