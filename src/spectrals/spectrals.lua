local function get_selected_target()
    local hand_highlighted = G.hand and G.hand.highlighted or {}
    local joker_highlighted = G.jokers and G.jokers.highlighted or {}

    local hand_count = #hand_highlighted
    local joker_count = #joker_highlighted

    if hand_count + joker_count ~= 1 then
        return nil
    end

    if hand_count == 1 then
        return hand_highlighted[1]
    end

    return joker_highlighted[1]
end

SMODS.Consumable:take_ownership('deja_vu',
    {
    key = 'deja_vu',
    set = 'Spectral',
    pos = { x = 1, y = 5 },
    config = { extra = { seal = 'Red', sticker = "strnjr_red" }, max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
        return { vars = { card.ability.max_highlighted } }
    end,
    can_use = function(self, card)
        return get_selected_target() ~= nil
    end,
    use = function(self, card, area, copier)
        local target = get_selected_target()
        if not target then return end

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                if target.area == G.jokers then
                    target:set_seal(card.ability.extra.sticker, nil, true)
                else
                    target:set_seal(card.ability.extra.seal, nil, true)
                end
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                if G.hand then G.hand:unhighlight_all() end
                if G.jokers then G.jokers:unhighlight_all() end
                return true
            end
        }))
    end,
    draw = function(self, card, layer)
        if (layer == 'card' or layer == 'both') and card.sprite_facing == 'front' then
            card.children.center:draw_shader('booster', nil, card.ARGS.send_to_shader)
        end
    end
    },
    true
)

SMODS.Consumable:take_ownership('talisman',
    {
    key = 'talisman',
    set = 'Spectral',
    pos = { x = 3, y = 4 },
    config = { extra = { seal = 'Gold' }, max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
        return { vars = { card.ability.max_highlighted } }
    end,
    can_use = function(self, card)
        return get_selected_target() ~= nil
    end,
    use = function(self, card, area, copier)
        local target = get_selected_target()
        if not target then return end

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                target:set_seal(card.ability.extra.seal, nil, true)
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                if G.hand then G.hand:unhighlight_all() end
                if G.jokers then G.jokers:unhighlight_all() end
                return true
            end
        }))
    end,
    draw = function(self, card, layer)
        if (layer == 'card' or layer == 'both') and card.sprite_facing == 'front' then
            card.children.center:draw_shader('booster', nil, card.ARGS.send_to_shader)
        end
    end
    },
    true
)

SMODS.Consumable:take_ownership('trance',
    {
    key = 'trance',
    set = 'Spectral',
    pos = { x = 3, y = 5 },
    config = { extra = { seal = 'Blue' }, max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
        return { vars = { card.ability.max_highlighted } }
    end,
    can_use = function(self, card)
        return get_selected_target() ~= nil
    end,
    use = function(self, card, area, copier)
        local target = get_selected_target()
        if not target then return end

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                target:set_seal(card.ability.extra.seal, nil, true)
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                if G.hand then G.hand:unhighlight_all() end
                if G.jokers then G.jokers:unhighlight_all() end
                return true
            end
        }))
    end,
    draw = function(self, card, layer)
        if (layer == 'card' or layer == 'both') and card.sprite_facing == 'front' then
            card.children.center:draw_shader('booster', nil, card.ARGS.send_to_shader)
        end
    end
    },
    true
)

SMODS.Consumable:take_ownership('medium',
    {
    key = 'medium',
    set = 'Spectral',
    pos = { x = 4, y = 5 },
    config = { max_highlighted = 1, extra = { seal = 'Purple' } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
        return { vars = { card.ability.max_highlighted } }
    end,
    can_use = function(self, card)
        return get_selected_target() ~= nil
    end,
    use = function(self, card, area, copier)
        local target = get_selected_target()
        if not target then return end

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                target:set_seal(card.ability.extra.seal, nil, true)
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                if G.hand then G.hand:unhighlight_all() end
                if G.jokers then G.jokers:unhighlight_all() end
                return true
            end
        }))
    end,
    draw = function(self, card, layer)
        if (layer == 'card' or layer == 'both') and card.sprite_facing == 'front' then
            card.children.center:draw_shader('booster', nil, card.ARGS.send_to_shader)
        end
    end
    },
    true
)