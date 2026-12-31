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

--#region Argomon Line
local function times_argomon_triggered()
    return G.GAME and G.GAME.argomon_triggers or 0
end

local function increment_argomon(amount)
    G.GAME.argomon_triggers = times_argomon_triggered() + (amount or 1)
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
    local cards = {}

    local keys = {
        "j_DigiMeel_argomon_fresh",
        "j_DigiMeel_argomon_in_training",
        "j_DigiMeel_argomon_rookie",
        "j_DigiMeel_argomon_champion",
        "j_DigiMeel_argomon_ultimate",
        "j_DigiMeel_argomon_mega"
    }

    local count = 0
    for _, key in ipairs(keys) do
        for _, card in ipairs(SMODS.find_card(key, true)) do
            table.insert(cards, card)
        end
    end

    -- Iterate over all matching cards
    for _, card in ipairs(cards) do
        if card.ability.extra and card.ability.extra.argomon_count then
            count = count + card.ability.extra.argomon_count
        end
    end

    return count
end

H.argomon_fresh = function(card, context)
    card.ability.extra.argomon_count = card.ability.extra.argomon_count or 1

    if context.end_of_round and context.main_eval and BM.is_boss() and not context.blueprint then
        local made=0
        for _=1,2*card.ability.extra.argomon_count do 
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
            increment_argomon(card.ability.extra.argomon_count)
            return {message='Created!'} 
        end
    end
end

H.argomon_in_training = function(card, context)
    card.ability.extra.argomon_count = card.ability.extra.argomon_count or 1
    if context.joker_main then 
        increment_argomon(card.ability.extra.argomon_count)
        return {
            chips = card.ability.extra.argomon_count * 5 * BM.infected_tally()
        }
    end
end

H.argomon_rookie = function(card, context)
    card.ability.extra.argomon_count = card.ability.extra.argomon_count or 1
    if context.individual and context.cardarea==G.play and not context.other_card.debuff and not context.blueprint then
        if BM.get_playing_attribute(context.other_card) == 'Virus' and SMODS.pseudorandom_probability(card,'argomon_feed',1,4) then
            BM.feed(card, BM.inherit_food(card, 1))
            increment_argomon(card.ability.extra.argomon_count)
            return { message='Nom!' }
        end
    end
end

H.argomon_champion = function(card, context)
    card.ability.extra.argomon_count = card.ability.extra.argomon_count or 1
    if context.joker_main then 
        increment_argomon(card.ability.extra.argomon_count)
        card.ability.extra.mult = card.ability.extra.mult or 1
        return {
            mult = math.max(1,card.ability.extra.argomon_count * card.ability.extra.mult * (BM.infected_tally() + BM.argomon_tally()))
        }
    end
end

H.argomon_ultimate = function(card, context)
    card.ability.extra.argomon_count = card.ability.extra.argomon_count or 1
    if context.joker_main then 
        increment_argomon(card.ability.extra.argomon_count)
        return {
            xmult = (1 + 0.1 * (G.GAME.argomon_triggers or 0)) ^ card.ability.extra.argomon_count
        }
    end
end

H.argomon_mega = function(card, context)
    card.ability.extra.argomon_count = card.ability.extra.argomon_count or 1
    if context.end_of_round and context.main_eval and not context.blueprint then
        increment_argomon(1)
        card.ability.extra.argomon_count = card.ability.extra.argomon_count + 1
    end
end
--#endregion

--#region Angels
local function red_seal_drawn(context, glass_only)
    if not context.hand_drawn or context.blueprint then return end
    for _, c in ipairs(context.hand_drawn) do
        if c.seal ~= 'Red' and (not glass_only or BM.has_enhancement(c, 'm_glass')) then
            c:set_seal('Red', false, false)
        end
    end
end

-- Glass breaking and the XMult from it come from Angewomon's inherited effect
H.ophanimon = function(card, context)
    red_seal_drawn(context, true)
end

-- The X forms use a tenth of the XMult growth as ^Mult, so X0.69 is the same growth as ^0.069
function BM.xmult_to_emult(xmult)
    return 1 + ((xmult or 1) - 1) / 10
end

local function glass_broken(context)
    local broken = 0
    if context.remove_playing_cards and not context.blueprint then
        for _, c in ipairs(context.removed or {}) do
            if BM.has_enhancement(c, 'm_glass') then broken = broken + 1 end
        end
    end
    return broken
end

-- Angewomon's inherited effect already raises extra.xmult, unless it was granted by another Digimon,
-- which keeps its own value
local function angewomon_grows_xmult(card)
    for _, slug in ipairs(BM.get_inherited(card)) do
        if slug == 'angewomon' then
            local states = card.ability.extra.bm_inherited_state
            return not (states and states.angewomon and states.angewomon.granted)
        end
    end
    return false
end

X.ophanimon = function(card, context, base)
    local e = card.ability.extra
    red_seal_drawn(context, false)

    local broken = glass_broken(context)
    if broken > 0 and not angewomon_grows_xmult(card) then
        e.xmult = (e.xmult or 1) + 0.69 * broken
        return {message = '^Mult Up!', colour = G.C.MULT}
    end

    if context.joker_main then return BM.emult(card, BM.xmult_to_emult(e.xmult)) end
end

local function glass_scored(context)
    return context.individual and context.cardarea == G.play and not context.blueprint
        and context.other_card and not context.other_card.debuff
        and BM.has_enhancement(context.other_card, 'm_glass')
end

-- Has its own falldown_xmult, next to the extra.xmult that Angewomon's inherited effect grows and applies
H.ophanimon_falldown_mode = function(card, context)
    local e = card.ability.extra
    e.falldown_xmult = e.falldown_xmult or 1
    e.falldown_gain = e.falldown_gain or 0.1

    red_seal_drawn(context, true)

    if glass_scored(context) then
        e.falldown_xmult = e.falldown_xmult + e.falldown_gain
        return {message = 'XMult Up!', colour = G.C.MULT}
    end

    local broken = glass_broken(context)
    if broken > 0 then
        e.falldown_gain = e.falldown_gain + (e.falldown_gain_up or 0.02) * broken
        return {message = 'Gain Up!', colour = G.C.MULT}
    end

    if context.joker_main and e.falldown_xmult > 1 then return {xmult = e.falldown_xmult} end
end

-- ^Mult counts Angewomon's growth and Falldown Mode's own, so Ophanimon X's ^Mult carries over
function BM.falldown_emult(e)
    return BM.xmult_to_emult((e.xmult or 1) + (e.falldown_xmult or 1) - 1)
end

-- Everything the normal form does, plus growth from Glass Cards breaking
X.ophanimon_falldown_mode = function(card, context, base)
    local e = card.ability.extra
    if context.joker_main then return BM.emult(card, BM.falldown_emult(e)) end

    red_seal_drawn(context, false)
    local result = H.ophanimon_falldown_mode(card, context)

    if not angewomon_grows_xmult(card) then
        e.falldown_xmult = e.falldown_xmult + 0.69 * glass_broken(context)
    end
    return result
end


-- Mastemon
-- Has its own mastemon_xmult, next to the extra.xmult that Angewomon's inherited effect grows and applies
local function mastemon(card, context, x)

    local mult = function (value)
        return value + 0.1
    end
    if x then
        mult = function (value)
        return value * 1.1
        end
    end

    local e=card.ability.extra; 
    e.mastemon_xmult=e.mastemon_xmult or 1
    
    -- glass scoring in play
    if context.individual and context.cardarea==G.play
    and not context.other_card.debuff and not context.blueprint then
        if BM.has_enhancement(context.other_card,'m_glass') then
            e.mastemon_xmult = mult(e.mastemon_xmult)
        end 
    end

    -- steel scoring in hand
    if not context.end_of_round and context.individual and context.cardarea == G.hand
    and not context.other_card.debuff and not context.blueprint  then
        if BM.has_enhancement(context.other_card,'m_steel')  then
            e.mastemon_xmult = mult(e.mastemon_xmult)
        end
    end

    if context.joker_main then
        return {xmult=e.mastemon_xmult}
    end 
end

X.mastemon = function (card, context) return mastemon(card, context, true) end
H.mastemon = function(card, context) return mastemon(card, context, false) end

-- Glass and Steel are interchangeable: each also counts as the other, through Steamodded's quantum
-- enhancements. Steamodded does the scoring, so played Steel gives X2 and can break like Glass.
-- Wraps calculate because BM.run_effect ignores check_enhancement. Called once the Digimon is registered.
-- Lucemon Larva does the same with Lucky and Steel
function BM.link_enhancements(slug, first, second)
    local linked_enhancements = {[first] = second, [second] = first}
    local center = SMODS.Centers[BM.center_key(slug)]
    local calculate_ref = center.calculate
    center.calculate = function(self, card, context)
        if context.check_enhancement then
            if card.debuff or card.ability.extra.permanently_disabled or BM.is_tired(card) then return end
            local linked = linked_enhancements[context.other_card.config.center.key]
            return linked and {[linked] = true} or nil
        end
        return calculate_ref(self, card, context)
    end
end

--#endregion

--#region 1 hand per round archetype
-- Shared effect: while any Digimon listed in single_hand_slugs is active, or one that
-- inherited an effect marked single_hand in inherit_3.lua, every round is played with 1 hand. Hands that would have been available are tracked:
--   BM.single_hand_total()  hands this round would have had, nil if the round isn't locked
--   BM.would_be_hands()     same, but estimates the next round when not in a locked round
local single_hand_slugs = {
    beelstarmon = true,
    lilithmon = true,
    minervamon = true,
    mervamon = true,
    xrosupmervamon = true,
    venusmon = true,
    ceresmon_medium = true,
    junomon = true,
    junomon_hysteric_mode = true,
    jetmervamon = true,
}

local function is_single_hand(card)
    if single_hand_slugs[BM.get_card_slug(card)] then return true end
    for _, slug in ipairs(BM.get_inherited(card)) do
        if BM.inherited_defs[slug].single_hand then return true end
    end
    return false
end

local function single_hand_owned()
    for _, joker in ipairs(G.jokers and G.jokers.cards or {}) do
        if BM.is_active_digimon(joker) and is_single_hand(joker) then
            return true
        end
    end
    return false
end

-- Stored in current_round so it survives save and reload
local function single_hand_state()
    local round = G.GAME and G.GAME.current_round
    if round and G.GAME.blind and G.GAME.blind.in_blind then
        return round.bm_single_hand
    end
end

BM.single_hand_total = function()
    local state = single_hand_state()
    return state and state.base and state.base + state.gained or nil
end

BM.would_be_hands = function()
    local resets, bonus = G.GAME and G.GAME.round_resets, G.GAME and G.GAME.round_bonus
    return BM.single_hand_total()
        or math.max(1, (resets and resets.hands or 1) + (bonus and bonus.next_hands or 0))
end

-- Hands gained during a locked round are tracked instead of added
local ease_hands_played_ref = ease_hands_played
function ease_hands_played(mod, ...)
    local state = single_hand_state()
    if state and (mod or 0) > 0 then
        state.gained = state.gained + mod
        return
    end
    return ease_hands_played_ref(mod, ...)
end

local function lock_single_hand()
    local round = G.GAME.current_round
    local state = round.bm_single_hand
    if not state then return end

    -- The Blind may have debuffed every Digimon causing the lock: give back what was held
    if not single_hand_owned() then
        round.bm_single_hand = nil
        if state.gained > 0 then ease_hands_played_ref(state.gained) end
        return
    end

    state.base = round.hands_left
    if state.base > 1 then ease_hands_played_ref(1 - state.base, true) end
end

local new_round_ref = new_round
function new_round(...)
    G.GAME.current_round.bm_single_hand = single_hand_owned() and {gained = 0} or nil
    local result = new_round_ref(...)

    if G.GAME.current_round.bm_single_hand then
        -- Nested so it runs after the events queued by the Blind and by setting_blind
        -- (e.g. The Needle, Burglar)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.E_MANAGER:add_event(Event({
                    func = function()
                        lock_single_hand()
                        return true
                    end
                }))
                return true
            end
        }))
    end
    return result
end

H.beelstarmon = function(card, context)
    if not context.repetition or context.end_of_round then return end
    if context.cardarea ~= G.play and context.cardarea ~= G.hand then return end

    local hands = BM.single_hand_total()
    if hands then
        return {repetitions = (card.ability.extra.retriggers_per_hand or 1) * hands}
    end
end

H.lilithmon = function(card, context)
    if context.joker_main then
        local xmult = (card.ability.extra.xmult_per_hand or 1) * (BM.single_hand_total() or 0)
        if xmult > 1 then return {xmult = xmult} end
    end
end

-- Minervamon line: growth per card, 0.01 for each hand the round would have had
function BM.draw_discard_rate()
    return 0.01 * BM.would_be_hands()
end

-- state[field] gains that for every card drawn during a Blind or discarded
local function draw_discard_growth(state, field, context, colour, rate)
    if context.blueprint or context.retrigger_joker then return end

    local moved = 0
    if context.hand_drawn and context.main_eval then
        moved = #context.hand_drawn -- one context for the whole draw
    elseif context.discard and context.other_card then
        moved = 1 -- one context per discarded card
    end

    if moved > 0 then
        state[field] = (state[field] or 1) + (rate or BM.draw_discard_rate()) * moved
        return {message = localize('k_upgrade_ex'), colour = colour}
    end
end

