local BM = Balatromon
local atlas = "Joker_3rd"

-- #region Labramon line
-- Built around Protected cards, for the Attribute that saves a card once
BM.register_digimon({
    slug = 'paomon',
    name = 'Paomon',
    stage = 'Fresh',
    attribute = 'None',
    evolves_to = 'Xiaomon',
    atlas = atlas,
    pos = {x = 4, y = 12},
    blueprint_compat = false,
    text = {
        'At the end of a {C:attention}Boss Blind{}, {C:attention}3{} random cards',
        'without an Attribute in your',
        'deck become {C:attention}Protected{}',
    },
    inherit = {
        'At the end of a {C:attention}Boss Blind{}, {C:attention}3{} random cards',
        'without an Attribute in your',
        'deck become {C:attention}Protected{}',
    },
    effect = 'At the end of a Boss Blind, 3 random cards without an Attribute in your deck become Protected',
})

BM.register_digimon({
    slug = 'xiaomon',
    name = 'Xiaomon',
    stage = 'In-Training',
    attribute = 'None',
    evolves_to = 'Labramon',
    atlas = atlas,
    pos = {x = 5, y = 12},
    text = {
        'Each {C:attention}Protected{} card held in hand',
        'gives {C:chips}+10{} Chips',
    },
    inherit = {
        'Each {C:attention}Protected{} card held in hand',
        'gives {C:chips}+10{} Chips',
    },
    effect = 'Each Protected card held in hand gives +10 Chips',
})

BM.register_digimon({
    slug = 'labramon',
    name = 'Labramon',
    stage = 'Rookie',
    attribute = 'Vaccine',
    evolves_to = 'Seasarmon',
    atlas = atlas,
    pos = {x = 6, y = 12},
    blueprint_compat = false,
    text = {
        'If the {C:attention}first hand{} of the round is a',
        'single card, it becomes {C:attention}Protected{}',
    },
    inherit = {
        'If the {C:attention}first hand{} of the round is a',
        'single card, it becomes {C:attention}Protected{}',
    },
    effect = 'If the first hand of the round is a single card, it becomes Protected',
})

BM.register_digimon({
    slug = 'seasarmon',
    name = 'Seasarmon',
    stage = 'Champion',
    attribute = 'Vaccine',
    evolves_to = 'Caturamon, Cerberusmon',
    atlas = atlas,
    pos = {x = 7, y = 12},
    extra = {
        seasarmon_mult = 0,
    },
    text = {
        'Gains {C:mult}+4{} Mult whenever a card',
        'uses up its {C:attention}Protected{}',
        '{C:inactive}(Currently {C:mult}+#4#{C:inactive} Mult){}',
    },
    inherit = {
        'Gains {C:mult}+4{} Mult whenever a card',
        'uses up its {C:attention}Protected{}',
        '{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult){}',
    },
    dynamic_vars = function(card, e) return {e.seasarmon_mult or 0} end,
    effect = 'Gains +4 Mult whenever a card uses up its Protected',
})

BM.register_digimon({
    slug = 'caturamon',
    name = 'Caturamon',
    stage = 'Ultimate',
    attribute = 'Data',
    evolves_to = 'Anubismon',
    atlas = atlas,
    pos = {x = 8, y = 12},
    blueprint_compat = false,
    text = {
        'The first {C:attention}2{} cards each round to use up',
        '{C:attention}Protected{} get it back and earn {C:money}$3{} each',
    },
    inherit = {
        'The first {C:attention}2{} cards each round to use up',
        '{C:attention}Protected{} get it back and earn {C:money}$3{} each',
    },
    effect = 'The first 2 cards each round to use up Protected get it back and earn $3 each',
})

BM.register_digimon({
    slug = 'anubismon',
    name = 'Anubismon',
    stage = 'Mega',
    attribute = 'Vaccine',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 9, y = 12},
    text = {
        'The first playing card destroyed each round',
        'returns to your deck as a {C:attention}Protected{} copy',
        '{X:chips,C:white}X0.1{} Chips for each {C:attention}Protected{} card in your full deck',
        '{C:inactive}(Currently {X:chips,C:white}X#4#{C:inactive} Chips){}',
    },
    dynamic_vars = function(card, e) return {BM.anubismon_xchips()} end,
    effect = 'The first playing card destroyed each round returns to your deck as a Protected copy. X0.1 Chips for each Protected card in your full deck',
})

-- #endregion

-- #region Gaomon line
-- Built around Exposed cards, which lose their Enhancement on the 6th trigger. That count is the combo
BM.register_digimon({
    slug = 'gaomon',
    name = 'Gaomon',
    stage = 'Rookie',
    attribute = 'Data',
    evolves_to = 'Gaogamon',
    atlas = atlas,
    pos = {x = 0, y = 13},
    blueprint_compat = false,
    text = {
        'The first {C:attention}Enhanced{} card scored',
        'each round becomes {C:attention}Exposed{}',
    },
    inherit = {
        'The first {C:attention}Enhanced{} card scored',
        'each round becomes {C:attention}Exposed{}',
    },
    effect = 'The first Enhanced card scored each round becomes Exposed',
})

