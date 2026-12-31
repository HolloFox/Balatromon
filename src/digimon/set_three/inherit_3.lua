local BM = Balatromon
local H = BM.inherit_handlers
local EH = BM.effect_handlers


--#region Argomon Line, 
--straight up inherit_handlers and define dynamic_vars/loc_vars
-- Argomon Mega raises this, which strengthens the effects it inherited
local function argomon_count(card)
    return card and card.ability and card.ability.extra and card.ability.extra.argomon_count or 1
end

H.argomon_fresh = { 
    calculate = function(card, context) return EH.argomon_fresh(card, context) end,
    preview_text = {'End of Boss Blind create 2 Negative Empress with Virus Attribute'},
}
H.argomon_in_training = { 
    calculate = function(card, context) return EH.argomon_in_training(card, context) end,
    loc_vars = function(card, s) return {argomon_count(card) * 5 * BM.infected_tally()} end,
    preview_text = {'{C:chips}+5{} chips per infected card in your full deck',}
}
H.argomon_rookie = { 
    calculate = function(card, context) return EH.argomon_rookie(card, context) end,
    loc_vars = function(card, e)
        local numerator, denominator = SMODS.get_probability_vars(card,1,4,'argomon_feed')
        return {
            numerator or 1,
            denominator or 4
        }
    end,
    preview_text = {
        'Scoring Infected cards has a {C:green}chance{} to reduce Hunger'
    },
}
H.argomon_champion = { 
    calculate = function(card, context) return EH.argomon_champion(card, context) end,
    loc_vars = function(card, e)
        local mult = math.max(1, argomon_count(card) * (BM.infected_tally() + BM.argomon_tally()))
        return {
            mult or 0
        }
    end,
    preview_text = {
        '{C:mult}+1{} mult for each argomon and Infected card owned'
    }
}
H.argomon_ultimate = {
    calculate = function(card, context) return EH.argomon_ultimate(card, context) end,
    loc_vars = function(card, e)
        local argomon_triggers = (1 + 0.1 * (G.GAME and G.GAME.argomon_triggers or 0)) ^ argomon_count(card)
        return {
            argomon_triggers or 1
        }
    end,
    preview_text = {
        '{X:mult,C:white}X0.1{} Mult for every {C:attention}Argomon Trigger{}',
        'that has occurred this run'
    }
}
H.argomon_mega = { 
    calculate = function(card, context) return EH.argomon_mega(card, context) end,
    loc_vars = function(card, e)
        return {
            argomon_count(card)
        }
    end
}
--#endregion

--#region 1 hand per round archetype
-- single_hand keeps the 1 hand rule on the Digimon that inherits the effect (see effects_3.lua).
-- The inherited effect is the same effect: it takes over the growth and keeps growing.
H.minervamon = {
    single_hand = true,
    on_evolve = function(card, s, old) s.xchips = old.xchips or 1 end,
    on_return = function(card, s) card.ability.extra.xchips = s.xchips or 1 end,
    calculate = function(card, context, s) return EH.minervamon(card, context, s) end,
    loc_vars = function(card, e) return {e.xchips or 1, BM.draw_discard_rate()} end,
    preview_text = {
        'Play only {C:blue}1{} hand each round',
        'Gain {X:chips,C:white}X0.01{} Chips per hand you would have had,',
        'for every card {C:attention}drawn{} or {C:attention}discarded{}'
    }
}
H.mervamon = {
    single_hand = true,
    on_evolve = function(card, s, old) s.xmult = old.xmult or 1 end,
    on_return = function(card, s) card.ability.extra.xmult = s.xmult or 1 end,
    calculate = function(card, context, s) return EH.mervamon(card, context, s) end,
    loc_vars = function(card, e) return {e.xmult or 1, BM.draw_discard_rate()} end,
    preview_text = {
        'Play only {C:blue}1{} hand each round',
        'Gain {X:mult,C:white}X0.01{} Mult per hand you would have had,',
        'for every card {C:attention}drawn{} or {C:attention}discarded{}'
    }
}
--#endregion

