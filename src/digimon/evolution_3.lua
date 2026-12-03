local BM = Balatromon

BM.evolution_rules = BM.evolution_rules or {}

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
}