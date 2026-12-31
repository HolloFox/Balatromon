local BM = Balatromon
local atlas = "Joker_3rd"

-- #region Seven Great Demon Lords
-- Lilithmon is in digimon_01.lua, Beelzemon and Lucemon are in digimon_02.lua. Each of these uses its sin
BM.register_digimon({
    slug = 'barbamon',
    name = 'Barbamon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 1, y = 3},
    extra = {
        xmult = 1,
        xmult_gain = 0.25,
    },
    text = {
        'Gain {X:mult,C:white}X#4#{} Mult every time',
        'the shop is {C:green}rerolled{}',
        '{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e)
        return {e.xmult_gain or 0.25, string.format('%.2f', e.xmult or 1), e.x_xmult_per_buy or 0.1}
    end,
    effect = 'Gain X0.25 Mult every time the shop is rerolled',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'Gain {X:mult,C:white}X#4#{} Mult every time the shop',
            'is {C:green}rerolled{} and {X:mult,C:white}X#6#{} Mult for',
            'each card bought in the shop',
            '{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult){}'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 4, y = 20 } },
})

BM.register_digimon({
    slug = 'leviamon',
    name = 'Leviamon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 2, y = 3},
    extra = {
        xmult_per_edition = 0.5,
    },
    text = {
        '{X:mult,C:white}X#4#{} Mult for each card',
        'you own with an {C:dark_edition}edition{}',
        '{C:inactive}(Full deck, Jokers and consumables){}',
        '{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e)
        return {e.xmult_per_edition or 0.5, BM.leviamon_xmult(e), BM.leviamon_xmult(e, true)}
    end,
    effect = 'X0.5 Mult for each card with an edition in your full deck, Jokers and consumables',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            '{X:mult,C:white}X#4#{} Mult for each {C:dark_edition}edition{} and',
            'each {C:attention}enhancement{} on cards you own',
            '{C:inactive}(Full deck, Jokers and consumables){}',
            '{C:inactive}(Currently {X:mult,C:white}X#6#{C:inactive} Mult){}'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 5, y = 20 } },
})

BM.register_digimon({
    slug = 'belphemon',
    name = 'Belphemon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 3, y = 3},
    extra = {
        xmult = 1,
        xmult_per_unused = 0.2,
        x_xmult_per_discard = 0.1,
    },
    text = {
        '{C:attention}Rage Mode{} {C:inactive}(during a Blind){}',
        'Gives the stored {X:mult,C:white}X#5#{} Mult',
        '{C:attention}Rest Mode{} {C:inactive}(outside of Blinds){}',
        'Stores {X:mult,C:white}X#4#{} Mult for each {C:blue}hand{} left unused',
        '{C:inactive}(Includes hands you would have had){}'
    },
    dynamic_vars = function(card, e)
        return {e.xmult_per_unused or 0.2, string.format('%.1f', e.xmult or 1), e.x_xmult_per_discard or 0.1}
    end,
    effect = 'Rest Mode stores X0.2 Mult for each hand left unused at end of round. Rage Mode gives it during Blinds',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'Gives the stored {X:mult,C:white}X#5#{} Mult,',
            '{C:attention}twice{} on the first hand of round',
            'At end of round, stores {X:mult,C:white}X#4#{} Mult for each {C:blue}hand{}',
            'and {X:mult,C:white}X#6#{} Mult for each {C:red}discard{} left unused',
            '{C:inactive}(Includes hands you would have had){}'
        }
    },
    -- The X form has no modes, so it keeps this art in and out of Blinds
    x_antibody_form = { atlas = atlas, pos = { x = 8, y = 20 } },
})

-- Swaps the art with the mode. Checked in update, so it is also right after loading a run or copying him
local belphemon_art = {rest = {x = 3, y = 3}, rage = {x = 4, y = 3}}

local function shows(sprite, pos)
    return sprite.sprite_pos.x == pos.x and sprite.sprite_pos.y == pos.y
end

