local BM = Balatromon

local atlas = "Joker_3rd"

-- #region Olympos XII

BM.register_digimon({
    slug = 'jupitermon',
    name = 'Jupitermon',
    stage = 'Mega',
    attribute = 'Vaccine',
    evolves_to = 'Jupitermon Wrath Mode',
    atlas = atlas,
    pos = {x = 5, y = 15},
    text = {
        '{X:mult,C:white}X0.5{} Mult for each different',
        '{C:attention}Olympos XII{} Digimon owned this run',
        '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult){}',
    },
    inherit = {
        '{X:mult,C:white}X0.5{} Mult for each different',
        '{C:attention}Olympos XII{} Digimon owned this run',
        '{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult){}',
    },
    dynamic_vars = function(card, e) return {1 + 0.5 * BM.olympos_count()} end,
    effect = 'X0.5 Mult for each different Olympos XII Digimon owned this run',
})

BM.register_digimon({
    slug = 'junomon',
    name = 'Junomon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = 'Junomon Hysteric Mode, Jupitermon Wrath Mode',
    atlas = atlas,
    pos = {x = 6, y = 15},
    joker_tooltips = {'m_wild'},
    text = {
        'Play only {C:blue}1{} hand each round',
        'Scored {C:attention}Wild Cards{} give {X:chips,C:white}X0.15{} Chips',
        'for each hand you would have had this round',
        '{C:inactive}(Currently {X:chips,C:white}X#4#{C:inactive} Chips){}',
    },
    inherit = {
        'Play only {C:blue}1{} hand each round',
        'Scored {C:attention}Wild Cards{} give {X:chips,C:white}X0.15{} Chips',
        'for each hand you would have had this round',
        '{C:inactive}(Currently {X:chips,C:white}X#1#{C:inactive} Chips){}',
    },
    dynamic_vars = function(card, e) return {1 + 0.15 * BM.would_be_hands()} end,
    effect = 'Play only 1 hand each round. Scored Wild Cards give X0.15 Chips for each hand you would have had this round',
})

BM.register_digimon({
    slug = 'neptunemon',
    name = 'Neptunemon',
    stage = 'Mega',
    attribute = 'Vaccine',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 7, y = 15},
    text = {
        '{C:clubs}Clubs{} held in hand',
        'give {X:chips,C:white}X1.15{} Chips',
    },
    effect = 'Clubs held in hand give X1.15 Chips',
})

BM.register_digimon({
    slug = 'marsmon',
    name = 'Marsmon',
    stage = 'Mega',
    attribute = 'Vaccine',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 8, y = 15},
    text = {
        '{X:mult,C:white}^1.2{} Mult on the',
        '{C:attention}last hand{} of the round',
    },
    effect = '^1.2 Mult on the last hand of the round',
})

BM.register_digimon({
    slug = 'merukimon',
    name = 'Merukimon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 9, y = 15},
    text = {
        'Earn {C:money}$2{} for each {C:attention}unused{} hand',
        'at end of round, including hands',
        'taken by a {C:blue}1{} hand rule',
    },
    effect = 'Earn $2 for each unused hand at end of round, including hands taken by a 1 hand rule',
})

BM.register_digimon({
    slug = 'vulcanusmon',
    name = 'Vulcanusmon',
    stage = 'Mega',
    attribute = 'Data',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 0, y = 16},
    blueprint_compat = false,
    text = {
        'At end of round, a random {C:attention}enhanced{} card',
        'held in hand without an edition becomes',
        '{C:dark_edition}Foil{}, {C:dark_edition}Holographic{} or {C:dark_edition}Polychrome{}',
    },
    effect = 'At end of round, a random enhanced card held in hand without an edition becomes Foil, Holographic or Polychrome',
})

BM.register_digimon({
    slug = 'apollomon_whispered',
    name = 'Apollomon Whispered',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = 'Apollomon Darkness Mode',
    atlas = atlas,
    pos = {x = 1, y = 16},
    extra = {
        whisper_xmult = 1,
    },
    text = {
        'Gains {X:mult,C:white}X0.25{} Mult when a {C:attention}Booster Pack{} is skipped',
        'Loses {X:mult,C:white}X0.1{} Mult when one is opened',
        '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult){}',
    },
    inherit = {
        'Gains {X:mult,C:white}X0.25{} Mult when a {C:attention}Booster Pack{} is skipped',
        'Loses {X:mult,C:white}X0.1{} Mult when one is opened',
        '{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult){}',
    },
    dynamic_vars = function(card, e) return {string.format('%.2f', e.whisper_xmult or 1)} end,
    effect = 'Gains X0.25 Mult when a Booster Pack is skipped. Loses X0.1 Mult when one is opened',
})

