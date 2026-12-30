local BM = Balatromon
local atlas = "Joker_3rd"
local H = BM.inherit_handlers

-- #region 1 hand per round archetype
BM.register_digimon({
    slug = 'beelstarmon',
    name = 'Beelstarmon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 9, y = 0},
    extra = {
        retriggers_per_hand = 1,
        x_card_xmult = 1.1,
    },
    text = {
        'Play only {C:blue}1{} hand each round',
        'Retrigger all played cards and cards held in hand',
        '{C:attention}#4#{} time(s) for each hand you would have had this round',
        '{C:inactive}(Currently {C:attention}#5#{C:inactive} retriggers){}'
    },
    dynamic_vars = function(card, e)
        local per_hand = e.retriggers_per_hand or 1
        return {per_hand, per_hand * BM.would_be_hands(), e.x_card_xmult or 1.1}
    end,
    effect = 'Play only 1 hand each round. Retrigger all played cards and cards held in hand once for each hand you would have had this round',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'Play only {C:blue}1{} hand each round',
            'Retrigger all played cards and cards held in hand',
            '{C:attention}#4#{} time(s) for each hand you would have had this round',
            'Played cards give {X:mult,C:white}X#6#{} Mult when scored',
            '{C:inactive}(Currently {C:attention}#5#{C:inactive} retriggers){}'
        }
    },
    -- Uses the normal art until there is an X form sprite
    x_antibody_form = { atlas = atlas, pos = { x = 9, y = 0 } },
})

BM.register_digimon({
    slug = 'lilithmon',
    name = 'Lilithmon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 0, y = 1},
    extra = {
        xmult_per_hand = 1,
        x_emult_per_hand = 0.15,
    },
    text = {
        'Play only {C:blue}1{} hand each round',
        '{X:mult,C:white}X#4#{} Mult for each hand',
        'you would have had this round',
        '{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e)
        local per_hand = e.xmult_per_hand or 1
        local x_per_hand = e.x_emult_per_hand or 0.15
        local hands = BM.would_be_hands()
        return {per_hand, math.max(1, per_hand * hands), x_per_hand, 1 + x_per_hand * hands}
    end,
    effect = 'Play only 1 hand each round. X1 Mult for each hand you would have had this round',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'Play only {C:blue}1{} hand each round',
            '{X:mult,C:white}^#6#{} Mult for each hand',
            'you would have had this round',
            '{C:inactive}(Currently {X:mult,C:white}^#7#{C:inactive} Mult){}'
        }
    },
    -- Uses the normal art until there is an X form sprite
    x_antibody_form = { atlas = atlas, pos = { x = 0, y = 1 } },
})

BM.register_digimon({
    slug = 'minervamon',
    name = 'Minervamon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = 'Mervamon',
    atlas = atlas,
    pos = {x = 1, y = 1},
    extra = {
        xchips = 1,
    },
    text = {
        'Play only {C:blue}1{} hand each round',
        'Gain {X:chips,C:white}X0.01{} Chips per hand you would have had,',
        'for every card {C:attention}drawn{} or {C:attention}discarded{}',
        '{C:inactive}(Currently {X:chips,C:white}X#4#{C:inactive} Chips, {X:chips,C:white}X#5#{C:inactive} per card){}'
    },
    inherit = {
        'Play only {C:blue}1{} hand each round',
        'Gain {X:chips,C:white}X0.01{} Chips per hand you would have had,',
        'for every card {C:attention}drawn{} or {C:attention}discarded{}',
        '{C:inactive}(Currently {X:chips,C:white}X#1#{C:inactive} Chips, {X:chips,C:white}X#2#{C:inactive} per card){}'
    },
    dynamic_vars = H.minervamon.loc_vars,
    effect = 'Play only 1 hand each round. Gain X0.01 Chips per hand you would have had, for every card drawn or discarded',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'Play only {C:blue}1{} hand each round',
            'Gain {X:chips,C:white}^0.01{} Chips per hand you would have had,',
            'for every card {C:attention}drawn{} or {C:attention}discarded{}',
            '{C:inactive}(Currently {X:chips,C:white}^#4#{C:inactive} Chips, {X:chips,C:white}^#5#{C:inactive} per card){}'
        }
    },
    -- Uses the normal art until there is an X form sprite
    x_antibody_form = { atlas = atlas, pos = { x = 1, y = 1 } },
})

