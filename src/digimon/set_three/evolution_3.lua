local BM = Balatromon

BM.evolution_rules = BM.evolution_rules or {}

local standard_route = {note = 'Standard route'}
local golden_d_ark_rule = {device = 'golden_d_ark', note = 'D Ark route'}
local beyond_route = {device = 'golden_digivice', note = 'Beyond route'}

BM.evolution_rules.ophanimon = {
    ophanimon_falldown_mode = beyond_route
}

-- insert Mastemon rules to existing rules
BM.evolution_rules.angewomon = {
    mastemon = golden_d_ark_rule,
}
BM.evolution_rules.ladydevimon = {
    mastemon = golden_d_ark_rule,
    beelstarmon = standard_route,
    lilithmon = standard_route,
    minervamon = standard_route,
    kuzuhamon = standard_route,
}
BM.evolution_rules.lilamon.minervamon = standard_route
BM.evolution_rules.devimon.astamon = standard_route
BM.evolution_rules.renamon.youkomon = standard_route
BM.evolution_rules.sakuyamon = {
    sakuyamon_maid_mode = beyond_route
}