-- state is the inherited state when called from inherit_3.lua, otherwise the Digimon's own
H.minervamon = function(card, context, state)
    state = state or card.ability.extra
    if context.joker_main then return {xchips = state.xchips or 1} end
    return draw_discard_growth(state, 'xchips', context, G.C.CHIPS)
end

-- Shares xchips with the normal form, so growth is kept when gaining or losing the X-Antibody
X.minervamon = function(card, context)
    if context.joker_main then return BM.echips(card, card.ability.extra.xchips or 1) end
    return H.minervamon(card, context)
end

H.mervamon = function(card, context, state)
    state = state or card.ability.extra
    if context.joker_main then return {xmult = state.xmult or 1} end
    return draw_discard_growth(state, 'xmult', context, G.C.MULT)
end

function BM.xros_rate()
    return 0.005 * BM.would_be_hands()
end

H.xrosupmervamon = function(card, context)
    local e = card.ability.extra
    if context.joker_main then return BM.emult(card, e.xros_emult or 1) end
    if context.individual and context.cardarea == G.play and not context.blueprint and not context.retrigger_joker
    and context.other_card and not context.other_card.debuff then
        e.xros_emult = (e.xros_emult or 1) + BM.xros_rate()
        return {message = localize('k_upgrade_ex'), colour = G.C.MULT}
    end
    return draw_discard_growth(e, 'xros_emult', context, G.C.MULT, BM.xros_rate())
end

-- The Golden Digivice only looks for Mega Digimon and Rapidmon. These Beyonds can use it too,
-- the leftmost eligible Digimon still goes first
local lateral_beyond = {mervamon = true, beelzemon_blast_mode = true}

local function lateral_target()
    for _, joker in ipairs(G.jokers and G.jokers.cards or {}) do
        if BM.is_digimon(joker) then
            local slug = BM.get_card_slug(joker)
            local lateral = lateral_beyond[slug]
            if (lateral or slug == 'rapidmon' or joker.config.center.balatromon_stage == 'Mega')
            and BM.can_digivolve_with(joker, 'golden_digivice') then
                return lateral and joker or nil
            end
        end
    end
end

local golden_digivice = SMODS.Centers and SMODS.Centers['c_' .. BM.PREFIX .. '_golden_digivice']
if golden_digivice then
    local can_use_ref, use_ref = golden_digivice.can_use, golden_digivice.use
    golden_digivice.can_use = function(self, card)
        return lateral_target() ~= nil or can_use_ref(self, card)
    end
    golden_digivice.use = function(self, card, area, copier)
        local target = lateral_target()
        if target then return BM.begin_evolution_sequence({target}, 'golden_digivice') end
        return use_ref(self, card, area, copier)
    end
end

-- Angewomon's inherited effect grows extra.xmult. These have no XMult entry in progress.lua,
-- so evolving would reset it to X1
local keeps_xmult = {ophanimon = true, ophanimon_falldown_mode = true, mastemon = true, venusmon = true}

local capture_progress_ref = BM.capture_digimon_progress
function BM.capture_digimon_progress(card, slug)
    local bank = capture_progress_ref(card, slug)
    if keeps_xmult[slug] then
        bank.xmult = {kind = 'xmult', gain = math.max(0, (card.ability.extra.xmult or 1) - 1)}
    end
    return bank
end

local restore_progress_ref = BM.restore_digimon_progress
function BM.restore_digimon_progress(card, slug, bank, has_x)
    restore_progress_ref(card, slug, bank, has_x)
    if keeps_xmult[slug] and bank.xmult then card.ability.extra.xmult = 1 + bank.xmult.gain end
end

-- Normal retriggers, and every scored trigger of a played card gives XMult
X.beelstarmon = function(card, context, base)
    if context.individual and context.cardarea == G.play
    and context.other_card and not context.other_card.debuff then
        return {xmult = card.ability.extra.x_card_xmult or 1.1}
    end
    return base()
end

-- Exponential Mult in place of the normal XMult
X.lilithmon = function(card, context, base)
    if context.joker_main then
        local hands = BM.single_hand_total()
        if hands then
            BM.emult(card, 1 + (card.ability.extra.x_emult_per_hand or 0.15) * hands)
        end
        return
    end
    return base()
end
--#endregion

--#region Beelzemon line
-- Counts the hands you would have had (tracked above), but doesn't set the 1 hand rule
-- Hands still available. In a locked round, the hands the 1 hand rule took away
function BM.unused_hands()
    local total = BM.single_hand_total()
    if total then return math.max(0, total - 1) end
    local round = G.GAME and G.GAME.current_round
    return math.max(0, round and round.hands_left or 0)
end

H.impmon = function(card, context)
    if context.joker_main then
        local mult = 4 * BM.unused_hands()
        if mult > 0 then return {mult = mult} end
    end
end

-- Adds a smaller version of Astamon's XMult
function BM.impmon_x_xmult()
    return 1 + 0.2 * BM.unused_hands()
end

X.impmon = function(card, context)
    if context.joker_main and BM.unused_hands() > 0 then
        return {mult = 4 * BM.unused_hands(), xmult = BM.impmon_x_xmult()}
    end
end

H.sangloupmon = function(card, context)
    if context.individual and context.cardarea == G.play
    and context.other_card and not context.other_card.debuff then
        local mult = 2 * BM.unused_hands()
        if mult > 0 then return {mult = mult} end
    end
end

-- Inherited at full strength, where the card has no value of its own and the default applies
H.astamon = function(card, context)
    if context.joker_main then
        local xmult = 1 + (card.ability.extra.xmult_per_unused or 0.5) * BM.unused_hands()
        if xmult > 1 then return {xmult = xmult} end
    end
end

H.beelzemon = function(card, context)
    if context.individual and context.cardarea == G.play
    and context.other_card and not context.other_card.debuff then
        return {xmult = 1 + (card.ability.extra.card_xmult_per_hand or 0.1) * BM.would_be_hands()}
    end
end

-- Also counts the cards held in hand
X.beelzemon = function(card, context, base)
    if context.individual and context.cardarea == G.hand
    and not context.end_of_round and not context.playing_card_end_of_round
    and context.other_card and not context.other_card.debuff then
        return {xmult = 1 + (card.ability.extra.card_xmult_per_hand or 0.1) * BM.would_be_hands()}
    end
    return base()
end

H.beelzemon_blast_mode = function(card, context)
    if context.individual and context.cardarea == G.hand
    and not context.end_of_round and not context.playing_card_end_of_round
    and context.other_card and not context.other_card.debuff then
        return {xmult = 1 + (card.ability.extra.held_xmult_per_hand or 0.2) * BM.would_be_hands()}
    end
end
--#endregion

--#region Dark Renamon line
-- Money spent or lost this Ante, from any source. Kept with the Ante it belongs to, so a new Ante starts at 0
local function to_num(n)
    return type(n) == 'table' and to_number and to_number(n) or tonumber(n) or 0
end

local function current_ante()
    return G.GAME.round_resets and G.GAME.round_resets.ante
end

function BM.money_spent()
    local spent = G.GAME and G.GAME.bm_money_spent
    return spent and spent.ante == current_ante() and spent.amount or 0
end

function BM.spent_mult(step)
    return math.max(1, math.floor(BM.money_spent() / step))
end

local ease_dollars_ref = ease_dollars
function ease_dollars(mod, ...)
    local amount = to_num(mod)
    if amount < 0 then
        G.GAME.bm_money_spent = {ante = current_ante(), amount = BM.money_spent() - amount}
    end
    return ease_dollars_ref(mod, ...)
end

-- Money is only deducted once the event queue runs, so what is already promised is kept in
-- dollar_buffer. Stops several effects from paying with the same money
local function available_money()
    return math.max(0, to_num(G.GAME.dollars) + to_num(G.GAME.dollar_buffer))
end

function BM.reserve_money(amount)
    if amount <= 0 or available_money() < amount then return false end
    G.GAME.dollar_buffer = to_num(G.GAME.dollar_buffer) - amount
    G.E_MANAGER:add_event(Event({
        func = function()
            G.GAME.dollar_buffer = 0
            return true
        end
    }))
    return true
end

-- state is the inherited state when called from inherit_3.lua, which keeps the toll it had
H.youkomon = function(card, context, state)
    local inherited = state ~= nil
    state = state or card.ability.extra
    state.toll, state.mult = state.toll or 5, state.mult or 0

    if context.joker_main then
        if state.mult > 0 then return {mult = state.mult} end
        return
    end
    if context.blueprint then return end

    if context.blind_defeated and BM.is_boss() and not inherited then
        state.toll = state.toll + 1
        return {message = 'Toll Up!', colour = G.C.RED}
    end

    if context.end_of_round and context.main_eval then
        local taken = math.min(state.toll, math.floor(available_money()))
        if BM.reserve_money(taken) then
            state.mult = state.mult + 2 * taken
            return {dollars = -taken, message = 'Mult Up!', colour = G.C.MULT}
        end
    end
end

H.doumon = function(card, context)
    if context.joker_main then return {xmult = BM.spent_mult(15)} end
end

H.kuzuhamon = function(card, context)
    if context.joker_main then return {xmult = BM.spent_mult(10)} end
end

-- Maid Modes: permanent growth for each $1, earned (direction 1) or spent and lost (direction -1)
local function money_growth(direction)
    return function(card, context)
        local e = card.ability.extra
        e.xmult = e.xmult or 1
        if context.joker_main then
            if e.xmult > 1 then return {xmult = e.xmult} end
            return
        end
        if context.money_altered and not context.blueprint and not context.retrigger_joker then
            local amount = to_num(context.amount) * direction
            if amount > 0 then
                e.xmult = e.xmult + (e.xmult_per_dollar or 0.02) * amount
                return {message = localize('k_upgrade_ex'), colour = G.C.MULT}
            end
        end
    end
end

H.sakuyamon_maid_mode = money_growth(1)
H.kuzuhamon_maid_mode = money_growth(-1)
--#endregion

--#region Diaboromon line
-- Temporary Jokers only last for the current Blind. The mark is kept in ability.extra, so it is saved
-- with the run and any copy made of one is temporary too
function BM.is_temporary(card)
    local extra = card and card.ability and card.ability.extra
    return type(extra) == 'table' and extra.bm_temporary == true
end

-- Fills up to amount empty Joker slots (all of them if there is no amount). Returns how many will be made.
-- on_left puts them before the other Jokers, for ones that give +Mult
function BM.add_temporary_jokers(slug, amount, on_left)
    G.jokers:handle_card_limit()
    local room = G.jokers.config.card_limit - #G.jokers.cards - (G.GAME.joker_buffer or 0)
    amount = math.max(0, math.min(amount or room, room))
    if amount == 0 then return 0 end

    -- Reserve the slots, so other Jokers that create Jokers don't overfill them
    G.GAME.joker_buffer = (G.GAME.joker_buffer or 0) + amount
    G.E_MANAGER:add_event(Event({
        func = function()
            G.GAME.joker_buffer = math.max(0, (G.GAME.joker_buffer or 0) - amount)
            for _ = 1, amount do
                local card = SMODS.add_card {
                    set = 'Joker',
                    area = G.jokers,
                    key = BM.center_key(slug),
                    no_edition = true,
                    key_append = 'bm_temporary'
                }
                if card then
                    card.ability.extra.bm_temporary = true
                    card:set_cost()
                    if on_left then
                        table.remove(G.jokers.cards, BM.joker_index(card))
                        table.insert(G.jokers.cards, 1, card)
                    end
                end
            end
            return true
        end
    }))
    return amount
end

local function temporary_jokers()
    local found = {}
    for _, joker in ipairs(G.jokers and G.jokers.cards or {}) do
        if BM.is_temporary(joker) and not joker.bm_leaving then found[#found + 1] = joker end
    end
    return found
end

-- Gone before any end of round effect runs, so they don't get hungry or take up a slot there.
-- The amount is kept with its round for Armageddemon, which runs after they are gone
local end_round_ref = end_round
function end_round(...)
    local temporary = temporary_jokers()
    if #temporary > 0 then
        G.GAME.bm_absorbable = {round = G.GAME.round, amount = #temporary}
        for _, joker in ipairs(temporary) do
            joker.bm_leaving = true
            joker:start_dissolve()
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.8,
            func = function()
                for _, joker in ipairs(temporary) do
                    if not joker.REMOVED then joker:remove() end
                end
                return true
            end
        }))
    end
    return end_round_ref(...)
end

-- Temporary Jokers have no lasting value: they can't be sold, digivolve or pass on inherited effects
local set_cost_ref = Card.set_cost
function Card:set_cost(...)
    local result = set_cost_ref(self, ...)
    if BM.is_temporary(self) then
        self.sell_cost = 0
        self.sell_cost_label = self.facing == 'back' and '?' or 0
    end
    return result
end

local can_sell_ref = BM.can_sell
function BM.can_sell(card, slug)
    return not BM.is_temporary(card) and can_sell_ref(card, slug)
end

local get_valid_evolutions_ref = BM.get_valid_evolutions
function BM.get_valid_evolutions(card, ...)
    if BM.is_temporary(card) then return {} end
    return get_valid_evolutions_ref(card, ...)
end

local can_grant_inherited_ref = BM.can_grant_inherited
function BM.can_grant_inherited(card, slug, donor)
    return not BM.is_temporary(donor) and can_grant_inherited_ref(card, slug, donor)
end

function BM.empty_slot_xmult()
    return 1 + 0.5 * BM.kuramon_empty_slots(true)
end

H.chrysalimon = function(card, context)
    if context.joker_main then
        local xmult = BM.empty_slot_xmult()
        if xmult > 1 then return {xmult = xmult} end
    end
