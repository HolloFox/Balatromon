local BM = Balatromon
local atlas = "Joker_3rd"

-- #region Black Agumon and Black Gabumon lines
-- The black versions of Agumon and Gabumon's lines, meeting in Omegamon Zwart
BM.register_digimon({
    slug = 'agumon_black',
    name = 'Agumon (Black)',
    stage = 'Rookie',
    attribute = 'Virus',
    evolves_to = 'Greymon (Blue), DarkTyrannomon',
    atlas = atlas,
    pos = {x = 0, y = 6},
    text = {
        '{C:mult}+6{} Mult and {C:mult}+2{} Mult more for each',
        'card your full deck is below its {C:attention}starting size{}',
        '{C:inactive}(Currently {C:mult}+#4#{C:inactive} Mult){}'
    },
    inherit = {
        '{C:mult}+2{} Mult for each',
        'card your full deck is below its {C:attention}starting size{}',
        '{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e) return {6 + 2 * BM.missing_cards()} end,
    effect = '+6 Mult and +2 Mult more for each card your full deck is below its starting size',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            '{C:mult}+6{} Mult and {C:mult}+2{} Mult more for each',
            'card your full deck is below its {C:attention}starting size{}',
            'Also gives {X:mult,C:white}X1.5{} Mult',
            '{C:inactive}(Currently {C:mult}+#4#{C:inactive} Mult){}'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 8, y = 17 } },
})

BM.register_digimon({
    slug = 'greymon_blue',
    name = 'Greymon (Blue)',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'MetalGreymon (Virus)',
    atlas = atlas,
    pos = {x = 1, y = 6},
    text = {
        '{C:mult}+12{} Mult',
        'If the {C:attention}first hand{} of the round is',
        'a {C:attention}single card{}, destroy it'
    },
    inherit = {
        'If the {C:attention}first hand{} of the round is',
        'a {C:attention}single card{}, destroy it'
    },
    effect = '+12 Mult. If the first hand of the round is a single card, destroy it',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            '{C:mult}+12{} Mult and {X:mult,C:white}X1.5{} Mult',
            'If the {C:attention}first hand{} of the round is {C:attention}2{} or',
            'fewer cards, destroy the scored cards'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 9, y = 17 } },
})

BM.register_digimon({
    slug = 'darktyrannomon',
    name = 'DarkTyrannomon',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'MetalTyrannomon',
    atlas = atlas,
    pos = {x = 2, y = 6},
    text = {
        '{X:mult,C:white}X2.5{} Mult if no {C:attention}scoring card{}',
        'is a {C:hearts}Heart{} or {C:diamonds}Diamond{}'
    },
    inherit = {
        '{X:mult,C:white}X2.5{} Mult if no {C:attention}scoring card{}',
        'is a {C:hearts}Heart{} or {C:diamonds}Diamond{}'
    },
    effect = 'X2.5 Mult if no scoring card is a Heart or Diamond',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            '{X:mult,C:white}X2.5{} Mult if no {C:attention}scoring card{}',
            'is a {C:hearts}Heart{} or {C:diamonds}Diamond{}',
            'Scored {C:spades}Spades{} and {C:clubs}Clubs{} give {X:mult,C:white}X1.1{} Mult'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 2, y = 18 } },
})

BM.register_digimon({
    slug = 'metalgreymon_virus',
    name = 'MetalGreymon (Virus)',
    stage = 'Ultimate',
    attribute = 'Virus',
    evolves_to = 'BlackWarGreymon',
    atlas = atlas,
    pos = {x = 3, y = 6},
    text = {
        '{X:mult,C:white}X2{} Mult and {X:mult,C:white}X0.1{} Mult more for each',
        'card your full deck is below its {C:attention}starting size{}',
        '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult){}'
    },
    inherit = {
        '{C:attention}BlackWarGreymon{} starts at {X:mult,C:white}X3{} Mult'
    },
    dynamic_vars = function(card, e) return {string.format('%.1f', 2 + 0.1 * BM.missing_cards()), string.format('%.1f', BM.metalgreymon_virus_x_xmult())} end,
    effect = 'X2 Mult and X0.1 Mult more for each card your full deck is below its starting size',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            '{X:mult,C:white}X3{} Mult and {X:mult,C:white}X0.2{} Mult more for each',
            'card your full deck is below its {C:attention}starting size{}',
            '{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult){}'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 0, y = 18 } },
})