--#region Beelzemon line
H.impmon = {
    calculate = EH.impmon,
    loc_vars = function(card, s) return {4 * BM.unused_hands()} end,
    preview_text = {
        '{C:mult}+4{} Mult for each',
        'unused {C:blue}hand{}',
        '{C:inactive}(Includes hands you would have had){}'
    }
}
H.sangloupmon = {
    calculate = EH.sangloupmon,
    loc_vars = function(card, s) return {2 * BM.unused_hands()} end,
    preview_text = {
        'Scored cards give {C:mult}+2{} Mult',
        'for each unused {C:blue}hand{}',
        '{C:inactive}(Includes hands you would have had){}'
    }
}
H.astamon = {
    calculate = EH.astamon,
    loc_vars = function(card, s) return {1 + 0.5 * BM.unused_hands()} end,
    preview_text = {
        '{X:mult,C:white}X0.5{} Mult for each unused {C:blue}hand{}',
        '{C:inactive}(Includes hands you would have had){}'
    }
}
H.beelzemon = {
    calculate = EH.beelzemon,
    loc_vars = function(card, s) return {1 + 0.1 * BM.would_be_hands()} end,
    preview_text = {
        'Scored cards give {X:mult,C:white}X0.1{} Mult for each',
        'hand you would have had this round'
    }
}
H.beelzemon_blast_mode = {
    calculate = EH.beelzemon_blast_mode,
    loc_vars = function(card, s) return {1 + 0.2 * BM.would_be_hands()} end,
    preview_text = {
        'Cards held in hand give {X:mult,C:white}X0.2{} Mult for each',
        'hand you would have had this round'
    }
}
--#endregion

