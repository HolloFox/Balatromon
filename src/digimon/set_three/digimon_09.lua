local BM = Balatromon
local atlas = "Joker_3rd"

-- #region Starmon line
-- Built around Diamonds, paying out in money, Tags, Planets and interest
BM.register_digimon({
    slug = 'chibickmon',
    name = 'Chibickmon',
    stage = 'Fresh',
    attribute = 'None',
    evolves_to = 'Pickmon',
    atlas = atlas,
    pos = {x = 7, y = 13},
    blueprint_compat = false,
    text = {
        'Create 2 {C:dark_edition}Negative{} {C:tarot}The Star{} cards',
        'at the end of a {C:attention}Boss Blind{}',
    },
    inherit = {
        'Create 2 {C:dark_edition}Negative{} {C:tarot}The Star{} cards',
        'at the end of a {C:attention}Boss Blind{}',
    },
    effect = 'Create 2 Negative The Star cards at the end of a Boss Blind',
})

BM.register_digimon({
    slug = 'pickmon',
    name = 'Pickmon',
    stage = 'In-Training',
    attribute = 'None',
    evolves_to = 'Zenimon',
    atlas = atlas,
    pos = {x = 8, y = 13},
    text = {
        'Scored {C:diamonds}Diamond{} cards have a',
        '{C:green}#4# in #5#{} chance to earn {C:money}$1{}',
    },
    inherit = {
        'Scored {C:diamonds}Diamond{} cards have a',
        '{C:green}#1# in #2#{} chance to earn {C:money}$1{}',
    },
    dynamic_vars = function(card, e) local n, d = SMODS.get_probability_vars(card, 1, 4, 'pickmon') return {n or 1, d or 4} end,
    effect = 'Scored Diamond cards have a 1 in 4 chance to earn $1',
})

BM.register_digimon({
    slug = 'zenimon',
    name = 'Zenimon',
    stage = 'Rookie',
    attribute = 'Vaccine',
    evolves_to = 'Starmon',
    atlas = atlas,
    pos = {x = 9, y = 13},
    blueprint_compat = false,
    text = {
        'If the played hand scores {C:attention}3{} or more',
        '{C:diamonds}Diamond{} cards, {C:green}#4# in #5#{} chance',
        'to create a random {C:attention}Tag{}',
    },
    inherit = {
        'If the played hand scores {C:attention}3{} or more',
        '{C:diamonds}Diamond{} cards, {C:green}#1# in #2#{} chance',
        'to create a random {C:attention}Tag{}',
    },
    dynamic_vars = function(card, e) local n, d = SMODS.get_probability_vars(card, 1, 4, 'zenimon') return {n or 1, d or 4} end,
    effect = 'If the played hand scores 3 or more Diamond cards, 1 in 4 chance to create a random Tag',
})

BM.register_digimon({
    slug = 'starmon',
    name = 'Starmon',
    stage = 'Champion',
    attribute = 'Data',
    evolves_to = 'SuperStarmon',
    atlas = atlas,
    pos = {x = 0, y = 14},
    blueprint_compat = false,
    text = {
        'Scoring {C:diamonds}Diamond{} cards have a {C:green}#4# in #5#{} chance',
        'to create and use a random {C:planet}Planet{} card',
        'before the hand is scored',
    },
    inherit = {
        'Scoring {C:diamonds}Diamond{} cards have a {C:green}#1# in #2#{} chance',
        'to create and use a random {C:planet}Planet{} card',
        'before the hand is scored',
    },
    dynamic_vars = function(card, e) local n, d = SMODS.get_probability_vars(card, 1, 4, 'starmon') local xn, xd = SMODS.get_probability_vars(card, 1, 2, 'starmon') return {n or 1, d or 4, xn or 1, xd or 2} end,
    effect = 'Scoring Diamond cards have a 1 in 4 chance to create and use a random Planet card before the hand is scored',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'Scoring {C:diamonds}Diamond{} cards have a {C:green}#6# in #7#{} chance',
            'to create and use a random {C:planet}Planet{} card',
            'before the hand is scored'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 4, y = 19 } },
})

BM.register_digimon({
    slug = 'superstarmon',
    name = 'SuperStarmon',
    stage = 'Ultimate',
    attribute = 'Data',
    evolves_to = 'PlatinumNumemon',
    atlas = atlas,
    pos = {x = 1, y = 14},
    blueprint_compat = false,
    text = {
        'The first {C:diamonds}Diamond{} {C:attention}Flush{} each round',
        'creates a {C:attention}Double Tag{}',
        'The first {C:diamonds}Diamond{} {C:attention}Flush Five{} each round',
        'creates an {C:attention}Economy Tag{}',
    },
    inherit = {
        'The first {C:diamonds}Diamond{} {C:attention}Flush{} each round',
        'creates a {C:attention}Double Tag{}',
        'The first {C:diamonds}Diamond{} {C:attention}Flush Five{} each round',
        'creates an {C:attention}Economy Tag{}',
    },
    effect = 'The first Diamond Flush each round creates a Double Tag. The first Diamond Flush Five each round creates an Economy Tag',
})

BM.register_digimon({
    slug = 'platinumnumemon',
    name = 'PlatinumNumemon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 2, y = 14},
    blueprint_compat = false,
    extra = {
        interest_raise = 50,
    },
    text = {
        'Raises the maximum {C:money}interest{} by {C:attention}50%{}',
        'Scored {C:diamonds}Diamond{} cards have a {C:green}#4# in #5#{}',
        'chance to raise it by another {C:attention}5%{}',
        '{C:inactive}(Currently {C:attention}+#6#%{C:inactive}, up to {C:money}$#7#{C:inactive} each round){}',
    },
    dynamic_vars = function(card, e)
        local n, d = SMODS.get_probability_vars(card, 1, 4, 'platinumnumemon')
        return {n or 1, d or 4, e.interest_raise or 50, BM.max_interest(e.interest_raise)}
    end,
    effect = 'Raises the maximum interest by 50%. Scored Diamond cards have a 1 in 4 chance to raise it by another 5%',
})

-- #endregion
