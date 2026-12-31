local BM = Balatromon

local atlas = "Joker_3rd"
local signal = 'm_' .. BM.PREFIX .. '_signal'

-- #region Bees and flowers

BM.register_digimon({
    slug = 'funbeemon',
    name = 'Funbeemon',
    stage = 'Rookie',
    attribute = 'Virus',
    evolves_to = 'ForgeBeemon, Waspmon, Flymon, Stingmon, Kabuterimon',
    atlas = atlas,
    pos = {x = 7, y = 16},
    blueprint_compat = false,
    joker_tooltips = {signal},
    text = {
        'On the {C:attention}first hand{} of each round,',
        'if {C:attention}2{} or more scoring cards share a {C:attention}rank{},',
        'one of them becomes a {C:attention}Signal Card{}',
    },
    inherit = {
        'On the {C:attention}first hand{} of each round,',
        'if {C:attention}2{} or more scoring cards share a {C:attention}rank{},',
        'one of them becomes a {C:attention}Signal Card{}',
    },
    effect = 'On the first hand of each round, if 2 or more scoring cards share a rank, one of them becomes a Signal Card',
})

BM.register_digimon({
    slug = 'waspmon',
    name = 'Waspmon',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'CannonBeemon',
    atlas = atlas,
    pos = {x = 8, y = 16},
    joker_tooltips = {signal},
    text = {
        'Scored {C:attention}Signal Cards{}, and scored cards',
        'of the same {C:attention}rank{}, give {C:mult}+5{} Mult',
    },
    inherit = {
        'Scored {C:attention}Signal Cards{}, and scored cards',
        'of the same {C:attention}rank{}, give {C:mult}+5{} Mult',
    },
    effect = 'Scored Signal Cards, and scored cards of the same rank, give +5 Mult',
})

BM.register_digimon({
    slug = 'flymon',
    name = 'Flymon',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'CannonBeemon, Dinobeemon, Okuwamon',
    atlas = atlas,
    pos = {x = 9, y = 16},
    joker_tooltips = {signal},
    text = {
        '{C:attention}Signal Cards{} held in hand',
        'give {C:mult}+6{} Mult',
    },
    inherit = {
        '{C:attention}Signal Cards{} held in hand',
        'give {C:mult}+6{} Mult',
    },
    effect = 'Signal Cards held in hand give +6 Mult',
})

BM.register_digimon({
    slug = 'cannonbeemon',
    name = 'CannonBeemon',
    stage = 'Ultimate',
    attribute = 'Virus',
    evolves_to = 'TigerVespamon, HerculesKabuterimon',
    atlas = atlas,
    pos = {x = 0, y = 17},
    joker_tooltips = {signal},
    text = {
        'Retrigger scored {C:attention}Signal Cards{},',
        'and scored cards of the same {C:attention}rank{}',
    },
    inherit = {
        'Retrigger scored {C:attention}Signal Cards{},',
        'and scored cards of the same {C:attention}rank{}',
    },
    effect = 'Retrigger scored Signal Cards, and scored cards of the same rank',
})

BM.register_digimon({
    slug = 'forgebeemon',
    name = 'ForgeBeemon',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'Vespamon',
    atlas = atlas,
    pos = {x = 1, y = 17},
    blueprint_compat = false,
    joker_tooltips = {signal},
    text = {
        'Scored {C:attention}Signal Cards{}, and scored cards',
        'of the same {C:attention}rank{}, permanently',
        'gain {C:chips}+8{} Chips',
    },
    inherit = {
        'Scored {C:attention}Signal Cards{}, and scored cards',
        'of the same {C:attention}rank{}, permanently',
        'gain {C:chips}+8{} Chips',
    },
    effect = 'Scored Signal Cards, and scored cards of the same rank, permanently gain +8 Chips',
})

BM.register_digimon({
    slug = 'vespamon',
    name = 'Vespamon',
    stage = 'Ultimate',
    attribute = 'Virus',
    evolves_to = 'TigerVespamon, QueenBeemon',
    atlas = atlas,
    pos = {x = 2, y = 17},
    joker_tooltips = {signal},
    text = {
        'Scored {C:attention}Signal Cards{}, and scored cards',
        'of the same {C:attention}rank{}, give {X:mult,C:white}X1.15{} Mult',
    },
    inherit = {
        'Scored {C:attention}Signal Cards{}, and scored cards',
        'of the same {C:attention}rank{}, give {X:mult,C:white}X1.15{} Mult',
    },
    effect = 'Scored Signal Cards, and scored cards of the same rank, give X1.15 Mult',
})