SMODS.Centers[BM.center_key('belphemon')].update = function(self, card, dt)
    local sprite = card.children and card.children.center
    if not sprite or not sprite.sprite_pos or not G.GAME then return end
    local raging = BM.is_belphemon_raging(card)
    local old = raging and belphemon_art.rest or belphemon_art.rage
    -- Leaves the X form, and the locked and undiscovered pictures in the collection, alone
    if shows(sprite, old) then
        sprite:set_sprite_pos(raging and belphemon_art.rage or belphemon_art.rest)
        if raging then card:juice_up() end
    end
end

BM.register_digimon({
    slug = 'daemon',
    name = 'Daemon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 5, y = 3},
    extra = {
        debuff_xmult = 1.5,
    },
    text = {
        '{V:1}#4#{} are {C:attention}debuffed{} during Blinds',
        '{C:attention}Debuffed{} playing cards still score,',
        'and give {X:mult,C:white}X#5#{} Mult when they do',
        '{C:inactive}(Suit changes at end of round){}'
    },
    dynamic_vars = function(card, e)
        local suit = e.target_suit
        return {
            suit and localize(suit, 'suits_plural') or 'Cards of a random suit',
            e.debuff_xmult or 1.5,
            colours = {suit and G.C.SUITS[suit] or G.C.FILTER}
        }
    end,
    effect = 'One suit is debuffed during Blinds, changing each round. Debuffed playing cards still score and give X1.5 Mult',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            '{V:1}#4#{} are {C:attention}debuffed{} during Blinds',
            '{C:attention}Debuffed{} playing cards still work,',
            'and give {X:mult,C:white}X#5#{} Mult when scored',
            'or {C:attention}held in hand{}',
            '{C:inactive}(Suit changes at end of round){}'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 6, y = 19 } },
})
-- #endregion

-- #region Examon line
-- Coredramon digivolves into the Wingdramon in set_one/digimon_09.lua
BM.register_digimon({
    slug = 'dracomon',
    name = 'Dracomon',
    stage = 'Rookie',
    attribute = 'Data',
    evolves_to = 'Coredramon, Coredramon (Green)',
    atlas = atlas,
    pos = {x = 6, y = 3},
    text = {
        '{C:mult}+4{} Mult for each level of {C:attention}Full House{}',
        '{C:inactive}(Currently {C:mult}+#4#{C:inactive} Mult){}'
    },
    inherit = {
        '{C:mult}+4{} Mult for each level of {C:attention}Full House{}',
        '{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e)
        return {4 * BM.full_house_level(), e.x_xmult_per_level or 0.1, BM.dracomon_x_xmult(e)}
    end,
    effect = '+4 Mult for each level of Full House',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            '{C:mult}+4{} Mult and {X:mult,C:white}X#5#{} Mult',
            'for each level of {C:attention}Full House{}',
            '{C:inactive}(Currently {C:mult}+#4#{C:inactive} and {X:mult,C:white}X#6#{C:inactive} Mult){}'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 5, y = 19 } },
    x_evolutions = {'growlmon'},
})

BM.register_digimon({
    slug = 'coredramon',
    name = 'Coredramon',
    stage = 'Champion',
    attribute = 'Vaccine',
    evolves_to = 'Wingdramon',
    atlas = atlas,
    pos = {x = 7, y = 3},
    blueprint_compat = false,
    text = {
        'First hand each round that contains a {C:attention}Full House{}',
        'upgrades the level of {C:attention}Full House{}'
    },
    inherit = {
        'First hand each round that contains a {C:attention}Full House{}',
        'upgrades the level of {C:attention}Full House{}'
    },
    effect = 'First hand each round that contains a Full House upgrades the level of Full House',
})

