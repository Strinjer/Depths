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
    atlas = 'jokers',
    blueprint_compat = true,
    rarity = "strnjr_outlandish",
    cost = 6,
    pos = { x = 0, y = 0 },
    config = { extra = { Xmult_loss = 1, Xmult = 10 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.Xmult, card.ability.extra.Xmult_loss } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card:get_id() == 14 then
            if card.seal ~= 'strnjr_infinity_sticker' and not SMODS.is_eternal(card) and card.ability.extra.Xmult - card.ability.extra.Xmult_loss <= 1 then
                SMODS.destroy_cards(card, nil, nil, true)
                return {
                    message = localize('k_eaten_ex'),
                    colour = G.C.FILTER,
                    message_card = card
                }
            else
                card.ability.extra.Xmult = card.ability.extra.Xmult - card.ability.extra.Xmult_loss
                card.ability.extra.Xmult_loss = card.ability.extra.Xmult_loss * 2
                return {
                    message = localize { type = 'variable', key = 'a_xmult_minus', vars = { card.ability.extra.Xmult_loss } },
                    colour = G.C.RED,
                    delay = 0.2,
                    message_card = card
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
    key = "disciple",
    atlas = 'jokers',
    blueprint_compat = true,
    rarity = "strnjr_outlandish",
    cost = 5,
    pos = { x = 1, y = 0 },
    config = { extra = { odds = 10, mult_gain = 1, mult = 0 } },
    loc_vars = function(self, info_queue, card)
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'strnjr_disciple')
        return { vars = { card.ability.extra.mult, numerator, denominator, card.ability.extra.mult_gain } }
    end,
    calculate = function(self, card, context)
        if context.using_consumeable and not context.blueprint then
            card.ability.extra.mult = card.ability.extra.mult + card.ability.extra.mult_gain
            if SMODS.pseudorandom_probability(card, 'strnjr_disciple', 1, card.ability.extra.odds) then
                if card.seal ~= 'strnjr_infinity_sticker' and not SMODS.is_eternal(card) and not (context.consumeable.config.center.key == "c_strnjr_constance" and G.jokers.highlighted[1] == card) then
                    SMODS.destroy_cards(card, nil, nil, true)
                    G.GAME.pool_flags.strnjr_disciple_extinct = true
                    return {
                        message = localize('strnjr_sacrificed')
                    }
                end
                return {
                    message = localize('k_nope_ex')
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
        return not G.GAME.pool_flags.strnjr_disciple_extinct
    end
}

-- Deity

local function get_disciple_total_mult()
    local total = 0

    for _, disciple in ipairs(SMODS.find_card("j_strnjr_disciple")) do
        total = total + (disciple.ability.extra.mult or 0)
    end

    return total
end

SMODS.Joker {
    key = "deity",
    atlas = 'deity',
    blueprint_compat = true,
    eternal_compat = true,
    rarity = "strnjr_outlandish",
    cost = 4,
    pos = { x = 0, y = 0 },
    config = { extra = { Xmult = 3, exponent = 0 } },
    loc_vars = function(self, info_queue, card)
        local exponent = get_disciple_total_mult()
        card.ability.extra.exponent = exponent
        return { vars = { card.ability.extra.Xmult, exponent } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            local exponent = get_disciple_total_mult()
            return {
                xmult = card.ability.extra.Xmult * 10 ^ exponent
            }
        end
    end,
    in_pool = function(self, args)
        return G.GAME.pool_flags.strnjr_disciple_extinct
    end
}

-- Crystal Joker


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
    end
    },
    true
)

