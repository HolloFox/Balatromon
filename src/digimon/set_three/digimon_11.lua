local BM = Balatromon
local atlas = "Joker_3rd"

-- #region Chessmon lines
-- White is built around Bonus Cards and black around Mult Cards. Both reach Queen and King.
-- Cards with a Glitch Seal count as both for every Chessmon, but never the other way around
BM.register_digimon({
    slug = 'pawnchessmon_white',
    name = 'PawnChessmon (White)',
    stage = 'Rookie',
    attribute = 'Virus',
    evolves_to = 'KnightChessmon (White)',
    atlas = atlas,
    pos = {x = 7, y = 14},
    blueprint_compat = false,
    text = {
        'The first scored card each round without',
        'an enhancement becomes a {C:attention}Bonus Card{}',
    },
    inherit = {
        'The first scored card each round without',
        'an enhancement becomes a {C:attention}Bonus Card{}',
    },
    effect = 'The first scored card each round without an enhancement becomes a Bonus Card',
})

BM.register_digimon({
    slug = 'knightchessmon_white',
    name = 'KnightChessmon (White)',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'BishopChessmon',
    atlas = atlas,
    pos = {x = 8, y = 14},
    text = {
        'Scored {C:attention}Bonus Cards{} and cards',
        'with a {C:attention}Glitch Seal{} give {C:chips}+20{} Chips',
    },
    inherit = {
        'Scored {C:attention}Bonus Cards{} and cards',
        'with a {C:attention}Glitch Seal{} give {C:chips}+20{} Chips',
    },
    effect = 'Scored Bonus Cards and cards with a Glitch Seal give +20 Chips',
})

BM.register_digimon({
    slug = 'bishopchessmon',
    name = 'BishopChessmon',
    stage = 'Ultimate',
    attribute = 'Virus',
    evolves_to = 'QueenChessmon, KingChessmon',
    atlas = atlas,
    pos = {x = 9, y = 14},
    blueprint_compat = false,
    text = {
        'Scored {C:attention}Bonus Cards{} and cards with a',
        '{C:attention}Glitch Seal{} permanently gain {C:chips}+15{} Chips',
    },
    inherit = {
        'Scored {C:attention}Bonus Cards{} and cards with a',
        '{C:attention}Glitch Seal{} permanently gain {C:chips}+15{} Chips',
    },
    effect = 'Scored Bonus Cards and cards with a Glitch Seal permanently gain +15 Chips',
})

BM.register_digimon({
    slug = 'pawnchessmon_black',
    name = 'PawnChessmon (Black)',
    stage = 'Rookie',
    attribute = 'Virus',
    evolves_to = 'KnightChessmon (Black)',
    atlas = atlas,
    pos = {x = 0, y = 15},
    blueprint_compat = false,
    text = {
        'The first scored card each round without',
        'an enhancement becomes a {C:attention}Mult Card{}',
    },
    inherit = {
        'The first scored card each round without',
        'an enhancement becomes a {C:attention}Mult Card{}',
    },
    effect = 'The first scored card each round without an enhancement becomes a Mult Card',
})

BM.register_digimon({
    slug = 'knightchessmon_black',
    name = 'KnightChessmon (Black)',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'RookChessmon',
    atlas = atlas,
    pos = {x = 1, y = 15},
    text = {
        'Scored {C:attention}Mult Cards{} and cards',
        'with a {C:attention}Glitch Seal{} give {C:mult}+6{} Mult',
    },
    inherit = {
        'Scored {C:attention}Mult Cards{} and cards',
        'with a {C:attention}Glitch Seal{} give {C:mult}+6{} Mult',
    },
    effect = 'Scored Mult Cards and cards with a Glitch Seal give +6 Mult',
})

BM.register_digimon({
    slug = 'rookchessmon',
    name = 'RookChessmon',
    stage = 'Ultimate',
    attribute = 'Virus',
    evolves_to = 'QueenChessmon, KingChessmon',
    atlas = atlas,
    pos = {x = 2, y = 15},
    text = {
        'Retrigger scored {C:attention}Mult Cards{} and',
        'cards with a {C:attention}Glitch Seal{}',
    },
    inherit = {
        'Retrigger scored {C:attention}Mult Cards{} and',
        'cards with a {C:attention}Glitch Seal{}',
    },
    effect = 'Retrigger scored Mult Cards and cards with a Glitch Seal',
})

BM.register_digimon({
    slug = 'queenchessmon',
    name = 'QueenChessmon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 3, y = 15},
    text = {
        'Cards with a {C:attention}Glitch Seal{} also count as {C:attention}Bonus Cards{} and {C:attention}Mult Cards{}',
        'Scored {C:attention}Bonus Cards{} and {C:attention}Mult Cards{} give {X:chips,C:white}X1.2{} Chips',
        'The first hand each round to score both adds',
        'a {C:attention}Glitch Seal{} to a random scoring card without a seal',
    },
    effect = 'Cards with a Glitch Seal also count as Bonus and Mult Cards. Scored Bonus Cards and Mult Cards give X1.2 Chips, or X1.44 if a card is both. The first hand each round to score both adds a Glitch Seal to a random scoring card without a seal',
})

BM.glitch_counts_as('queenchessmon', {m_bonus = true, m_mult = true})

BM.register_digimon({
    slug = 'kingchessmon',
    name = 'KingChessmon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 4, y = 15},
    text = {
        '{C:attention}Bonus Cards{} held in hand give {C:chips}+80{} Chips',
        '{C:attention}Mult Cards{} held in hand give {C:mult}+15{} Mult',
        'Cards with a {C:attention}Glitch Seal{} count as both',
    },
    effect = 'Bonus Cards held in hand give +80 Chips. Mult Cards held in hand give +15 Mult. Cards with a Glitch Seal count as both',
})

-- #endregion