BM.register_digimon({
    slug = 'examon',
    name = 'Examon',
    stage = 'Mega',
    attribute = 'Data',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 8, y = 3},
    extra = {
        xmult_per_level = 0.25,
    },
    text = {
        '{X:mult,C:white}X#4#{} Mult for each level of {C:attention}Full House{}',
        'Doubled if played hand contains a {C:attention}Full House{}',
        '{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult, {X:mult,C:white}X#6#{C:inactive} with Full House){}'
    },
    dynamic_vars = function(card, e)
        return {e.xmult_per_level or 0.25, BM.examon_xmult(e), BM.examon_xmult(e, true), 2 * (e.xmult_per_level or 0.25)}
    end,
    effect = 'X0.25 Mult for each level of Full House, doubled if played hand contains a Full House',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            '{X:mult,C:white}X#7#{} Mult for each level of {C:attention}Full House{}',
            'Given {C:attention}twice{} if played hand contains a {C:attention}Full House{}',
            '{C:inactive}(Currently {X:mult,C:white}X#6#{C:inactive} Mult){}'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 9, y = 19 } },
})
BM.royal_knights.examon = true
-- #endregion

-- #region Titans
-- Built around Stone Cards. SkullGreymon and Digitamamon are in set_one

BM.register_digimon({
    slug = 'goblimon',
    name = 'Goblimon',
    stage = 'Rookie',
    attribute = 'Virus',
    evolves_to = 'Fugamon',
    atlas = atlas,
    pos = {x = 0, y = 4},
    text = {
        'Scored {C:attention}Stone Cards{}',
        'give {C:mult}+8{} Mult'
    },
    inherit = {
        'Scored {C:attention}Stone Cards{}',
        'give {C:mult}+8{} Mult'
    },
    effect = 'Scored Stone Cards give +8 Mult',
})

BM.register_digimon({
    slug = 'snowgoblimon',
    name = 'SnowGoblimon',
    stage = 'Rookie',
    attribute = 'Virus',
    evolves_to = 'Hyogamon, Frigimon',
    atlas = atlas,
    pos = {x = 1, y = 4},
    text = {
        '{C:attention}Stone Cards{} held in',
        'hand give {C:chips}+30{} Chips'
    },
    inherit = {
        '{C:attention}Stone Cards{} held in',
        'hand give {C:chips}+30{} Chips'
    },
    effect = 'Stone Cards held in hand give +30 Chips',
})

BM.register_digimon({
    slug = 'shamanmon',
    name = 'Shamanmon',
    stage = 'Rookie',
    attribute = 'Virus',
    evolves_to = 'Ogremon',
    atlas = atlas,
    pos = {x = 2, y = 4},
    text = {
        'Scored {C:attention}Stone Cards{} have a',
        '{C:green}#4# in #5#{} chance to create a {C:tarot}Tarot{} card',
        '{C:inactive}(Must have room){}'
    },
    inherit = {
        'Scored {C:attention}Stone Cards{} have a',
        '{C:green}#1# in #2#{} chance to create a {C:tarot}Tarot{} card',
        '{C:inactive}(Must have room){}'
    },
    dynamic_vars = function(card, e)
        local numerator, denominator = SMODS.get_probability_vars(card, 1, 4, 'shamanmon_tarot')
        return {numerator or 1, denominator or 4}
    end,
    effect = 'Scored Stone Cards have a 1 in 4 chance to create a Tarot card',
})

BM.register_digimon({
    slug = 'fugamon',
    name = 'Fugamon',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'SkullGreymon, Cerberusmon',
    atlas = atlas,
    pos = {x = 3, y = 4},
    text = {
        'Scored {C:attention}Stone Cards{}',
        'give {X:mult,C:white}X1.2{} Mult'
    },
    inherit = {
        'Scored {C:attention}Stone Cards{}',
        'give {X:mult,C:white}X1.2{} Mult'
    },
    effect = 'Scored Stone Cards give X1.2 Mult',
})

BM.register_digimon({
    slug = 'hyogamon',
    name = 'Hyogamon',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'Digitamamon, Cerberusmon',
    atlas = atlas,
    pos = {x = 4, y = 4},
    text = {
        '{C:attention}Stone Cards{} held in',
        'hand give {X:mult,C:white}X1.2{} Mult'
    },
    inherit = {
        '{C:attention}Stone Cards{} held in',
        'hand give {X:mult,C:white}X1.2{} Mult'
    },
    effect = 'Stone Cards held in hand give X1.2 Mult',
})

