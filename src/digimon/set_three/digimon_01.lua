local BM = Balatromon
local config = SMODS.current_mod.config
local atlas = "Joker_3rd"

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
    extra = {}, -- Replace with actual extra info
    text = {
        'End of Boss Blind creat 2 Negative Empress with Virus Attribute'
    },
    inherit = {'End of Boss Blind creat 2 Negative Empress with Virus Attribute'},
    -- dynamic_vars = function(card, e) return {e.virus_mult or 0} end, -- Replace with actual dynamic vars
    effect = 'End of Boss Blind creat 2 Negative Empress with Virus Attribute',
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
        chips = 5,
    }, -- Replace with actual extra info
    text = {
        '{C:chips}+5{} chips per infected card in your full deck',
        '{C:inactive}(Currently {C:chips}+#4#{} {C:inactive}Chips){}'
    },
    dynamic_vars = function() return {5 * BM.infected_tally()} end,
    inherit = { '{C:chips}+5{} chips per infected card in your full deck' },
    -- dynamic_vars = function(card, e) return {e.virus_mult or 0} end, -- Replace with actual dynamic vars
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
    extra = {}, -- Replace with actual extra info
    text = {
        'Scoring Infected cards have {C:green}1 in 4{} chance to reduce Hunger'
    },
    inherit = {'Scoring Infected cards have {C:green}1 in 4{} chance to reduce Hunger'},
    -- dynamic_vars = function(card, e) return {e.virus_mult or 0} end, -- Replace with actual dynamic vars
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
    }, -- Replace with actual extra info
    text = {
        '{C:mult}+1{} mult for each argomon and Infected card owned',
        '{C:inactive}(Currently {C:mult}+#4#{} {C:inactive}Mult){}'
    },
    -- dynamic_vars = function(card, e) return {e.virus_mult or 0} end, -- Replace with actual dynamic vars
    dynamic_vars = function() return {math.max(1,BM.infected_tally() + BM.argomon_tally())} end,
    inherit = {'{C:mult}+1{} mult for each argomon and Infected card owned'},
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
    extra = {}, -- Replace with actual extra info
    text = {
        'Creates a fresh Argomon at end of round',
        '{C:inactive}Room is not needed, ALL WILL BE CONSUMED{}'
    },
    -- dynamic_vars = function(card, e) return {e.virus_mult or 0} end, -- Replace with actual dynamic vars
    inherit = {'Creates a fresh Argomon at end of round'},
    effect = 'Creates a fresh Argomon at end of round'
})

BM.register_digimon({
    slug = 'argomon_mega',
    name = 'Argomon Mega',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 5, y = 0},
    extra = {}, -- Replace with actual extra info
    text = {
        '{X:mult,C:white}X0.1{} Mult for every {C:attention}Argomon Trigger{}',
        'that has occured this run',
        '{C:inactive}(Currently {X:mult,C:white}x#4#{} {C:inactive}Mult){}'
    },
    dynamic_vars = function()
        return {1 + 0.1 * (G.GAME and G.GAME.argomon_triggers or 0)}
    end,
    -- dynamic_vars = function(card, e) return {e.virus_mult or 0} end, -- Replace with actual dynamic vars
    effect = 'x0.1 Mult for every Argomon Trigger'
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
    extra = {}, -- Replace with actual extra info
    text = {
        'Apply Red Seal on drawn Glass Cards',
        'Applies Angewomon’s',
        '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult){}'
    },
    digimon_tooltips = {'angewomon'},
    -- dynamic_vars = function(card, e) return {e.virus_mult or 0} end, -- Replace with actual dynamic vars
    effect = 'Applies Red Seal on drawn Glass Cards and applies Angewomon’s effect',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'Applies red Seal to all drawn cards',
            'Gain {X:mult,C:white}^0.069{} Mult every time',
            'a {C:attention}Glass Card{} breaks',
            '{C:inactive}(Carries 1/100 of Angewomon growth){}',
            '{C:inactive}(Currently {X:mult,C:white}^#4#{C:inactive} Mult){}'
        }
    },
    x_antibody_form = { pos = { x = 7, y = 2 } },
})


BM.register_digimon({
    slug = 'ophanimon_falldown_mode',
    name = 'Ophanimon Falldown Mode',
    stage = 'Beyond',
    attribute = 'Vaccine',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 7, y = 0},
    extra = {}, -- Replace with actual extra info
    text = {
        'NO CLUE'
    },
    digimon_tooltips = {'ophanimon', 'angewomon'},
    -- dynamic_vars = function(card, e) return {e.virus_mult or 0} end, -- Replace with actual dynamic vars
    effect = 'Nah',
    x_antibody = true,
    x_antibody_tooltip = {
        text = {
            'NO FUCKING CLUE'
        }
    },
    x_antibody_form = { pos = { x = 8, y = 2 } },
})

BM.register_digimon({
    slug = 'mastemon',
    name = 'Mastemon',
    stage = 'Mega',
    attribute = 'Vaccine',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 8, y = 0},
    extra = {}, -- Replace with actual extra info
    text = {
        'Glass and Steel cards are interchangeable',
        'Add {X:mult,C:white}x0.3{} to mult on',
        'Glass and Steel card triggers',
        'Applies Angewomon’s and LadyDevimon’s effect',
        '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult){}'
    },
    digimon_tooltips = {'angewomon', 'ladydevimon'},
    dynamic_vars = function(card, e) return {e.xmult or 1} end, -- Replace with actual dynamic vars
    effect = 'Glass and Steel cards are interchangeable and Multiple Mult by {X:mult,C:white}X1.1{} every time a Glass or Steel card triggers',
    x_antibody = false, --for now it's a manual update to enable x-antibody until i get the config working
    x_antibody_tooltip = {
        text = {
            'Glass and Steel cards are interchangeable',
            'Multiply mult by {X:mult,C:white}x1.1{} on',
            'Glass and Steel card triggers',
            'Applies Angewomon’s and LadyDevimon’s effect',
            '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult){}'
        }
    },
    x_antibody_form = { pos = { x = 8, y = 2 } },
})


--#endregion