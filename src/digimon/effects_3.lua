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
H.argomon_fresh = function(card, context)

end

H.argomon_in_training = function(card, context)
    local inherited = H.argomon_fresh(card,context)

    return inherited
end

H.argomon_rookie = function(card, context)
    local inherited = H.argomon_in_training(card,context)

    return inherited
end

H.argomon_champion = function(card, context)
    local inherited = H.argomon_rookie(card,context)

    return inherited
end

H.argomon_ultimate = function(card, context)
    local inherited = H.argomon_champion(card,context)

    return inherited
end

H.argomon_mega = function(card, context)
    local inherited = H.argomon_ultimate(card,context)

    return inherited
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

H.mastemon = function(card, context)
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
            e.xmult = e.xmult*1.1
            return { message='XMult Up!' }
        end
        if BM.has_enhancement(context.other_card,'m_steel')  then
            e.xmult = e.xmult*1.1
            -- add glass scoring to steel
            return { message='XMult Up!', xmult = 2 }
        end 
    end

    -- steel scoring in hand
    if not context.end_of_round and context.individual and context.cardarea == G.hand
    and not context.other_card.debuff and not context.blueprint  then
        if BM.has_enhancement(context.other_card,'m_glass') then
            e.xmult = e.xmult*1.1
            -- add steel scoring to glass
            return { message='XMult Up!', xmult = 1.5 }
        end
        if BM.has_enhancement(context.other_card,'m_steel')  then
            e.xmult = e.xmult*1.1
            return { message='XMult Up!' }
        end
    end

    -- return the current xmult
    if context.joker_main then return {xmult=e.xmult} end 
end
--#endregion