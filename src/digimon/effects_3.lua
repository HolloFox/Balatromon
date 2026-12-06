local BM = Balatromon
local H = BM.effect_handlers
local X = BM.x_antibody_effects 

local attributes = {'Data', 'Vaccine', 'Virus', 'Free'}
local count_fields = {
    Data = 'data_count',
    Vaccine = 'vaccine_count',
    Virus = 'virus_count',
    Free = 'free_count'
}

local has_enhancement = function(card, enhancement, recursive)
  if recursive then
    return SMODS.has_enhancement(card, enhancement)
  else
    return card.config.center.key == enhancement
  end
end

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
    
    -- Boss Blind, create 1 of each negative justice and negative chariot
    if context.end_of_round and context.main_eval and BM.is_boss() then
        BM.add_consumable('Tarot','c_chariot','e_negative')
        BM.add_consumable('Tarot','c_justice','e_negative')
        return {message='Created!'}
    end

    local e=card.ability.extra; e.xmult=e.xmult or 1

    -- Angewomon (glass and steel)
    if context.remove_playing_cards and not context.blueprint then local n=0; for _,c in ipairs(context.removed or {}) do if BM.has_enhancement(c,'m_steel') then n=n+1 end end; if n>0 then e.xmult=e.xmult+0.69*n; return {message='XMult Up!'} end end    
    local inherited = H.angewomon(card, context)
    if inherited then return inherited end

    -- LadyDevimon (glass and steel)
    if context.discard and BM.has_enhancement(context.other_card,'m_glass') then return {dollars=2} end
    inherited = H.ladydevimon(card, context)
    if inherited then return inherited end

    if context.check_enhancement then
      if has_enhancement(context.other_card, 'm_glass') then
          return {m_steel = true}
      end
      if has_enhancement(context.other_card, 'm_steel') then
          return {m_glass = true}
      end
    end

    -- glass scoring in play
    if context.individual and context.cardarea==G.play
    and not context.other_card.debuff and not context.blueprint then
        if BM.has_enhancement(context.other_card,'m_glass') then
            e.xmult = mult(e.xmult)
            return { message='XMult Up!' }
        end
        if BM.has_enhancement(context.other_card,'m_steel')  then
            e.xmult = mult(e.xmult)
            -- add glass scoring to steel
            return { message='XMult Up!', xmult = 2 }
        end 
    end

    -- steel scoring in hand
    if not context.end_of_round and context.individual and context.cardarea == G.hand
    and not context.other_card.debuff and not context.blueprint  then
        if BM.has_enhancement(context.other_card,'m_glass') then
            e.xmult = mult(e.xmult)
            -- add steel scoring to glass
            return { message='XMult Up!', xmult = 1.5 }
        end
        if BM.has_enhancement(context.other_card,'m_steel')  then
            e.xmult = mult(e.xmult)
            return { message='XMult Up!' }
        end
    end

    -- return the current xmult
    if context.joker_main then return {xmult=e.xmult} end 
end

X.mastemon = function (card, context) return mastemon(card, context, true) end
H.mastemon = function(card, context) return mastemon(card, context, false) end
--#endregion