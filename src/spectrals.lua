-- Use criteria for seal-applying spectrals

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

local infinite = {
    strnjr_infinity = true,
    strnjr_infinity_sticker = true
}

local function can_apply_seal_to_selected_target()
    local target = get_selected_target()
    return target ~= nil and not infinite[target.seal]
end


-- Constance
SMODS.Consumable {
    key = 'constance',
    set = 'Spectral',
    atlas = 'spectrals',
    pos = { x = 0, y = 0 },
    config = { extra = { seal = 'strnjr_infinity', sticker = "strnjr_infinity_sticker" }, max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        local regular_seal = G.P_SEALS[card.ability.extra.seal]
        local sticker_seal = G.P_SEALS[card.ability.extra.sticker]
        if regular_seal then
            info_queue[#info_queue + 1] = regular_seal
        end
        if sticker_seal then
            info_queue[#info_queue + 1] = sticker_seal
        end 
        return { vars = { card.ability.max_highlighted } }
    end,
    can_use = function(self, card)
        return can_apply_seal_to_selected_target()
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
}

-- Use criteria for Whetstone
local function can_remove_edition()
    local target = get_selected_target()
    return target ~= nil and target.edition ~= nil
end

-- Whetstone
SMODS.Consumable {
    key = 'whetstone',
    set = 'Spectral',
    atlas = 'spectrals',
    pos = { x = 1, y = 0 },
    can_use = function(self, card)
        return can_remove_edition()
    end,
    use = function(self, card, area, copier)
        local target = get_selected_target()
        if not target then return end
        target:set_edition(nil, true)
    end
}

-- Entangled
SMODS.Consumable {
    key = 'entanglement',
    set = 'Spectral',
    atlas = 'spectrals',
    pos = { x = 2, y = 0 },
    config = { extra = { seal = 'strnjr_synch', sticker = "strnjr_synch_sticker" }, max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        local regular_seal = G.P_SEALS[card.ability.extra.seal]
        if regular_seal then
            info_queue[#info_queue + 1] = regular_seal
        end
        if sticker_seal then
            info_queue[#info_queue + 1] = sticker_seal
        end 
        return { vars = { card.ability.max_highlighted } }
    end,
    can_use = function(self, card)
        return can_apply_seal_to_selected_target()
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
}

SMODS.Consumable:take_ownership('deja_vu',
    {
    key = 'deja_vu',
    set = 'Spectral',
    pos = { x = 1, y = 5 },
    config = { extra = { seal = 'Red', sticker = "strnjr_red" }, max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        local regular_seal = G.P_SEALS[card.ability.extra.seal]
        local sticker_seal = G.P_SEALS[card.ability.extra.sticker]
        if regular_seal then
            info_queue[#info_queue + 1] = regular_seal
        end
        if sticker_seal then
            info_queue[#info_queue + 1] = sticker_seal
        end
        return { vars = { card.ability.max_highlighted } }
    end,
    can_use = function(self, card)
        return can_apply_seal_to_selected_target()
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
    config = { extra = { seal = 'Gold', sticker = 'strnjr_gold' }, max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        local regular_seal = G.P_SEALS[card.ability.extra.seal]
        local sticker_seal = G.P_SEALS[card.ability.extra.sticker]
        if regular_seal then
            info_queue[#info_queue + 1] = regular_seal
        end
        if sticker_seal then
            info_queue[#info_queue + 1] = sticker_seal
        end
        return { vars = { card.ability.max_highlighted } }
    end,
    can_use = function(self, card)
        return can_apply_seal_to_selected_target()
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

SMODS.Consumable:take_ownership('trance',
    {
    key = 'trance',
    set = 'Spectral',
    pos = { x = 3, y = 5 },
    config = { extra = { seal = 'Blue', sticker = 'strnjr_blue' }, max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        local regular_seal = G.P_SEALS[card.ability.extra.seal]
        local sticker_seal = G.P_SEALS[card.ability.extra.sticker]
        if regular_seal then
            info_queue[#info_queue + 1] = regular_seal
        end
        if sticker_seal then
            info_queue[#info_queue + 1] = sticker_seal
        end
        return { vars = { card.ability.max_highlighted } }
    end,
    can_use = function(self, card)
        return can_apply_seal_to_selected_target()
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

SMODS.Consumable:take_ownership('medium',
    {
    key = 'medium',
    set = 'Spectral',
    pos = { x = 4, y = 5 },
    config = { max_highlighted = 1, extra = { seal = 'Purple', sticker = 'strnjr_purple' } },
    loc_vars = function(self, info_queue, card)
        local regular_seal = G.P_SEALS[card.ability.extra.seal]
        local sticker_seal = G.P_SEALS[card.ability.extra.sticker]
        if regular_seal then
            info_queue[#info_queue + 1] = regular_seal
        end
        if sticker_seal then
            info_queue[#info_queue + 1] = sticker_seal
        end
        return { vars = { card.ability.max_highlighted } }
    end,
    can_use = function(self, card)
        return can_apply_seal_to_selected_target()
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

SMODS.Consumable:take_ownership('immolate', 
    {
    use = function(self, card, area, copier)
        local eligible = {}

        for _, target in ipairs(G.hand.cards) do
            if not SMODS.is_eternal(target, card) then
                eligible[#eligible + 1] = target
            end
        end

        local destroyed = {}
        for _ = 1, math.min(5, #eligible) do
            local index = pseudorandom('strnjr_immolate', 1, #eligible)
            destroyed[#destroyed + 1] = table.remove(eligible, index)
        end

        SMODS.destroy_cards(destroyed)
        ease_dollars(20)
    end
    },
    true
)