BM.register_digimon({
    slug = 'metaltyrannomon',
    name = 'MetalTyrannomon',
    stage = 'Ultimate',
    attribute = 'Virus',
    evolves_to = 'Machinedramon',
    atlas = atlas,
    pos = {x = 4, y = 6},
    text = {
        'Scored {C:attention}Steel Cards{}',
        'give {X:mult,C:white}X1.5{} Mult'
    },
    inherit = {
        'Scored {C:attention}Steel Cards{}',
        'give {X:mult,C:white}X1.5{} Mult'
    },
    effect = 'Scored Steel Cards give X1.5 Mult',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            '{C:attention}Steel Cards{} give {X:mult,C:white}X1.5{} Mult when scored',
            'and {X:mult,C:white}X1.2{} Mult when held in hand'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 3, y = 18 } },
})

BM.register_digimon({
    slug = 'gabumon_black',
    name = 'Gabumon (Black)',
    stage = 'Rookie',
    attribute = 'Virus',
    evolves_to = 'Garurumon (Black)',
    atlas = atlas,
    pos = {x = 5, y = 6},
    text = {
        '{C:chips}+50{} Chips if no {C:attention}scoring card{}',
        'is a {C:attention}face card{}'
    },
    inherit = {
        '{C:chips}+50{} Chips if no {C:attention}scoring card{}',
        'is a {C:attention}face card{}'
    },
    effect = '+50 Chips if no scoring card is a face card',
})

BM.register_digimon({
    slug = 'psychemon',
    name = 'Psychemon',
    stage = 'Rookie',
    attribute = 'Data',
    evolves_to = 'Garurumon (Black)',
    atlas = atlas,
    pos = {x = 6, y = 6},
    text = {
        '{C:chips}+20{} Chips for each',
        'remaining {C:attention}discard{}'
    },
    inherit = {
        '{C:chips}+20{} Chips for each',
        'remaining {C:attention}discard{}'
    },
    effect = '+20 Chips for each remaining discard',
})

BM.register_digimon({
    slug = 'garurumon_black',
    name = 'Garurumon (Black)',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'WereGarurumon (Black)',
    atlas = atlas,
    pos = {x = 7, y = 6},
    text = {
        '{C:attention}Face cards{} held in',
        'hand give {C:chips}+30{} Chips'
    },
    inherit = {
        '{C:attention}Face cards{} held in',
        'hand give {C:chips}+30{} Chips'
    },
    effect = 'Face cards held in hand give +30 Chips',
})

BM.register_digimon({
    slug = 'weregarurumon_black',
    name = 'WereGarurumon (Black)',
    stage = 'Ultimate',
    attribute = 'Virus',
    evolves_to = 'BlackMetalGarurumon, Merukimon',
    atlas = atlas,
    pos = {x = 8, y = 6},
    text = {
        '{C:attention}Face cards{} held in',
        'hand give {C:chips}+80{} Chips'
    },
    inherit = {
        '{C:attention}Face cards{} held in',
        'hand give {C:chips}+80{} Chips'
    },
    effect = 'Face cards held in hand give +80 Chips',
})

BM.register_digimon({
    slug = 'blackmetalgarurumon',
    name = 'BlackMetalGarurumon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = 'Omegamon Zwart',
    atlas = atlas,
    pos = {x = 9, y = 6},
    text = {
        '{X:chips,C:white}X0.5{} Chips for each',
        '{C:attention}face card{} held in hand'
    },
    effect = 'X0.5 Chips for each face card held in hand',
})

BM.register_digimon({
    slug = 'omegamon_zwart',
    name = 'Omegamon Zwart',
    stage = 'Beyond',
    attribute = 'Vaccine',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 0, y = 7},
    extra = {xmult = 3, xchips = 2},
    text = {
        'Gains {X:mult,C:white}X0.5{} Mult and {X:chips,C:white}X0.25{} Chips',
        'when a playing card is {C:attention}destroyed{}',
        'Keeps the XMult of {C:attention}BlackWarGreymon{}',
        '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult){}',
        '{C:inactive}(Currently {X:chips,C:white}X#5#{C:inactive} Chips){}'
    },
    dynamic_vars = function(card, e) local e = card and card.ability and card.ability.extra or {} return {string.format('%.1f', e.xmult or 3), string.format('%.2f', e.xchips or 2)} end,
    effect = 'Gains X0.5 Mult and X0.25 Chips when a playing card is destroyed. Keeps the XMult of BlackWarGreymon',
})

BM.register_digimon({
    slug = 'kiimon',
    name = 'Kiimon',
    stage = 'Fresh',
    attribute = 'None',
    evolves_to = 'Yaamon, Caprimon',
    atlas = atlas,
    pos = {x = 1, y = 7},
    text = {
        'Earn {C:money}$1{} at',
        'end of round'
    },
    inherit = {
        'Earn {C:money}$1{} at',
        'end of round'
    },
    effect = 'Earn $1 at end of round',
})

