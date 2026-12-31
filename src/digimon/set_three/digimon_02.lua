local BM = Balatromon
local atlas = "Joker_3rd"
local H = BM.inherit_handlers

-- #region Beelzemon line
-- Counts the hands you would have had, so it works well with the 1 hand archetype, but doesn't set the 1 hand rule
-- Impmon comes from Yaamon in digimon_05.lua
BM.register_digimon({
    slug = 'impmon',
    name = 'Impmon',
    stage = 'Rookie',
    attribute = 'Virus',
    evolves_to = 'Sangloupmon, Devimon, BlackGatomon',
    atlas = atlas,
    pos = {x = 7, y = 11},
    text = {
        '{C:mult}+4{} Mult for each',
        'unused {C:blue}hand{}',
        '{C:inactive}(Includes hands you would have had){}',
        '{C:inactive}(Currently {C:mult}+#4#{C:inactive} Mult){}'
    },
    inherit = {
        '{C:mult}+4{} Mult for each',
        'unused {C:blue}hand{}',
        '{C:inactive}(Includes hands you would have had){}',
        '{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e) return {4 * BM.unused_hands(), BM.impmon_x_xmult()} end,
    effect = '+4 Mult for each unused hand, including hands you would have had',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            '{C:mult}+4{} Mult and {X:mult,C:white}X0.2{} Mult for each',
            'unused {C:blue}hand{}',
            '{C:inactive}(Includes hands you would have had){}',
            '{C:inactive}(Currently {C:mult}+#4#{C:inactive} Mult and {X:mult,C:white}X#5#{C:inactive} Mult){}'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 0, y = 19 } },
})

BM.register_digimon({
    slug = 'sangloupmon',
    name = 'Sangloupmon',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'Astamon, Myotismon, Cerberusmon',
    atlas = atlas,
    pos = {x = 8, y = 11},
    text = {
        'Scored cards give {C:mult}+2{} Mult',
        'for each unused {C:blue}hand{}',
        '{C:inactive}(Includes hands you would have had){}',
        '{C:inactive}(Currently {C:mult}+#4#{C:inactive} Mult per card){}'
    },
    inherit = {
        'Scored cards give {C:mult}+2{} Mult',
        'for each unused {C:blue}hand{}',
        '{C:inactive}(Includes hands you would have had){}',
        '{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult per card){}'
    },
    dynamic_vars = function(card, e) return {2 * BM.unused_hands()} end,
    effect = 'Scored cards give +2 Mult for each unused hand, including hands you would have had',
})

BM.register_digimon({
    slug = 'astamon',
    name = 'Astamon',
    stage = 'Ultimate',
    attribute = 'Virus',
    evolves_to = 'Beelzemon, Belphemon, Plutomon',
    atlas = atlas,
    pos = {x = 8, y = 1},
    extra = {
        xmult_per_unused = 0.5,
    },
    text = {
        '{X:mult,C:white}X#4#{} Mult for each unused {C:blue}hand{}',
        '{C:inactive}(Includes hands you would have had){}',
        '{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult){}'
    },
    inherit = {
        '{X:mult,C:white}X0.5{} Mult for each unused {C:blue}hand{}',
        '{C:inactive}(Includes hands you would have had){}',
        '{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e)
        local per_hand = e.xmult_per_unused or 0.5
        return {per_hand, 1 + per_hand * BM.unused_hands()}
    end,
    effect = 'X0.5 Mult for each unused hand, including hands you would have had',
})

BM.register_digimon({
    slug = 'beelzemon',
    name = 'Beelzemon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = 'Beelzemon Blast Mode',
    atlas = atlas,
    pos = {x = 9, y = 1},
    extra = {
        card_xmult_per_hand = 0.1,
    },
    text = {
        'Scored cards give {X:mult,C:white}X#4#{} Mult for each',
        'hand you would have had this round',
        '{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult per card){}'
    },
    inherit = {
        'Scored cards give {X:mult,C:white}X0.1{} Mult for each',
        'hand you would have had this round',
        '{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult per card){}'
    },
    dynamic_vars = function(card, e)
        local per_hand = e.card_xmult_per_hand or 0.1
        return {per_hand, 1 + per_hand * BM.would_be_hands()}
    end,
    effect = 'Scored cards give X0.1 Mult for each hand you would have had this round',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'Scored cards and cards {C:attention}held in hand{}',
            'give {X:mult,C:white}X#4#{} Mult for each',
            'hand you would have had this round',
            '{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult per card){}'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 3, y = 20 } },
})

