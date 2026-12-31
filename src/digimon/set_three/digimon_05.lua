local BM = Balatromon
local atlas = "Joker_3rd"

-- #region Dark Digimon, black Terriermon and Guilmon lines, Dracomon extras
-- Tsukaimon and Gazimon make and use Steel Cards, which suits Devimon and LadyDevimon
BM.register_digimon({
    slug = 'zurumon',
    name = 'Zurumon',
    stage = 'Fresh',
    attribute = 'None',
    evolves_to = 'Pagumon',
    atlas = atlas,
    pos = {x = 9, y = 7},
    text = {
        '{C:mult}+3{} Mult if no {C:attention}discards{}',
        'were used this round'
    },
    inherit = {
        '{C:mult}+3{} Mult if no {C:attention}discards{}',
        'were used this round'
    },
    effect = '+3 Mult if no discards were used this round',
})

BM.register_digimon({
    slug = 'yaamon',
    name = 'Yaamon',
    stage = 'In-Training',
    attribute = 'None',
    evolves_to = 'Impmon, Tsukaimon, Gazimon',
    atlas = atlas,
    pos = {x = 0, y = 8},
    blueprint_compat = false,
    text = {
        'Create {C:attention}2{} {C:dark_edition}Negative{} {C:tarot}Hanged Man{}',
        'cards at the end of a {C:attention}Boss Blind{}'
    },
    inherit = {
        'Create {C:attention}2{} {C:dark_edition}Negative{} {C:tarot}Hanged Man{}',
        'cards at the end of a {C:attention}Boss Blind{}'
    },
    effect = 'Create 2 Negative Hanged Man cards at the end of a Boss Blind',
})

BM.register_digimon({
    slug = 'tsukaimon',
    name = 'Tsukaimon',
    stage = 'Rookie',
    attribute = 'Virus',
    evolves_to = 'Devimon, BlackGatomon',
    atlas = atlas,
    pos = {x = 1, y = 8},
    blueprint_compat = false,
    text = {
        'If the {C:attention}first discard{} of the round is',
        'a single card, it becomes a {C:attention}Steel Card{}'
    },
    inherit = {
        'If the {C:attention}first discard{} of the round is',
        'a single card, it becomes a {C:attention}Steel Card{}'
    },
    effect = 'If the first discard of the round is a single card, it becomes a Steel Card',
})

BM.register_digimon({
    slug = 'gazimon',
    name = 'Gazimon',
    stage = 'Rookie',
    attribute = 'Virus',
    evolves_to = 'DarkTyrannomon, Devimon',
    atlas = atlas,
    pos = {x = 2, y = 8},
    text = {
        '{C:attention}Steel Cards{} held in',
        'hand give {C:mult}+6{} Mult'
    },
    inherit = {
        '{C:attention}Steel Cards{} held in',
        'hand give {C:mult}+6{} Mult'
    },
    effect = 'Steel Cards held in hand give +6 Mult',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            '{C:attention}Steel Cards{} held in hand give',
            '{C:mult}+6{} Mult and {X:mult,C:white}X1.1{} Mult'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 1, y = 18 } },
})

BM.register_digimon({
    slug = 'blackgatomon',
    name = 'BlackGatomon',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'LadyDevimon',
    atlas = atlas,
    pos = {x = 3, y = 8},
    blueprint_compat = false,
    text = {
        'On the {C:attention}first hand{} of each round, a',
        'random {C:attention}face card{} held in hand',
        'becomes a {C:attention}Steel Card{}'
    },
    inherit = {
        'On the {C:attention}first hand{} of each round, a',
        'random {C:attention}face card{} held in hand',
        'becomes a {C:attention}Steel Card{}'
    },
    effect = 'On the first hand of each round, a random face card held in hand becomes a Steel Card',
})

BM.register_digimon({
    slug = 'skullsatamon',
    name = 'SkullSatamon',
    stage = 'Ultimate',
    attribute = 'Virus',
    evolves_to = 'Plutomon',
    atlas = atlas,
    pos = {x = 4, y = 8},
    text = {
        'Retrigger {C:attention}Steel Cards{}',
        'held in hand'
    },
    inherit = {
        'Retrigger {C:attention}Steel Cards{}',
        'held in hand'
    },
    effect = 'Retrigger Steel Cards held in hand',
})

BM.register_digimon({
    slug = 'terriermon_assistant',
    name = 'Terriermon Assistant',
    stage = 'Rookie',
    attribute = 'Vaccine',
    evolves_to = 'Gargomon, BlackGargomon',
    atlas = atlas,
    pos = {x = 5, y = 8},
    text = {
        '{C:mult}+8{} Mult for each',
        '{C:attention}consumable{} you have'
    },
    inherit = {
        '{C:mult}+8{} Mult for each',
        '{C:attention}consumable{} you have'
    },
    effect = '+8 Mult for each consumable you have',
})

BM.register_digimon({
    slug = 'blackgargomon',
    name = 'BlackGargomon',
    stage = 'Champion',
    attribute = 'Vaccine',
    evolves_to = 'BlackRapidmon',
    atlas = atlas,
    pos = {x = 6, y = 8},
    text = {
        'Scored {C:attention}7{}, {C:attention}8{}, {C:attention}9{} and {C:attention}10{}',
        'give {C:mult}+6{} Mult'
    },
    inherit = {
        'Scored {C:attention}7{}, {C:attention}8{}, {C:attention}9{} and {C:attention}10{}',
        'give {C:mult}+6{} Mult'
    },
    effect = 'Scored 7, 8, 9 and 10 give +6 Mult',
})