SMODS.Joker:take_ownership('gros_michel',
    {
    eternal_compat = true,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            if SMODS.pseudorandom_probability(card, 'vremade_gros_michel', 1, card.ability.extra.odds) then
                if card.seal ~= 'strnjr_infinity_sticker' and not SMODS.is_eternal(card) then
                    SMODS.destroy_cards(card, nil, nil, true)
                    G.GAME.pool_flags.gros_michel_extinct = true
                    return {
                        message = localize('k_extinct_ex')
                    }
                end
                return {
                    message = localize('k_nope_ex')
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
    end
    },
    true
)

SMODS.Joker:take_ownership('cavendish',
    {
    eternal_compat = true,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            if SMODS.pseudorandom_probability(card, 'vremade_cavendish', 1, card.ability.extra.odds) then
                if card.seal ~= 'strnjr_infinity_sticker' and not SMODS.is_eternal(card) then
                    SMODS.destroy_cards(card, nil, nil, true)
                    return {
                        message = localize('k_extinct_ex')
                    }
                end
                return {
                    message = localize('k_nope_ex')
                }
            else
                return {
                    message = localize('k_safe_ex')
                }
            end
        end
        if context.joker_main then
            return {
                xmult = card.ability.extra.Xmult
            }
        end
    end
    },
    true
)

SMODS.Joker:take_ownership('turtle_bean',
    {
    eternal_compat = true,
    config = { extra = { h_size = 5, h_mod = 1 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.h_size, card.ability.extra.h_mod } }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            if card.seal ~= 'strnjr_infinity_sticker' and not SMODS.is_eternal(card) and card.ability.extra.h_size - card.ability.extra.h_mod <= 0 then
                SMODS.destroy_cards(card, nil, nil, true)
                return {
                    message = localize('k_eaten_ex'),
                    colour = G.C.FILTER
                }
            else
                card.ability.extra.h_size = card.ability.extra.h_size - card.ability.extra.h_mod
                G.hand:change_size(-card.ability.extra.h_mod)
                return {
                    message = localize { type = 'variable', key = 'a_handsize_minus', vars = { card.ability.extra.h_mod } },
                    colour = G.C.FILTER
                }
            end
        end
    end
    },
    true
)

SMODS.Joker:take_ownership('selzer',
    {
    eternal_compat = true,
    config = { extra = { h_size = 5, h_mod = 1 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.h_size, card.ability.extra.h_mod } }
    end,
    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play then
            return {
                repetitions = 1
            }
        end
        if context.after and not context.blueprint then
            if card.seal ~= 'strnjr_infinity_sticker' and not SMODS.is_eternal(card) and card.ability.extra.hands_left - 1 <= 0 then
                SMODS.destroy_cards(card, nil, nil, true)
                return {
                    message = localize('k_drank_ex'),
                    colour = G.C.FILTER
                }
            else
                card.ability.extra.hands_left = card.ability.extra.hands_left - 1
                return {
                    message = card.ability.extra.hands_left .. '',
                    colour = G.C.FILTER
                }
            end
        end
    end
    },
    true
)

SMODS.Joker:take_ownership('ice_cream',
    {
    eternal_compat = true,
    calculate = function(self, card, context)
        if context.after and not context.blueprint then
            if card.seal ~= 'strnjr_infinity_sticker' and not SMODS.is_eternal(card) and card.ability.extra.chips - card.ability.extra.chip_mod <= 0 then
                SMODS.destroy_cards(card, nil, nil, true)
                return {
                    message = localize('k_melted_ex'),
                    colour = G.C.CHIPS
                }
            else
                card.ability.extra.chips = card.ability.extra.chips - card.ability.extra.chip_mod
                return {
                    message = localize { type = 'variable', key = 'a_chips_minus', vars = { card.ability.extra.chip_mod } },
                    colour = G.C.CHIPS
                }
            end
        end
        if context.joker_main then
            return {
                chips = card.ability.extra.chips
            }
        end
    end
    },
    true
)

SMODS.Joker:take_ownership('popcorn',
    {
    eternal_compat = true,
    config = { extra = { mult_loss = 4, mult = 20 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult, card.ability.extra.mult_loss } }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            if card.seal ~= 'strnjr_infinity_sticker' and not SMODS.is_eternal(card) and card.ability.extra.mult - card.ability.extra.mult_loss <= 0 then
                SMODS.destroy_cards(card, nil, nil, true)
                return {
                    message = localize('k_eaten_ex'),
                    colour = G.C.RED
                }
            else
                card.ability.extra.mult = card.ability.extra.mult - card.ability.extra.mult_loss
                return {
                    message = localize { type = 'variable', key = 'a_mult_minus', vars = { card.ability.extra.mult_loss } },
                    colour = G.C.MULT
                }
            end
        end
        if context.joker_main then
            return {
                mult = card.ability.extra.mult
            }
        end
    end
    },
    true
)

SMODS.Joker:take_ownership('ramen',
    {
    eternal_compat = true,
    config = { extra = { Xmult_loss = 0.01, Xmult = 2 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.Xmult, card.ability.extra.Xmult_loss } }
    end,
    calculate = function(self, card, context)
        if context.discard and not context.blueprint then
            if card.seal ~= 'strnjr_infinity_sticker' and not SMODS.is_eternal(card) and card.ability.extra.Xmult - card.ability.extra.Xmult_loss <= 1 then
                SMODS.destroy_cards(card, nil, nil, true)
                return {
                    message = localize('k_eaten_ex'),
                    colour = G.C.FILTER
                }
            else
                card.ability.extra.Xmult = card.ability.extra.Xmult - card.ability.extra.Xmult_loss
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
    },
    true
)

SMODS.Joker:take_ownership('mr_bones',
    {
    eternal_compat = true,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over and context.main_eval then
            if G.GAME.chips / G.GAME.blind.chips >= 0.25 then -- See note about Talisman compatibility on the wiki
                G.E_MANAGER:add_event(Event({
                    func = function()
                        G.hand_text_area.blind_chips:juice_up()
                        G.hand_text_area.game_chips:juice_up()
                        play_sound('tarot1')
                        if card.seal ~= 'strnjr_infinity_sticker' and not SMODS.is_eternal(card) then
                            SMODS.destroy_cards(card, nil, true)
                        end
                        return true
                    end
                }))
                return {
                    message = localize('k_saved_ex'),
                    saved = 'ph_mr_bones',
                    colour = G.C.RED
                }
            end
        end
    end
    },
    true
)

SMODS.Joker:take_ownership('invisible',
    {
    eternal_compat = true
    },
    true
)

SMODS.Joker:take_ownership('luchador',
    {
    eternal_compat = true
    },
    true
)

SMODS.Joker:take_ownership('diet_cola',
    {
    eternal_compat = true
    },
    true
)