-- Beelzemon's inherited effect covers scored cards, this one covers the cards held in hand
BM.register_digimon({
    slug = 'beelzemon_blast_mode',
    name = 'Beelzemon Blast Mode',
    stage = 'Beyond',
    attribute = 'Virus',
    evolves_to = 'XrosUpMervamon, JetMervamon',
    atlas = atlas,
    pos = {x = 1, y = 2},
    extra = {
        held_xmult_per_hand = 0.2,
    },
    text = {
        'Cards held in hand give {X:mult,C:white}X#4#{} Mult for each',
        'hand you would have had this round',
        '{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult per card){}'
    },
    inherit = {
        'Cards held in hand give {X:mult,C:white}X0.2{} Mult for each',
        'hand you would have had this round',
        '{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult per card){}'
    },
    dynamic_vars = function(card, e)
        local per_hand = e.held_xmult_per_hand or 0.2
        return {per_hand, 1 + per_hand * BM.would_be_hands()}
    end,
    effect = 'Cards held in hand give X0.2 Mult for each hand you would have had this round',
})

-- #endregion

-- #region Dark Renamon line
-- Kyubimon's line flipped: money is taken and spent instead of earned and hoarded
BM.register_digimon({
    slug = 'youkomon',
    name = 'Youkomon',
    stage = 'Champion',
    attribute = 'Data',
    evolves_to = 'Doumon, LadyDevimon',
    atlas = atlas,
    pos = {x = 3, y = 1},
    extra = {
        toll = 5,
        mult = 0,
    },
    text = {
        'Lose {C:money}$#4#{} at end of round and',
        'gain {C:mult}+2{} Mult for each {C:money}$1{} lost',
        '{C:money}$1{} more is lost each time a Boss Blind is defeated',
        '{C:inactive}(Currently {C:mult}+#5#{C:inactive} Mult){}'
    },
    inherit = {
        'Lose {C:money}$#1#{} at end of round and',
        'gain {C:mult}+2{} Mult for each {C:money}$1{} lost',
        '{C:inactive}(Currently {C:mult}+#2#{C:inactive} Mult){}'
    },
    dynamic_vars = H.youkomon.loc_vars,
    effect = 'Lose $5 at end of round and gain +2 Mult for each $1 lost. $1 more is lost each time a Boss Blind is defeated',
})

BM.register_digimon({
    slug = 'doumon',
    name = 'Doumon',
    stage = 'Ultimate',
    attribute = 'Data',
    evolves_to = 'Kuzuhamon',
    atlas = atlas,
    pos = {x = 4, y = 1},
    extra = {},
    text = {
        '{X:mult,C:white}X1{} Mult for every {C:money}$15{} spent or lost this Ante',
        '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult, {C:money}$#5#{C:inactive} spent){}'
    },
    inherit = {
        'Scored {C:attention}#1#s{} cost {C:money}$2{} and give {X:mult,C:white}X1.5{} Mult',
        '{C:inactive}(No effect if you cannot pay){}'
    },
    dynamic_vars = function(card, e) return {BM.spent_mult(15), BM.money_spent()} end,
    effect = 'X1 Mult for every $15 spent or lost this Ante',
})

