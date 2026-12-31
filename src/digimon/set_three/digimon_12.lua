local BM = Balatromon
local atlas = "Joker_3rd"

-- #region Pomumon line
-- Built around low Clubs: the Ace, 2, 3, 4, 5 and 6
BM.register_digimon({
    slug = 'pomumon',
    name = 'Pomumon',
    stage = 'Rookie',
    attribute = 'Data',
    evolves_to = 'Vegiemon',
    atlas = atlas,
    pos = {x = 5, y = 5},
    blueprint_compat = false,
    text = {
        'On the {C:attention}first hand{} of each round, a random',
        'scored {C:attention}Ace{} to {C:attention}6{} becomes a {C:clubs}Club{}',
    },
    inherit = {
        'On the {C:attention}first hand{} of each round, a random',
        'scored {C:attention}Ace{} to {C:attention}6{} becomes a {C:clubs}Club{}',
    },
    effect = 'On the first hand of each round, a random scored Ace to 6 becomes a Club',
})

BM.register_digimon({
    slug = 'vegiemon',
    name = 'Vegiemon',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'Blossomon, Lillymon, Lilamon, Cherrymon, Garbagemon',
    atlas = atlas,
    pos = {x = 6, y = 5},
    text = {
        'Scored {C:attention}Ace{} to {C:attention}6{} of',
        '{C:clubs}Clubs{} give {C:mult}+7{} Mult',
    },
    inherit = {
        'Scored {C:attention}Ace{} to {C:attention}6{} of',
        '{C:clubs}Clubs{} give {C:mult}+7{} Mult',
    },
    effect = 'Scored Ace to 6 of Clubs give +7 Mult',
})

BM.register_digimon({
    slug = 'blossomon',
    name = 'Blossomon',
    stage = 'Ultimate',
    attribute = 'Data',
    evolves_to = 'Ceresmon, Rosemon, Hydramon, Lotosmon',
    atlas = atlas,
    pos = {x = 7, y = 5},
    blueprint_compat = false,
    text = {
        'The first hand each round to score {C:attention}3{} or more',
        '{C:attention}Ace{} to {C:attention}6{} of {C:clubs}Clubs{} adds a permanent',
        'copy of a random one to your hand',
    },
    inherit = {
        'The first hand each round to score {C:attention}3{} or more',
        '{C:attention}Ace{} to {C:attention}6{} of {C:clubs}Clubs{} adds a permanent',
        'copy of a random one to your hand',
    },
    effect = 'The first hand each round to score 3 or more Ace to 6 of Clubs adds a permanent copy of a random one to your hand',
})

BM.register_digimon({
    slug = 'ceresmon',
    name = 'Ceresmon',
    stage = 'Mega',
    attribute = 'Data',
    evolves_to = 'Ceresmon Medium',
    atlas = atlas,
    pos = {x = 8, y = 5},
    text = {
        'Scored {C:attention}Ace{} to {C:attention}6{} of {C:clubs}Clubs{} give Chips,',
        'from {X:chips,C:white}X1.1{} for a {C:attention}6{}, rising by {X:chips,C:white}X0.05{}',
        'for each rank lower, to {X:chips,C:white}X1.35{} for an {C:attention}Ace{}',
    },
    inherit = {
        'Scored {C:attention}Ace{} to {C:attention}6{} of {C:clubs}Clubs{} give Chips,',
        'from {X:chips,C:white}X1.1{} for a {C:attention}6{}, rising by {X:chips,C:white}X0.05{}',
        'for each rank lower, to {X:chips,C:white}X1.35{} for an {C:attention}Ace{}',
    },
    effect = 'Scored Ace to 6 of Clubs give X1.1 Chips for a 6, rising by X0.05 for each rank lower, to X1.35 for an Ace',
})

BM.register_digimon({
    slug = 'ceresmon_medium',
    name = 'Ceresmon Medium',
    stage = 'Beyond',
    attribute = 'Data',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 9, y = 5},
    extra = {
        club_xchips_per_hand = 0.05,
    },
    text = {
        'Play only {C:blue}1{} hand each round',
        'Scored {C:attention}Ace{} to {C:attention}6{} of {C:clubs}Clubs{} give {X:chips,C:white}X#4#{} Chips',
        'for a {C:attention}6{}, up to {X:chips,C:white}X#5#{} for an {C:attention}Ace{}, for each',
        'hand you would have had this round',
        '{C:inactive}(Currently {X:chips,C:white}X#6#{C:inactive} for a 6, {X:chips,C:white}X#7#{C:inactive} for an Ace){}',
    },
    dynamic_vars = function(card, e)
        local per_hand, hands = e.club_xchips_per_hand or 0.05, BM.would_be_hands()
        return {per_hand, 6 * per_hand, 1 + per_hand * hands, 1 + 6 * per_hand * hands}
    end,
    effect = 'Play only 1 hand each round. Scored Ace to 6 of Clubs give X0.05 Chips for a 6, up to X0.3 for an Ace, for each hand you would have had this round',
})

-- #endregion