BM.register_digimon({
    slug = 'ogremon',
    name = 'Ogremon',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'SkullGreymon, Digitamamon, Cerberusmon',
    atlas = atlas,
    pos = {x = 5, y = 4},
    blueprint_compat = false,
    text = {
        'Each hand, the first played card without an',
        'enhancement that does {C:attention}not{} score',
        'becomes a {C:attention}Stone Card{}'
    },
    inherit = {
        'Each hand, the first played card without an',
        'enhancement that does {C:attention}not{} score',
        'becomes a {C:attention}Stone Card{}'
    },
    effect = 'Each hand, the first played card without an enhancement that does not score becomes a Stone Card',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'Each hand, all played cards without an',
            'enhancement that do {C:attention}not{} score',
            'become {C:attention}Stone Cards{}'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 2, y = 19 } },
})

BM.register_digimon({
    slug = 'cerberusmon',
    name = 'Cerberusmon',
    stage = 'Ultimate',
    attribute = 'Vaccine',
    evolves_to = 'Plutomon, Anubismon, Marsmon',
    atlas = atlas,
    pos = {x = 6, y = 4},
    blueprint_compat = false,
    text = {
        'On the {C:attention}first hand{} of each round, scored',
        '{C:attention}Stone Cards{} are destroyed',
        'and give {C:money}$3{} each'
    },
    inherit = {
        'On the {C:attention}first hand{} of each round, scored',
        '{C:attention}Stone Cards{} are destroyed',
        'and give {C:money}$3{} each'
    },
    effect = 'On the first hand of each round, scored Stone Cards are destroyed and give $3 each',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'Scored {C:attention}Stone Cards{} are destroyed',
            'and give {C:money}$3{} each'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 3, y = 19 } },
})

BM.register_digimon({
    slug = 'titamon',
    name = 'Titamon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 7, y = 4},
    extra = {
        xchips_per_stone = 0.2,
    },
    text = {
        '{X:chips,C:white}X#4#{} Chips for each {C:attention}Stone Card{}',
        'in your full deck',
        '{C:inactive}(Currently {X:chips,C:white}X#5#{C:inactive} Chips){}'
    },
    dynamic_vars = function(card, e)
        return {e.xchips_per_stone or 0.2, string.format('%.1f', BM.titamon_xchips(e))}
    end,
    effect = 'X0.2 Chips for each Stone Card in your full deck',
})

BM.register_digimon({
    slug = 'plutomon',
    name = 'Plutomon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 8, y = 4},
    extra = {
        xmult = 1,
        xmult_per_destroyed = 0.4,
    },
    text = {
        'Gains {X:mult,C:white}X#4#{} Mult when',
        'a {C:attention}Stone Card{} is destroyed',
        '{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e)
        return {e.xmult_per_destroyed or 0.4, string.format('%.1f', e.xmult or 1)}
    end,
    effect = 'Gains X0.4 Mult when a Stone Card is destroyed',
})

-- Mammothmon is in set_one
BM.register_digimon({
    slug = 'frigimon',
    name = 'Frigimon',
    stage = 'Champion',
    attribute = 'Vaccine',
    evolves_to = 'Meteormon, IceLeomon, Mammothmon, Pandamon',
    atlas = atlas,
    pos = {x = 9, y = 4},
    blueprint_compat = false,
    text = {
        'On the {C:attention}first hand{} of each round, a random',
        'card held in hand without an enhancement',
        'becomes a {C:attention}Stone Card{}'
    },
    inherit = {
        'On the {C:attention}first hand{} of each round, a random',
        'card held in hand without an enhancement',
        'becomes a {C:attention}Stone Card{}'
    },
    effect = 'On the first hand of each round, a random card held in hand without an enhancement becomes a Stone Card',
})

-- Gotsumon comes from Motimon in set_one, Monochromon is there too
BM.register_digimon({
    slug = 'gotsumon',
    name = 'Gotsumon',
    stage = 'Rookie',
    attribute = 'Data',
    evolves_to = 'Golemon, Icemon, Monochromon',
    atlas = atlas,
    pos = {x = 0, y = 5},
    blueprint_compat = false,
    text = {
        'If the {C:attention}first discard{} of the round is',
        'a single card, it becomes a {C:attention}Stone Card{}'
    },
    inherit = {
        'If the {C:attention}first discard{} of the round is',
        'a single card, it becomes a {C:attention}Stone Card{}'
    },
    effect = 'If the first discard of the round is a single card, it becomes a Stone Card',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'If the {C:attention}first discard{} of the round is {C:attention}3{} or',
            'fewer cards, they become {C:attention}Stone Cards{}'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 1, y = 19 } },
})