BM.register_digimon({
    slug = 'kuzuhamon',
    name = 'Kuzuhamon',
    stage = 'Mega',
    attribute = 'Data',
    evolves_to = 'Kuzuhamon Maid Mode',
    atlas = atlas,
    pos = {x = 5, y = 1},
    extra = {},
    text = {
        '{X:mult,C:white}X1{} Mult for every {C:money}$10{} spent or lost this Ante',
        '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult, {C:money}$#5#{C:inactive} spent){}'
    },
    inherit = {
        '{X:mult,C:white}X1{} Mult for every {C:money}$20{} spent or lost this Ante',
        '{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e) return {BM.spent_mult(10), BM.money_spent()} end,
    effect = 'X1 Mult for every $10 spent or lost this Ante',
})

BM.register_digimon({
    slug = 'kuzuhamon_maid_mode',
    name = 'Kuzuhamon Maid Mode',
    stage = 'Beyond',
    attribute = 'Data',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 7, y = 1},
    extra = {
        xmult = 1,
        xmult_per_dollar = 0.02,
    },
    text = {
        'Gain {X:mult,C:white}X#4#{} Mult for every {C:money}$1{} spent or lost',
        '{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e) return {e.xmult_per_dollar or 0.02, string.format('%.2f', e.xmult or 1)} end,
    effect = 'Gain X0.02 Mult for every $1 spent or lost',
})
-- #endregion

-- #region Renamon line
-- Sakuyamon herself is in set_one/digimon_11.lua. The Maid Modes are not X compatible, so Sakuyamon X can't reach hers
BM.register_inherited('sakuyamon', {
    '{X:mult,C:white}X1{} Mult for every {C:money}$20{} owned',
    '{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult){}'
})

BM.register_digimon({
    slug = 'sakuyamon_maid_mode',
    name = 'Sakuyamon Maid Mode',
    stage = 'Beyond',
    attribute = 'Data',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 6, y = 1},
    extra = {
        xmult = 1,
        xmult_per_dollar = 0.02,
    },
    text = {
        'Gain {X:mult,C:white}X#4#{} Mult for every {C:money}$1{} earned',
        '{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e) return {e.xmult_per_dollar or 0.02, string.format('%.2f', e.xmult or 1)} end,
    effect = 'Gain X0.02 Mult for every $1 earned',
})
-- #endregion

-- #region Diaboromon line
-- Fills empty Joker slots. The Kuramon line is ignored when empty slots are counted, so the copies don't cost any
BM.register_digimon({
    slug = 'chrysalimon',
    name = 'Chrysalimon',
    stage = 'Champion',
    attribute = 'Free',
    evolves_to = 'Infermon',
    atlas = atlas,
    pos = {x = 2, y = 2},
    text = {
        '{X:mult,C:white}X0.5{} Mult for every empty Joker slot',
        '{C:inactive}(Kuramon line ignored){}',
        '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult){}'
    },
    inherit = {
        '{X:mult,C:white}X0.5{} Mult for every empty Joker slot',
        '{C:inactive}(Kuramon line ignored){}',
        '{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e)
        return {BM.empty_slot_xmult()}
    end,
    effect = 'X0.5 Mult for every empty Joker slot, Kuramon line ignored',
})

BM.register_digimon({
    slug = 'infermon',
    name = 'Infermon',
    stage = 'Ultimate',
    attribute = 'Free',
    evolves_to = 'Diaboromon',
    atlas = atlas,
    pos = {x = 3, y = 2},
    blueprint_compat = false,
    digimon_tooltips = {'kuramon'},
    text = {
        'When {C:attention}Blind{} is selected, create',
        'a temporary {C:attention}Kuramon{}',
        '{C:inactive}(Must have room, lasts until end of round){}'
    },
    inherit = {
        '{C:attention}+1{} Pseudo-Empty Slot'
    },
    effect = 'When Blind is selected, create a Kuramon that lasts until end of round',
})

BM.register_digimon({
    slug = 'diaboromon',
    name = 'Diaboromon',
    stage = 'Mega',
    attribute = 'Free',
    evolves_to = 'Armageddemon',
    atlas = atlas,
    pos = {x = 4, y = 2},
    extra = {
        xmult = 1,
        xmult_per_clone = 1,
    },
    text = {
        'When {C:attention}Blind{} is selected, fill empty',
        'Joker slots with temporary clones',
        'and gain {X:mult,C:white}X#4#{} Mult for each',
        '{C:inactive}(Clones do nothing, last until end of round){}',
        '{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult){}'
    },
    inherit = {
        'When {C:attention}Blind{} is selected, fill empty',
        'Joker slots with temporary clones',
        '{C:inactive}(Kept {X:mult,C:white}X#1#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e)
        return {e.xmult_per_clone or 1, e.xmult or 1, e.x_clone_xmult or 1.25}
    end,
    effect = 'When Blind is selected, fill empty Joker slots with temporary clones and gain X1 Mult for each',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'When {C:attention}Blind{} is selected, fill empty',
            'Joker slots with temporary clones',
            'and gain {X:mult,C:white}X#4#{} Mult for each',
            'Each temporary Joker also gives {X:mult,C:white}X#6#{} Mult',
            '{C:inactive}(Clones last until end of round){}',
            '{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult){}'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 7, y = 19 } },
})

BM.register_digimon({
    slug = 'armageddemon',
    name = 'Armageddemon',
    stage = 'Beyond',
    attribute = 'Free',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 5, y = 2},
    extra = {
        xmult = 1,
        xmult_per_clone = 1,
    },
    text = {
        'At end of round, absorb all temporary',
        'Digimon and gain {X:mult,C:white}X#4#{} Mult for each',
        '{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e)
        return {e.xmult_per_clone or 1, e.xmult or 1}
    end,
    effect = 'At end of round, absorb all temporary Digimon and gain X1 Mult for each',
})

-- Mark the temporary ones, as they look the same as the real Digimon
for _, slug in ipairs({'kuramon', 'diaboromon'}) do
    local center = SMODS.Centers[BM.center_key(slug)]
    local set_badges = center.set_badges
    center.set_badges = function(self, card, badges)
        if set_badges then set_badges(self, card, badges) end
        if BM.is_temporary(card) then
            badges[#badges + 1] = create_badge('Temporary', G.C.RED, G.C.WHITE, 1)
        end
    end
end
-- #endregion

-- #region Lucemon line
-- Has no Champion form
BM.register_digimon({
    slug = 'lucemon',
    name = 'Lucemon',
    stage = 'Rookie',
    attribute = 'Vaccine',
    evolves_to = 'Lucemon Chaos Mode',
    atlas = atlas,
    pos = {x = 7, y = 2},
    blueprint_compat = false,
    text = {
        'Each hand, the first scoring card without',
        'an enhancement becomes a {C:attention}Lucky Card{}'
    },
    inherit = {
        'First hand of each round, the first scoring card',
        'without an enhancement becomes a {C:attention}Lucky Card{}'
    },
    effect = 'Each hand, the first scoring card without an enhancement becomes a Lucky Card',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'Each hand, the first {C:attention}2{} scoring cards without',
            'an enhancement become {C:attention}Lucky Cards{}',
            'Scored {C:attention}Lucky Cards{} give {X:mult,C:white}X1.1{} Mult'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 8, y = 19 } },
})

