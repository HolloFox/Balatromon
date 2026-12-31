local BM = Balatromon
local atlas = "Joker_3rd"
local H = BM.inherit_handlers

-- This is the Argomon Line
--#region Argomon
BM.register_digimon({
    slug = 'argomon_fresh',
    name = 'Argomon Fresh',
    stage = 'Fresh',
    attribute = 'None',
    evolves_to = 'Argomon In Training',
    atlas = atlas,
    pos = {x = 0, y = 0},
    extra = {
        argomon_count = 1,
    }, 
    text = {
        'End of Boss Blind create 2 Negative Empress with Virus Attribute'
    },
    inherit = {'End of Boss Blind create 2 Negative Empress with Virus Attribute'},
    effect = 'End of Boss Blind create 2 Negative Empress with Virus Attribute',
})

BM.register_digimon({
    slug = 'argomon_in_training',
    name = 'Argomon In Training',
    stage = 'In-Training',
    attribute = 'None',
    evolves_to = 'Argomon Rookie',
    atlas = atlas,
    pos = {x = 1, y = 0},
    extra = {
        argomon_count = 1,
    }, 
    text = {
        '{C:chips}+5{} chips per infected card in your full deck',
        '{C:inactive}(Currently {C:chips}+#4#{} {C:inactive}Chips){}'
    },
    inherit = {
        '{C:chips}+5{} chips per infected card in your full deck',
        '{C:inactive}(Currently {C:chips}+#1#{} {C:inactive}Chips){}'
    },
    dynamic_vars = H.argomon_in_training.loc_vars,
    effect = '+5 chips per infected card in your full deck'
})

BM.register_digimon({
    slug = 'argomon_rookie',
    name = 'Argomon Rookie',
    stage = 'Rookie',
    attribute = 'Virus',
    evolves_to = 'Argomon Champion',
    atlas = atlas,
    pos = {x = 2, y = 0},
    extra = {
        argomon_count = 1,
    }, 
    text = {
        'Scoring Infected cards have {C:green}#4# in #5#{} chance to reduce Hunger'
    },
    inherit = {
        'Scoring Infected cards have {C:green}#1# in #2#{} chance to reduce Hunger'
    },
    dynamic_vars = H.argomon_rookie.loc_vars,
    effect = 'Scoring Infected cards have 1 in 4 chance to reduce Hunger'
})


BM.register_digimon({
    slug = 'argomon_champion',
    name = 'Argomon Champion',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'Argomon Ultimate',
    atlas = atlas,
    pos = {x = 3, y = 0},
    extra = {
        mult = 1,
    }, 
    text = {
        '{C:mult}+1{} mult for each argomon and Infected card owned',
        '{C:inactive}(Currently {C:mult}+#4#{} {C:inactive}Mult){}'
    },
    inherit = {
        '{C:mult}+1{} mult for each argomon and Infected card owned',
        '{C:inactive}(Currently {C:mult}+#1#{} {C:inactive}Mult){}'
    },
    dynamic_vars = H.argomon_champion.loc_vars,
    effect = '+1 mult for each argomon and Infected card owned'
})

BM.register_digimon({
    slug = 'argomon_ultimate',
    name = 'Argomon Ultimate',
    stage = 'Ultimate',
    attribute = 'Virus',
    evolves_to = 'Argomon Mega',
    atlas = atlas,
    pos = {x = 4, y = 0},
    extra = {
        argomon_count = 1,
    }, 
    text = {
        '{X:mult,C:white}X0.1{} Mult for every {C:attention}Argomon Trigger{}',
        'that has occurred this run',
        '{C:inactive}(Currently {X:mult,C:white}x#4#{} {C:inactive}Mult){}'
    },
    inherit = {
        '{X:mult,C:white}X0.1{} Mult for every {C:attention}Argomon Trigger{}',
        'that has occurred this run',
        '{C:inactive}(Currently {X:mult,C:white}x#1#{} {C:inactive}Mult){}'
    },
    dynamic_vars = H.argomon_ultimate.loc_vars,
    effect = 'x0.1 Mult for every Argomon Trigger'
})

BM.register_digimon({
    slug = 'argomon_mega',
    name = 'Argomon Mega',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 5, y = 0},
    extra = {
        argomon_count = 1,
    }, 
    text = {
        'Compound: Increase Argomon count and triggers by 1 at end of round',
        '{C:inactive}Current count: #4#{}'
    },
    dynamic_vars = H.argomon_mega.loc_vars,
    effect = 'Compound: Increase Argomon count and triggers by 1 at end of round'
})
--#endregion

--#region Angels
BM.register_digimon({
    slug = 'ophanimon',
    name = 'Ophanimon',
    stage = 'Mega',
    attribute = 'Vaccine',
    evolves_to = 'Ophanimon Falldown Mode',
    atlas = atlas,
    pos = {x = 6, y = 0},
    extra = {}, 
    text = {
        'Apply {C:red}Red Seal{} on drawn {C:attention}Glass Cards{}'
    },
    dynamic_vars = function(card, e)
        return {string.format('%.3f', BM.xmult_to_emult(e.xmult))}
    end,
    effect = 'Applies Red Seal on drawn Glass Cards',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'Apply {C:red}Red Seal{} on all drawn cards',
            'Gain {X:mult,C:white}^0.069{} Mult every time',
            'a {C:attention}Glass Card{} breaks',
            '{C:inactive}(Currently {X:mult,C:white}^#4#{C:inactive} Mult){}'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 6, y = 20 } },
})


