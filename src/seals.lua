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

local SYNCH_SEALS = {
    strnjr_synch = true,
    strnjr_synch_sticker = true,
}

local function is_synch_card(card)
    return card
        and SYNCH_SEALS[card.seal]
        and not card.debuff
        and not card.getting_sliced
end

local function collect_synch_peers(source)
    local targets = {}
    local seen = {}

    local areas = { G.play, G.hand, G.jokers }

    for _, area in ipairs(areas) do
        if area and area.cards then
            for _, target in ipairs(area.cards) do
                if target ~= source
                    and not seen[target]
                    and is_synch_card(target)
                then
                    seen[target] = true
                    targets[#targets + 1] = target
                end
            end
        end
    end

    return targets
end

local function make_synch_context(context, source)
    local peer_context = SMODS.shallow_copy(context)

    peer_context.strnjr_synch_propagated = true
    peer_context.strnjr_synch_source = source

    peer_context.other_card = nil
    peer_context.other_joker = nil
    peer_context.retrigger_joker = nil
    peer_context.retrigger_joker_check = nil
    peer_context.repetition_only = nil
    peer_context.card_effects = nil

    return peer_context
end

local synch_signal

local score_card_ref = SMODS.score_card

function SMODS.score_card(card, context)
    local should_signal =
        context
        and not context.strnjr_synch_propagated
        and ((card.area == G.play and context.cardarea == G.play)
        or (card.area == G.hand and context.cardarea == G.hand))
        and is_synch_card(card)
    local signal_context = should_signal
        and SMODS.shallow_copy(context)
        or nil

    score_card_ref(card, context)

    if should_signal then
        synch_signal(card, signal_context)
    end
end

local function trigger_synch_joker(target, source, context)
    if not is_synch_card(target) or target.area ~= G.jokers then return end

    local peer_context = make_synch_context(context, source)

    peer_context.cardarea = G.jokers
    peer_context.joker_main = true
    peer_context.individual = nil
    peer_context.main_scoring = nil
    peer_context.debuffed_main_scoring = nil
    peer_context.other_card = nil

    local eval, post = target:calculate_joker(peer_context)

    if eval then
        eval.card = eval.card or target
        SMODS.trigger_effects({{jokers = eval}}, target)
    end

    for _, effect in ipairs(post or {}) do
        SMODS.trigger_effects({effect}, target)
    end
end

synch_signal = function(source, context)
    for _, target in ipairs(collect_synch_peers(source)) do
        if target.area == G.play then
            local peer_context = make_synch_context(context, source)
            peer_context.cardarea = G.play
            peer_context.joker_main = nil
            peer_context.main_scoring = true
            peer_context.individual = true
            peer_context.other_card = target
            SMODS.score_card(target, peer_context)
        elseif target.area == G.hand then
            local peer_context = make_synch_context(context, source)
            peer_context.cardarea = G.hand
            peer_context.joker_main = nil
            peer_context.main_scoring = nil
            peer_context.individual = nil
            peer_context.debuffed_main_scoring = nil
            peer_context.debuffed_individual = nil
            peer_context.other_card = nil
            SMODS.score_card(target, peer_context)
        elseif target.area == G.jokers then
            trigger_synch_joker(target, source, context)
        end
    end
end

local pending_synch = {}
local trigger_effects_ref = SMODS.trigger_effects
local unpack_results = table.unpack or unpack

local function pack_results(...)
    return { n = select('#', ...), ... }
end

function SMODS.trigger_effects(effects, card, ...)
    local results = pack_results(trigger_effects_ref(effects, card, ...))

    local pending = card and pending_synch[card]
    if pending then
        pending_synch[card] = nil
        for _, context in ipairs(pending) do
            synch_signal(card, context)
        end
    end

    return unpack_results(results, 1, results.n)
end

local calculate_joker_ref = Card.calculate_joker

function Card:calculate_joker(context)
    local eval, post = calculate_joker_ref(self, context)

    local actually_triggered =
        context
        and (
            context.joker_main
            or (context.individual and (eval ~= nil or (post and #post > 0)))
        )

    if actually_triggered
        and not context.strnjr_synch_propagated
        and not context.retrigger_joker_check
        and is_synch_card(self)
    then
        local pending = pending_synch[self] or {}
        pending_synch[self] = pending
        pending[#pending + 1] = SMODS.shallow_copy(context)
    end

    return eval, post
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

-- Synchronicity Seal
SMODS.Seal {
    key = 'synch',
    atlas = 'seals',
    pos = { x = 1, y = 0 },
    loc_txt = {
        label = 'Synchronicity Seal',
    },
    badge_colour = HEX('7FF9FD'),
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

-- Synchronicity 'sticker' seal
SMODS.Seal {
    key = 'synch_sticker',
    atlas = 'stickers',
    pos = { x = 5, y = 0 },
    loc_txt = {
        label = 'Synchronicity Seal',
    },
    badge_colour = HEX('7FF9FD'),
    calculate = function(self, card, context)

    end,
    in_pool = function(self, args)
        return false
    end
}