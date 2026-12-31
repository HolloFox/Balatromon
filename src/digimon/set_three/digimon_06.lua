local BM = Balatromon
local atlas = "Joker_3rd"

-- #region Water, plants, insects, luck and Mamemon
-- Luck: Otamamon, Sukamon and Etemon all work with chances. Mamemon wants few cards played
BM.register_digimon({
    slug = 'betamon',
    name = 'Betamon',
    stage = 'Rookie',
    attribute = 'Virus',
    evolves_to = 'Seadramon',
    atlas = atlas,
    pos = {x = 7, y = 9},
    text = {
        'Scored {C:clubs}Clubs{}',
        'give {C:chips}+20{} Chips'
    },
    inherit = {
        'Scored {C:clubs}Clubs{}',
        'give {C:chips}+20{} Chips'
    },
    effect = 'Scored Clubs give +20 Chips',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'Scored {C:clubs}Clubs{} give',
            '{C:chips}+30{} Chips and {C:mult}+4{} Mult'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 4, y = 18 } },
})

BM.register_digimon({
    slug = 'modokibetamon',
    name = 'ModokiBetamon',
    stage = 'Rookie',
    attribute = 'Data',
    evolves_to = 'Seadramon, Sukamon',
    atlas = atlas,
    pos = {x = 8, y = 9},
    text = {
        '{C:clubs}Clubs{} held in',
        'hand give {C:chips}+20{} Chips'
    },
    inherit = {
        '{C:clubs}Clubs{} held in',
        'hand give {C:chips}+20{} Chips'
    },
    effect = 'Clubs held in hand give +20 Chips',
})

BM.register_digimon({
    slug = 'syakomon',
    name = 'Syakomon',
    stage = 'Rookie',
    attribute = 'Virus',
    evolves_to = 'Shellmon, Seadramon',
    atlas = atlas,
    pos = {x = 9, y = 9},
    blueprint_compat = false,
    text = {
        'The first scored card',
        'permanently gains {C:chips}+10{} Chips'
    },
    inherit = {
        'The first scored card',
        'permanently gains {C:chips}+10{} Chips'
    },
    effect = 'The first scored card permanently gains +10 Chips',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'Every scored card',
            'permanently gains {C:chips}+10{} Chips'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 5, y = 18 } },
})

BM.register_digimon({
    slug = 'waruseadramon',
    name = 'WaruSeadramon',
    stage = 'Ultimate',
    attribute = 'Virus',
    evolves_to = 'GigaSeadramon, MetalSeadramon',
    atlas = atlas,
    pos = {x = 0, y = 10},
    blueprint_compat = false,
    text = {
        '{C:attention}Face cards{} held in hand',
        'permanently gain {C:chips}+20{} Chips'
    },
    inherit = {
        '{C:attention}Face cards{} held in hand',
        'permanently gain {C:chips}+20{} Chips'
    },
    effect = 'Face cards held in hand permanently gain +20 Chips',
})

BM.register_digimon({
    slug = 'gigaseadramon',
    name = 'GigaSeadramon',
    stage = 'Mega',
    attribute = 'Data',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 1, y = 10},
    blueprint_compat = false,
    text = {
        'Cards held in hand',
        'permanently gain {C:chips}+25{} Chips'
    },
    effect = 'Cards held in hand permanently gain +25 Chips',
})

BM.register_digimon({
    slug = 'budmon',
    name = 'Budmon',
    stage = 'In-Training',
    attribute = 'None',
    evolves_to = 'Floramon, Alraumon, PawnChessmon (White)',
    atlas = atlas,
    pos = {x = 2, y = 10},
    blueprint_compat = false,
    text = {
        'Create {C:attention}2{} {C:dark_edition}Negative{} {C:tarot}Lovers{}',
        'cards at the end of a {C:attention}Boss Blind{}'
    },
    inherit = {
        'Create {C:attention}2{} {C:dark_edition}Negative{} {C:tarot}Lovers{}',
        'cards at the end of a {C:attention}Boss Blind{}'
    },
    effect = 'Create 2 Negative Lovers cards at the end of a Boss Blind',
})

BM.register_digimon({
    slug = 'floramon',
    name = 'Floramon',
    stage = 'Rookie',
    attribute = 'Data',
    evolves_to = 'Weedmon, JungleMojyamon, Vegiemon',
    atlas = atlas,
    pos = {x = 3, y = 10},
    text = {
        'Scored {C:attention}Wild Cards{}',
        'give {C:mult}+8{} Mult'
    },
    inherit = {
        'Scored {C:attention}Wild Cards{}',
        'give {C:mult}+8{} Mult'
    },
    effect = 'Scored Wild Cards give +8 Mult',
})