BM.register_digimon({
    slug = 'mervamon',
    name = 'Mervamon',
    stage = 'Beyond',
    attribute = 'Virus',
    evolves_to = 'XrosUpMervamon',
    atlas = atlas,
    pos = {x = 2, y = 1},
    extra = {
        xmult = 1,
    },
    text = {
        'Play only {C:blue}1{} hand each round',
        'Gain {X:mult,C:white}X0.01{} Mult per hand you would have had,',
        'for every card {C:attention}drawn{} or {C:attention}discarded{}',
        '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult, {X:mult,C:white}X#5#{C:inactive} per card){}'
    },
    inherit = {
        'Play only {C:blue}1{} hand each round',
        'Gain {X:mult,C:white}X0.01{} Mult per hand you would have had,',
        'for every card {C:attention}drawn{} or {C:attention}discarded{}',
        '{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult, {X:mult,C:white}X#2#{C:inactive} per card){}'
    },
    dynamic_vars = H.mervamon.loc_vars,
    effect = 'Play only 1 hand each round. Gain X0.01 Mult per hand you would have had, for every card drawn or discarded',
})

-- Reached sideways from Beelzemon Blast Mode or Mervamon. Combines both: grows from cards moved and cards scored
BM.register_digimon({
    slug = 'xrosupmervamon',
    name = 'XrosUpMervamon',
    stage = 'Beyond',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 0, y = 2},
    extra = {
        xros_emult = 1,
    },
    text = {
        'Play only {C:blue}1{} hand each round',
        'Gain {X:mult,C:white}^0.002{} Mult per hand you would have had,',
        'for every card {C:attention}drawn{}, {C:attention}discarded{} or {C:attention}scored{}',
        '{C:inactive}(Currently {X:mult,C:white}^#4#{C:inactive} Mult, {X:mult,C:white}^#5#{C:inactive} per card){}'
    },
    dynamic_vars = function(card, e)
        return {string.format('%.3f', e.xros_emult or 1), string.format('%.3f', BM.xros_rate())}
    end,
    effect = 'Play only 1 hand each round. Gain ^0.002 Mult per hand you would have had, for every card drawn, discarded or scored',
})

BM.register_digimon({
    slug = 'venusmon',
    name = 'Venusmon',
    stage = 'Mega',
    attribute = 'Vaccine',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 6, y = 2},
    joker_tooltips = {'m_glass'},
    extra = {
        xmult_per_step = 0.1,
        money_step = 10,
    },
    text = {
        'Play only {C:blue}1{} hand each round',
        'Turn an unenhanced scoring {C:hearts}Heart{} into a {C:attention}Glass Card{}',
        'for each hand you would have had this round',
        'Scored {C:hearts}Hearts{} give {X:mult,C:white}X#4#{} Mult',
        'for every {C:money}$#5#{} owned',
        '{C:inactive}(Currently {C:attention}#7#{C:inactive} Glass, {X:mult,C:white}X#6#{C:inactive} Mult per Heart){}'
    },
    dynamic_vars = function(card, e)
        return {e.xmult_per_step or 0.1, e.money_step or 10, BM.venusmon_xmult(e), BM.would_be_hands()}
    end,
    effect = 'Play only 1 hand each round. Turn an unenhanced scoring Heart into Glass for each hand you would have had. Scored Hearts give X0.1 Mult for every $10 owned',
})

-- #endregion

-- #region Beelzemon line
-- Counts the hands you would have had, so it works well with the 1 hand archetype, but doesn't set the 1 hand rule
BM.register_digimon({
    slug = 'astamon',
    name = 'Astamon',
    stage = 'Ultimate',
    attribute = 'Virus',
    evolves_to = 'Beelzemon',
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
})

-- Beelzemon's inherited effect covers scored cards, this one covers the cards held in hand
BM.register_digimon({
    slug = 'beelzemon_blast_mode',
    name = 'Beelzemon Blast Mode',
    stage = 'Beyond',
    attribute = 'Virus',
    evolves_to = 'XrosUpMervamon',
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
        return {e.xmult_per_clone or 1, e.xmult or 1}
    end,
    effect = 'When Blind is selected, fill empty Joker slots with temporary clones and gain X1 Mult for each',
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