BM.register_digimon({
    slug = 'jupitermon_wrath_mode',
    name = 'Jupitermon Wrath Mode',
    stage = 'Beyond',
    attribute = 'Vaccine',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 2, y = 16},
    text = {
        '{X:mult,C:white}^0.05{} Mult for each different',
        '{C:attention}Olympos XII{} Digimon owned this run',
        '{C:inactive}(Currently {X:mult,C:white}^#4#{C:inactive} Mult){}',
    },
    dynamic_vars = function(card, e) return {1 + 0.05 * BM.olympos_count()} end,
    effect = '^0.05 Mult for each different Olympos XII Digimon owned this run',
})

BM.register_digimon({
    slug = 'junomon_hysteric_mode',
    name = 'Junomon Hysteric Mode',
    stage = 'Beyond',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 3, y = 16},
    joker_tooltips = {'m_wild'},
    text = {
        'Play only {C:blue}1{} hand each round',
        'Played cards count as {C:attention}Wild Cards{}',
        'Scored {C:attention}Wild Cards{} give {X:chips,C:white}X0.1{} Chips',
        'for each hand you would have had this round',
        '{C:inactive}(Currently {X:chips,C:white}X#4#{C:inactive} Chips){}',
    },
    dynamic_vars = function(card, e) return {1 + 0.1 * BM.would_be_hands()} end,
    effect = 'Play only 1 hand each round. Played cards count as Wild Cards. Scored Wild Cards give X0.1 Chips for each hand you would have had this round',
})

BM.register_digimon({
    slug = 'bacchusmon_crapulence_mode',
    name = 'Bacchusmon Crapulence Mode',
    stage = 'Beyond',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 4, y = 16},
    extra = {
        feast_xchips = 1,
    },
    text = {
        'The first hand each round to score a {C:hearts}Heart{} and',
        'a {C:spades}Spade{} reduces the {C:attention}Hunger{} of all Digimon by {C:attention}1{}',
        'Gains {X:chips,C:white}X0.1{} Chips whenever {C:attention}Hunger{} is reduced',
        'Each {C:attention}full{} Digimon gives {X:chips,C:white}X1.15{} Chips',
        '{C:inactive}(Currently {X:chips,C:white}X#4#{C:inactive} Chips){}',
    },
    dynamic_vars = function(card, e) return {e.feast_xchips or 1} end,
    effect = 'The first hand each round to score a Heart and a Spade reduces the Hunger of all Digimon by 1. Gains X0.1 Chips whenever the Hunger of a Digimon is reduced. Each full Digimon gives X1.15 Chips',
})

BM.register_digimon({
    slug = 'apollomon_darkness_mode',
    name = 'Apollomon Darkness Mode',
    stage = 'Beyond',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 5, y = 16},
    extra = {
        darkness_emult = 1,
    },
    text = {
        'Gains {X:mult,C:white}^0.01{} Mult whenever',
        'a {C:attention}Booster Pack{} is skipped',
        '{C:inactive}(Currently {X:mult,C:white}^#4#{C:inactive} Mult){}',
    },
    dynamic_vars = function(card, e) return {string.format('%.2f', e.darkness_emult or 1)} end,
    effect = 'Gains ^0.01 Mult whenever a Booster Pack is skipped',
})

BM.register_digimon({
    slug = 'jetmervamon',
    name = 'JetMervamon',
    stage = 'Beyond',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 6, y = 16},
    extra = {
        jet_xchips = 1,
    },
    text = {
        'Play only {C:blue}1{} hand each round',
        'Gain {X:chips,C:white}X0.02{} Chips per hand you would have had,',
        'for every card {C:attention}drawn{} or {C:attention}discarded{}',
        '{C:inactive}(Currently {X:chips,C:white}X#4#{C:inactive} Chips, {X:chips,C:white}X#5#{C:inactive} per card){}',
    },
    dynamic_vars = function(card, e) return {e.jet_xchips or 1, BM.jet_rate()} end,
    effect = 'Play only 1 hand each round. Gain X0.02 Chips per hand you would have had, for every card drawn or discarded',
})

-- #endregion
