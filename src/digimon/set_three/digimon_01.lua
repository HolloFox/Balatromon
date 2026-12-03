local BM = Balatromon
local atlas = "Joker_3rd"

-- This is the Argomon Line
--#region Argomon
BM.register_digimon({
    slug = 'argomon_fresh',
    name = 'Argomon Fresh',
    stage = 'Fresh',
    attribute = 'None',
    evolves_to = 'Argomon In Training',
    evolution_rules = {argomon_in_training = {note = "Standard route"}},
    atlas = atlas,
    pos = {x = 0, y = 0},
    extra = {}, -- Replace with actual extra info
    text = {
        'End of Boss Blind creat 2 Negative Empress with Virus Attribute'
    },
    -- dynamic_vars = function(card, e) return {e.virus_mult or 0} end, -- Replace with actual dynamic vars
    effect = 'End of Boss Blind creat 2 Negative Empress with Virus Attribute'
})

BM.register_digimon({
    slug = 'argomon_in_training',
    name = 'Argomon In Training',
    stage = 'In-Training',
    attribute = 'None',
    evolves_to = 'Argomon Rookie',
    atlas = atlas,
    pos = {x = 1, y = 0},
    extra = {}, -- Replace with actual extra info
    text = {
        ''
    },
    -- dynamic_vars = function(card, e) return {e.virus_mult or 0} end, -- Replace with actual dynamic vars
    effect = ''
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
        ''
    },
    -- dynamic_vars = function(card, e) return {e.virus_mult or 0} end, -- Replace with actual dynamic vars
    effect = ''
})


BM.register_digimon({
    slug = 'argomon_champion',
    name = 'Argomon Champion',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'Argomon Ultimate',
    atlas = atlas,
    pos = {x = 3, y = 0},
    extra = {}, -- Replace with actual extra info
    text = {
        ''
    },
    -- dynamic_vars = function(card, e) return {e.virus_mult or 0} end, -- Replace with actual dynamic vars
    effect = ''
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
        ''
    },
    -- dynamic_vars = function(card, e) return {e.virus_mult or 0} end, -- Replace with actual dynamic vars
    effect = ''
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
        ''
    },
    -- dynamic_vars = function(card, e) return {e.virus_mult or 0} end, -- Replace with actual dynamic vars
    effect = ''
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
        'Multiple Mult by {X:mult,C:white}X1.1{} every time',
        'a Glass or Steel card triggers',
        'Applies Angewomon’s and LadyDevimon’s effect',
        '{C:inactive}(Currently {X:mult,C:white}X#4#{C:inactive} Mult){}'
    },
    digimon_tooltips = {'angewomon', 'ladydevimon'},
    dynamic_vars = function(card, e) return {e.xmult or 1} end, -- Replace with actual dynamic vars
    effect = 'Glass and Steel cards are interchangeable and Multiple Mult by {X:mult,C:white}X1.1{} every time a Glass or Steel card triggers'
})


--#endregion