SMODS.Seal {
    key = 'red',
    atlas = 'stickers',
    pos = { x = 0, y = 1 },
    config = { extra = { retriggers = 1 } },
    badge_colour = G.C.RED,
    calculate = function(self, card, context)
        if context.repetition then
            return {
                repetitions = card.ability.seal.extra.retriggers,
            }
        end
    end,
    loc_vars = function(self, info_queue, card)
        return { vars = { self.config.extra.retriggers } }
    end
}