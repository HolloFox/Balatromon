local BM = Balatromon
local atlas = "Joker_3rd"

-- #region Burgamon line
-- Built around hands that score Hearts and Spades, keeping the team fed
BM.register_digimon({
    slug = 'burgamon',
    name = 'Burgamon',
    stage = 'Rookie',
    attribute = 'Vaccine',
    evolves_to = 'Burgermon',
    atlas = atlas,
    pos = {x = 4, y = 14},
    blueprint_compat = false,
    text = {
        'If the played hand scores a {C:hearts}Heart{} and',
        'a {C:spades}Spade{}, {C:green}#4# in #5#{} chance to reduce the',
        '{C:attention}Hunger{} of a random hungry Digimon by {C:attention}1{}',
    },
    inherit = {
        'If the played hand scores a {C:hearts}Heart{} and',
        'a {C:spades}Spade{}, {C:green}#1# in #2#{} chance to reduce the',
        '{C:attention}Hunger{} of a random hungry Digimon by {C:attention}1{}',
    },
    dynamic_vars = function(card, e) local n, d = SMODS.get_probability_vars(card, 1, 4, 'burgamon') return {n or 1, d or 4} end,
    effect = 'If the played hand scores a Heart and a Spade, 1 in 4 chance to reduce the Hunger of a random hungry Digimon by 1',
})

BM.register_digimon({
    slug = 'burgermon',
    name = 'Burgermon',
    stage = 'Champion',
    attribute = 'Vaccine',
    evolves_to = 'Cho-Hakkaimon, Jagamon',
    atlas = atlas,
    pos = {x = 5, y = 14},
    blueprint_compat = false,
    text = {
        'If the {C:attention}first hand{} of the round scores',
        'a {C:hearts}Heart{} and a {C:spades}Spade{}, create a {C:attention}Food{}',
        '{C:inactive}(Must have room){}',
    },
    inherit = {
        'If the {C:attention}first hand{} of the round scores',
        'a {C:hearts}Heart{} and a {C:spades}Spade{}, create a {C:attention}Food{}',
        '{C:inactive}(Must have room){}',
    },
    effect = 'If the first hand of the round scores a Heart and a Spade, create a Food (must have room)',
})

BM.register_digimon({
    slug = 'cho_hakkaimon',
    name = 'Cho-Hakkaimon',
    stage = 'Ultimate',
    attribute = 'Data',
    evolves_to = 'Bacchusmon',
    atlas = atlas,
    pos = {x = 6, y = 14},
    text = {
        'Scored {C:spades}Spades{} give {C:mult}+4{} Mult for each {C:attention}hungry{} Digimon',
        'Scored {C:hearts}Hearts{} give {C:chips}+20{} Chips for each {C:attention}full{} Digimon',
        '{C:inactive}(#4# hungry, #5# full){}',
    },
    inherit = {
        'Scored {C:spades}Spades{} give {C:mult}+4{} Mult for each {C:attention}hungry{} Digimon',
        'Scored {C:hearts}Hearts{} give {C:chips}+20{} Chips for each {C:attention}full{} Digimon',
        '{C:inactive}(#1# hungry, #2# full){}',
    },
    dynamic_vars = function(card, e) return BM.hunger_counts() end,
    effect = 'Scored Spades give +4 Mult for each hungry Digimon. Scored Hearts give +20 Chips for each full Digimon',
})

BM.register_digimon({
    slug = 'bacchusmon',
    name = 'Bacchusmon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = 'Bacchusmon Crapulence Mode',
    atlas = atlas,
    pos = {x = 7, y = 14},
    extra = {
        feast_xchips = 1,
    },
    text = {
        'The first hand each round to score at least {C:attention}2{} {C:hearts}Hearts{}',
        'and {C:attention}2{} {C:spades}Spades{} reduces the {C:attention}Hunger{} of all Digimon by {C:attention}1{}',
        'Gains {X:chips,C:white}X0.1{} Chips whenever a Digimon\'s {C:attention}Hunger{} is reduced',
        '{C:inactive}(Currently {X:chips,C:white}X#4#{C:inactive} Chips){}',
    },
    dynamic_vars = function(card, e) return {e.feast_xchips or 1} end,
    effect = 'The first hand each round to score at least 2 Hearts and 2 Spades reduces the Hunger of all Digimon by 1. Gains X0.1 Chips whenever the Hunger of a Digimon is reduced',
})

-- #endregion