--#region Dark Renamon line
H.youkomon = {
    on_evolve = function(card, s, old) s.toll, s.mult = old.toll or 5, old.mult or 0 end,
    on_return = function(card, s)
        card.ability.extra.toll, card.ability.extra.mult = s.toll or 5, s.mult or 0
    end,
    calculate = function(card, context, s) return EH.youkomon(card, context, s) end,
    loc_vars = function(card, e) return {e.toll or 5, e.mult or 0} end,
    preview_text = {
        "Keep Youkomon's Mult and final toll",
        'Gain {C:mult}+2{} Mult for each {C:money}$1{} lost to it'
    }
}
-- Taomon's inherit flipped: pay when the rank scores instead of earning when it is discarded
H.doumon = {
    on_evolve = function(card, s, old)
        local inherited = (s.granted and old or card.ability.extra).bm_inherited_state or {}
        local ranks = BM.deck_ranks()
        s.rank = s.rank or inherited.renamon and inherited.renamon.rank
            or BM.random_element(#ranks > 0 and ranks or BM.RANKS, 'inherit_doumon')
        if not s.granted then BM.thrash(card, 'renamon') end
    end,
    calculate = function(card, context, s)
        if context.individual and context.cardarea == G.play
        and s.rank and context.other_card and not context.other_card.debuff
        and BM.card_has_rank(context.other_card, s.rank) and BM.reserve_money(2) then
            return {dollars = -2, xmult = 1.5}
        end
    end,
    loc_vars = function(card, s) return {BM.rank_name(s.rank)} end,
    preview_text = {
        'Thrash Renamon inherited effect',
        'Scored {C:attention}[rank]s{} cost {C:money}$2{} and give {X:mult,C:white}X1.5{} Mult',
        '{C:inactive}(No effect if you cannot pay){}'
    }
}
H.kuzuhamon = {
    calculate = function(card, context)
        if context.joker_main then return {xmult = BM.spent_mult(20)} end
    end,
    loc_vars = function(card, s) return {BM.spent_mult(20)} end,
    preview_text = {'{X:mult,C:white}X1{} Mult for every {C:money}$20{} spent or lost this Ante'}
}
H.sakuyamon = {
    calculate = function(card, context)
        if context.joker_main then return {xmult = BM.cash_mult(20)} end
    end,
    loc_vars = function(card, s) return {BM.cash_mult(20)} end,
    preview_text = {'{X:mult,C:white}X1{} Mult for every {C:money}$20{} owned'}
}
--#endregion

--#region Diaboromon line
H.chrysalimon = {
    calculate = EH.chrysalimon,
    loc_vars = function(card, s) return {BM.empty_slot_xmult()} end,
    preview_text = {
        '{X:mult,C:white}X0.5{} Mult for every empty Joker slot',
        '{C:inactive}(Kuramon line ignored){}'
    }
}
H.infermon = {pseudo_empty = 1}
-- Keeps cloning, but the Mult it gained stops growing
H.diaboromon = {
    on_evolve = function(card, s, old) s.xmult = old.xmult or 1 end,
    on_return = function(card, s) card.ability.extra.xmult = s.xmult or 1 end,
    calculate = function(card, context, s)
        if context.setting_blind and context.main_eval
        and not context.blueprint and not context.retrigger_joker then
            if BM.add_temporary_jokers('diaboromon') > 0 then return {message = 'Multiply!'} end
        end
        if context.joker_main and (s.xmult or 1) > 1 then return {xmult = s.xmult} end
    end,
    loc_vars = function(card, s) return {s.xmult or 1} end,
    preview_text = {
        "Keep Diaboromon's {X:mult,C:white}XMult{}",
        'When {C:attention}Blind{} is selected, fill empty',
        'Joker slots with temporary clones'
    }
}
--#endregion

--#region Lucemon line
H.lucemon = {
    calculate = function(card, context)
        if G.GAME.current_round.hands_played == 0 then return BM.lucky_first_card(context) end
    end
}
H.lucemon_chaos_mode = {calculate = EH.lucemon_chaos_mode}
--#endregion

--#region Examon line
H.dracomon = {
    calculate = EH.dracomon,
    loc_vars = function(card, s) return {4 * BM.full_house_level()} end,
    preview_text = {'{C:mult}+4{} Mult for each level of {C:attention}Full House{}'}
}
H.coredramon = {
    calculate = function(card, context, s) return EH.coredramon(card, context, s) end
}
--#endregion

--#region Titans
H.goblimon = {calculate = EH.goblimon}
H.snowgoblimon = {calculate = EH.snowgoblimon}
H.shamanmon = {
    calculate = EH.shamanmon,
    loc_vars = function(card, s)
        local numerator, denominator = SMODS.get_probability_vars(card, 1, 4, 'shamanmon_tarot')
        return {numerator or 1, denominator or 4}
    end,
    preview_text = {
        'Scored {C:attention}Stone Cards{} have a {C:green}chance{} to',
        'create a {C:tarot}Tarot{} card {C:inactive}(Must have room){}'
    }
}
H.fugamon = {calculate = EH.fugamon}
H.hyogamon = {calculate = EH.hyogamon}
H.frigimon = {calculate = EH.frigimon}
H.ogremon = {calculate = EH.ogremon}
H.gotsumon = {calculate = EH.gotsumon}
H.golemon = {
    calculate = EH.golemon,
    loc_vars = function(card, s) return {3 * BM.count_deck_enhancement('m_stone')} end,
    preview_text = {'{C:mult}+3{} Mult for each {C:attention}Stone Card{}', 'in your full deck'}
}
H.icemon = {calculate = EH.icemon}
H.meteormon = {calculate = EH.meteormon}
H.iceleomon = {calculate = EH.iceleomon}
H.pandamon = {calculate = EH.pandamon}
H.cerberusmon = {calculate = EH.cerberusmon}
--#endregion

--#region Black Agumon and Black Gabumon lines
H.agumon_black = {
    calculate = function(card, context)
        local mult = 2 * BM.missing_cards()
        if context.joker_main and mult > 0 then return {mult = mult} end
    end,
    loc_vars = function(card, s) return {2 * BM.missing_cards()} end,
    preview_text = {
        '{C:mult}+2{} Mult for each',
        'card your full deck is below its {C:attention}starting size{}'
    }
}
H.greymon_blue = {calculate = BM.greymon_blue_destroy}
H.darktyrannomon = {calculate = EH.darktyrannomon}
-- Same as what MetalGreymon does for WarGreymon
H.metalgreymon_virus = {
    base = function(card, field, initial)
        if BM.get_card_slug(card) == 'blackwargreymon' then
            if field == 'xmult' then return 3 end
            if field == 'x_blackwargreymon_emult' then return 1.2 end
        end
        return initial
    end
}
H.metaltyrannomon = {calculate = EH.metaltyrannomon}
H.gabumon_black = {calculate = EH.gabumon_black}
H.psychemon = {calculate = EH.psychemon}
H.garurumon_black = {calculate = EH.garurumon_black}
H.weregarurumon_black = {calculate = EH.weregarurumon_black}
H.kiimon = {calculate = EH.kiimon}
H.caprimon = {calculate = EH.caprimon}
H.snowagumon = {calculate = EH.snowagumon}
H.mojyamon = {calculate = EH.mojyamon}
H.toyagumon = {calculate = EH.toyagumon}
H.clearagumon = {calculate = EH.clearagumon}
H.geogreymon = {calculate = EH.geogreymon}
H.guardromon_gold = {calculate = EH.guardromon_gold}
--#endregion

--#region Dark Digimon, black Terriermon and Guilmon lines, Dracomon extras
H.zurumon = {calculate = EH.zurumon}
H.yaamon = {calculate = EH.yaamon}
H.tsukaimon = {calculate = EH.tsukaimon}
H.gazimon = {calculate = EH.gazimon}
H.blackgatomon = {calculate = EH.blackgatomon}
H.skullsatamon = {calculate = EH.skullsatamon}
H.terriermon_assistant = {calculate = EH.terriermon_assistant}
H.blackgargomon = {calculate = EH.blackgargomon}
H.blackrapidmon = {calculate = EH.blackrapidmon}
H.blackgrowlmon = {calculate = EH.blackgrowlmon}
H.blackwargrowlmon = {calculate = EH.blackwargrowlmon}
H.petitmon = {calculate = EH.petitmon}
H.babydmon = {calculate = EH.babydmon}
H.coredramon_green = {calculate = EH.coredramon_green}
H.groundramon = {
    calculate = EH.groundramon,
    loc_vars = function(card, s) return {60 * BM.full_house_level()} end,
    preview_text = {
        '{C:chips}+60{} Chips for each level',
        'of {C:attention}Full House{}'
    }
}
--#endregion

--#region Water, plants, insects, luck and Mamemon
H.betamon = {calculate = EH.betamon}
H.modokibetamon = {calculate = EH.modokibetamon}
H.syakomon = {calculate = EH.syakomon}
H.waruseadramon = {calculate = EH.waruseadramon}
H.budmon = {calculate = EH.budmon}
H.floramon = {calculate = EH.floramon}
H.alraumon = {calculate = EH.alraumon}
H.weedmon = {calculate = EH.weedmon}
H.junglemojyamon = {calculate = EH.junglemojyamon}
H.megakabuterimon_blue = {calculate = EH.megakabuterimon_blue}
H.otamamon = {
    calculate = EH.otamamon,
    loc_vars = function(card, s) local n, d = SMODS.get_probability_vars(card, 1, 2, 'otamamon') return {n or 1, d or 2} end,
    preview_text = {
        '{C:green}chance{} for {C:mult}+20{} Mult'
    }
}
H.otamamon_red = {
    calculate = EH.otamamon_red,
    loc_vars = function(card, s) local n, d = SMODS.get_probability_vars(card, 1, 2, 'otamamon_red') return {n or 1, d or 2} end,
    preview_text = {
        '{C:green}chance{} for {C:chips}+100{} Chips'
    }
}
H.geremon = {
    calculate = EH.geremon,
    loc_vars = function(card, s) local n, d = SMODS.get_probability_vars(card, 1, 3, 'geremon') return {n or 1, d or 3} end,
    preview_text = {
        '{C:green}chance{} for {X:mult,C:white}X4{} Mult'
    }
}
H.sukamon = {
    calculate = EH.sukamon,
    loc_vars = function(card, s) local n, d = SMODS.get_probability_vars(card, 1, 3, 'sukamon') return {n or 1, d or 3} end,
    preview_text = {
        'Discarded cards have a',
        '{C:green}chance{} to earn {C:money}$1{}'
    }
}
H.platinumsukamon = {
    calculate = EH.platinumsukamon,
    loc_vars = function(card, s) local n, d = SMODS.get_probability_vars(card, 1, 4, 'platinumsukamon') return {n or 1, d or 4} end,
    preview_text = {
        'Scored cards have a',
        '{C:green}chance{} to earn {C:money}$2{}'
    }
}
H.etemon = {
    calculate = EH.etemon,
    loc_vars = function(card, s) local n, d = SMODS.get_probability_vars(card, 1, 2, 'etemon') return {n or 1, d or 2} end,
    preview_text = {
        'Scored cards have a',
        '{C:green}chance{} to retrigger'
    }
}
H.mamemon = {calculate = EH.mamemon}
H.metalmamemon = {calculate = EH.metalmamemon}
--#endregion

--#region Falcomon line
H.falcomon = {calculate = EH.falcomon}
H.peckmon = {calculate = EH.peckmon}
H.crowmon = {
    calculate = EH.crowmon,
    loc_vars = function(card, s) return {card and card.ability and card.ability.extra and card.ability.extra.crowmon_xmult or 1} end,
    preview_text = {
        'Gains {X:mult,C:white}X0.4{} Mult if {C:attention}3{} or more',
        '{C:attention}Gold Cards{} are held in hand at end of round'
    }
}
--#endregion

--#region Labramon line
H.paomon = {calculate = EH.paomon}
H.xiaomon = {calculate = EH.xiaomon}
H.labramon = {calculate = EH.labramon}
H.seasarmon = {
    calculate = EH.seasarmon,
    loc_vars = function(card, s) return {card and card.ability and card.ability.extra and card.ability.extra.seasarmon_mult or 0} end,
    preview_text = {
        'Gains {C:mult}+4{} Mult whenever a card',
        'uses up its {C:attention}Protected{}'
    }
}
H.caturamon = {calculate = EH.caturamon}
--#endregion

--#region Gaomon line
H.gaomon = {calculate = EH.gaomon}
H.gaogamon = {calculate = EH.gaogamon}
H.machgaogamon = {calculate = EH.machgaogamon}
--#endregion

--#region Shoemon line
H.shoemon = {calculate = EH.shoemon}
H.shoeshoemon = {calculate = EH.shoeshoemon}
H.chaperomon = {calculate = EH.chaperomon}
--#endregion

--#region Starmon line
H.chibickmon = {calculate = EH.chibickmon}
H.pickmon = {
    calculate = EH.pickmon,
    loc_vars = function(card, s) local n, d = SMODS.get_probability_vars(card, 1, 4, 'pickmon') return {n or 1, d or 4} end,
    preview_text = {
        'Scored {C:diamonds}Diamond{} cards have a',
        '{C:green}chance{} to earn {C:money}$1{}'
    }
}
H.zenimon = {
    calculate = EH.zenimon,
    loc_vars = function(card, s) local n, d = SMODS.get_probability_vars(card, 1, 4, 'zenimon') return {n or 1, d or 4} end,
    preview_text = {
        'If the played hand scores {C:attention}3{} or more',
        '{C:diamonds}Diamond{} cards, {C:green}chance{}',
        'to create a random {C:attention}Tag{}'
    }
}
H.starmon = {
    calculate = EH.starmon,
    loc_vars = function(card, s) local n, d = SMODS.get_probability_vars(card, 1, 4, 'starmon') return {n or 1, d or 4} end,
    preview_text = {
        'Scoring {C:diamonds}Diamond{} cards have a {C:green}chance{}',
        'to create and use a random {C:planet}Planet{} card',
        'before the hand is scored'
    }
}
H.superstarmon = {calculate = EH.superstarmon}
--#endregion

--#region Burgamon line
H.burgamon = {
    calculate = EH.burgamon,
    loc_vars = function(card, s) local n, d = SMODS.get_probability_vars(card, 1, 4, 'burgamon') return {n or 1, d or 4} end,
    preview_text = {
        'If the played hand scores a {C:hearts}Heart{} and',
        'a {C:spades}Spade{}, {C:green}chance{} to reduce the',
        '{C:attention}Hunger{} of a random hungry Digimon by {C:attention}1{}'
    }
}
H.burgermon = {calculate = EH.burgermon}
H.cho_hakkaimon = {
    calculate = EH.cho_hakkaimon,
    loc_vars = function(card, s) return BM.hunger_counts() end,
    preview_text = {
        'Scored {C:spades}Spades{} give {C:mult}+4{} Mult for each {C:attention}hungry{} Digimon',
        'Scored {C:hearts}Hearts{} give {C:chips}+20{} Chips for each {C:attention}full{} Digimon'
    }
}
--#endregion

--#region Chessmon lines
H.pawnchessmon_white = {calculate = EH.pawnchessmon_white}
H.knightchessmon_white = {calculate = EH.knightchessmon_white}
H.bishopchessmon = {calculate = EH.bishopchessmon}
H.pawnchessmon_black = {calculate = EH.pawnchessmon_black}
H.knightchessmon_black = {calculate = EH.knightchessmon_black}
H.rookchessmon = {calculate = EH.rookchessmon}
--#endregion

--#region Pomumon line
H.pomumon = {calculate = EH.pomumon}
H.vegiemon = {calculate = EH.vegiemon}
H.blossomon = {calculate = EH.blossomon}
H.ceresmon = {calculate = EH.ceresmon}
--#endregion

--#region Olympos XII
H.jupitermon = {
    calculate = EH.jupitermon,
    loc_vars = function(card, s) return {1 + 0.5 * BM.olympos_count()} end,
    preview_text = {
        '{X:mult,C:white}X0.5{} Mult for each different',
        '{C:attention}Olympos XII{} Digimon owned this run'
    }
}
H.junomon = {
    single_hand = true,
    calculate = EH.junomon,
    loc_vars = function(card, s) return {1 + 0.15 * BM.would_be_hands()} end,
    preview_text = {
        'Play only {C:blue}1{} hand each round',
        'Scored {C:attention}Wild Cards{} give {X:chips,C:white}X0.15{} Chips',
        'for each hand you would have had this round'
    }
}
H.apollomon_whispered = {
    on_evolve = function(card, s, old) s.whisper_xmult = old.whisper_xmult or 1 end,
    on_return = function(card, s) card.ability.extra.whisper_xmult = s.whisper_xmult or 1 end,
    calculate = EH.apollomon_whispered,
    loc_vars = function(card, s) return {string.format('%.2f', s.whisper_xmult or 1)} end,
    preview_text = {
        'Gains {X:mult,C:white}X0.25{} Mult when a {C:attention}Booster Pack{} is skipped',
        'Loses {X:mult,C:white}X0.1{} Mult when one is opened'
    }
}
--#endregion

--#region Bees and flowers
H.funbeemon = {calculate = EH.funbeemon}
H.waspmon = {calculate = EH.waspmon}
H.flymon = {calculate = EH.flymon}
H.forgebeemon = {calculate = EH.forgebeemon}
H.vespamon = {calculate = EH.vespamon}
H.cannonbeemon = {calculate = EH.cannonbeemon}
H.lotosmon = {calculate = EH.lotosmon}
--#endregion
