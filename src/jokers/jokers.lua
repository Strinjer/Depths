SMODS.Joker {
    key = 'joker1',
    atlas = 'TEST_JOKER',
    pos = {
        x = 0,
        y = 0
    },
    config = {
        extra = {
            chips = 100
        }
    },
    rarity = 2,
    cost = 5,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.chips
            }
        }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                chips = card.ability.extra.chips
            }
        end
    end
}

--Cake

SMODS.Joker {
    key = "cake",
    atlas = 'cake',
    blueprint_compat = true,
    rarity = 2,
    cost = 6,
    pos = { x = 0, y = 0 },
    config = { extra = { Xmult_loss = 1, Xmult = 10 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.Xmult, card.ability.extra.Xmult_loss } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card:get_id() == 14 then
            if card.ability.extra.Xmult - card.ability.extra.Xmult_loss <= 1 then
                SMODS.destroy_cards(card, nil, nil, true)
                return {
                    message = localize('k_eaten_ex'),
                    colour = G.C.FILTER
                }
            else
                card.ability.extra.Xmult = card.ability.extra.Xmult - card.ability.extra.Xmult_loss
                card.ability.extra.Xmult_loss = card.ability.extra.Xmult_loss * 2
                return {
                    message = localize { type = 'variable', key = 'a_xmult_minus', vars = { card.ability.extra.Xmult_loss } },
                    colour = G.C.RED,
                    delay = 0.2
                }
            end
        end
        if context.joker_main then
            return {
                xmult = card.ability.extra.Xmult
            }
        end
    end
}

-- Disciple

SMODS.Joker {
    key = "double_or_nothing",
    atlas = 'TEST_JOKER',
    blueprint_compat = true,
    eternal_compat = false,
    rarity = 1,
    cost = 5,
    pos = { x = 0, y = 0 },
    config = { extra = { odds = 10, mult_gain = 1, mult = 0 } },
    loc_vars = function(self, info_queue, card)
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'strnjr_double_or_nothing')
        return { vars = { card.ability.extra.mult, numerator, denominator, card.ability.extra.mult_gain } }
    end,
    calculate = function(self, card, context)
        if context.using_consumeable and not context.blueprint then
            card.ability.extra.mult = card.ability.extra.mult + card.ability.extra.mult_gain
            if SMODS.pseudorandom_probability(card, 'strnjr_double_or_nothing', 1, card.ability.extra.odds) then
                SMODS.destroy_cards(card, nil, nil, true)
                G.GAME.pool_flags.strnjr_double_or_nothing_extinct = true
                return {
                    message = localize('strnjr_sacrificed')
                }
            else
                return {
                    message = localize('k_safe_ex')
                }
            end
        end
        if context.joker_main then
            return {
                mult = card.ability.extra.mult
            }
        end
    end,
    in_pool = function(self, args)
        return not G.GAME.pool_flags.strnjr_double_or_nothing_extinct
    end
}

-- Deity

local function get_double_or_nothing_total_mult()
    local total = 0

    for _, disciple in ipairs(SMODS.find_card("j_strnjr_double_or_nothing")) do
        total = total + (disciple.ability.extra.mult or 0)
    end

    return total
end

SMODS.Joker {
    key = "jackpot",
    atlas = 'TEST_JOKER',
    blueprint_compat = true,
    eternal_compat = false,
    rarity = 1,
    cost = 4,
    pos = { x = 0, y = 0 },
    config = { extra = { Xmult = 3, exponent = 0 } },
    loc_vars = function(self, info_queue, card)
        local exponent = get_double_or_nothing_total_mult()
        card.ability.extra.exponent = exponent
        return { vars = { card.ability.extra.Xmult, exponent } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            local exponent = get_double_or_nothing_total_mult()
            return {
                xmult = card.ability.extra.Xmult * 10 ^ exponent
            }
        end
    end,
    in_pool = function(self, args)
        return G.GAME.pool_flags.strnjr_double_or_nothing_extinct
    end
}

SMODS.Joker:take_ownership('trading', {
    calculate = function(self, card, context)
        if context.discard
            and not context.blueprint
            and not context.retrigger_joker
            and G.GAME.current_round.discards_used <= 0
            and context.full_hand
            and #context.full_hand == 1
        then
            local discarded = context.other_card or context.full_hand[1]

            if SMODS.is_eternal(discarded, card) then
                return {
                    message = localize('k_nope_ex'),
                    colour = G.C.RED,
                    message_card = discarded
                }
            end

            return {
                dollars = card.ability.extra,
                remove = true,
                delay = 0.45
            }
        end
    end,
})

SMODS.Joker:take_ownership('sixth_sense', {
    calculate = function(self, card, context)
        if context.destroy_card and not context.blueprint then
            if #context.full_hand == 1 and context.destroy_card == context.full_hand[1] and context.full_hand[1]:get_id() == 6 and G.GAME.current_round.hands_played == 0 then
                local played = context.other_card or context.full_hand[1]
                if not SMODS.is_eternal(played, card) then
                    if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
                        G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                        G.E_MANAGER:add_event(Event({
                            func = (function()
                                SMODS.add_card {
                                    set = 'Spectral',
                                    key_append = 'vremade_sixth_sense'
                                }
                                G.GAME.consumeable_buffer = 0
                                return true
                            end)
                        }))
                        return {
                            message = localize('k_plus_spectral'),
                            colour = G.C.SECONDARY_SET.Spectral,
                            remove = true
                        }
                    end
                    return {
                        remove = true
                    }
                end
                return {
                    message = localize('k_nope_ex'),
                    colour = G.C.RED,
                    message_card = played
                }
            end
        end
    end
})