BM.register_digimon({
    slug = 'ophanimon_falldown_mode',
    name = 'Ophanimon Falldown Mode',
    stage = 'Beyond',
    attribute = 'Vaccine',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 7, y = 0},
    extra = {
        falldown_xmult = 1,
        falldown_gain = 0.1,       -- XMult gained per Glass trigger
        falldown_gain_up = 0.02,   -- added to falldown_gain per Glass Card broken
    },
    text = {
        'Apply {C:red}Red Seal{} on drawn {C:attention}Glass Cards{}',
        'Gain {X:mult,C:white}X#4#{} Mult every time a {C:attention}Glass Card{} scores',
        'Every {C:attention}Glass Card{} that breaks raises this gain by {X:mult,C:white}X#5#{}',
        '{C:inactive}(Currently {X:mult,C:white}X#6#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e)
        local gain, gain_up = e.falldown_gain or 0.1, e.falldown_gain_up or 0.02
        return {
            string.format('%.2f', gain),
            gain_up,
            string.format('%.2f', e.falldown_xmult or 1),
            string.format('%.3f', gain / 10),
            gain_up / 10,
            string.format('%.3f', BM.falldown_emult(e))
        }
    end,
    effect = 'Applies Red Seal on drawn Glass Cards. Gain X0.1 Mult every time a Glass Card scores. Every Glass Card that breaks raises this gain by X0.02',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'Apply {C:red}Red Seal{} on all drawn cards',
            'Gain {X:mult,C:white}^#7#{} Mult every time a {C:attention}Glass Card{} scores',
            'and {X:mult,C:white}^0.069{} Mult every time one breaks',
            'Every {C:attention}Glass Card{} that breaks raises the scoring gain by {X:mult,C:white}^#8#{}',
            '{C:inactive}(Currently {X:mult,C:white}^#9#{C:inactive} Mult){}'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 7, y = 20 } },
})

BM.register_digimon({
    slug = 'mastemon',
    name = 'Mastemon',
    stage = 'Mega',
    attribute = 'Vaccine',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 8, y = 0},
    extra = {}, 
    text = {
        'Glass and Steel cards are interchangeable',
        'Gain {X:mult,C:white}X0.1{} Mult on',
        'Glass and Steel card triggers',
        '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e) return {e.mastemon_xmult or 1} end,
    effect = 'Glass and Steel cards are interchangeable. Gain X0.1 Mult every time a Glass or Steel card triggers',
    x_antibody = false, --for now it's a manual update to enable x-antibody until i get the config working
    x_antibody_tooltip = {
        text = {
            'Glass and Steel cards are interchangeable',
            'Multiply mult by {X:mult,C:white}x1.1{} on',
            'Glass and Steel card triggers',
            '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult){}'
        }
    },
    x_antibody_form = { atlas = atlas, pos = { x = 9, y = 20 } },
})
BM.link_enhancements('mastemon', 'm_glass', 'm_steel')


--#endregion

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
    x_antibody_form = { atlas = atlas, pos = { x = 0, y = 20 } },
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
    x_antibody_form = { atlas = atlas, pos = { x = 1, y = 20 } },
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
    x_antibody_form = { atlas = atlas, pos = { x = 2, y = 20 } },
})

BM.register_digimon({
    slug = 'mervamon',
    name = 'Mervamon',
    stage = 'Beyond',
    attribute = 'Virus',
    evolves_to = 'XrosUpMervamon, JetMervamon',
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
        'Gain {X:mult,C:white}^0.005{} Mult per hand you would have had,',
        'for every card {C:attention}drawn{}, {C:attention}discarded{} or {C:attention}scored{}',
        '{C:inactive}(Currently {X:mult,C:white}^#4#{C:inactive} Mult, {X:mult,C:white}^#5#{C:inactive} per card){}'
    },
    dynamic_vars = function(card, e)
        return {string.format('%.3f', e.xros_emult or 1), string.format('%.3f', BM.xros_rate())}
    end,
    effect = 'Play only 1 hand each round. Gain ^0.005 Mult per hand you would have had, for every card drawn, discarded or scored',
})

-- Also reached sideways from Beelzemon Blast Mode or Mervamon
BM.register_digimon({
    slug = 'jetmervamon',
    name = 'JetMervamon',
    stage = 'Beyond',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 1, y = 2},
    extra = {
        jet_xchips = 1,
    },
    text = {
        'Play only {C:blue}1{} hand each round',
        'Gain {X:chips,C:white}X0.02{} Chips per hand you would have had,',
        'for every card {C:attention}drawn{} or {C:attention}discarded{}',
        '{C:inactive}(Currently {X:chips,C:white}X#4#{C:inactive} Chips, {X:chips,C:white}X#5#{C:inactive} per card){}',
    },
    dynamic_vars = function(card, e) return {e.jet_xchips or 1, BM.jet_rate()} end,
    effect = 'Play only 1 hand each round. Gain X0.02 Chips per hand you would have had, for every card drawn or discarded',
})

BM.register_digimon({
    slug = 'venusmon',
    name = 'Venusmon',
    stage = 'Mega',
    attribute = 'Vaccine',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 7, y = 2},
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