end

local function blind_selected(context)
    return context.setting_blind and context.main_eval
        and not context.blueprint and not context.retrigger_joker
end

H.infermon = function(card, context)
    if blind_selected(context) and BM.add_temporary_jokers('kuramon', 1, true) > 0 then
        return {message = 'Infected!'}
    end
end

H.diaboromon = function(card, context)
    if BM.is_temporary(card) then return end -- clones do nothing
    local e = card.ability.extra

    if blind_selected(context) then
        local clones = BM.add_temporary_jokers('diaboromon')
        if clones > 0 then
            e.xmult = (e.xmult or 1) + clones * (e.xmult_per_clone or 1)
            return {message = 'Multiply!'}
        end
    end

    if context.joker_main and (e.xmult or 1) > 1 then
        return {xmult = e.xmult}
    end
end

-- Temporary Jokers still do nothing themselves, the Mult comes from the X form
X.diaboromon = function(card, context, base)
    if BM.is_temporary(card) then return end
    if context.other_joker and BM.is_temporary(context.other_joker) and not context.other_joker.bm_leaving then
        return {xmult = card.ability.extra.x_clone_xmult or 1.25}
    end
    return base()
end

-- The clones it absorbs come from Diaboromon's inherited effect
H.armageddemon = function(card, context)
    local e = card.ability.extra

    if context.end_of_round and context.main_eval
    and not context.blueprint and not context.retrigger_joker then
        local absorbable = G.GAME.bm_absorbable
        if absorbable and absorbable.round == G.GAME.round and absorbable.amount > 0 then
            e.xmult = (e.xmult or 1) + absorbable.amount * (e.xmult_per_clone or 1)
            return {message = 'Absorbed!'}
        end
    end

    if context.joker_main and (e.xmult or 1) > 1 then
        return {xmult = e.xmult}
    end
end
--#endregion

--#region Venusmon
-- Part of the 1 hand per round archetype, kept here because it needs available_money from above.
-- The Glass feeds Angewomon's inherited effect, the money comes from Taomon's
function BM.venusmon_xmult(e)
    local steps = math.floor(available_money() / (e and e.money_step or 10))
    return 1 + (e and e.xmult_per_step or 0.1) * steps
end

H.venusmon = function(card, context)
    if context.before and context.main_eval
    and not context.blueprint and not context.retrigger_joker then
        local left = BM.would_be_hands()
        for _, played in ipairs(context.scoring_hand or {}) do
            if left > 0 and not played.debuff and BM.is_unenhanced(played) and BM.card_has_suit(played, 'Hearts') then
                BM.set_enhancement(played, 'm_glass')
                left = left - 1
            end
        end
        if left < BM.would_be_hands() then return {message = 'Glass!'} end
    end

    if context.individual and context.cardarea == G.play
    and context.other_card and not context.other_card.debuff
    and BM.card_has_suit(context.other_card, 'Hearts') then
        local xmult = BM.venusmon_xmult(card.ability.extra)
        if xmult > 1 then return {xmult = xmult} end
    end
end
--#endregion

--#region Lucemon line
-- Lucky from Angemon's side, Steel from Devimon's
local function lucky_triggered(context)
    return context.pseudorandom_result and context.result and not context.blueprint
        and context.trigger_obj and SMODS.is_playing_card(context.trigger_obj)
        and BM.has_enhancement(context.trigger_obj, 'm_lucky')
end

function BM.lucky_first_card(context, amount)
    if not (context.before and context.main_eval) or context.blueprint or context.retrigger_joker then return end
    amount = amount or 1
    local changed = 0
    for _, played in ipairs(context.scoring_hand or {}) do
        if changed < amount and not played.debuff and BM.is_unenhanced(played) then
            BM.set_enhancement(played, 'm_lucky')
            changed = changed + 1
        end
    end
    if changed > 0 then return {message = 'Lucky!', colour = G.C.GREEN} end
end

