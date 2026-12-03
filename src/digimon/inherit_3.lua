local BM = Balatromon
local H = BM.inherit_handlers
local EH = BM.effect_handlers


--#region Argomon Line, 
    --straight up inherit_handlers
H.argomon_fresh = { calculate = function(card, context) return EH.argomon_fresh(card, context) end }
H.argomon_in_training = { calculate = function(card, context) return EH.argomon_in_training(card, context) end }
H.argomon_rookie = { calculate = function(card, context) return EH.argomon_rookie(card, context) end }
H.argomon_champion = { calculate = function(card, context) return EH.argomon_champion(card, context) end }
H.argomon_ultimate = { calculate = function(card, context) return EH.argomon_ultimate(card, context) end }
H.argomon_mega = { calculate = function(card, context) return EH.argomon_mega(card, context) end } -- idk what inherits this but hey
--#endregion