BM.register_digimon({
    slug = 'alraumon',
    name = 'Alraumon',
    stage = 'Rookie',
    attribute = 'Data',
    evolves_to = 'Weedmon, RedVegiemon, Vegiemon',
    atlas = atlas,
    pos = {x = 4, y = 10},
    text = {
        '{C:attention}Wild Cards{} held in',
        'hand give {C:chips}+40{} Chips'
    },
    inherit = {
        '{C:attention}Wild Cards{} held in',
        'hand give {C:chips}+40{} Chips'
    },
    effect = 'Wild Cards held in hand give +40 Chips',
})

BM.register_digimon({
    slug = 'weedmon',
    name = 'Weedmon',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'Garbagemon, Cherrymon, Blossomon',
    atlas = atlas,
    pos = {x = 5, y = 10},
    blueprint_compat = false,
    text = {
        'On the {C:attention}first hand{} of each round, the first',
        'scored card without an enhancement',
        'becomes a {C:attention}Wild Card{}'
    },
    inherit = {
        'On the {C:attention}first hand{} of each round, the first',
        'scored card without an enhancement',
        'becomes a {C:attention}Wild Card{}'
    },
    effect = 'On the first hand of each round, the first scored card without an enhancement becomes a Wild Card',
})

BM.register_digimon({
    slug = 'junglemojyamon',
    name = 'JungleMojyamon',
    stage = 'Champion',
    attribute = 'Data',
    evolves_to = 'Etemon, Cherrymon',
    atlas = atlas,
    pos = {x = 6, y = 10},
    text = {
        '{C:mult}+8{} Mult for each different',
        'suit held in hand'
    },
    inherit = {
        '{C:mult}+8{} Mult for each different',
        'suit held in hand'
    },
    effect = '+8 Mult for each different suit held in hand',
})

BM.register_digimon({
    slug = 'megakabuterimon_blue',
    name = 'MegaKabuterimon (Blue)',
    stage = 'Ultimate',
    attribute = 'Vaccine',
    evolves_to = 'HerculesKabuterimon',
    atlas = atlas,
    pos = {x = 7, y = 10},
    text = {
        'Scored {C:attention}8{}s',
        'give {X:mult,C:white}X1.8{} Mult'
    },
    inherit = {
        'Scored {C:attention}8{}s',
        'give {X:mult,C:white}X1.8{} Mult'
    },
    effect = 'Scored 8s give X1.8 Mult',
})

BM.register_digimon({
    slug = 'otamamon',
    name = 'Otamamon',
    stage = 'Rookie',
    attribute = 'Virus',
    evolves_to = 'Geremon, Seadramon',
    atlas = atlas,
    pos = {x = 8, y = 10},
    text = {
        '{C:green}#4# in #5#{} chance for {C:mult}+20{} Mult'
    },
    inherit = {
        '{C:green}#1# in #2#{} chance for {C:mult}+20{} Mult'
    },
    dynamic_vars = function(card, e) local n, d = SMODS.get_probability_vars(card, 1, 2, 'otamamon') return {n or 1, d or 2} end,
    effect = '1 in 2 chance for +20 Mult',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            '{C:mult}+20{} Mult',
            '{C:green}#4# in #5#{} chance for {X:mult,C:white}X2{} Mult'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 6, y = 18 } },
})

BM.register_digimon({
    slug = 'otamamon_red',
    name = 'Otamamon (Red)',
    stage = 'Rookie',
    attribute = 'Data',
    evolves_to = 'Geremon, PlatinumSukamon',
    atlas = atlas,
    pos = {x = 9, y = 10},
    text = {
        '{C:green}#4# in #5#{} chance for {C:chips}+100{} Chips'
    },
    inherit = {
        '{C:green}#1# in #2#{} chance for {C:chips}+100{} Chips'
    },
    dynamic_vars = function(card, e) local n, d = SMODS.get_probability_vars(card, 1, 2, 'otamamon_red') return {n or 1, d or 2} end,
    effect = '1 in 2 chance for +100 Chips',
})

BM.register_digimon({
    slug = 'geremon',
    name = 'Geremon',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'Etemon',
    atlas = atlas,
    pos = {x = 0, y = 11},
    text = {
        '{C:green}#4# in #5#{} chance for {X:mult,C:white}X4{} Mult'
    },
    inherit = {
        '{C:green}#1# in #2#{} chance for {X:mult,C:white}X4{} Mult'
    },
    dynamic_vars = function(card, e) local n, d = SMODS.get_probability_vars(card, 1, 3, 'geremon') return {n or 1, d or 3} end,
    effect = '1 in 3 chance for X4 Mult',
})

