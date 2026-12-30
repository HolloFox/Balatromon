local BM = Balatromon

BM.evolution_rules = BM.evolution_rules or {}

local standard_route = {note = 'Standard route'}
local golden_d_ark_rule = {device = 'golden_d_ark', note = 'D Ark route'}
local beyond_route = {device = 'golden_digivice', note = 'Beyond route'}
local lateral_beyond_route = {device = 'golden_digivice', note = 'Lateral Beyond route'}

BM.evolution_rules.ophanimon = {
    ophanimon_falldown_mode = beyond_route
}

-- insert Mastemon rules to existing rules
BM.evolution_rules.angewomon = {
    mastemon = golden_d_ark_rule,
    venusmon = standard_route,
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
BM.evolution_rules.keramon.chrysalimon = standard_route
BM.evolution_rules.renamon.youkomon = standard_route
BM.evolution_rules.taomon.venusmon = standard_route
BM.evolution_rules.sakuyamon = {
    sakuyamon_maid_mode = beyond_route
}
BM.evolution_rules.minervamon = {
    mervamon = beyond_route
}
BM.evolution_rules.mervamon = {
    xrosupmervamon = lateral_beyond_route
}
BM.evolution_rules.beelzemon = {
    beelzemon_blast_mode = beyond_route
}
BM.evolution_rules.beelzemon_blast_mode = {
    xrosupmervamon = lateral_beyond_route
}
BM.evolution_rules.kuzuhamon = {
    kuzuhamon_maid_mode = beyond_route
}
BM.evolution_rules.diaboromon = {
    armageddemon = beyond_route
}
BM.evolution_rules.lucemon_chaos_mode = {
    lucemon_shadowlord_mode = {
        note = 'Needs an empty Joker slot',
        valid = function() return BM.has_room_for_larva() end
    }
}

-- Seven Great Demon Lords
BM.evolution_rules.phantomon.barbamon = standard_route
BM.evolution_rules.megaseadramon = {
    leviamon = standard_route
}
BM.evolution_rules.myotismon = {
    daemon = standard_route
}
BM.evolution_rules.astamon = {
    belphemon = standard_route,
    plutomon = standard_route
}

BM.evolution_rules.kyokyomon.dracomon = standard_route
BM.evolution_rules.wingdramon.examon = standard_route

-- Titans
BM.evolution_rules.tsunomon.shamanmon = standard_route
BM.evolution_rules.tsunomon.goblimon = standard_route
BM.evolution_rules.tsunomon.snowgoblimon = standard_route
BM.evolution_rules.motimon = BM.evolution_rules.motimon or {}
BM.evolution_rules.motimon.gotsumon = standard_route