function BM.lucky_makes_steel(context)
    if not lucky_triggered(context) then return end
    local plain = {}
    for _, held in ipairs(G.hand and G.hand.cards or {}) do
        if not held.debuff and BM.is_unenhanced(held) then plain[#plain + 1] = held end
    end
    if #plain == 0 then return end
    BM.set_enhancement(BM.random_element(plain, 'lucemon_steel'), 'm_steel')
    return {message = 'Steel!'}
end

H.lucemon = function(card, context) return BM.lucky_first_card(context) end

-- Two cards instead of one, and scored Lucky Cards give XMult
X.lucemon = function(card, context)
    if context.individual and context.cardarea == G.play
    and context.other_card and not context.other_card.debuff
    and BM.has_enhancement(context.other_card, 'm_lucky') then
        return {xmult = card.ability.extra.x_lucky_xmult or 1.1}
    end
    return BM.lucky_first_card(context, 2)
end

-- Only the Mult roll is certain, fixed after every other change to the odds. The money keeps its own odds
H.lucemon_chaos_mode = function(card, context)
    if context.fix_probability then
        if context.identifier ~= 'lucky_mult' then return end
        return {numerator = context.denominator, denominator = context.denominator}
    end
    return BM.lucky_makes_steel(context)
end

local LORD, LARVA = 'lucemon_shadowlord_mode', 'lucemon_larva'

local function owned(slug)
    local found = {}
    for _, joker in ipairs(G.jokers and G.jokers.cards or {}) do
        if BM.get_card_slug(joker) == slug and not joker.REMOVED and not joker.bm_leaving then found[#found + 1] = joker end
    end
    return found
end

function BM.has_room_for_larva()
    return G.jokers ~= nil and #G.jokers.cards + (G.GAME.joker_buffer or 0) < G.jokers.config.card_limit
end

local function add_larva(lord)
    local larva = SMODS.add_card {
        set = 'Joker',
        area = G.jokers,
        key = BM.center_key(LARVA),
        no_edition = true,
        key_append = 'bm_larva'
    }
    if not larva then return end
    larva.ability.eternal = true
    table.remove(G.jokers.cards, BM.joker_index(larva))
    table.insert(G.jokers.cards, BM.joker_index(lord) + 1, larva)
end

-- One Larva for every Shadowlord Mode: also covers copies of either card
local function sync_larva()
    G.E_MANAGER:add_event(Event({
        func = function()
            if not G.jokers then return true end
            local lords, larvae = owned(LORD), owned(LARVA)
            for i = #larvae + 1, #lords do add_larva(lords[i]) end
            for i = #lords + 1, #larvae do
                larvae[i].bm_leaving = true
                larvae[i]:start_dissolve()
            end
            return true
        end
    }))
end

for _, slug in ipairs({LORD, LARVA}) do
    BM.on_add_handler[slug] = sync_larva
    BM.on_remove_handler[slug] = sync_larva
end

-- Larva can't be sold or digivolve, so it never gets hungry. Only being tired still wears off
local care_tick_ref = BM.care_tick
function BM.care_tick(card, context)
    if BM.get_card_slug(card) == LARVA then return BM.tick_tired(card, context) end
    return care_tick_ref(card, context)
end

-- Only comes from Shadowlord Mode, never from a random pool
local is_extinct_ref = BM.is_extinct
function BM.is_extinct(key, ...)
    return key == BM.center_key(LARVA) or is_extinct_ref(key, ...)
end

local function held_steel(context)
    return context.individual and context.cardarea == G.hand
        and not context.end_of_round and not context.playing_card_end_of_round and not context.blueprint
        and context.other_card and not context.other_card.debuff
        and BM.has_enhancement(context.other_card, 'm_steel')
end

-- Lucky counts when its chance hits, Steel when it is held in hand. Larva makes each count as the other
H.lucemon_larva = function(card, context)
    if context.mod_probability and context.identifier == 'lucky_money' then
        return {numerator = context.numerator * 2}
    end
end

H.lucemon_shadowlord_mode = function(card, context)
    local e = card.ability.extra
    if lucky_triggered(context) or held_steel(context) then
        e.xmult = (e.xmult or 1) + (e.xmult_gain or 0.2)
        return {message = 'XMult Up!', colour = G.C.MULT}
    end
    if context.joker_main and (e.xmult or 1) > 1 then return {xmult = e.xmult} end
end
--#endregion

--#region Seven Great Demon Lords
H.barbamon = function(card, context)
    local e = card.ability.extra
    if context.reroll_shop and not context.blueprint and not context.retrigger_joker then
        e.xmult = (e.xmult or 1) + (e.xmult_gain or 0.25)
        return {message = localize('k_upgrade_ex'), colour = G.C.MULT}
    end
    if context.joker_main and (e.xmult or 1) > 1 then return {xmult = e.xmult} end
end

-- Also gains from buying cards in the shop. Both forms share extra.xmult
X.barbamon = function(card, context, base)
    if context.buying_card and context.card ~= card and not context.blueprint and not context.retrigger_joker then
        local e = card.ability.extra
        e.xmult = (e.xmult or 1) + (e.x_xmult_per_buy or 0.1)
        return {message = localize('k_upgrade_ex'), colour = G.C.MULT}
    end
    return base()
end

-- Playing cards in the full deck, Jokers and consumables with any edition.
-- The X form also counts enhanced playing cards, so a card with both counts twice
function BM.envied_cards(enhancements)
    local amount = 0
    for _, cards in ipairs({
        G.playing_cards or {},
        G.jokers and G.jokers.cards or {},
        G.consumeables and G.consumeables.cards or {}
    }) do
        for _, owned_card in ipairs(cards) do
            if owned_card.edition and owned_card.edition.type then amount = amount + 1 end
        end
    end
    if enhancements then
        for _, playing_card in ipairs(G.playing_cards or {}) do
            if not BM.is_unenhanced(playing_card) then amount = amount + 1 end
        end
    end
    return amount
end

function BM.leviamon_xmult(e, enhancements)
    return 1 + (e and e.xmult_per_edition or 0.5) * BM.envied_cards(enhancements)
end

local function leviamon(card, context, x)
    if context.joker_main then
        local xmult = BM.leviamon_xmult(card.ability.extra, x)
        if xmult > 1 then return {xmult = xmult} end
    end
end

H.leviamon = function(card, context) return leviamon(card, context, false) end
X.leviamon = function(card, context) return leviamon(card, context, true) end

-- BM.unused_hands() can't be used here: the Blind is already over when the end of round effects run
local function hands_slept()
    local round = G.GAME.current_round
    local locked = round.bm_single_hand
    if locked and locked.base then return math.max(0, locked.base + locked.gained - 1) end
    return math.max(0, round.hands_left or 0)
end

-- One Digimon with two modes: Rage during a Blind, Rest the remaining time
function BM.is_belphemon_raging(card)
    return card.area ~= nil and card.area == G.jokers
        and G.GAME.blind ~= nil and G.GAME.blind.in_blind == true
end

-- Rage gives the Mult, Rest stores it. The Blind is over once the end of round effects run, so he is resting by then
local function belphemon(card, context, x)
    local e = card.ability.extra
    if context.joker_main then
        if (e.xmult or 1) <= 1 then return end
        if x and G.GAME.current_round.hands_played == 0 then
            return {xmult = e.xmult, extra = {xmult = e.xmult}}
        end
        return {xmult = e.xmult}
    end
    if context.end_of_round and context.main_eval and not context.blueprint and not context.retrigger_joker then
        local stored = (e.xmult_per_unused or 0.2) * hands_slept()
        if x then
            stored = stored + (e.x_xmult_per_discard or 0.1) * math.max(0, G.GAME.current_round.discards_left or 0)
        end
        if stored > 0 then
            e.xmult = (e.xmult or 1) + stored
            return {message = 'Zzz...', colour = G.C.MULT}
        end
    end
end

H.belphemon = function(card, context) return belphemon(card, context, false) end
-- Also stores unused discards, and gives the stored Mult twice on the first hand. Both forms share extra.xmult
X.belphemon = function(card, context) return belphemon(card, context, true) end

-- Daemon debuffs one suit during every Blind. Vaccine cards are left alone, as resisting would cost them their Attribute
H.daemon = function(card, context)
    local e = card.ability.extra

    if context.debuff_card then
        local target = context.debuff_card
        if target.playing_card and G.GAME.blind and G.GAME.blind.in_blind
        and BM.get_playing_attribute(target) ~= 'Vaccine'
        and e.target_suit and target:is_suit(e.target_suit, true) then
            return {debuff = true}
        end
        return
    end

    BM.ensure_target(card, 'target_suit', BM.SUITS, 'daemon_suit')
    if context.end_of_round and context.main_eval and not context.blueprint and not context.retrigger_joker then
        BM.reroll_target(card, 'target_suit', BM.SUITS, 'daemon_suit')
        return BM.target_change_return(card, 'Suit changed!', G.C.ATTENTION)
    end

    if context.individual and context.cardarea == G.play
    and context.other_card and context.other_card.bm_daemon_lifted then
        return {xmult = e.debuff_xmult or 1.5}
    end
end

-- Debuffed cards held in hand give the XMult too
X.daemon = function(card, context, base)
    if context.individual and context.cardarea == G.hand
    and not context.end_of_round and not context.playing_card_end_of_round
    and context.other_card and context.other_card.bm_daemon_lifted then
        return {xmult = card.ability.extra.debuff_xmult or 1.5}
    end
    return base()
end

local function daemon_active()
    for _, joker in ipairs(G.jokers and G.jokers.cards or {}) do
        if BM.is_active_digimon(joker, 'daemon') and not BM.is_tired(joker) then return true end
    end
    return false
end

-- The debuff is lifted while the hand is calculated and put back right after, so the cards still look debuffed
local evaluate_play_ref = G.FUNCS.evaluate_play
function G.FUNCS.evaluate_play(...)
    local lifted = {}
    if daemon_active() then
        for _, area in ipairs({G.play, G.hand}) do
            for _, playing_card in ipairs(area.cards) do
                if playing_card.debuff then
                    playing_card.debuff = false
                    playing_card.bm_daemon_lifted = true
                    lifted[#lifted + 1] = playing_card
                end
            end
        end
    end

    local result = evaluate_play_ref(...)

    for _, playing_card in ipairs(lifted) do
        playing_card.debuff = true
        playing_card.bm_daemon_lifted = nil
    end
    return result
end

-- Applies or lifts his suit when he comes, leaves or gets debuffed in the middle of a Blind
local function refresh_debuffs()
    G.E_MANAGER:add_event(Event({
        func = function()
            if G.GAME.blind and G.GAME.blind.in_blind then
                for _, playing_card in ipairs(G.playing_cards or {}) do SMODS.recalc_debuff(playing_card) end
            end
            return true
        end
    }))
end

BM.on_add_handler.daemon = function(card)
    BM.ensure_target(card, 'target_suit', BM.SUITS, 'daemon_suit')
    refresh_debuffs()
end
BM.on_remove_handler.daemon = refresh_debuffs

local set_debuff_ref = Card.set_debuff
function Card:set_debuff(...)
    local before = self.debuff
    local result = set_debuff_ref(self, ...)
    if (not before) ~= (not self.debuff) and self.area and self.area == G.jokers
    and BM.get_card_slug(self) == 'daemon' then
        refresh_debuffs()
    end
    return result
end
--#endregion

--#region Examon line
-- Built around the level of Full House. Wingdramon levels it too, when one is the first discard of the round
function BM.full_house_level()
    local hand = G.GAME and G.GAME.hands and G.GAME.hands['Full House']
    return hand and to_num(hand.level) or 1
end

local function has_full_house(context)
    return context.poker_hands and context.poker_hands['Full House'] and next(context.poker_hands['Full House']) ~= nil
end

H.dracomon = function(card, context)
    if context.joker_main then return {mult = 4 * BM.full_house_level()} end
end

-- Adds a smaller version of Examon's XMult
function BM.dracomon_x_xmult(e)
    return 1 + (e and e.x_xmult_per_level or 0.1) * BM.full_house_level()
end

X.dracomon = function(card, context)
    if context.joker_main then
        return {mult = 4 * BM.full_house_level(), xmult = BM.dracomon_x_xmult(card.ability.extra)}
    end
end

-- state is the inherited state when called from inherit_3.lua
H.coredramon = function(card, context, state)
    state = state or card.ability.extra
    if context.before and context.main_eval and not context.blueprint and not context.retrigger_joker
    and has_full_house(context) and state.full_house_round ~= G.GAME.round then
        state.full_house_round = G.GAME.round
        SMODS.upgrade_poker_hands({hands = 'Full House', level_up = 1, from = card})
        return {message = localize('k_level_up_ex')}
    end
end

function BM.examon_xmult(e, doubled)
    return 1 + (e and e.xmult_per_level or 0.25) * (doubled and 2 or 1) * BM.full_house_level()
end

H.examon = function(card, context)
    if context.joker_main then return {xmult = BM.examon_xmult(card.ability.extra, has_full_house(context))} end
end

-- Always doubled, and given twice with a Full House
X.examon = function(card, context)
    if not context.joker_main then return end
    local xmult = BM.examon_xmult(card.ability.extra, true)
    if has_full_house(context) then return {xmult = xmult, extra = {xmult = xmult}} end
    return {xmult = xmult}
end
--#endregion

--#region Titans
-- Built around Stone Cards: Titamon wants a deck full of them, Plutomon wants them destroyed
local function scored_stone(context)
    return context.individual and context.cardarea == G.play
        and context.other_card and not context.other_card.debuff
        and BM.has_enhancement(context.other_card, 'm_stone')
end

local function held_stone(context)
    return context.individual and context.cardarea == G.hand
        and not context.end_of_round and not context.playing_card_end_of_round
        and context.other_card and not context.other_card.debuff
        and BM.has_enhancement(context.other_card, 'm_stone')
end

H.goblimon = function(card, context)
    if scored_stone(context) then return {mult = 8} end
end

H.snowgoblimon = function(card, context)
    if held_stone(context) then return {chips = 30} end
end

H.shamanmon = function(card, context)
    if scored_stone(context) and not context.blueprint and BM.has_room(G.consumeables)
    and SMODS.pseudorandom_probability(card, 'shamanmon_tarot', 1, 4)
    and BM.add_consumable('Tarot', nil, nil, card) then
        return {message = localize('k_plus_tarot'), colour = G.C.PURPLE}
    end
end

H.fugamon = function(card, context)
    if scored_stone(context) then return {xmult = 1.2} end
end

H.hyogamon = function(card, context)
    if held_stone(context) then return {xmult = 1.2} end
end

-- Frozen before the hand is scored, so it already counts as a held Stone Card
H.frigimon = function(card, context)
    if not (context.before and context.main_eval) or context.blueprint or context.retrigger_joker
    or G.GAME.current_round.hands_played ~= 0 then return end
    local plain = {}
    for _, held in ipairs(G.hand and G.hand.cards or {}) do
        if not held.debuff and BM.is_unenhanced(held) then plain[#plain + 1] = held end
    end
    if #plain == 0 then return end
    BM.set_enhancement(BM.random_element(plain, 'frigimon_stone'), 'm_stone')
    return {message = 'Frozen!', colour = G.C.CHIPS}
end

-- The X form turns every one of them, not only the first
local function ogremon(context, all)
    if not (context.before and context.main_eval) or context.blueprint or context.retrigger_joker then return end
    local scoring, turned = {}, false
    for _, played in ipairs(context.scoring_hand or {}) do scoring[played] = true end
    for _, played in ipairs(context.full_hand or {}) do
        if not scoring[played] and not played.debuff and BM.is_unenhanced(played) then
            BM.set_enhancement(played, 'm_stone')
            turned = true
            if not all then break end
        end
    end
    if turned then return {message = 'Stone!'} end
end

H.ogremon = function(card, context) return ogremon(context) end
X.ogremon = function(card, context) return ogremon(context, true) end

-- limit is the most cards the first discard can have
local function gotsumon(context, limit)
    if context.discard and not context.blueprint and not context.retrigger_joker
    and G.GAME.current_round.discards_used <= 0 and #context.full_hand <= limit
    and not context.other_card.debuff and not BM.has_enhancement(context.other_card, 'm_stone') then
        BM.set_enhancement(context.other_card, 'm_stone')
        return {message = 'Stone!'}
    end
end

H.gotsumon = function(card, context) return gotsumon(context, 1) end
X.gotsumon = function(card, context) return gotsumon(context, 3) end

H.golemon = function(card, context)
    if context.joker_main then
        local mult = 3 * BM.count_deck_enhancement('m_stone')
        if mult > 0 then return {mult = mult} end
    end
end

H.icemon = function(card, context)
    if held_stone(context) then return {mult = 8} end
end

H.meteormon = function(card, context)
    if scored_stone(context) then
        local ability = context.other_card.ability
        ability.perma_bonus = (ability.perma_bonus or 0) + 20
        return {message = localize('k_upgrade_ex'), colour = G.C.CHIPS}
    end
end

H.iceleomon = function(card, context)
    if context.repetition and context.cardarea == G.hand
    and not context.end_of_round and not context.playing_card_end_of_round
    and context.other_card and not context.other_card.debuff
    and BM.has_enhancement(context.other_card, 'm_stone') then
        return {repetitions = 1}
    end
end

H.pandamon = function(card, context)
    if context.end_of_round and context.individual and context.cardarea == G.hand
    and context.other_card and not context.other_card.debuff
    and BM.has_enhancement(context.other_card, 'm_stone') then
        return {dollars = 2}
    end
end

-- The X form isn't limited to the first hand
local function cerberusmon(context, every_hand)
    if context.destroying_card and context.cardarea == G.play
    and not context.blueprint and not context.retrigger_joker
    and (every_hand or G.GAME.current_round.hands_played == 0)
    and not context.destroying_card.debuff and not context.destroying_card.getting_sliced
    and BM.has_enhancement(context.destroying_card, 'm_stone') then
        return {remove = true, dollars = 3}
    end
end

H.cerberusmon = function(card, context) return cerberusmon(context) end
X.cerberusmon = function(card, context) return cerberusmon(context, true) end

function BM.titamon_xchips(e)
    return 1 + (e and e.xchips_per_stone or 0.2) * BM.count_deck_enhancement('m_stone')
end

H.titamon = function(card, context)
    if context.joker_main then
        local xchips = BM.titamon_xchips(card.ability.extra)
        if xchips > 1 then return {xchips = xchips} end
    end
end

H.plutomon = function(card, context)
    local e = card.ability.extra
    if context.remove_playing_cards and not context.blueprint and not context.retrigger_joker then
        local destroyed = 0
        for _, removed in ipairs(context.removed or {}) do
            if BM.has_enhancement(removed, 'm_stone') then destroyed = destroyed + 1 end
        end
        if destroyed > 0 then
            e.xmult = (e.xmult or 1) + destroyed * (e.xmult_per_destroyed or 0.4)
            return {message = localize('k_upgrade_ex'), colour = G.C.MULT}
        end
    end
    if context.joker_main and (e.xmult or 1) > 1 then return {xmult = e.xmult} end
end
--#endregion

--#region Shared by digimon_04, digimon_05 and digimon_06
local function scored(context)
    return context.individual and context.cardarea == G.play
        and context.other_card and not context.other_card.debuff
end

local function held(context)
    return context.individual and context.cardarea == G.hand
        and not context.end_of_round and not context.playing_card_end_of_round
        and context.other_card and not context.other_card.debuff
end

-- For effects that change something, which copies shouldn't do again
local function changes(context)
    return not context.blueprint and not context.retrigger_joker
end

local function before(context)
    return context.before and context.main_eval and changes(context)
end

local function first_hand()
    return G.GAME.current_round.hands_played == 0
end

local function first_single_discard(context)
    return context.discard and changes(context)
        and G.GAME.current_round.discards_used <= 0
        and context.other_card and not context.other_card.debuff
        and #(context.full_hand or {}) == 1
end

local function permanent_chips(target, amount)
    target.ability.perma_bonus = (target.ability.perma_bonus or 0) + amount
    return {message = localize('k_upgrade_ex'), colour = G.C.CHIPS}
end

local function boss_tarots(card, context, key)
    if context.end_of_round and context.main_eval and BM.is_boss() and changes(context) then
        for _ = 1, 2 do BM.add_consumable('Tarot', key, 'e_negative', card) end
        return {message = 'Created!'}
    end
end

-- A card with several suits, like a Wild Card, fills in for one missing suit
local function suit_count(cards)
    local seen, count, flexible = {}, 0, 0
    for _, playing_card in ipairs(cards or {}) do
        local suits = {}
        if not playing_card.debuff then
            for _, suit in ipairs({'Spades', 'Hearts', 'Clubs', 'Diamonds'}) do
                if BM.card_has_suit(playing_card, suit) then suits[#suits + 1] = suit end
            end
        end
        if #suits > 1 then
            flexible = flexible + 1
        elseif suits[1] and not seen[suits[1]] then
            seen[suits[1]] = true
            count = count + 1
        end
    end
    return math.min(4, count + flexible)
end

function BM.missing_cards()
    if not G.playing_cards then return 0 end
    return math.max(0, (G.GAME and G.GAME.starting_deck_size or 52) - #G.playing_cards)
end

function BM.consumables_owned()
    return G.consumeables and G.consumeables.cards and #G.consumeables.cards or 0
end
--#endregion

--#region Black Agumon and Black Gabumon lines
H.agumon_black = function(card, context)
    if context.joker_main then return {mult = 6 + 2 * BM.missing_cards()} end
end

X.agumon_black = function(card, context)
    if context.joker_main then return {mult = 6 + 2 * BM.missing_cards(), xmult = 1.5} end
end

-- Inherited without the +12 Mult
function BM.greymon_blue_destroy(card, context)
    if context.destroying_card and context.cardarea == G.play and changes(context)
    and first_hand() and #(context.full_hand or {}) == 1 then
        return {remove = true}
    end
end

H.greymon_blue = function(card, context)
    if context.joker_main then return {mult = 12} end
    return BM.greymon_blue_destroy(card, context)
end

X.greymon_blue = function(card, context)
    if context.joker_main then return {mult = 12, xmult = 1.5} end
    if context.destroying_card and context.cardarea == G.play and changes(context)
    and first_hand() and #(context.full_hand or {}) <= 2 then
        return {remove = true}
    end
end

H.darktyrannomon = function(card, context)
    if context.joker_main then
        for _, scoring in ipairs(context.scoring_hand or {}) do
            if BM.card_has_suit(scoring, 'Hearts') or BM.card_has_suit(scoring, 'Diamonds') then return end
        end
        return {xmult = 2.5}
    end
end

X.darktyrannomon = function(card, context, base)
    if scored(context) and (BM.card_has_suit(context.other_card, 'Spades') or BM.card_has_suit(context.other_card, 'Clubs')) then
        return {xmult = 1.1}
    end
    return base()
end

H.metalgreymon_virus = function(card, context)
    if context.joker_main then return {xmult = 2 + 0.1 * BM.missing_cards()} end
end

function BM.metalgreymon_virus_x_xmult()
    return 3 + 0.2 * BM.missing_cards()
end

X.metalgreymon_virus = function(card, context)
    if context.joker_main then return {xmult = BM.metalgreymon_virus_x_xmult()} end
end

H.metaltyrannomon = function(card, context)
    if scored(context) and BM.has_enhancement(context.other_card, 'm_steel') then return {xmult = 1.5} end
end

X.metaltyrannomon = function(card, context, base)
    if held(context) and BM.has_enhancement(context.other_card, 'm_steel') then return {xmult = 1.2} end
    return base()
end

H.gabumon_black = function(card, context)
    if context.joker_main then
        for _, scoring in ipairs(context.scoring_hand or {}) do
            if BM.is_face(scoring) then return end
        end
        return {chips = 50}
    end
end

H.psychemon = function(card, context)
    if context.joker_main then
        local left = G.GAME.current_round.discards_left or 0
        if left > 0 then return {chips = 20 * left} end
    end
end

H.garurumon_black = function(card, context)
    if held(context) and BM.is_face(context.other_card) then return {chips = 30} end
end

H.weregarurumon_black = function(card, context)
    if held(context) and BM.is_face(context.other_card) then return {chips = 80} end
end

H.blackmetalgarurumon = function(card, context)
    if context.joker_main then
        local faces = 0
        for _, card_held in ipairs(G.hand and G.hand.cards or {}) do
            if not card_held.debuff and BM.is_face(card_held) then faces = faces + 1 end
        end
        if faces > 0 then return {xchips = 1 + 0.5 * faces} end
    end
end

-- Digivolving resets the values, so BlackWarGreymon's XMult is handed over here
local black_xmult = setmetatable({}, {__mode = 'k'})

local capture_black_ref = BM.capture_digimon_progress
function BM.capture_digimon_progress(card, slug)
    black_xmult[card] = slug == 'blackwargreymon' and card.ability.extra.xmult or nil
    return capture_black_ref(card, slug)
end

local restore_black_ref = BM.restore_digimon_progress
function BM.restore_digimon_progress(card, slug, bank, has_x)
    restore_black_ref(card, slug, bank, has_x)
    local e = card.ability.extra
    if slug == 'omegamon_zwart' and black_xmult[card] then
        e.xmult = math.max(e.xmult or 3, black_xmult[card])
    end
    black_xmult[card] = nil
end

H.omegamon_zwart = function(card, context)
    local e = card.ability.extra
    if context.remove_playing_cards and changes(context) then
        local destroyed = #(context.removed or {})
        if destroyed > 0 then
            e.xmult = (e.xmult or 3) + 0.5 * destroyed
            e.xchips = (e.xchips or 2) + 0.25 * destroyed
            return {message = localize('k_upgrade_ex'), colour = G.C.MULT}
        end
    end
    if context.joker_main then return {xmult = e.xmult or 3, xchips = e.xchips or 2} end
end

H.kiimon = function(card, context)
    if context.end_of_round and context.main_eval then return {dollars = 1} end
end

H.caprimon = function(card, context)
    return boss_tarots(card, context, 'c_devil')
end

H.snowagumon = function(card, context)
    if held(context) then return {mult = 2} end
end

H.mojyamon = function(card, context)
    if context.joker_main then
        local suits = suit_count(context.scoring_hand)
        if suits > 0 then return {xmult = 1 + 0.25 * suits} end
    end
end

H.toyagumon = function(card, context)
    if scored(context) and not BM.is_unenhanced(context.other_card) then return {mult = 4} end
end

H.clearagumon = function(card, context)
    if scored(context) and BM.is_unenhanced(context.other_card) then return {mult = 2} end
end

H.geogreymon = function(card, context)
    if context.joker_main then return {mult = BM.is_boss() and 30 or 15} end
end

H.guardromon_gold = function(card, context)
    if context.end_of_round and context.individual and context.cardarea == G.hand
    and context.other_card and not context.other_card.debuff and BM.has_enhancement(context.other_card, 'm_gold') then
        return {dollars = 2}
    end
end

--#endregion

--#region Dark Digimon, black Terriermon and Guilmon lines, Dracomon extras
H.zurumon = function(card, context)
    if context.joker_main and (G.GAME.current_round.discards_used or 0) <= 0 then return {mult = 3} end
end

H.yaamon = function(card, context)
    return boss_tarots(card, context, 'c_hanged_man')
end

H.tsukaimon = function(card, context)
    if first_single_discard(context) and not BM.has_enhancement(context.other_card, 'm_steel') then
        BM.set_enhancement(context.other_card, 'm_steel')
        return {message = 'Steel!'}
    end
end

H.gazimon = function(card, context)
    if held(context) and BM.has_enhancement(context.other_card, 'm_steel') then return {mult = 6} end
end

X.gazimon = function(card, context)
    if held(context) and BM.has_enhancement(context.other_card, 'm_steel') then return {mult = 6, xmult = 1.1} end
end

H.blackgatomon = function(card, context)
    if before(context) and first_hand() then
        local faces = {}
        for _, card_held in ipairs(G.hand and G.hand.cards or {}) do
            if not card_held.debuff and BM.is_face(card_held) and not BM.has_enhancement(card_held, 'm_steel') then
                faces[#faces + 1] = card_held
            end
        end
        if #faces == 0 then return end
        BM.set_enhancement(BM.random_element(faces, 'blackgatomon_steel'), 'm_steel')
        return {message = 'Steel!'}
    end
end

H.skullsatamon = function(card, context)
    if context.repetition and context.cardarea == G.hand
    and not context.end_of_round and not context.playing_card_end_of_round
    and context.other_card and not context.other_card.debuff and BM.has_enhancement(context.other_card, 'm_steel') then
        return {repetitions = 1}
    end
end

H.terriermon_assistant = function(card, context)
    if context.joker_main then
        local owned = BM.consumables_owned()
        if owned > 0 then return {mult = 8 * owned} end
    end
end

H.blackgargomon = function(card, context)
    if scored(context) then
        for rank = 7, 10 do
            if BM.card_has_rank(context.other_card, rank) then return {mult = 6} end
        end
    end
end

H.blackrapidmon = function(card, context)
    if first_single_discard(context) then
        if BM.has_room(G.consumeables) then BM.add_consumable('Tarot', nil, nil, card) end
        return {remove = true}
    end
end

H.blackmegagargomon = function(card, context)
    if context.joker_main then
        local owned = BM.consumables_owned()
        if owned > 0 then return {xchips = 1 + 0.5 * owned} end
    end
end

H.blackgrowlmon = function(card, context)
    if context.joker_main then
        local hand = G.GAME.hands[context.scoring_name]
        if hand and (hand.played_this_round or 0) > 1 then return {mult = 25} end
    end
end

H.blackwargrowlmon = function(card, context)
    if context.joker_main then
        local hand = G.GAME.hands[context.scoring_name]
        if hand and (hand.played or 0) > 0 then return {mult = 4 * hand.played} end
    end
end

H.chaosgallantmon = function(card, context)
    if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
        local hand = G.GAME.hands[context.scoring_name]
        if hand and (hand.played_this_round or 0) > 1 then return {repetitions = 1} end
    end
end

H.petitmon = function(card, context)
    if context.joker_main and next(context.poker_hands and context.poker_hands['Pair'] or {}) then return {chips = 25} end
end

H.babydmon = function(card, context)
    if context.joker_main and next(context.poker_hands and context.poker_hands['Three of a Kind'] or {}) then return {mult = 8} end
end

H.coredramon_green = function(card, context)
    if scored(context) and next(context.poker_hands and context.poker_hands['Full House'] or {}) then return {mult = 5} end
end

H.groundramon = function(card, context)
    if context.joker_main then return {chips = 60 * BM.full_house_level()} end
end

--#endregion

--#region Water, plants, insects, luck and Mamemon
H.betamon = function(card, context)
    if scored(context) and BM.card_has_suit(context.other_card, 'Clubs') then return {chips = 20} end
end

X.betamon = function(card, context)
    if scored(context) and BM.card_has_suit(context.other_card, 'Clubs') then return {chips = 30, mult = 4} end
end

H.modokibetamon = function(card, context)
    if held(context) and BM.card_has_suit(context.other_card, 'Clubs') then return {chips = 20} end
end

H.syakomon = function(card, context)
    if scored(context) and changes(context) and context.scoring_hand and context.other_card == context.scoring_hand[1] then
        return permanent_chips(context.other_card, 10)
    end
end

-- Every scored card, not only the first
X.syakomon = function(card, context)
    if scored(context) and changes(context) then return permanent_chips(context.other_card, 10) end
end

H.waruseadramon = function(card, context)
    if held(context) and changes(context) and BM.is_face(context.other_card) then return permanent_chips(context.other_card, 20) end
end

H.gigaseadramon = function(card, context)
    if held(context) and changes(context) then return permanent_chips(context.other_card, 25) end
end

H.budmon = function(card, context)
    return boss_tarots(card, context, 'c_lovers')
end

H.floramon = function(card, context)
    if scored(context) and BM.has_enhancement(context.other_card, 'm_wild') then return {mult = 8} end
end

H.alraumon = function(card, context)
    if held(context) and BM.has_enhancement(context.other_card, 'm_wild') then return {chips = 40} end
end

H.weedmon = function(card, context)
    if before(context) and first_hand() then
        for _, scoring in ipairs(context.scoring_hand or {}) do
            if not scoring.debuff and BM.is_unenhanced(scoring) then
                BM.set_enhancement(scoring, 'm_wild')
                return {message = 'Wild!'}
            end
        end
    end
end

H.junglemojyamon = function(card, context)
    if context.joker_main then
        local suits = suit_count(G.hand and G.hand.cards)
        if suits > 0 then return {mult = 8 * suits} end
    end
end

H.megakabuterimon_blue = function(card, context)
    if scored(context) and BM.card_has_rank(context.other_card, 8) then return {xmult = 1.8} end
end

H.otamamon = function(card, context)
    if context.joker_main and SMODS.pseudorandom_probability(card, 'otamamon', 1, 2) then return {mult = 20} end
end

-- The +20 Mult is certain, and the chance is for XMult
X.otamamon = function(card, context)
    if not context.joker_main then return end
    if SMODS.pseudorandom_probability(card, 'otamamon', 1, 2) then return {mult = 20, xmult = 2} end
    return {mult = 20}
end

H.otamamon_red = function(card, context)
    if context.joker_main and SMODS.pseudorandom_probability(card, 'otamamon_red', 1, 2) then return {chips = 100} end
end

H.geremon = function(card, context)
    if context.joker_main and SMODS.pseudorandom_probability(card, 'geremon', 1, 3) then return {xmult = 4} end
end

H.sukamon = function(card, context)
    if context.discard and context.other_card and not context.other_card.debuff and SMODS.pseudorandom_probability(card, 'sukamon', 1, 3) then return {dollars = 1} end
end

H.platinumsukamon = function(card, context)
    if scored(context) and SMODS.pseudorandom_probability(card, 'platinumsukamon', 1, 4) then return {dollars = 2} end
end

H.etemon = function(card, context)
    if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
    and SMODS.pseudorandom_probability(card, 'etemon', 1, 2) then
        return {repetitions = 1}
    end
end

H.metaletemon = function(card, context)
    if scored(context) and SMODS.pseudorandom_probability(card, 'metaletemon', 1, 2) then return {dollars = 2} end
end

H.mamemon = function(card, context)
    if context.joker_main and #(context.full_hand or {}) == 1 then return {xmult = 4} end
end

X.mamemon = function(card, context)
    local played = #(context.full_hand or {})
    if context.joker_main and played >= 1 and played <= 2 then return {xmult = played == 1 and 6 or 4} end
end

H.metalmamemon = function(card, context)
    if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
    and #(context.full_hand or {}) <= 2 then
        return {repetitions = 2}
    end
end

X.metalmamemon = function(card, context)
    if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
    and #(context.full_hand or {}) <= 3 then
        return {repetitions = 3}
    end
end

H.princemamemon = function(card, context)
    if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
        local missing = 5 - #(context.full_hand or {})
        if missing > 0 then return {repetitions = missing} end
    end
end

X.princemamemon = function(card, context, base)
    if scored(context) then
        local missing = 5 - #(context.full_hand or {})
        if missing > 0 then return {xmult = 1 + 0.1 * missing} end
        return
    end
    return base()
end

--#endregion

--#region Falcomon line
H.falcomon = function(card, context)
    if not (context.end_of_round and context.main_eval and changes(context)) then return end
    local targets = {}
    for _, card_held in ipairs(G.hand and G.hand.cards or {}) do
        if BM.is_unenhanced(card_held) then targets[#targets + 1] = card_held end
    end
    if #targets == 0 then return end
    BM.set_enhancement(BM.random_element(targets, 'falcomon'), 'm_gold')
    return {message = 'Gold!', colour = G.C.MONEY}
end

local function held_gold(context)
    return held(context) and BM.has_enhancement(context.other_card, 'm_gold')
end

H.peckmon = function(card, context)
    if held_gold(context) then return {mult = 8} end
end

-- Has its own crowmon_xmult, which Ravemon keeps growing through the inherited effect
H.crowmon = function(card, context)
    local e = card.ability.extra
    if context.end_of_round and context.main_eval and changes(context) then
        local gold = 0
        for _, card_held in ipairs(G.hand and G.hand.cards or {}) do
            if not card_held.debuff and BM.has_enhancement(card_held, 'm_gold') then gold = gold + 1 end
        end
        if gold < 3 then return end
        e.crowmon_xmult = (e.crowmon_xmult or 1) + 0.4
        return {message = localize('k_upgrade_ex'), colour = G.C.MULT}
    end
    if context.joker_main and (e.crowmon_xmult or 1) > 1 then return {xmult = e.crowmon_xmult} end
end

-- Digivolving resets the values, so Crowmon's XMult is saved with the other progress
local capture_crowmon_ref = BM.capture_digimon_progress
function BM.capture_digimon_progress(card, slug)
    local bank = capture_crowmon_ref(card, slug)
    local xmult = card.ability.extra.crowmon_xmult
    if xmult then bank.crowmon_xmult = {kind = 'xmult', gain = math.max(0, xmult - 1)} end
    return bank
end

local restore_crowmon_ref = BM.restore_digimon_progress
function BM.restore_digimon_progress(card, slug, bank, has_x)
    restore_crowmon_ref(card, slug, bank, has_x)
    if bank.crowmon_xmult then card.ability.extra.crowmon_xmult = 1 + bank.crowmon_xmult.gain end
end

-- Also retriggers at end of round, when Gold Cards pay out
H.ravemon = function(card, context)
    if context.repetition and context.cardarea == G.hand
    and context.other_card and not context.other_card.debuff and BM.has_enhancement(context.other_card, 'm_gold') then
        return {repetitions = 2}
    end
end
--#endregion

--#region Playing card Attribute events
-- Each Attribute wears off in its own way. These tell the Digimon when it happens, so
-- inherited effects and copies work the same as with any other context:
--   bm_protected_used = card     Protected was used up
--   bm_exposed_hit = card        an Exposed card triggered. hit is 1 to 6, scoring is false at end of round
--   bm_liberated_spent = card    Liberated ran out. bm_hand is the played poker hand
local function tell_digimon(event)
    if G.STAGE == G.STAGES.RUN and G.jokers then SMODS.calculate_context(event) end
end

-- playing_attributes.lua loads after this file, so its functions are wrapped once everything is in
local install_inherited_ref = BM.install_inherited_effects
function BM.install_inherited_effects(...)
    if not BM._attribute_events_installed then
        BM._attribute_events_installed = true
        local current

        local clear_ref = BM.clear_playing_attribute
        function BM.clear_playing_attribute(card, ...)
            local attribute = BM.get_playing_attribute(card)
            local plays = attribute and card.ability.balatromon_liberated_plays or 0
            local result = clear_ref(card, ...)
            -- The Attribute Network voucher can keep it
            if not attribute or not card.playing_card or BM.get_playing_attribute(card) then return result end
            if attribute == 'Vaccine' then
                tell_digimon({bm_protected_used = card})
            elseif attribute == 'Free' and plays >= 5 then
                tell_digimon({bm_liberated_spent = card, bm_hand = current and current.scoring_name})
            end
            return result
        end

        local calculate_ref = BM.calculate_playing_attribute_context
        function BM.calculate_playing_attribute_context(context, ...)
            local card = context.individual and context.other_card
            local exposed = card and BM.get_playing_attribute(card) == 'Data'
            local hits = exposed and card.ability.balatromon_exposed_triggers or 0
            local previous = current
            current = context
            local result = calculate_ref(context, ...)
            current = previous
            -- The count goes back to 0 on the 6th
            if exposed and (card.ability.balatromon_exposed_triggers or 0) ~= hits then
                tell_digimon({bm_exposed_hit = card, hit = hits + 1, scoring = not context.end_of_round})
            end
            return result
        end
    end
    return install_inherited_ref(...)
end

local function has_playing_attribute(playing_card, attribute)
    return playing_card and not playing_card.debuff and BM.get_playing_attribute(playing_card) == attribute
end

-- Gives an Attribute to random cards that don't have one yet
local function spread_attribute(cards, attribute, amount, seed, filter)
    local targets, made = {}, 0
    for _, playing_card in ipairs(cards or {}) do
        if not playing_card.debuff and not BM.get_playing_attribute(playing_card) and (not filter or filter(playing_card)) then
            targets[#targets + 1] = playing_card
        end
    end
    for _ = 1, math.min(amount, #targets) do
        local target = BM.random_element(targets, seed)
        for i, playing_card in ipairs(targets) do
            if playing_card == target then table.remove(targets, i) break end
        end
        BM.set_playing_attribute(target, attribute)
        if target.area == G.hand and target.juice_up then target:juice_up(0.3, 0.3) end
        made = made + 1
    end
    return made > 0
end
--#endregion

--#region Labramon line
H.paomon = function(card, context)
    if context.end_of_round and context.main_eval and BM.is_boss() and changes(context)
    and spread_attribute(G.playing_cards, 'Vaccine', 3, 'paomon') then
        return {message = 'Protected!', colour = G.C.GREEN}
    end
end

H.xiaomon = function(card, context)
    if held(context) and has_playing_attribute(context.other_card, 'Vaccine') then return {chips = 10} end
end

H.labramon = function(card, context)
    if before(context) and first_hand() and #(context.full_hand or {}) == 1 then
        local target = context.full_hand[1]
        if BM.get_playing_attribute(target) == 'Vaccine' then return end
        BM.set_playing_attribute(target, 'Vaccine')
        if BM.get_playing_attribute(target) == 'Vaccine' then return {message = 'Protected!', colour = G.C.GREEN} end
    end
end

-- Has its own seasarmon_mult, which later stages keep growing through the inherited effect
H.seasarmon = function(card, context)
    local e = card.ability.extra
    if context.bm_protected_used and changes(context) then
        e.seasarmon_mult = (e.seasarmon_mult or 0) + 4
        return {message = localize('k_upgrade_ex'), colour = G.C.MULT}
    end
    if context.joker_main and (e.seasarmon_mult or 0) > 0 then return {mult = e.seasarmon_mult} end
end

local capture_seasarmon_ref = BM.capture_digimon_progress
function BM.capture_digimon_progress(card, slug)
    local bank = capture_seasarmon_ref(card, slug)
    local mult = card.ability.extra.seasarmon_mult
    if mult then bank.seasarmon_mult = {kind = 'mult', gain = math.max(0, mult)} end
    return bank
end

local restore_seasarmon_ref = BM.restore_digimon_progress
function BM.restore_digimon_progress(card, slug, bank, has_x)
    restore_seasarmon_ref(card, slug, bank, has_x)
    if bank.seasarmon_mult then card.ability.extra.seasarmon_mult = bank.seasarmon_mult.gain end
end

H.caturamon = function(card, context)
    local target = context.bm_protected_used
    if not (target and changes(context)) then return end
    local e = card.ability.extra
    if e.caturamon_round ~= G.GAME.round then e.caturamon_round, e.caturamon_used = G.GAME.round, 0 end
    -- Another Caturamon may have given it back already
    if e.caturamon_used >= 2 or BM.get_playing_attribute(target) then return end
    e.caturamon_used = e.caturamon_used + 1
    BM.set_playing_attribute(target, 'Vaccine')
    return {dollars = 3}
end

function BM.anubismon_xchips()
    local count = 0
    for _, playing_card in ipairs(G.playing_cards or {}) do
        if BM.get_playing_attribute(playing_card) == 'Vaccine' then count = count + 1 end
    end
    return 1 + 0.1 * count
end

H.anubismon = function(card, context)
    local e = card.ability.extra
    if context.remove_playing_cards and changes(context) then
        local target = context.removed and context.removed[1]
        if not target or e.anubismon_round == G.GAME.round then return end
        e.anubismon_round = G.GAME.round
        G.playing_card = (G.playing_card or 0) + 1
        local copy = SMODS.copy_card(target, {area = G.deck, playing_card = G.playing_card})
        if not copy then return end
        -- Starts fresh, without what was left of an old Attribute
        copy.ability.balatromon_playing_attribute = nil
        copy.ability.balatromon_exposed_triggers = nil
        copy.ability.balatromon_liberated_plays = nil
        copy.ability.balatromon_protected_blind = nil
        if copy.debuff then copy:set_debuff(false) end
        BM.set_playing_attribute(copy, 'Vaccine')
        playing_card_joker_effects({copy})
        return {message = 'Reborn!', colour = G.C.GREEN}
    end
    if context.joker_main then
        local xchips = BM.anubismon_xchips()
        if xchips > 1 then return {xchips = xchips} end
    end
end
--#endregion

--#region Gaomon line
H.gaomon = function(card, context)
    local e = card.ability.extra
    if not before(context) or e.gaomon_round == G.GAME.round then return end
    for _, scoring in ipairs(context.scoring_hand or {}) do
        if not scoring.debuff and not BM.is_unenhanced(scoring) and BM.get_playing_attribute(scoring) ~= 'Data' then
            BM.set_playing_attribute(scoring, 'Data')
            if BM.get_playing_attribute(scoring) == 'Data' then
                e.gaomon_round = G.GAME.round
                return {message = 'Exposed!', colour = G.C.BLUE}
            end
        end
    end
end

H.gaogamon = function(card, context)
    if context.bm_exposed_hit and context.scoring then
        return {mult = 3 * context.hit, message_card = context.bm_exposed_hit}
    end
end

-- Wild is left out, since being Exposed adds nothing to it
local exposed_enhancements = {'m_bonus', 'm_mult', 'm_glass', 'm_steel', 'm_stone', 'm_gold', 'm_lucky'}

H.machgaogamon = function(card, context)
    local target = context.bm_exposed_hit
    if not (target and context.hit >= 6 and changes(context)) then return end
    local options = {}
    for _, key in ipairs(exposed_enhancements) do
        if key ~= target.config.center.key then options[#options + 1] = key end
    end
    local key = BM.random_element(options, 'machgaogamon')
    -- The old Enhancement is taken off in an event, so this has to wait its turn behind it
    G.E_MANAGER:add_event(Event({trigger = 'after', func = function()
        if not target.REMOVED and not target.getting_sliced and BM.is_unenhanced(target) then BM.set_enhancement(target, key) end
        return true
    end}))
    return {dollars = 3}
end

H.miragegaogamon = function(card, context)
    if context.repetition and (context.cardarea == G.play or context.cardarea == G.hand)
    and not context.end_of_round and not context.playing_card_end_of_round
    and has_playing_attribute(context.other_card, 'Data') then
        return {repetitions = 1}
    end
    if context.bm_exposed_hit and context.scoring and context.hit >= 6 then
        return {xchips = 2, message_card = context.bm_exposed_hit}
    end
end
--#endregion

--#region Shoemon line
H.shoemon = function(card, context)
    if context.end_of_round and context.main_eval and changes(context)
    and spread_attribute(G.hand and G.hand.cards, 'Free', 1, 'shoemon', BM.is_unenhanced) then
        return {message = 'Liberated!', colour = G.C.GREEN}
    end
end

H.shoeshoemon = function(card, context)
    if scored(context) and changes(context) and has_playing_attribute(context.other_card, 'Free') then
        return permanent_chips(context.other_card, 10)
    end
end

H.chaperomon = function(card, context)
    if context.bm_liberated_spent and changes(context) then
        local hand = context.bm_hand or G.GAME.last_hand_played
        if not hand or not G.GAME.hands[hand] then return end
        SMODS.upgrade_poker_hands({hands = hand, level_up = 1, from = card})
        return {message = localize('k_level_up_ex')}
    end
end

H.cendrillmon = function(card, context)
    if scored(context) and has_playing_attribute(context.other_card, 'Free')
    and (context.other_card.ability.balatromon_liberated_plays or 0) >= 4 then
        return {xmult = 3}
    end
    local spent = context.bm_liberated_spent
    if spent and changes(context)
    and spread_attribute(G.playing_cards, 'Free', 1, 'cendrillmon', function(other) return other ~= spent end) then
        return {message = 'Liberated!', colour = G.C.GREEN}
    end
end
--#endregion

--#region Starmon line
local function is_diamond(playing_card)
    return playing_card and not playing_card.debuff and BM.card_has_suit(playing_card, 'Diamonds')
end

local function diamonds_in(cards)
    local count = 0
    for _, playing_card in ipairs(cards or {}) do
        if is_diamond(playing_card) then count = count + 1 end
    end
    return count
end

local function create_tag(key)
    G.E_MANAGER:add_event(Event({func = function()
        add_tag(Tag(key))
        play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
        play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
        return true
    end}))
end

H.chibickmon = function(card, context)
    return boss_tarots(card, context, 'c_star')
end

H.pickmon = function(card, context)
    if scored(context) and is_diamond(context.other_card) and SMODS.pseudorandom_probability(card, 'pickmon', 1, 4) then
        return {dollars = 1}
    end
end

H.zenimon = function(card, context)
    if before(context) and diamonds_in(context.scoring_hand) >= 3 and SMODS.pseudorandom_probability(card, 'zenimon', 1, 4) then
        create_tag(get_next_tag_key('zenimon'))
        return {message = '+1 Tag', colour = G.C.MONEY}
    end
end

-- The Planet can't go through the play area, since the scoring hand is in it
local function use_random_planet()
    local planet = SMODS.create_card({set = 'Planet', area = G.consumeables, key_append = 'starmon', soulable = false})
    planet:hard_set_T(G.play.T.x + G.play.T.w / 2 - planet.T.w / 2, G.play.T.y - planet.T.h * 0.6, planet.T.w, planet.T.h)
    planet.states.visible = false
    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function()
        planet.states.visible = true
        planet:start_materialize()
        discover_card(planet.config.center)
        return true
    end}))
    planet:use_consumeable(G.consumeables)
    SMODS.calculate_context({using_consumeable = true, consumeable = planet, area = G.consumeables})
    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function()
        planet:start_dissolve()
        return true
    end}))
end

-- Runs before scoring, so a Planet for the played hand already counts
local function starmon(card, context, odds)
    if not before(context) then return end
    local planets = 0
    for _, scoring in ipairs(context.scoring_hand or {}) do
        if is_diamond(scoring) and SMODS.pseudorandom_probability(card, 'starmon', 1, odds) then planets = planets + 1 end
    end
    if planets == 0 then return end
    for _ = 1, planets do use_random_planet() end
    return {message = '+' .. planets .. (planets == 1 and ' Planet' or ' Planets'), colour = G.C.SECONDARY_SET.Planet}
end

H.starmon = function(card, context) return starmon(card, context, 4) end
X.starmon = function(card, context) return starmon(card, context, 2) end

local function diamond_hand(context, name)
    local hands = context.poker_hands and context.poker_hands[name]
    return hands and hands[1] and diamonds_in(hands[1]) == #hands[1]
end

-- A Flush Five is a Flush too, but it only gives the Economy Tag, so it doesn't use up the Double Tag
H.superstarmon = function(card, context)
    if not before(context) then return end
    local e = card.ability.extra
    if next(context.poker_hands and context.poker_hands['Flush Five'] or {}) then
        if e.superstarmon_five ~= G.GAME.round and diamond_hand(context, 'Flush Five') then
            e.superstarmon_five = G.GAME.round
            create_tag('tag_economy')
            return {message = 'Economy!', colour = G.C.MONEY}
        end
    elseif e.superstarmon_flush ~= G.GAME.round and diamond_hand(context, 'Flush') then
        e.superstarmon_flush = G.GAME.round
        create_tag('tag_double')
        return {message = 'Double!', colour = G.C.MONEY}
    end
end

-- Interest is paid in whole steps of $5, so the raised cap is rounded down to one
local function raised_interest_cap(raise)
    return math.floor((G.GAME.interest_cap or 25) * (1 + (raise or 0) / 100) / 5 + 1e-6) * 5
end

function BM.max_interest(raise)
    return (G.GAME.interest_amount or 1) * raised_interest_cap(raise or 50) / 5
end

H.platinumnumemon = function(card, context)
    local e = card.ability.extra
    if scored(context) and changes(context) and is_diamond(context.other_card)
    and SMODS.pseudorandom_probability(card, 'platinumnumemon', 1, 4) then
        e.interest_raise = (e.interest_raise or 50) + 5
        return {message = localize('k_upgrade_ex'), colour = G.C.MONEY}
    end
end

-- Only raised while the round is paid out, so Seed Money and Money Tree keep working as normal
local evaluate_round_ref = G.FUNCS.evaluate_round
G.FUNCS.evaluate_round = function(...)
    local raise = 0
    for _, joker in ipairs(G.jokers and G.jokers.cards or {}) do
        if BM.is_active_digimon(joker, 'platinumnumemon') then raise = raise + (joker.ability.extra.interest_raise or 50) end
    end
    if raise == 0 then return evaluate_round_ref(...) end
    local cap = G.GAME.interest_cap
    G.GAME.interest_cap = raised_interest_cap(raise)
    local result = evaluate_round_ref(...)
    -- The payout text reads the cap from an event, so it is put back behind those
    G.E_MANAGER:add_event(Event({trigger = 'immediate', func = function()
        G.GAME.interest_cap = cap
        return true
    end}))
    return result
end
--#endregion

--#region Burgamon line
-- A card with both suits, like a Wild Card, only fills one of the two places
local function scores_suits(cards, hearts, spades)
    local heart_cards, spade_cards, either = 0, 0, 0
    for _, playing_card in ipairs(cards or {}) do
        if not playing_card.debuff then
            local heart, spade = BM.card_has_suit(playing_card, 'Hearts'), BM.card_has_suit(playing_card, 'Spades')
            if heart then heart_cards = heart_cards + 1 end
            if spade then spade_cards = spade_cards + 1 end
            if heart or spade then either = either + 1 end
        end
    end
    return heart_cards >= hearts and spade_cards >= spades and either >= hearts + spades
end

-- Hunger starts at 1, which is full. A starved Digimon only counts if feeding can still revive it
local function hungry_digimon()
    local hungry, full = {}, 0
    for _, joker in ipairs(G.jokers and G.jokers.cards or {}) do
        if BM.is_digimon(joker) then
            local e = joker.ability.extra
            if (e.hunger or 1) <= 1 then
                full = full + 1
            elseif not e.permanently_disabled or BM.can_revive_starved() then
                hungry[#hungry + 1] = joker
            end
        end
    end
    return hungry, full
end

function BM.hunger_counts()
    local hungry, full = hungry_digimon()
    return {#hungry, full}
end

H.burgamon = function(card, context)
    if not (before(context) and scores_suits(context.scoring_hand, 1, 1)) then return end
    local hungry = hungry_digimon()
    if #hungry == 0 or not SMODS.pseudorandom_probability(card, 'burgamon', 1, 4) then return end
    local target = BM.random_element(hungry, 'burgamon_target')
    BM.feed(target, BM.inherit_food(target, 1))
    return {message = 'Order up!', colour = G.C.GREEN}
end

H.burgermon = function(card, context)
    if before(context) and first_hand() and scores_suits(context.scoring_hand, 1, 1) and BM.add_food(1, card) > 0 then
        return {message = 'Order up!', colour = G.C.GREEN}
    end
end

H.cho_hakkaimon = function(card, context)
    if not scored(context) then return end
    local hungry, full = hungry_digimon()
    local mult = BM.card_has_suit(context.other_card, 'Spades') and 4 * #hungry or 0
    local chips = BM.card_has_suit(context.other_card, 'Hearts') and 20 * full or 0
    if mult > 0 or chips > 0 then
        return {mult = mult > 0 and mult or nil, chips = chips > 0 and chips or nil}
    end
end

-- Each kind of card needed at least this many times
local function bacchusmon(card, context, cards)
    local e = card.ability.extra
    if before(context) and e.feast_round ~= G.GAME.round and scores_suits(context.scoring_hand, cards, cards) then
        local hungry = hungry_digimon()
        -- Saved for a later hand if nobody needs it yet
        if #hungry == 0 then return end
        e.feast_round = G.GAME.round
        for _, target in ipairs(hungry) do BM.feed(target, BM.inherit_food(target, 1)) end
        return {message = 'Feast!', colour = G.C.GREEN}
    end
    if context.joker_main and (e.feast_xchips or 1) > 1 then return {xchips = e.feast_xchips} end
end

H.bacchusmon = function(card, context) return bacchusmon(card, context, 2) end

H.bacchusmon_crapulence_mode = function(card, context)
    local guest = context.other_joker
    if guest then
        if BM.is_digimon(guest) and (guest.ability.extra.hunger or 1) <= 1 then return {xchips = 1.15} end
        return
    end
    return bacchusmon(card, context, 1)
end

-- Crapulence Mode keeps growing what Bacchusmon built up
local capture_feast_ref = BM.capture_digimon_progress
function BM.capture_digimon_progress(card, slug)
    local bank = capture_feast_ref(card, slug)
    local xchips = card.ability.extra.feast_xchips
    if xchips then bank.feast_xchips = {kind = 'xchips', gain = math.max(0, xchips - 1)} end
    return bank
end

local restore_feast_ref = BM.restore_digimon_progress
function BM.restore_digimon_progress(card, slug, bank, has_x)
    restore_feast_ref(card, slug, bank, has_x)
    if bank.feast_xchips then card.ability.extra.feast_xchips = 1 + bank.feast_xchips.gain end
end

-- Counts feeding from anywhere, but only when it lowers Hunger
local feed_ref = BM.feed
function BM.feed(card, ...)
    local extra = BM.is_digimon(card) and card.ability.extra
    local old = extra and extra.hunger or 1
    local result = feed_ref(card, ...)
    if extra and (extra.hunger or 1) < old then
        for _, slug in ipairs({'bacchusmon', 'bacchusmon_crapulence_mode'}) do
            for _, joker in ipairs(BM.active_digimon(slug)) do
                joker.ability.extra.feast_xchips = (joker.ability.extra.feast_xchips or 1) + 0.1
                card_eval_status_text(joker, 'extra', nil, nil, nil, {message = localize('k_upgrade_ex'), colour = G.C.CHIPS})
            end
        end
    end
    return result
end
--#endregion

--#region Chessmon lines
local glitch_seal = BM.PREFIX .. '_glitch'

-- One way only: a Glitch Seal counts as a Bonus and a Mult Card, those never count as Glitch or as each other
local function counts_as(playing_card, enhancement)
    return playing_card.seal == glitch_seal or BM.has_enhancement(playing_card, enhancement)
end

-- Queen makes it real: Steamodded also scores the Bonus and Mult Card on top of the card's own enhancement.
-- Wraps calculate because BM.run_effect ignores check_enhancement. Called once the Digimon is registered
function BM.glitch_counts_as(slug, enhancements)
    local center = SMODS.Centers[BM.center_key(slug)]
    local calculate_ref = center.calculate
    center.calculate = function(self, card, context)
        if context.check_enhancement then
            if card.debuff or card.ability.extra.permanently_disabled or BM.is_tired(card) then return end
            return context.other_card.seal == glitch_seal and copy_table(enhancements) or nil
        end
        return calculate_ref(self, card, context)
    end
end

-- A Glitch card already counts as what it would become, so it is skipped
local function pawn_promotion(card, context, enhancement, round_key)
    local e = card.ability.extra
    if not before(context) or e[round_key] == G.GAME.round then return end
    for _, scoring in ipairs(context.scoring_hand or {}) do
        if not scoring.debuff and BM.is_unenhanced(scoring) and scoring.seal ~= glitch_seal then
            e[round_key] = G.GAME.round
            BM.set_enhancement(scoring, enhancement)
            return {message = 'Promoted!'}
        end
    end
end

H.pawnchessmon_white = function(card, context) return pawn_promotion(card, context, 'm_bonus', 'white_pawn_round') end
H.pawnchessmon_black = function(card, context) return pawn_promotion(card, context, 'm_mult', 'black_pawn_round') end

H.knightchessmon_white = function(card, context)
    if scored(context) and counts_as(context.other_card, 'm_bonus') then return {chips = 20} end
end

H.knightchessmon_black = function(card, context)
    if scored(context) and counts_as(context.other_card, 'm_mult') then return {mult = 6} end
end

H.bishopchessmon = function(card, context)
    if scored(context) and changes(context) and counts_as(context.other_card, 'm_bonus') then
        return permanent_chips(context.other_card, 15)
    end
end

H.rookchessmon = function(card, context)
    if context.repetition and context.cardarea == G.play
    and context.other_card and not context.other_card.debuff and counts_as(context.other_card, 'm_mult') then
        return {repetitions = 1}
    end
end

H.queenchessmon = function(card, context)
    local e = card.ability.extra
    if before(context) and e.queen_round ~= G.GAME.round then
        local bonus, mult, unsealed = false, false, {}
        for _, scoring in ipairs(context.scoring_hand or {}) do
            if not scoring.debuff then
                bonus = bonus or counts_as(scoring, 'm_bonus')
                mult = mult or counts_as(scoring, 'm_mult')
                if not scoring.seal then unsealed[#unsealed + 1] = scoring end
            end
        end
        -- Saved for a later hand if every scoring card already has a seal
        if not (bonus and mult) or #unsealed == 0 then return end
        e.queen_round = G.GAME.round
        BM.random_element(unsealed, 'queenchessmon'):set_seal(glitch_seal, true, true)
        -- So the new Glitch card counts in this hand already
        if SMODS.enh_cache then SMODS.enh_cache:clear() end
        return {message = 'Glitch!', colour = G.C.PURPLE}
    end
    if scored(context) then
        local xchips = (counts_as(context.other_card, 'm_bonus') and 1.2 or 1)
            * (counts_as(context.other_card, 'm_mult') and 1.2 or 1)
        if xchips > 1 then return {xchips = xchips} end
    end
end

H.kingchessmon = function(card, context)
    if not held(context) then return end
    local chips = counts_as(context.other_card, 'm_bonus') and 80 or nil
    local mult = counts_as(context.other_card, 'm_mult') and 15 or nil
    if chips or mult then return {chips = chips, mult = mult} end
end
--#endregion

--#region Pomumon line
-- Ace counts as 1. Returns nil for anything above a 6, and for cards without a rank
local function low_rank(playing_card)
    if BM.card_has_rank(playing_card, 14) then return 1 end
    for rank = 2, 6 do
        if BM.card_has_rank(playing_card, rank) then return rank end
    end
end

local function low_club(playing_card)
    return not playing_card.debuff and BM.card_has_suit(playing_card, 'Clubs') and low_rank(playing_card) or nil
end

H.pomumon = function(card, context)
    if not (before(context) and first_hand()) then return end
    local targets = {}
    for _, scoring in ipairs(context.scoring_hand or {}) do
        if not scoring.debuff and low_rank(scoring) and not BM.card_has_suit(scoring, 'Clubs') then
            targets[#targets + 1] = scoring
        end
    end
    if #targets == 0 then return end
    local target = BM.random_element(targets, 'pomumon')
    SMODS.change_base(target, 'Clubs')
    target:juice_up(0.5, 0.4)
    return {message = localize('Clubs', 'suits_plural'), colour = G.C.SUITS.Clubs}
end

H.vegiemon = function(card, context)
    if scored(context) and low_club(context.other_card) then return {mult = 7} end
end

H.blossomon = function(card, context)
    local e = card.ability.extra
    if not before(context) or e.blossom_round == G.GAME.round then return end
    local clubs = {}
    for _, scoring in ipairs(context.scoring_hand or {}) do
        if low_club(scoring) then clubs[#clubs + 1] = scoring end
    end
    if #clubs < 3 then return end
    e.blossom_round = G.GAME.round
    G.playing_card = (G.playing_card or 0) + 1
    local copy = SMODS.copy_card(BM.random_element(clubs, 'blossomon'), {area = G.hand, playing_card = G.playing_card})
    if not copy then return end
    copy:start_materialize()
    playing_card_joker_effects({copy})
    return {message = localize('k_copied_ex'), colour = G.C.GREEN}
end

H.ceresmon = function(card, context)
    local rank = scored(context) and low_club(context.other_card)
    if rank then return {xchips = 1.1 + 0.05 * (6 - rank)} end
end

H.ceresmon_medium = function(card, context)
    local rank = scored(context) and low_club(context.other_card)
    if rank then
        return {xchips = 1 + (card.ability.extra.club_xchips_per_hand or 0.05) * (7 - rank) * BM.would_be_hands()}
    end
end
--#endregion

--#region Olympos XII
-- Other forms of a member count as that member
local olympos_member = {
    jupitermon = 'jupitermon', jupitermon_wrath_mode = 'jupitermon',
    junomon = 'junomon', junomon_hysteric_mode = 'junomon',
    apollomon = 'apollomon', apollomon_whispered = 'apollomon', apollomon_darkness_mode = 'apollomon',
    minervamon = 'minervamon', mervamon = 'minervamon', xrosupmervamon = 'minervamon', jetmervamon = 'minervamon',
    bacchusmon = 'bacchusmon', bacchusmon_crapulence_mode = 'bacchusmon',
    ceresmon = 'ceresmon', ceresmon_medium = 'ceresmon',
    neptunemon = 'neptunemon', marsmon = 'marsmon', dianamon = 'dianamon',
    merukimon = 'merukimon', venusmon = 'venusmon', vulcanusmon = 'vulcanusmon',
}

-- Kept in G.GAME, so members that were sold or destroyed still count for the run
local function note_olympos(slug)
    local member = olympos_member[slug]
    if not (member and G.GAME) then return end
    G.GAME.bm_olympos = G.GAME.bm_olympos or {}
    G.GAME.bm_olympos[member] = true
end

local on_add_ref = BM.on_add
function BM.on_add(card, slug)
    note_olympos(slug)
    return on_add_ref(card, slug)
end

local finish_evolution_ref = BM.finish_inherited_evolution
function BM.finish_inherited_evolution(card, old_slug, old_extra, new_slug, ...)
    note_olympos(old_slug)
    note_olympos(new_slug)
    return finish_evolution_ref(card, old_slug, old_extra, new_slug, ...)
end

-- Also looks at the current Jokers, for runs started before this was tracked. Never below 1, the Digimon asking is a member
function BM.olympos_count()
    for _, joker in ipairs(G.jokers and G.jokers.cards or {}) do
        if BM.is_digimon(joker) then
            note_olympos(BM.get_card_slug(joker))
            for _, slug in ipairs(joker.ability.extra.evolution_history or {}) do note_olympos(slug) end
        end
    end
    local count = 0
    for _ in pairs(G.GAME and G.GAME.bm_olympos or {}) do count = count + 1 end
    return math.max(1, count)
end

H.jupitermon = function(card, context)
    if context.joker_main then return {xmult = 1 + 0.5 * BM.olympos_count()} end
end

H.jupitermon_wrath_mode = function(card, context)
    if context.joker_main then return BM.emult(card, 1 + 0.05 * BM.olympos_count()) end
end

local function wild_xchips(context, per_hand)
    if scored(context) and BM.has_enhancement(context.other_card, 'm_wild') then
        return {xchips = 1 + per_hand * BM.would_be_hands()}
    end
end

H.junomon = function(card, context) return wild_xchips(context, 0.15) end
H.junomon_hysteric_mode = function(card, context) return wild_xchips(context, 0.1) end

-- Only played cards, and the ones selected to be played so the hand preview is right. Counting the whole deck
-- as Wild would let the suit Bosses debuff every card
local discarding = false
local discard_ref = G.FUNCS.discard_cards_from_highlighted
G.FUNCS.discard_cards_from_highlighted = function(...)
    discarding = true
    local result = discard_ref(...)
    discarding = false
    return result
end

local get_enhancements_ref = SMODS.get_enhancements
function SMODS.get_enhancements(card, extra_only)
    local result = get_enhancements_ref(card, extra_only)
    -- extra_only asks what to score on top of the card, and a Wild Card scores nothing extra
    if extra_only or not card.area or result.m_wild then return result end
    if (card.area == G.play or card.area == G.hand and card.highlighted and not discarding)
    and #BM.active_digimon('junomon_hysteric_mode') > 0 then
        result.m_wild = true
    end
    return result
end

H.neptunemon = function(card, context)
    if held(context) and BM.card_has_suit(context.other_card, 'Clubs') then return {xchips = 1.15} end
end

H.marsmon = function(card, context)
    if context.joker_main and G.GAME.current_round.hands_left <= 0 then return BM.emult(card, 1.2) end
end

BM.round_money.merukimon = function() return 2 * hands_slept() end

H.vulcanusmon = function(card, context)
    if not (context.end_of_round and context.main_eval and changes(context)) then return end
    local targets = {}
    for _, playing_card in ipairs(G.hand.cards) do
        if not playing_card.debuff and not playing_card.edition and not BM.is_unenhanced(playing_card) then
            targets[#targets + 1] = playing_card
        end
    end
    if #targets == 0 then return end
    BM.random_element(targets, 'vulcanusmon'):set_edition(SMODS.poll_edition({
        key = 'vulcanusmon_edition', guaranteed = true, options = {'e_foil', 'e_holo', 'e_polychrome'}
    }), true)
    return {message = 'Forged!', colour = G.C.RED}
end

-- state is the inherited state when called from inherit_3.lua, otherwise the Digimon's own
H.apollomon_whispered = function(card, context, state)
    state = state or card.ability.extra
    local xmult = state.whisper_xmult or 1
    if changes(context) then
        if context.skipping_booster then
            state.whisper_xmult = xmult + BM.inherit_gain(card, 0.25)
            return {message = localize('k_upgrade_ex'), colour = G.C.MULT}
        elseif context.open_booster and xmult > 1 then
            state.whisper_xmult = math.max(1, xmult - 0.1)
            return {message = '-X0.1 Mult', colour = G.C.RED}
        end
    end
    if context.joker_main and xmult > 1 then return {xmult = xmult} end
end

H.apollomon_darkness_mode = function(card, context)
    local e = card.ability.extra
    if context.skipping_booster and changes(context) then
        e.darkness_emult = (e.darkness_emult or 1) + BM.inherit_gain(card, 0.01)
        return {message = localize('k_upgrade_ex'), colour = G.C.MULT}
    end
    if context.joker_main then return BM.emult(card, e.darkness_emult or 1) end
end

function BM.jet_rate()
    return 0.02 * BM.would_be_hands()
end

H.jetmervamon = function(card, context)
    local e = card.ability.extra
    if context.joker_main then return {xchips = e.jet_xchips or 1} end
    return draw_discard_growth(e, 'jet_xchips', context, G.C.CHIPS, BM.jet_rate())
end
--#endregion

--#region Bees and flowers
local signal_key = 'm_' .. BM.PREFIX .. '_signal'

local function is_signal(playing_card)
    return not playing_card.debuff and BM.has_enhancement(playing_card, signal_key)
end

-- True if the card is, or shares a rank with, a Signal Card in the scoring hand
local function signalled(playing_card, context)
    local rank = BM.get_rank(playing_card)
    if not rank then return false end
    for _, scoring in ipairs(context.scoring_hand or {}) do
        if is_signal(scoring) and BM.card_has_rank(scoring, rank) then return true end
    end
    return false
end

H.funbeemon = function(card, context)
    if not (before(context) and first_hand()) then return end
    local targets = {}
    for _, scoring in ipairs(context.scoring_hand or {}) do
        local rank = not scoring.debuff and BM.is_unenhanced(scoring) and BM.get_rank(scoring)
        if rank then
            for _, other in ipairs(context.scoring_hand) do
                if other ~= scoring and BM.card_has_rank(other, rank) then
                    targets[#targets + 1] = scoring
                    break
                end
            end
        end
    end
    if #targets == 0 then return end
    BM.set_enhancement(BM.random_element(targets, 'funbeemon'), signal_key)
    return {message = 'Signal!', colour = G.C.BLUE}
end

H.waspmon = function(card, context)
    if scored(context) and signalled(context.other_card, context) then return {mult = 5} end
end

H.forgebeemon = function(card, context)
    if scored(context) and changes(context) and signalled(context.other_card, context) then
        return permanent_chips(context.other_card, 8)
    end
end

H.vespamon = function(card, context)
    if scored(context) and signalled(context.other_card, context) then return {xmult = 1.15} end
end

H.flymon = function(card, context)
    if held(context) and is_signal(context.other_card) then return {mult = 6} end
end

H.cannonbeemon = function(card, context)
    if context.repetition and context.cardarea == G.play
    and context.other_card and not context.other_card.debuff and signalled(context.other_card, context) then
        return {repetitions = 1}
    end
end

-- TigerVespamon and QueenBeemon grow in BM.signal_pulled below
H.tigervespamon = function(card, context)
    local xmult = card.ability.extra.swarm_xmult or 1
    if context.joker_main and xmult > 1 then return {xmult = xmult} end
end

H.queenbeemon = function(card, context)
    local xchips = card.ability.extra.hive_xchips or 1
    if context.joker_main and xchips > 1 then return {xchips = xchips} end
end

function BM.signal_pulled(amount)
    for _, joker in ipairs(G.jokers and G.jokers.cards or {}) do
        local slug = BM.is_active_digimon(joker) and BM.get_card_slug(joker)
        local e, colour = joker.ability.extra, nil
        if slug == 'tigervespamon' then
            e.swarm_xmult = (e.swarm_xmult or 1) + 0.1 * amount
            colour = G.C.MULT
        elseif slug == 'queenbeemon' then
            e.hive_xchips = (e.hive_xchips or 1) + 0.05 * amount
            colour = G.C.CHIPS
        end
        if colour then
            card_eval_status_text(joker, 'extra', nil, nil, nil, {message = localize('k_upgrade_ex'), colour = colour})
        end
    end
end

-- Signal Cards are registered after this file, so they are wrapped when a run starts.
-- The Signal Card adds the cards it pulls to _signal_pending_draws, the difference is what it pulled
local signal_wrapped = false
local start_run_ref = Game.start_run
function Game:start_run(...)
    local signal = G.P_CENTERS[signal_key]
    if signal and signal.calculate and not signal_wrapped then
        signal_wrapped = true
        local calculate_ref = signal.calculate
        signal.calculate = function(self, card, context)
            local pending = BM._signal_pending_draws or 0
            local result = calculate_ref(self, card, context)
            local pulled = (BM._signal_pending_draws or 0) - pending
            if pulled > 0 then BM.signal_pulled(pulled) end
            return result
        end
    end
    return start_run_ref(self, ...)
end

local function is_wild(playing_card)
    return BM.has_enhancement(playing_card, 'm_wild')
end

-- While Wild and Signal Cards count as each other, is_wild finds both
H.lotosmon = function(card, context)
    if scored(context) and is_wild(context.other_card) then return {xchips = 1.2} end
end

H.rafflesimon = function(card, context)
    if scored(context) and is_wild(context.other_card) then return {xmult = 1.25} end
    if not before(context) then return end
    local pollen = false
    for _, scoring in ipairs(context.scoring_hand or {}) do
        if not scoring.debuff and is_wild(scoring) then pollen = true end
    end
    if not pollen then return end
    local targets = {}
    for _, playing_card in ipairs(G.hand.cards) do
        if not playing_card.debuff and BM.is_unenhanced(playing_card) then targets[#targets + 1] = playing_card end
    end
    if #targets == 0 then return end
    BM.set_enhancement(BM.random_element(targets, 'rafflesimon'),
        BM.random_element({'m_wild', signal_key}, 'rafflesimon_enhancement'))
    return {message = 'Pollinated!', colour = G.C.GREEN}
end

local bloom_key = 'e_' .. BM.PREFIX .. '_bloom'

H.rosemon_burst_mode = function(card, context)
    if scored(context) and context.other_card.edition and context.other_card.edition.key == bloom_key then
        return {xmult = 1.5}
    end
    if not (before(context) and first_hand()) or #context.full_hand > 2 then return end
    local copies = {}
    for _, played in ipairs(context.full_hand) do
        G.playing_card = (G.playing_card or 0) + 1
        local copy = SMODS.copy_card(played, {area = G.hand, playing_card = G.playing_card})
        if copy then
            copy:set_seal(BM.PREFIX .. '_farm', true, false)
            copy:set_edition(bloom_key, true, true)
            copy:start_materialize()
            copies[#copies + 1] = copy
        end
    end
    if #copies == 0 then return end
    playing_card_joker_effects(copies)
    return {message = 'Bloom Copy!', colour = G.C.GREEN}
end
--#endregion