BM.register_digimon({
    slug = 'lucemon_chaos_mode',
    name = 'Lucemon Chaos Mode',
    stage = 'Ultimate',
    attribute = 'Virus',
    evolves_to = 'Lucemon Shadowlord Mode',
    atlas = atlas,
    pos = {x = 8, y = 2},
    blueprint_compat = false,
    text = {
        '{C:attention}Lucky Cards{} always give their {C:mult}Mult{}',
        'Each {C:attention}Lucky{} trigger turns a random unenhanced',
        'card held in hand into {C:attention}Steel{}'
    },
    inherit = {
        '{C:attention}Lucky Cards{} always give their {C:mult}Mult{}',
        'Each {C:attention}Lucky{} trigger turns a random unenhanced',
        'card held in hand into {C:attention}Steel{}'
    },
    effect = 'Lucky Cards always give their Mult. Each Lucky trigger turns a random unenhanced card held in hand into Steel',
})

BM.register_digimon({
    slug = 'lucemon_shadowlord_mode',
    name = 'Lucemon Shadowlord Mode',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 9, y = 2},
    digimon_tooltips = {'lucemon_larva'},
    extra = {
        xmult = 1,
        xmult_gain = 0.2,
    },
    text = {
        'Summons an {C:attention}Eternal{} {C:attention}Lucemon Larva{}',
        'Gain {X:mult,C:white}X#4#{} Mult every time a',
        '{C:attention}Lucky{} or {C:attention}Steel Card{} triggers',
        '{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e)
        return {e.xmult_gain or 0.2, string.format('%.2f', e.xmult or 1)}
    end,
    effect = 'Summons an Eternal Lucemon Larva. Gain X0.2 Mult every time a Lucky or Steel Card triggers',
})

-- Made and removed by Shadowlord Mode (see effects_3.lua). Beyond, as Megas can come from random effects
BM.register_digimon({
    slug = 'lucemon_larva',
    name = 'Lucemon Larva',
    stage = 'Beyond',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 0, y = 3},
    cost = 1,
    blueprint_compat = false,
    text = {
        '{C:attention}Lucky{} and {C:attention}Steel Cards{} are interchangeable',
        'Doubles the chance of {C:attention}Lucky Cards{} giving {C:money}money{}',
        '{C:inactive}(Never gets hungry, leaves with Shadowlord Mode){}'
    },
    effect = 'Lucky and Steel Cards are interchangeable. Doubles the chance of Lucky Cards giving money',
})
BM.link_enhancements('lucemon_larva', 'm_lucky', 'm_steel')
-- #endregion