BM.register_digimon({
    slug = 'sukamon',
    name = 'Sukamon',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'Etemon, Mamemon',
    atlas = atlas,
    pos = {x = 1, y = 11},
    text = {
        'Discarded cards have a',
        '{C:green}#4# in #5#{} chance to earn {C:money}$1{}'
    },
    inherit = {
        'Discarded cards have a',
        '{C:green}#1# in #2#{} chance to earn {C:money}$1{}'
    },
    dynamic_vars = function(card, e) local n, d = SMODS.get_probability_vars(card, 1, 3, 'sukamon') return {n or 1, d or 3} end,
    effect = 'Discarded cards have a 1 in 3 chance to earn $1',
})

BM.register_digimon({
    slug = 'platinumsukamon',
    name = 'PlatinumSukamon',
    stage = 'Champion',
    attribute = 'Vaccine',
    evolves_to = 'Mamemon, MetalMamemon',
    atlas = atlas,
    pos = {x = 2, y = 11},
    text = {
        'Scored cards have a',
        '{C:green}#4# in #5#{} chance to earn {C:money}$2{}'
    },
    inherit = {
        'Scored cards have a',
        '{C:green}#1# in #2#{} chance to earn {C:money}$2{}'
    },
    dynamic_vars = function(card, e) local n, d = SMODS.get_probability_vars(card, 1, 4, 'platinumsukamon') return {n or 1, d or 4} end,
    effect = 'Scored cards have a 1 in 4 chance to earn $2',
})

BM.register_digimon({
    slug = 'etemon',
    name = 'Etemon',
    stage = 'Ultimate',
    attribute = 'Virus',
    evolves_to = 'MetalEtemon',
    atlas = atlas,
    pos = {x = 3, y = 11},
    text = {
        'Scored cards have a',
        '{C:green}#4# in #5#{} chance to retrigger'
    },
    inherit = {
        'Scored cards have a',
        '{C:green}#1# in #2#{} chance to retrigger'
    },
    dynamic_vars = function(card, e) local n, d = SMODS.get_probability_vars(card, 1, 2, 'etemon') return {n or 1, d or 2} end,
    effect = 'Scored cards have a 1 in 2 chance to retrigger',
})

BM.register_digimon({
    slug = 'metaletemon',
    name = 'MetalEtemon',
    stage = 'Mega',
    attribute = 'Vaccine',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 4, y = 11},
    text = {
        'Scored cards have a',
        '{C:green}#4# in #5#{} chance to earn {C:money}$2{}'
    },
    dynamic_vars = function(card, e) local n, d = SMODS.get_probability_vars(card, 1, 2, 'metaletemon') return {n or 1, d or 2} end,
    effect = 'Scored cards have a 1 in 2 chance to earn $2',
})

BM.register_digimon({
    slug = 'mamemon',
    name = 'Mamemon',
    stage = 'Ultimate',
    attribute = 'Data',
    evolves_to = 'PrinceMamemon',
    atlas = atlas,
    pos = {x = 5, y = 11},
    text = {
        '{X:mult,C:white}X4{} Mult if played hand',
        'is a {C:attention}single card{}'
    },
    inherit = {
        '{X:mult,C:white}X4{} Mult if played hand',
        'is a {C:attention}single card{}'
    },
    effect = 'X4 Mult if played hand is a single card',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            '{X:mult,C:white}X6{} Mult if played hand is a {C:attention}single card{}',
            '{X:mult,C:white}X4{} Mult if it is {C:attention}2{} cards'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 7, y = 18 } },
})

BM.register_digimon({
    slug = 'metalmamemon',
    name = 'MetalMamemon',
    stage = 'Ultimate',
    attribute = 'Data',
    evolves_to = 'PrinceMamemon',
    atlas = atlas,
    pos = {x = 6, y = 11},
    text = {
        'If {C:attention}2{} or fewer cards are',
        'played, retrigger them {C:attention}2{} times'
    },
    inherit = {
        'If {C:attention}2{} or fewer cards are',
        'played, retrigger them {C:attention}2{} times'
    },
    effect = 'If 2 or fewer cards are played, retrigger them 2 times',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'If {C:attention}3{} or fewer cards are',
            'played, retrigger them {C:attention}3{} times'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 8, y = 18 } },
})

BM.register_digimon({
    slug = 'princemamemon',
    name = 'PrinceMamemon',
    stage = 'Mega',
    attribute = 'Data',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 7, y = 11},
    text = {
        'Retrigger all played cards once for each',
        'card fewer than {C:attention}5{} in played hand'
    },
    effect = 'Retrigger all played cards once for each card fewer than 5 in played hand',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'For each card fewer than {C:attention}5{} in played hand,',
            'retrigger all played cards once and',
            'scored cards give {X:mult,C:white}X0.1{} Mult'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 9, y = 18 } },
})

-- #endregion
