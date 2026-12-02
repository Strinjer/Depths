SMODS.Rarity {
    key = "outlandish",
    loc_txt = { name = "Outlandish" },
    badge_colour = HEX("FF0F0E0E"),
    default_weight = 0.25,
    pools = { ["Joker"] = true },
    get_weight = function(self, weight, object_type)
        return weight
    end,
}