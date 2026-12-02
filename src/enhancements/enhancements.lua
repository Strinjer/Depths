SMODS.Enhancement {
    key = 'crystal',
    atlas = 'enhancements',
    pos = { x = 0, y = 0 },
    config = {
        Xmult = 1,
        Xmult_gain = 1.1,
        extra = { odds = 4 },
    },
    shatters = true,

    loc_vars = function(self, info_queue, card)
        local numerator, denominator =
            SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'strnjr_crystal')
        return { vars = { card.ability.Xmult, card.ability.Xmult_gain, numerator, denominator } }
    end,

    calculate = function(self, card, context)
        if card.crystal_break_pending or card.getting_sliced or card.destroyed then
            return
        end

        if context.main_scoring and context.cardarea == G.play then
            local scored_xmult = card.ability.Xmult
            card.ability.Xmult = scored_xmult * card.ability.Xmult_gain

            local result = {
                x_mult = scored_xmult,
            }

            if SMODS.pseudorandom_probability(card, 'strnjr_crystal', 1, card.ability.extra.odds) then
                if card.seal == 'strnjr_infinity' then
                    result.message = localize('k_nope_ex')
                    result.colour = G.C.RED
                    result.message_card = card
                else
                    card.crystal_break_pending = true
                    card.getting_sliced = true

                    result.func = function()
                        SMODS.destroy_cards(card, { delay = 0.3 })
                        return true
                    end
                end
            end
            return result
        end
    end
}

SMODS.Enhancement:take_ownership('glass',
    {
    key = 'glass',
    pos = { x = 5, y = 1 },
    config = { Xmult = 2, extra = { odds = 4 } },
    shatters = true,
    loc_vars = function(self, info_queue, card)
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'vremade_glass')
        return { vars = { card.ability.Xmult, numerator, denominator } }
    end,
    calculate = function(self, card, context)
        if context.destroy_card and context.cardarea == G.play and context.destroy_card == card and
            SMODS.pseudorandom_probability(card, 'vremade_glass', 1, card.ability.extra.odds) then
            if card.seal ~= 'strnjr_infinity' then
                card.glass_trigger = true
                return { remove = true }
            end
            return {
                message = localize('k_nope_ex')
            }
        end
    end
    },
    true
)
