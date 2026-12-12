local old_calculate_seal = Card.calculate_seal

function Card:calculate_seal(context)
    if self.area == G.jokers
        and self.seal == 'strnjr_red'
        and context.retrigger_joker_check
        and context.other_card == self
        and not (context.other_context and context.other_context.retrigger_joker)
    then
        return { repetitions = 1, card = self }
    end

    return old_calculate_seal(self, context)
end

-- Infinity Seal
SMODS.Seal {
    key = 'infinity',
    atlas = 'seals',
    pos = { x = 0, y = 0 },
    loc_txt = {
        label = 'Infinity Seal',
    },
    badge_colour = HEX('C75985'),
    text_colour = G.C.WHITE,
    calculate = function(self, card, context)
        if context.check_eternal and context.other_card == card and card.seal == 'strnjr_infinity' then
        return { no_destroy = { override_compat = true } }
        end
    end,
    draw = function(self, card, layer)
        if layer ~= 'card' and layer ~= 'both' then return end

        local sprite = G.shared_seals[card.seal]
        if not sprite then return end

        sprite.role.draw_major = card
        sprite.T.x = card.T.x - card.T.w * 0.40
        sprite.T.y = card.T.y - card.T.h * 0.34

        sprite:draw_shader(
            'dissolve',
            nil,
            nil,
            nil,
            card.children.center
        )
    end
}

-- Red 'sticker' seal
SMODS.Seal {
    key = 'red',
    atlas = 'stickers',
    pos = { x = 0, y = 0 },
    loc_txt = {
        label = 'Red Seal',
    },
    badge_colour = G.C.RED,
    calculate = function(self, card, context)
        if context.retrigger_joker_check
            and card.area == G.jokers
            and context.other_card == card
            and not (context.other_context and context.other_context.retrigger_joker)
        then
            return {
                repetitions = card.ability.seal.extra.retriggers,
            }
        end
    end,
    in_pool = function(self, args)
        return false
    end
}

-- Blue 'sticker' seal
SMODS.Seal {
    key = 'blue',
    atlas = 'stickers',
    pos = { x = 1, y = 0 },
    loc_txt = {
        label = 'Blue Seal',
    },
    badge_colour = G.C.BLUE,
    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval and card.area == G.jokers and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            G.E_MANAGER:add_event(Event({
                trigger = 'before',
                delay = 0.0,
                func = function()
                    if G.GAME.last_hand_played then
                        local _planet = nil
                        for _, planet_center in pairs(G.P_CENTER_POOLS.Planet) do
                            if planet_center.config.hand_type == G.GAME.last_hand_played then
                                _planet = planet_center.key
                            end
                        end
                        if _planet then
                            SMODS.add_card({ key = _planet })
                        end
                        G.GAME.consumeable_buffer = 0
                    end
                    return true
                end
            }))
            return { message = localize('k_plus_planet'), colour = G.C.SECONDARY_SET.Planet }
        end
    end,
    in_pool = function(self, args)
        return false
    end
}

-- Gold 'sticker' seal
SMODS.Seal {
    key = 'gold',
    atlas = 'stickers',
    pos = { x = 3, y = 0 },
    config = { extra = { money = 3 } },
    loc_txt = {
        label = 'Gold Seal',
    },
    badge_colour = G.C.GOLD,
    calculate = function(self, card, context)
        if context.post_trigger
            and context.other_card == card
            and card.area == G.jokers
        then
            return {
                dollars = card.ability.seal.extra.money,
                message_card = card
            }
        end
    end,
    loc_vars = function(self, info_queue, card)
        return { vars = { self.config.extra.money } }
    end,
    draw = function(self, card, layer)
        if (layer == 'card' or layer == 'both') and card.sprite_facing == 'front' then
            G.shared_seals[card.seal].role.draw_major = card
            G.shared_seals[card.seal]:draw_shader('dissolve', nil, nil, nil, card.children.center)
            G.shared_seals[card.seal]:draw_shader('voucher', nil, card.ARGS.send_to_shader, nil, card.children.center)
        end
    end,
    in_pool = function(self, args)
        return false
    end
}

-- Purple 'sticker' seal
SMODS.Seal {
    key = 'purple',
    atlas = 'stickers',
    pos = { x = 2, y = 0 },
    loc_txt = {
        label = 'Purple Seal',
    },
    badge_colour = G.C.PURPLE,
    calculate = function(self, card, context)
        if context.selling_self and card.area == G.jokers and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            G.E_MANAGER:add_event(Event({
                trigger = 'before',
                delay = 0.0,
                func = function()
                    SMODS.add_card({ set = 'Tarot' })
                    G.GAME.consumeable_buffer = 0
                    return true
                end
            }))
            return { message = localize('k_plus_tarot'), colour = G.C.PURPLE }
        end
    end,
    in_pool = function(self, args)
        return false
    end
}

-- Infinity 'sticker' seal
SMODS.Seal {
    key = 'infinity_sticker',
    atlas = 'stickers',
    pos = { x = 4, y = 0 },
    loc_txt = {
        label = 'Infinity Seal',
    },
    badge_colour = HEX('C75985'),
    calculate = function(self, card, context)
        if context.check_eternal and card.area == G.jokers and context.other_card == card then
            return { no_destroy = true }
        end
    end,
    in_pool = function(self, args)
        return false
    end
}