BM.register_digimon({
    slug = 'golemon',
    name = 'Golemon',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'Meteormon, Triceramon, Knightmon',
    atlas = atlas,
    pos = {x = 1, y = 5},
    text = {
        '{C:mult}+3{} Mult for each {C:attention}Stone Card{}',
        'in your full deck',
        '{C:inactive}(Currently {C:mult}+#4#{C:inactive} Mult){}'
    },
    inherit = {
        '{C:mult}+3{} Mult for each {C:attention}Stone Card{}',
        'in your full deck',
        '{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e) return {3 * BM.count_deck_enhancement('m_stone')} end,
    effect = '+3 Mult for each Stone Card in your full deck',
})

BM.register_digimon({
    slug = 'icemon',
    name = 'Icemon',
    stage = 'Champion',
    attribute = 'Data',
    evolves_to = 'Meteormon, IceLeomon',
    atlas = atlas,
    pos = {x = 2, y = 5},
    text = {
        '{C:attention}Stone Cards{} held in',
        'hand give {C:mult}+8{} Mult'
    },
    inherit = {
        '{C:attention}Stone Cards{} held in',
        'hand give {C:mult}+8{} Mult'
    },
    effect = 'Stone Cards held in hand give +8 Mult',
})

BM.register_digimon({
    slug = 'meteormon',
    name = 'Meteormon',
    stage = 'Ultimate',
    attribute = 'Data',
    evolves_to = 'Titamon, Belphemon',
    atlas = atlas,
    pos = {x = 3, y = 5},
    text = {
        'Scored {C:attention}Stone Cards{} permanently',
        'gain {C:chips}+20{} Chips'
    },
    inherit = {
        'Scored {C:attention}Stone Cards{} permanently',
        'gain {C:chips}+20{} Chips'
    },
    effect = 'Scored Stone Cards permanently gain +20 Chips',
})

BM.register_digimon({
    slug = 'iceleomon',
    name = 'IceLeomon',
    stage = 'Ultimate',
    attribute = 'Vaccine',
    evolves_to = 'SaberLeomon',
    atlas = atlas,
    pos = {x = 4, y = 5},
    text = {
        'Retrigger {C:attention}Stone Cards{}',
        'held in hand'
    },
    inherit = {
        'Retrigger {C:attention}Stone Cards{}',
        'held in hand'
    },
    effect = 'Retrigger Stone Cards held in hand',
})

BM.register_digimon({
    slug = 'pandamon',
    name = 'Pandamon',
    stage = 'Ultimate',
    attribute = 'Data',
    evolves_to = 'Belphemon, Merukimon',
    atlas = atlas,
    pos = {x = 9, y = 3},
    text = {
        'Earn {C:money}$2{} for each {C:attention}Stone Card{}',
        'held in hand at end of round'
    },
    inherit = {
        'Earn {C:money}$2{} for each {C:attention}Stone Card{}',
        'held in hand at end of round'
    },
    effect = 'Earn $2 for each Stone Card held in hand at end of round',
})

-- #endregion
