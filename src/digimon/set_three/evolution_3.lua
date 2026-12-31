local BM = Balatromon

BM.evolution_rules = BM.evolution_rules or {}

local standard_route = {note = 'Standard route'}
local golden_d_ark_rule = {device = 'golden_d_ark', note = 'D Ark route'}
local beyond_route = {device = 'golden_digivice', note = 'Beyond route'}
local lateral_beyond_route = {device = 'golden_digivice', note = 'Lateral Beyond route'}
local hungry_route = {min_hunger = 2, note = 'Hungry route'}
local high_hunger_route = {min_hunger = 3, note = 'High-Hunger route'}
local rough_care_route = {min_care = 1, note = 'Rough-care route'}
local crisis_route = {bad_path = true, note = 'Care Crisis route'}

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
    kuzuhamon = standard_route,
}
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
BM.evolution_rules.ceresmon = {
    ceresmon_medium = beyond_route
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

BM.evolution_rules.kyokyomon.dracomon = standard_route
BM.evolution_rules.wingdramon.examon = standard_route

-- Titans
BM.evolution_rules.tsunomon.shamanmon = standard_route
BM.evolution_rules.tsunomon.goblimon = standard_route
BM.evolution_rules.tsunomon.snowgoblimon = standard_route
BM.evolution_rules.motimon = BM.evolution_rules.motimon or {}
BM.evolution_rules.motimon.gotsumon = standard_route

-- Lines from digimon_04, digimon_05 and digimon_06 that start from Digimon in other files
local function add_routes(source, targets, rule)
    BM.evolution_rules[source] = BM.evolution_rules[source] or {}
    for _, target in ipairs(targets) do BM.evolution_rules[source][target] = rule end
end

add_routes('koromon', {'agumon_black', 'snowagumon'}, standard_route)
add_routes('pagumon', {'gabumon_black', 'psychemon'}, standard_route)
add_routes('yuramon', {'budmon'}, standard_route)
add_routes('tanemon', {'pomumon'}, standard_route)
add_routes('weedmon', {'blossomon'}, standard_route)
add_routes('palmon', {'vegiemon'}, standard_route)
add_routes('lalamon', {'vegiemon'}, standard_route)
add_routes('mushroomon', {'vegiemon'}, standard_route)
add_routes('floramon', {'vegiemon'}, standard_route)
add_routes('alraumon', {'vegiemon'}, standard_route)
add_routes('vegiemon', {'blossomon', 'lillymon', 'lilamon', 'cherrymon'}, standard_route)
add_routes('togemon', {'blossomon'}, standard_route)
add_routes('sunflowmon', {'blossomon'}, standard_route)
add_routes('redvegiemon', {'blossomon'}, standard_route)
add_routes('woodmon', {'blossomon'}, standard_route)
add_routes('blossomon', {'ceresmon', 'rosemon', 'hydramon'}, standard_route)
add_routes('lillymon', {'ceresmon'}, standard_route)
add_routes('cherrymon', {'ceresmon'}, standard_route)
add_routes('gummymon', {'terriermon_assistant'}, standard_route)
add_routes('bukamon', {'betamon', 'modokibetamon', 'syakomon'}, standard_route)
add_routes('kekkomon', {'otamamon', 'otamamon_red'}, standard_route)
add_routes('poromon', {'falcomon'}, standard_route)
add_routes('wanyamon', {'gaomon'}, standard_route)
add_routes('cerberusmon', {'plutomon', 'anubismon'}, standard_route)
add_routes('kabuterimon', {'megakabuterimon_blue'}, standard_route)
add_routes('dracomon', {'coredramon_green'}, standard_route)
add_routes('dracomon', {'growlmon'}, {note = 'X-Antibody route'})
add_routes('blackwargreymon', {'omegamon_zwart'}, beyond_route)
add_routes('blackmetalgarurumon', {'omegamon_zwart'}, beyond_route)

-- Hungry routes
add_routes('agumon_black', {'darktyrannomon'}, hungry_route)
add_routes('gazimon', {'darktyrannomon'}, hungry_route)
add_routes('snowagumon', {'mojyamon'}, hungry_route)
add_routes('toyagumon', {'guardromon_gold'}, hungry_route)
add_routes('gotsumon', {'monochromon'}, hungry_route)
add_routes('floramon', {'junglemojyamon'}, hungry_route)
add_routes('alraumon', {'redvegiemon'}, hungry_route)
add_routes('impmon', {'devimon'}, hungry_route)

-- High-Hunger routes
add_routes('frigimon', {'mammothmon'}, high_hunger_route)
add_routes('golemon', {'triceramon'}, high_hunger_route)
add_routes('syakomon', {'shellmon'}, high_hunger_route)
add_routes('hyogamon', {'digitamamon'}, high_hunger_route)
add_routes('ogremon', {'digitamamon'}, high_hunger_route)
add_routes('sangloupmon', {'myotismon'}, high_hunger_route)
add_routes('phantomon', {'barbamon'}, high_hunger_route)
add_routes('astamon', {'plutomon'}, high_hunger_route)
add_routes('ladydevimon', {'minervamon'}, high_hunger_route)
add_routes('lilamon', {'minervamon'}, high_hunger_route)

-- Rough-care routes
add_routes('golemon', {'knightmon'}, rough_care_route)
add_routes('astamon', {'belphemon'}, rough_care_route)
add_routes('meteormon', {'belphemon'}, rough_care_route)
add_routes('myotismon', {'daemon'}, rough_care_route)
add_routes('megaseadramon', {'leviamon'}, rough_care_route)
add_routes('ladydevimon', {'lilithmon'}, rough_care_route)
add_routes('impmon', {'blackgatomon'}, rough_care_route)
add_routes('tsukaimon', {'blackgatomon'}, rough_care_route)
add_routes('sangloupmon', {'cerberusmon'}, rough_care_route)
add_routes('devimon', {'skullsatamon'}, rough_care_route)
add_routes('guilmon', {'blackgrowlmon'}, rough_care_route)
add_routes('terriermon_assistant', {'blackgargomon'}, rough_care_route)
add_routes('seadramon', {'waruseadramon'}, rough_care_route)
add_routes('otamamon_red', {'platinumsukamon'}, rough_care_route)

-- Care Crisis routes
add_routes('modokibetamon', {'sukamon'}, crisis_route)
add_routes('fugamon', {'skullgreymon'}, crisis_route)
add_routes('ogremon', {'skullgreymon'}, crisis_route)
add_routes('youkomon', {'ladydevimon'}, crisis_route)
add_routes('weedmon', {'garbagemon'}, crisis_route)
add_routes('vegiemon', {'garbagemon'}, crisis_route)

-- Olympos XII
add_routes('magnaangemon', {'jupitermon'}, standard_route)
add_routes('angewomon', {'junomon'}, standard_route)
add_routes('crescemon', {'junomon'}, standard_route)
add_routes('megaseadramon', {'neptunemon'}, standard_route)
add_routes('zudomon', {'neptunemon'}, standard_route)
add_routes('grapleomon', {'marsmon', 'merukimon', 'apollomon_whispered'}, standard_route)
add_routes('cerberusmon', {'marsmon'}, standard_route)
add_routes('weregarurumon', {'merukimon'}, standard_route)
add_routes('weregarurumon_black', {'merukimon'}, standard_route)
add_routes('pandamon', {'merukimon'}, standard_route)
add_routes('flaremon', {'vulcanusmon'}, standard_route)
add_routes('jupitermon', {'jupitermon_wrath_mode'}, beyond_route)
add_routes('junomon', {'junomon_hysteric_mode', 'jupitermon_wrath_mode'}, beyond_route)
add_routes('bacchusmon', {'bacchusmon_crapulence_mode'}, beyond_route)
add_routes('apollomon', {'apollomon_darkness_mode'}, beyond_route)
add_routes('apollomon_whispered', {'apollomon_darkness_mode'}, beyond_route)
add_routes('mervamon', {'jetmervamon'}, lateral_beyond_route)
add_routes('beelzemon_blast_mode', {'jetmervamon'}, lateral_beyond_route)

-- Bees and flowers
add_routes('motimon', {'funbeemon'}, standard_route)
add_routes('tanemon', {'funbeemon'}, standard_route)
add_routes('funbeemon', {'forgebeemon', 'waspmon', 'flymon', 'stingmon', 'kabuterimon'}, standard_route)
add_routes('lalamon', {'waspmon'}, standard_route)
add_routes('tentomon', {'waspmon'}, standard_route)
add_routes('wormmon', {'waspmon'}, standard_route)
add_routes('waspmon', {'cannonbeemon'}, standard_route)
add_routes('sunflowmon', {'cannonbeemon'}, standard_route)
add_routes('stingmon', {'cannonbeemon'}, standard_route)
add_routes('kabuterimon', {'cannonbeemon'}, standard_route)
add_routes('cannonbeemon', {'tigervespamon', 'herculeskabuterimon'}, standard_route)
add_routes('dinobeemon', {'tigervespamon'}, standard_route)
add_routes('lilamon', {'lotosmon'}, standard_route)
add_routes('lillymon', {'lotosmon'}, standard_route)
add_routes('blossomon', {'lotosmon'}, standard_route)
add_routes('rosemon', {'rafflesimon', 'rosemon_burst_mode'}, beyond_route)
add_routes('lotosmon', {'rafflesimon'}, beyond_route)
add_routes('forgebeemon', {'vespamon'}, standard_route)
add_routes('flymon', {'cannonbeemon', 'dinobeemon', 'okuwamon'}, standard_route)
add_routes('vespamon', {'tigervespamon', 'queenbeemon'}, standard_route)
