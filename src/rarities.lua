local outlands = SMODS.Gradient({
	key = "outlands",
	colours = { HEX("FF0F0E0E"), HEX("FFA31669") },
	cycle = 5,
})

SMODS.Rarity {
    key = "outlandish",
    loc_txt = { name = "Outlandish" },
    badge_colour = outlands,
    default_weight = 0.05,
    pools = { ["Joker"] = true },
    get_weight = function(self, weight, object_type)
        return weight
    end,
}