BM.register_digimon({
    slug = 'gaogamon',
    name = 'Gaogamon',
    stage = 'Champion',
    attribute = 'Data',
    evolves_to = 'MachGaogamon',
    atlas = atlas,
    pos = {x = 1, y = 13},
    text = {
        'Each {C:attention}Exposed{} trigger gives {C:mult}+3{} Mult for',
        'every trigger that card has used',
        '{C:inactive}({C:mult}+3{C:inactive} on the 1st, up to {C:mult}+18{C:inactive} on the 6th){}',
    },
    inherit = {
        'Each {C:attention}Exposed{} trigger gives {C:mult}+3{} Mult for',
        'every trigger that card has used',
        '{C:inactive}({C:mult}+3{C:inactive} on the 1st, up to {C:mult}+18{C:inactive} on the 6th){}',
    },
    effect = 'Each Exposed trigger gives +3 Mult for every trigger that card has used, up to +18 on the 6th',
})

BM.register_digimon({
    slug = 'machgaogamon',
    name = 'MachGaogamon',
    stage = 'Ultimate',
    attribute = 'Data',
    evolves_to = 'MirageGaogamon',
    atlas = atlas,
    pos = {x = 2, y = 13},
    blueprint_compat = false,
    text = {
        'When an {C:attention}Exposed{} card loses its Enhancement,',
        'it gains a different random one',
        'and you earn {C:money}$3{}',
    },
    inherit = {
        'When an {C:attention}Exposed{} card loses its Enhancement,',
        'it gains a different random one',
        'and you earn {C:money}$3{}',
    },
    effect = 'When an Exposed card loses its Enhancement, it gains a different random one and you earn $3',
})

BM.register_digimon({
    slug = 'miragegaogamon',
    name = 'MirageGaogamon',
    stage = 'Mega',
    attribute = 'Data',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 3, y = 13},
    text = {
        'Retrigger {C:attention}Exposed{} cards, both',
        'played and held in hand',
        'Each {C:attention}6th{} Exposed trigger gives {X:chips,C:white}X2{} Chips',
    },
    effect = 'Retrigger Exposed cards, both played and held in hand. Each 6th Exposed trigger gives X2 Chips',
})

-- #endregion

-- #region Shoemon line
-- Built around Liberated cards, which run out on their 5th play. Midnight for Cendrillmon
BM.register_digimon({
    slug = 'shoemon',
    name = 'Shoemon',
    stage = 'Rookie',
    attribute = 'Virus',
    evolves_to = 'ShoeShoemon',
    atlas = atlas,
    pos = {x = 4, y = 13},
    blueprint_compat = false,
    text = {
        'At end of round, a random {C:attention}unenhanced{} card',
        'without an Attribute held in hand',
        'becomes {C:attention}Liberated{}',
    },
    inherit = {
        'At end of round, a random {C:attention}unenhanced{} card',
        'without an Attribute held in hand',
        'becomes {C:attention}Liberated{}',
    },
    effect = 'At end of round, a random unenhanced card without an Attribute held in hand becomes Liberated',
})

BM.register_digimon({
    slug = 'shoeshoemon',
    name = 'ShoeShoemon',
    stage = 'Champion',
    attribute = 'Virus',
    evolves_to = 'Chaperomon',
    atlas = atlas,
    pos = {x = 5, y = 13},
    blueprint_compat = false,
    text = {
        'Scored {C:attention}Liberated{} cards',
        'permanently gain {C:chips}+10{} Chips',
    },
    inherit = {
        'Scored {C:attention}Liberated{} cards',
        'permanently gain {C:chips}+10{} Chips',
    },
    effect = 'Scored Liberated cards permanently gain +10 Chips',
})

BM.register_digimon({
    slug = 'chaperomon',
    name = 'Chaperomon',
    stage = 'Ultimate',
    attribute = 'Virus',
    evolves_to = 'Cendrillmon',
    atlas = atlas,
    pos = {x = 6, y = 13},
    blueprint_compat = false,
    text = {
        'When a {C:attention}Liberated{} card runs out,',
        'level up the played {C:attention}poker hand{}',
    },
    inherit = {
        'When a {C:attention}Liberated{} card runs out,',
        'level up the played {C:attention}poker hand{}',
    },
    effect = 'When a Liberated card runs out, level up the played poker hand',
})

BM.register_digimon({
    slug = 'cendrillmon',
    name = 'Cendrillmon',
    stage = 'Mega',
    attribute = 'Virus',
    evolves_to = '-',
    atlas = atlas,
    pos = {x = 7, y = 13},
    text = {
        'Scored {C:attention}Liberated{} cards give {X:mult,C:white}X3{} Mult on their {C:attention}5th{} play',
        'When one runs out, a random card without an',
        'Attribute in your deck becomes {C:attention}Liberated{}',
    },
    effect = 'Scored Liberated cards give X3 Mult on their 5th play. When one runs out, a random card without an Attribute in your deck becomes Liberated',
})

-- #endregion
