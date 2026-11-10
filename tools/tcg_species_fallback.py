#!/usr/bin/env python3
"""Johto/Hoenn species used by FRLG trainers that have no TCG GB2 card.

Every entry maps a post-game species to a Kanto card species with the same
stage and a similar type/theme.  The data generator uses the mapping to create
a permanent surrogate card whose species/name is the post-game species and
whose HP/attacks are copied from the Kanto card.  The trainer deck generator
uses the same table to score thematic decks and to replace Kanto cards with
their post-game surrogates when the evolution structure allows it.
"""

# stage is BASIC / STAGE1 / STAGE2; pre is the real pre-evolution species.
FALLBACK = {
    "SPECIES_HOUNDOUR":   {"base": "SPECIES_GROWLITHE", "stage": "BASIC",  "pre": "SPECIES_NONE",        "name": "Houndour"},
    "SPECIES_HOUNDOOM":   {"base": "SPECIES_ARCANINE",  "stage": "STAGE1", "pre": "SPECIES_HOUNDOUR",    "name": "Houndoom"},
    "SPECIES_NATU":       {"base": "SPECIES_ABRA",      "stage": "BASIC",  "pre": "SPECIES_NONE",        "name": "Natu"},
    "SPECIES_XATU":       {"base": "SPECIES_KADABRA",   "stage": "STAGE1", "pre": "SPECIES_NATU",        "name": "Xatu"},
    "SPECIES_HOPPIP":     {"base": "SPECIES_ODDISH",    "stage": "BASIC",  "pre": "SPECIES_NONE",        "name": "Hoppip"},
    "SPECIES_SKIPLOOM":   {"base": "SPECIES_GLOOM",     "stage": "STAGE1", "pre": "SPECIES_HOPPIP",      "name": "Skiploom"},
    "SPECIES_BELLOSSOM":  {"base": "SPECIES_VILEPLUME", "stage": "STAGE2", "pre": "SPECIES_GLOOM",       "name": "Bellossom"},
    "SPECIES_SMEARGLE":   {"base": "SPECIES_MEOWTH",    "stage": "BASIC",  "pre": "SPECIES_NONE",        "name": "Smeargle"},
    "SPECIES_MAREEP":     {"base": "SPECIES_PIKACHU",   "stage": "BASIC",  "pre": "SPECIES_NONE",        "name": "Mareep"},
    "SPECIES_FLAAFFY":    {"base": "SPECIES_RAICHU",    "stage": "STAGE1", "pre": "SPECIES_MAREEP",      "name": "Flaaffy"},
    "SPECIES_HOOTHOOT":   {"base": "SPECIES_PIDGEY",    "stage": "BASIC",  "pre": "SPECIES_NONE",        "name": "Hoothoot"},
    "SPECIES_NOCTOWL":    {"base": "SPECIES_PIDGEOT",   "stage": "STAGE1", "pre": "SPECIES_HOOTHOOT",    "name": "Noctowl"},
    "SPECIES_QWILFISH":   {"base": "SPECIES_TENTACOOL", "stage": "BASIC",  "pre": "SPECIES_NONE",        "name": "Qwilfish"},
    "SPECIES_SUNKERN":    {"base": "SPECIES_BELLSPROUT","stage": "BASIC",  "pre": "SPECIES_NONE",        "name": "Sunkern"},
    "SPECIES_SUNFLORA":   {"base": "SPECIES_WEEPINBELL","stage": "STAGE1", "pre": "SPECIES_SUNKERN",     "name": "Sunflora"},
    "SPECIES_CHINCHOU":   {"base": "SPECIES_MAGNEMITE", "stage": "BASIC",  "pre": "SPECIES_NONE",        "name": "Chinchou"},
    "SPECIES_LANTURN":    {"base": "SPECIES_MAGNETON",  "stage": "STAGE1", "pre": "SPECIES_CHINCHOU",    "name": "Lanturn"},
    "SPECIES_SUDOWOODO":  {"base": "SPECIES_GEODUDE",   "stage": "BASIC",  "pre": "SPECIES_NONE",        "name": "Sudowoodo"},
    "SPECIES_GIRAFARIG":  {"base": "SPECIES_DROWZEE",   "stage": "BASIC",  "pre": "SPECIES_NONE",        "name": "Girafarig"},
    "SPECIES_PINECO":     {"base": "SPECIES_METAPOD",   "stage": "BASIC",  "pre": "SPECIES_NONE",        "name": "Pineco"},
    "SPECIES_HITMONTOP":  {"base": "SPECIES_HITMONCHAN","stage": "STAGE1", "pre": "SPECIES_TYROGUE",     "name": "Hitmontop"},
    "SPECIES_URSARING":   {"base": "SPECIES_SNORLAX",   "stage": "STAGE1", "pre": "SPECIES_TEDDIURSA",   "name": "Ursaring"},
    "SPECIES_MILTANK":    {"base": "SPECIES_TAUROS",    "stage": "BASIC",  "pre": "SPECIES_NONE",        "name": "Miltank"},
    "SPECIES_HERACROSS":  {"base": "SPECIES_PINSIR",    "stage": "BASIC",  "pre": "SPECIES_NONE",        "name": "Heracross"},
    "SPECIES_YANMA":      {"base": "SPECIES_SCYTHER",   "stage": "BASIC",  "pre": "SPECIES_NONE",        "name": "Yanma"},
    "SPECIES_SNUBBULL":   {"base": "SPECIES_CLEFAIRY",  "stage": "BASIC",  "pre": "SPECIES_NONE",        "name": "Snubbull"},
    "SPECIES_PILOSWINE":  {"base": "SPECIES_DEWGONG",   "stage": "STAGE1", "pre": "SPECIES_SWINUB",      "name": "Piloswine"},
    "SPECIES_STEELIX":    {"base": "SPECIES_ONIX",      "stage": "STAGE1", "pre": "SPECIES_ONIX",        "name": "Steelix"},
    "SPECIES_CROBAT":     {"base": "SPECIES_GOLBAT",    "stage": "STAGE2", "pre": "SPECIES_GOLBAT",      "name": "Crobat"},
    "SPECIES_MISDREAVUS": {"base": "SPECIES_HAUNTER",   "stage": "BASIC",  "pre": "SPECIES_NONE",        "name": "Misdreavus"},
    "SPECIES_KINGDRA":    {"base": "SPECIES_SEADRA",    "stage": "STAGE2", "pre": "SPECIES_SEADRA",      "name": "Kingdra"},
    "SPECIES_TYRANITAR":  {"base": "SPECIES_RHYDON",    "stage": "STAGE2", "pre": "SPECIES_PUPITAR",     "name": "Tyranitar"},
}

# Stable order so generated card IDs never depend on dict hash order.
SPECIES_ORDER = sorted(FALLBACK)

STAGE_TO_CARD_TYPE = {
    "BASIC": "CARD_TYPE_POKEMON_BASIC",
    "STAGE1": "CARD_TYPE_POKEMON_STAGE1",
    "STAGE2": "CARD_TYPE_POKEMON_STAGE2",
}
