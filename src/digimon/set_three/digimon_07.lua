local BM = Balatromon
local atlas = "Joker_3rd"

-- #region Falcomon line
-- Built around Gold Cards held in hand. The Zubamon line covers playing them
BM.register_digimon({
    slug = 'falcomon',
    name = 'Falcomon',
    stage = 'Rookie',
    attribute = 'Vaccine',
    evolves_to = 'Peckmon',
    atlas = atlas,
    pos = {x = 9, y = 11},
    blueprint_compat = false,
    text = {
        'At end of round, a random {C:attention}unenhanced{}',
        'card held in hand becomes a {C:attention}Gold Card{}'
    },
    inherit = {
        'At end of round, a random {C:attention}unenhanced{}',
        'card held in hand becomes a {C:attention}Gold Card{}'
    },
    effect = 'At end of round, a random unenhanced card held in hand becomes a Gold Card',
})

BM.register_digimon({
    slug = 'peckmon',
    name = 'Peckmon',
    stage = 'Champion',
    attribute = 'Vaccine',
    evolves_to = 'Crowmon',
    atlas = atlas,
    pos = {x = 0, y = 12},
    text = {
        'Each {C:attention}Gold Card{} held in hand',
        'gives {C:mult}+8{} Mult'
    },
    inherit = {
        'Each {C:attention}Gold Card{} held in hand',
        'gives {C:mult}+8{} Mult'
    },
    effect = 'Each Gold Card held in hand gives +8 Mult',
})

BM.register_digimon({
    slug = 'crowmon',
    name = 'Crowmon',
    stage = 'Ultimate',
    attribute = 'Vaccine',
    evolves_to = 'Ravemon',
    atlas = atlas,
    pos = {x = 1, y = 12},
    extra = {
        crowmon_xmult = 1,
    },
    text = {
        'Gains {X:mult,C:white}X0.4{} Mult if {C:attention}3{} or more',
        '{C:attention}Gold Cards{} are held in hand at end of round',
        '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult){}'
    },
    inherit = {
        'Gains {X:mult,C:white}X0.4{} Mult if {C:attention}3{} or more',
        '{C:attention}Gold Cards{} are held in hand at end of round',
        '{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e) return {e.crowmon_xmult or 1} end,
    effect = 'Gains X0.4 Mult if 3 or more Gold Cards are held in hand at end of round',
})

BM.register_digimon({
    slug = 'ravemon',
    name = 'Ravemon',
    stage = 'Mega',
    attribute = 'Vaccine',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 2, y = 12},
    text = {
        'Each {C:attention}Gold Card{} held in hand',
        'gives {X:mult,C:white}X1.3{} Mult'
    },
    effect = 'Each Gold Card held in hand gives X1.3 Mult',
})

-- #endregion
