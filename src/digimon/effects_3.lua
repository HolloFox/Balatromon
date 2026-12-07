local BM = Balatromon
local H = BM.effect_handlers
local X = BM.x_antibody_effects 
local AH = BM.on_add_handler
local RH = BM.on_remove_handler

local attributes = {'Data', 'Vaccine', 'Virus', 'Free'}
local count_fields = {
    Data = 'data_count',
    Vaccine = 'vaccine_count',
    Virus = 'virus_count',
    Free = 'free_count'
}

--#region Argomon Line
local function times_argomon_triggered()
    return G.GAME and G.GAME.argomon_triggers or 0
end

local function increment_argomon()
    G.GAME.argomon_triggers = times_argomon_triggered() + 1
end

BM.infected_tally = function()
    local infected_tally = 0
    
    if not G or not G.playing_cards then
        return infected_tally
    end

    for _, playing_card in ipairs(G.playing_cards) do
        if BM.get_playing_attribute(playing_card) == 'Virus' then
            infected_tally = infected_tally + 1
        end
    end
    return infected_tally
end

BM.argomon_tally = function()
    if not G then
        return 0
    end

    return #SMODS.find_card("j_DigiMeel_argomon_fresh", true) 
    + #SMODS.find_card("j_DigiMeel_argomon_in_training", true) 
    + #SMODS.find_card("j_DigiMeel_argomon_rookie", true) 
    + #SMODS.find_card("j_DigiMeel_argomon_champion", true) 
    + #SMODS.find_card("j_DigiMeel_argomon_ultimate", true) 
    + #SMODS.find_card("j_DigiMeel_argomon_mega", true) 
end

H.argomon_fresh = function(card, context)
    if context.end_of_round and context.main_eval and BM.is_boss() and not context.blueprint then
        local made=0
        for _=1,2 do 
            local card = SMODS.add_card {
                set = 'Tarot',
                key = 'c_empress',
                edition = 'e_negative',
                area = G.consumeables
            }

            if card then
                BM.set_attributed_consumable(card, 'Virus') 
                made=made+1
            end
        end
        if made>0 then 
            increment_argomon()
            return {message='Created!'} 
        end
    end
end

H.argomon_in_training = function(card, context)
    if context.joker_main then 
        increment_argomon()
        card.ability.extra.chips = card.ability.extra.chips or 2
        return {
            chips = card.ability.extra.chips * BM.infected_tally()
        }
    end
end

H.argomon_rookie = function(card, context)
    if context.individual and context.cardarea==G.play and not context.other_card.debuff and not context.blueprint then
        if BM.get_playing_attribute(context.other_card) == 'Virus' and SMODS.pseudorandom_probability(card,'argomon_rookie',1,4) then
            BM.feed(card, BM.inherit_food(card, 1))
            increment_argomon()
            return { message='Nom!' }
        end
    end
end

H.argomon_champion = function(card, context)
    if context.joker_main then 
        increment_argomon()
        card.ability.extra.mult = card.ability.extra.mult or 1
        return {
            mult = math.max(1,card.ability.extra.mult * (BM.infected_tally() + BM.argomon_tally()))
        }
    end
end

H.argomon_ultimate = function(card, context)
    if context.end_of_round and context.main_eval then
        increment_argomon()
        SMODS.add_card({
            key = BM.center_key('argomon_fresh'),
            area = G.jokers,
            bypass_limit = true
        })
    end
end

H.argomon_mega = function(card, context)
    if context.joker_main then 
        increment_argomon()
        return {
            xmult = 1 + 0.1 * (G.GAME.argomon_triggers or 0)
        }
    end
end
--#endregion

--#region Angels
H.ophanimon = function(card, context)
    local inherited = H.angewomon(card, context)
    if context.hand_drawn and not context.blueprint then 
        for _,c in ipairs(context.hand_drawn or {}) do 
            if BM.has_enhancement(c,'m_glass') and not (c.seal == 'Red') then 
                c:set_seal('Red', false, false)
            end 
        end; 
    end
    return inherited
end

X.ophanimon = function(card, context, base)
    local e = card.ability.extra
    local inherited = X.angewomon(card, context)

    if context.hand_drawn and not context.blueprint then
        for _,c in ipairs(context.hand_drawn or {}) do
            if not (c.seal == 'Red') then
            c:set_seal('Red', false, false)
            end
        end
    end

    return inherited
end

H.ophanimon_falldown_mode = function(card, context)
    
end

X.ophanimon_falldown_mode = function(card, context, base)
   
end


local MastemonTriggers = {}

-- Mastemon
local function mastemon(card, context, x)

    local mult = function (value)
        return value + 0.3
    end
    if x then
        mult = function (value)
        return value * 1.1
        end
    end

    local e=card.ability.extra; 
    e.xmult=e.xmult or 1
    
    -- glass scoring in play
    if context.individual and context.cardarea==G.play
    and not context.other_card.debuff and not context.blueprint then
        if BM.has_enhancement(context.other_card,'m_glass') then
            e.xmult = mult(e.xmult)
        end 
    end

    -- steel scoring in hand
    if not context.end_of_round and context.individual and context.cardarea == G.hand
    and not context.other_card.debuff and not context.blueprint  then
        if BM.has_enhancement(context.other_card,'m_steel')  then
            e.xmult = mult(e.xmult)
        end
    end

    -- glass scoring in hand
    if context.individual and context.other_card then
        local joker_id = card.ID
        local playing_card_id = context.other_card and context.other_card.ID

        if (not MastemonTriggers[playing_card_id] or MastemonTriggers[playing_card_id] == joker_id) then
            MastemonTriggers[playing_card_id] = joker_id

            if context.cardarea == G.hand and not context.other_card.debuff then
                if context.other_card.config.center.key == 'm_glass' then
                    return {
                        x_mult = 1.5,
                        card = card
                    }
                end
            end

            -- steel scoring in play
            if context.cardarea==G.play and not context.other_card.debuff and not context.blueprint then
                if context.other_card.config.center.key == 'm_steel' then
                    return {
                        x_mult = 2.0,
                        card = card
                    }
                end 
            end
        end
    end

    -- return the current xmult and reset the trigger
    if context.joker_main then
        MastemonTriggers = {}
        return {xmult=e.xmult}
    end 
end

X.mastemon = function (card, context) return mastemon(card, context, true) end
H.mastemon = function(card, context) return mastemon(card, context, false) end

AH.mastemon = function(card)
    if G and G.GAME then
        if not G.GAME.enhancement_chaining then
            G.GAME.enhancement_chaining = {}
        end

        if not G.GAME.enhancement_chaining.m_steel then
            G.GAME.enhancement_chaining.m_steel = {}
        end
        if not G.GAME.enhancement_chaining.m_glass then
            G.GAME.enhancement_chaining.m_glass = {}
        end

        G.GAME.enhancement_chaining.m_steel.m_glass = true
        G.GAME.enhancement_chaining.m_glass.m_steel = true
    end
end

RH.mastemon = function(card)
    if #SMODS.find_card("j_DigiMeel_mastemon", true)  == 0 then
        if G and G.GAME then
        if not G.GAME.enhancement_chaining then
            G.GAME.enhancement_chaining = {}
        end

        if not G.GAME.enhancement_chaining.m_steel then
            G.GAME.enhancement_chaining.m_steel = {}
        end
        if not G.GAME.enhancement_chaining.m_glass then
            G.GAME.enhancement_chaining.m_glass = {}
        end

        G.GAME.enhancement_chaining.m_steel.m_glass = false
        G.GAME.enhancement_chaining.m_glass.m_steel = false
    end
    end
end

--#endregion