BM.register_digimon({
    slug = 'caprimon',
    name = 'Caprimon',
    stage = 'In-Training',
    attribute = 'None',
    evolves_to = 'ToyAgumon, ClearAgumon, Hagurumon, PawnChessmon (Black)',
    atlas = atlas,
    pos = {x = 2, y = 7},
    blueprint_compat = false,
    text = {
        'Create {C:attention}2{} {C:dark_edition}Negative{} {C:tarot}Devil{}',
        'cards at the end of a {C:attention}Boss Blind{}'
    },
    inherit = {
        'Create {C:attention}2{} {C:dark_edition}Negative{} {C:tarot}Devil{}',
        'cards at the end of a {C:attention}Boss Blind{}'
    },
    effect = 'Create 2 Negative Devil cards at the end of a Boss Blind',
})

BM.register_digimon({
    slug = 'snowagumon',
    name = 'SnowAgumon',
    stage = 'Rookie',
    attribute = 'Vaccine',
    evolves_to = 'Frigimon, Mojyamon',
    atlas = atlas,
    pos = {x = 3, y = 7},
    text = {
        '{C:mult}+2{} Mult for each',
        'card held in hand'
    },
    inherit = {
        '{C:mult}+2{} Mult for each',
        'card held in hand'
    },
    effect = '+2 Mult for each card held in hand',
})

BM.register_digimon({
    slug = 'mojyamon',
    name = 'Mojyamon',
    stage = 'Champion',
    attribute = 'Vaccine',
    evolves_to = 'Mammothmon',
    atlas = atlas,
    pos = {x = 4, y = 7},
    text = {
        '{X:mult,C:white}X0.25{} Mult for each different',
        'suit in the {C:attention}scoring hand{}'
    },
    inherit = {
        '{X:mult,C:white}X0.25{} Mult for each different',
        'suit in the {C:attention}scoring hand{}'
    },
    effect = 'X0.25 Mult for each different suit in the scoring hand',
})

BM.register_digimon({
    slug = 'toyagumon',
    name = 'ToyAgumon',
    stage = 'Rookie',
    attribute = 'Vaccine',
    evolves_to = 'Guardromon (Gold), GeoGreymon',
    atlas = atlas,
    pos = {x = 5, y = 7},
    text = {
        'Scored cards with an',
        '{C:attention}enhancement{} give {C:mult}+4{} Mult'
    },
    inherit = {
        'Scored cards with an',
        '{C:attention}enhancement{} give {C:mult}+4{} Mult'
    },
    effect = 'Scored cards with an enhancement give +4 Mult',
})

BM.register_digimon({
    slug = 'clearagumon',
    name = 'ClearAgumon',
    stage = 'Rookie',
    attribute = 'Vaccine',
    evolves_to = 'Guardromon (Gold)',
    atlas = atlas,
    pos = {x = 6, y = 7},
    text = {
        'Scored cards without an',
        '{C:attention}enhancement{} give {C:mult}+2{} Mult'
    },
    inherit = {
        'Scored cards without an',
        '{C:attention}enhancement{} give {C:mult}+2{} Mult'
    },
    effect = 'Scored cards without an enhancement give +2 Mult',
})

BM.register_digimon({
    slug = 'geogreymon',
    name = 'GeoGreymon',
    stage = 'Champion',
    attribute = 'Vaccine',
    evolves_to = 'MetalGreymon',
    atlas = atlas,
    pos = {x = 7, y = 7},
    text = {
        '{C:mult}+15{} Mult, or {C:mult}+30{} Mult',
        'during a {C:attention}Boss Blind{}'
    },
    inherit = {
        '{C:mult}+15{} Mult, or {C:mult}+30{} Mult',
        'during a {C:attention}Boss Blind{}'
    },
    effect = '+15 Mult, or +30 Mult during a Boss Blind',
})

BM.register_digimon({
    slug = 'guardromon_gold',
    name = 'Guardromon (Gold)',
    stage = 'Champion',
    attribute = 'Free',
    evolves_to = 'Andromon, MetalMamemon',
    atlas = atlas,
    pos = {x = 8, y = 7},
    text = {
        '{C:attention}Gold Cards{} held in hand at end',
        'of round earn {C:money}$2{} more'
    },
    inherit = {
        '{C:attention}Gold Cards{} held in hand at end',
        'of round earn {C:money}$2{} more'
    },
    effect = 'Gold Cards held in hand at end of round earn $2 more',
})

-- #endregion
