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
    evolution_rules = {
        ophanimon_falldown_mode = {device = 'golden_digivice', note = 'Beyond route'}
    },
    atlas = atlas,
    pos = {x = 6, y = 0},
    extra = {}, 
    text = {
        'Apply Red Seal on drawn Glass Cards',
        'Applies Angewomon’s',
        '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult){}'
    },
    digimon_tooltips = {'angewomon'},
    dynamic_vars = function(card, e)
        return {string.format('%.2f', e.xmult or 1), string.format('%.3f', BM.xmult_to_emult(e.xmult))}
    end,
    effect = 'Applies Red Seal on drawn Glass Cards and applies Angewomon’s effect',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'Applies red Seal to all drawn cards',
            'Gain {X:mult,C:white}^0.069{} Mult every time',
            'a {C:attention}Glass Card{} breaks',
            '{C:inactive}(Shares its growth with the normal form){}',
            '{C:inactive}(Currently {X:mult,C:white}^#5#{C:inactive} Mult){}'
        }
    },
    -- Uses the normal art until there is an X form sprite
    x_antibody_form = { atlas = atlas, pos = { x = 6, y = 0 } },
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
        '{C:inactive}(Keeps the growth of Ophanimon){}',
        '{C:inactive}(Currently {X:mult,C:white}X#6#{C:inactive} Mult){}'
    },
    digimon_tooltips = {'ophanimon', 'angewomon'},
    dynamic_vars = function(card, e)
        local gain, gain_up = e.falldown_gain or 0.1, e.falldown_gain_up or 0.02
        return {
            string.format('%.2f', gain),
            gain_up,
            string.format('%.2f', e.falldown_xmult or 1),
            string.format('%.3f', gain / 10),
            gain_up / 10,
            string.format('%.3f', BM.xmult_to_emult(e.falldown_xmult))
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
            '{C:inactive}(Shares its growth with the normal form){}',
            '{C:inactive}(Currently {X:mult,C:white}^#9#{C:inactive} Mult){}'
        }
    },
    -- Uses the normal art until there is an X form sprite
    x_antibody_form = { atlas = atlas, pos = { x = 7, y = 0 } },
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
        'Add {X:mult,C:white}x0.3{} to mult on',
        'Glass and Steel card triggers',
        '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult){}'
    },
    dynamic_vars = function(card, e) return {e.xmult or 1} end, -- Replace with actual dynamic vars
    effect = 'Glass and Steel cards are interchangeable and Multiple Mult by {X:mult,C:white}X1.1{} every time a Glass or Steel card triggers',
    x_antibody = false, --for now it's a manual update to enable x-antibody until i get the config working
    x_antibody_tooltip = {
        text = {
            'Glass and Steel cards are interchangeable',
            'Multiply mult by {X:mult,C:white}x1.1{} on',
            'Glass and Steel card triggers',
            '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult){}'
        }
    },
    x_antibody_form = { pos = { x = 8, y = 2 } },
})
BM.link_mastemon_enhancements()


--#endregion