BM.register_digimon({
    slug = 'blackrapidmon',
    name = 'BlackRapidmon',
    stage = 'Ultimate',
    attribute = 'Vaccine',
    evolves_to = 'BlackMegaGargomon',
    atlas = atlas,
    pos = {x = 7, y = 8},
    blueprint_compat = false,
    text = {
        'If the {C:attention}first discard{} of the round is',
        'a single card, destroy it and create',
        'a {C:tarot}Tarot{} card {C:inactive}(Must have room){}'
    },
    inherit = {
        'If the {C:attention}first discard{} of the round is',
        'a single card, destroy it and create',
        'a {C:tarot}Tarot{} card {C:inactive}(Must have room){}'
    },
    effect = 'If the first discard of the round is a single card, destroy it and create a Tarot card (Must have room)',
})

BM.register_digimon({
    slug = 'blackmegagargomon',
    name = 'BlackMegaGargomon',
    stage = 'Mega',
    attribute = 'Vaccine',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 8, y = 8},
    text = {
        '{X:chips,C:white}X1{} Chips, and {X:chips,C:white}X0.5{} Chips more',
        'for each {C:attention}consumable{} you have',
        '{C:inactive}(Currently {X:chips,C:white}X#4#{C:inactive} Chips){}'
    },
    dynamic_vars = function(card, e) return {1 + 0.5 * BM.consumables_owned()} end,
    effect = 'X1 Chips, and X0.5 Chips more for each consumable you have',
})

BM.register_digimon({
    slug = 'blackgrowlmon',
    name = 'BlackGrowlmon',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'BlackWarGrowlmon',
    atlas = atlas,
    pos = {x = 9, y = 8},
    text = {
        '{C:mult}+25{} Mult if the played {C:attention}poker hand{}',
        'was already played this round'
    },
    inherit = {
        '{C:mult}+25{} Mult if the played {C:attention}poker hand{}',
        'was already played this round'
    },
    effect = '+25 Mult if the played poker hand was already played this round',
})

BM.register_digimon({
    slug = 'blackwargrowlmon',
    name = 'BlackWarGrowlmon',
    stage = 'Ultimate',
    attribute = 'Virus',
    evolves_to = 'ChaosGallantmon',
    atlas = atlas,
    pos = {x = 0, y = 9},
    text = {
        '{C:mult}+4{} Mult for each time the played',
        '{C:attention}poker hand{} has been',
        'played this run'
    },
    inherit = {
        '{C:mult}+4{} Mult for each time the played',
        '{C:attention}poker hand{} has been',
        'played this run'
    },
    effect = '+4 Mult for each time the played poker hand has been played this run',
})

BM.register_digimon({
    slug = 'chaosgallantmon',
    name = 'ChaosGallantmon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 1, y = 9},
    text = {
        'Retrigger all played cards if the played',
        '{C:attention}poker hand{} was already played this round'
    },
    effect = 'Retrigger all played cards if the played poker hand was already played this round',
})

BM.register_digimon({
    slug = 'petitmon',
    name = 'Petitmon',
    stage = 'Fresh',
    attribute = 'None',
    evolves_to = 'Babydmon',
    atlas = atlas,
    pos = {x = 2, y = 9},
    text = {
        '{C:chips}+25{} Chips if played hand',
        'contains a {C:attention}Pair{}'
    },
    inherit = {
        '{C:chips}+25{} Chips if played hand',
        'contains a {C:attention}Pair{}'
    },
    effect = '+25 Chips if played hand contains a Pair',
})

BM.register_digimon({
    slug = 'babydmon',
    name = 'Babydmon',
    stage = 'In-Training',
    attribute = 'None',
    evolves_to = 'Dracomon',
    atlas = atlas,
    pos = {x = 3, y = 9},
    text = {
        '{C:mult}+8{} Mult if played hand contains',
        'a {C:attention}Three of a Kind{}'
    },
    inherit = {
        '{C:mult}+8{} Mult if played hand contains',
        'a {C:attention}Three of a Kind{}'
    },
    effect = '+8 Mult if played hand contains a Three of a Kind',
})

BM.register_digimon({
    slug = 'coredramon_green',
    name = 'Coredramon (Green)',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'Groundramon',
    atlas = atlas,
    pos = {x = 4, y = 9},
    text = {
        'If played hand contains a {C:attention}Full House{},',
        'scored cards give {C:mult}+5{} Mult'
    },
    inherit = {
        'If played hand contains a {C:attention}Full House{},',
        'scored cards give {C:mult}+5{} Mult'
    },
    effect = 'If played hand contains a Full House, scored cards give +5 Mult',
})

BM.register_digimon({
    slug = 'groundramon',
    name = 'Groundramon',
    stage = 'Ultimate',
    attribute = 'Virus',
    evolves_to = 'Examon',
    atlas = atlas,
    pos = {x = 5, y = 9},
    text = {
        '{C:chips}+60{} Chips for each level',
        'of {C:attention}Full House{}',
        '{C:inactive}(Currently {C:chips}+#4#{C:inactive} Chips){}'
    },
    inherit = {
        '{C:chips}+60{} Chips for each level',
        'of {C:attention}Full House{}',
        '{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips){}'
    },
    dynamic_vars = function(card, e) return {60 * BM.full_house_level()} end,
    effect = '+60 Chips for each level of Full House',
})

-- #endregion