BM.register_digimon({
    slug = 'tigervespamon',
    name = 'TigerVespamon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 3, y = 17},
    joker_tooltips = {signal},
    extra = {
        swarm_xmult = 1,
    },
    text = {
        'Gains {X:mult,C:white}X0.1{} Mult for each card',
        'pulled by a {C:attention}Signal Card{}',
        '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult){}',
    },
    dynamic_vars = function(card, e) return {e.swarm_xmult or 1} end,
    effect = 'Gains X0.1 Mult for each card pulled by a Signal Card',
})

BM.register_digimon({
    slug = 'queenbeemon',
    name = 'QueenBeemon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 4, y = 17},
    joker_tooltips = {'m_wild', signal},
    extra = {
        hive_xchips = 1,
    },
    text = {
        '{C:attention}Wild Cards{} and {C:attention}Signal Cards{} count as each other',
        'Gains {X:chips,C:white}X0.05{} Chips for each card',
        'pulled by a {C:attention}Signal Card{}',
        '{C:inactive}(Currently {X:chips,C:white}X#4#{C:inactive} Chips){}',
    },
    dynamic_vars = function(card, e) return {e.hive_xchips or 1} end,
    effect = 'Wild Cards and Signal Cards count as each other. Gains X0.05 Chips for each card pulled by a Signal Card',
})
BM.link_enhancements('queenbeemon', 'm_wild', signal)

BM.register_digimon({
    slug = 'lotosmon',
    name = 'Lotosmon',
    stage = 'Mega',
    attribute = 'Data',
    evolves_to = 'Rafflesimon',
    atlas = atlas,
    pos = {x = 5, y = 17},
    joker_tooltips = {'m_wild', signal},
    text = {
        '{C:attention}Wild Cards{} and {C:attention}Signal Cards{} count as each other',
        'Scored {C:attention}Wild Cards{} give {X:chips,C:white}X1.2{} Chips',
    },
    inherit = {
        'Scored {C:attention}Wild Cards{} give {X:chips,C:white}X1.2{} Chips',
    },
    effect = 'Wild Cards and Signal Cards count as each other. Scored Wild Cards give X1.2 Chips',
})
BM.link_enhancements('lotosmon', 'm_wild', signal)

BM.register_digimon({
    slug = 'rafflesimon',
    name = 'Rafflesimon',
    stage = 'Beyond',
    attribute = 'Data',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 6, y = 17},
    joker_tooltips = {'m_wild', signal},
    text = {
        '{C:attention}Wild Cards{} and {C:attention}Signal Cards{} count as each other',
        'Scored {C:attention}Wild Cards{} give {X:mult,C:white}X1.25{} Mult',
        'When a hand scores one, a random unenhanced card',
        'held in hand becomes a {C:attention}Wild{} or {C:attention}Signal Card{}',
    },
    effect = 'Wild Cards and Signal Cards count as each other. Scored Wild Cards give X1.25 Mult. When a hand scores one, a random unenhanced card held in hand becomes a Wild or Signal Card',
})
BM.link_enhancements('rafflesimon', 'm_wild', signal)

BM.register_digimon({
    slug = 'rosemon_burst_mode',
    name = 'Rosemon Burst Mode',
    stage = 'Beyond',
    attribute = 'Data',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 7, y = 17},
    text = {
        'If the {C:attention}first hand{} of the round has {C:attention}2{} or fewer',
        'cards, add a permanent copy of each to your hand',
        'with {C:attention}Bloom{} and a {C:attention}Farm Seal{}',
        'Scored {C:attention}Bloom{} cards give {X:mult,C:white}X1.5{} Mult',
    },
    effect = 'If the first hand of the round has 2 or fewer cards, add a permanent copy of each to your hand with Bloom and a Farm Seal. Scored Bloom cards give X1.5 Mult',
})

-- #endregion
