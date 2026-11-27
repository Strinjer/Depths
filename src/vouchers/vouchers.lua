-- Snowball

SMODS.Voucher {
    key = 'snowball',
    atlas = 'snowball',
    pos = { x = 0, y = 0 },
    config = { extra = { shop_size = 1 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.shop_size } }
    end,
    redeem = function(self, card)
        local amount = card.ability.extra.shop_size
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.starting_params.vouchers_in_shop = G.GAME.starting_params.vouchers_in_shop + amount
                return true
            end,
        }))
    end,
    unredeem = function(self, card)
        local amount = card.ability.extra.shop_size
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.starting_params.vouchers_in_shop = G.GAME.starting_params.vouchers_in_shop - amount
                return true
            end,
        }))
    end,
}

-- Butterfly Effect

SMODS.Voucher {
    key = 'butterfly_effect',
    atlas = 'TEST_VOUCHER',
    pos = { x = 0, y = 0 },
    config = { extra = { shop_size = 1 } },
    requires = {'v_strnjr_snowball'},
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.shop_size } }
    end,
    redeem = function(self, card)
        local amount = card.ability.extra.shop_size
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.starting_params.vouchers_in_shop = G.GAME.starting_params.vouchers_in_shop + amount
                return true
            end,
        }))
    end,
    unredeem = function(self, card)
        local amount = card.ability.extra.shop_size
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.starting_params.vouchers_in_shop = G.GAME.starting_params.vouchers_in_shop - amount
                return true
            end,
        }))
    end,
}

-- Showstopper

SMODS.Voucher {
    key = 'showstopper',
    atlas = 'showstopper',
    pos = { x = 0, y = 0},
}

local smods_showman_ref = SMODS.showman

function SMODS.showman(card_key, ...)
    local used_vouchers = G.GAME and G.GAME.used_vouchers
    if used_vouchers and used_vouchers.v_strnjr_showstopper then
        return true
    end

    if next(SMODS.find_card('j_vremade_ring_master')) then
        return true
    end

    return smods_showman_ref(card_key, ...)
end

-- Cinema

SMODS.Voucher {
    key = 'cinema',
    atlas = 'cinema',
    pos = { x = 0, y = 0},
    requires = {'v_strnjr_showstopper'},
}

local old_get_current_pool = get_current_pool

function get_current_pool(type, rarity, legendary, append, override)
    local pool, pool_key =
        old_get_current_pool(type, rarity, legendary, append, override)

    if type ~= "Voucher" or not G.GAME.used_vouchers then
        return pool, pool_key
    end

    if not G.GAME.used_vouchers["v_strnjr_cinema"] then
        return pool, pool_key
    end
    
    for key, center in pairs(G.P_CENTERS) do
        if center.set == "Voucher"
            and G.GAME.used_vouchers[key]
            and not pool[key]
        then
            pool[#pool + 1] = key
        end
    end

    return pool, pool_key
end

-- CINEMA: ALLOWING FOR REPEAT PURCHASES

-- Seed Money

SMODS.Voucher:take_ownership('seed_money',
    {
    key = 'seed_money',
    pos = { x = 1, y = 2 },
    config = { extra = { cap = 5 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.cap } }
    end,
    redeem = function(self, card)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.interest_cap = G.GAME.interest_cap + card.ability.extra.cap * 5
                return true
            end
        }))
    end
    },
    true
)

-- Money Tree

SMODS.Voucher:take_ownership('money_tree',
    {
    key = 'money_tree',
    pos = { x = 1, y = 3 },
    config = { extra = { cap = 10 } },
    unlocked = false,
    requires = { 'v_vremade_seed_money' },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.cap } }
    end,
    redeem = function(self, card)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.interest_cap = G.GAME.interest_cap + card.ability.extra.cap * 5
                return true
            end
        }))
    end,
    locked_loc_vars = function(self, info_queue, card)
        return { vars = { 10, G.PROFILES[G.SETTINGS.profile].career_stats.c_round_interest_cap_streak } }
    end,
    check_for_unlock = function(self, args)
        return args.type == 'interest_streak' and
            G.PROFILES[G.SETTINGS.profile].career_stats.c_round_interest_cap_streak >= 10
    end
    },
    true
)

-- Clearance Sale

SMODS.Voucher:take_ownership('clearance_sale',
    {
    key = 'clearance_sale',
    pos = { x = 3, y = 0 },
    config = { extra = { percent = 25 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.percent } }
    end,
    redeem = function(self, card)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.discount_percent = 100 - (100 - G.GAME.discount_percent) * (100 - card.ability.extra.percent) / 100
                for _, v in pairs(G.I.CARD) do
                    if v.set_cost then v:set_cost() end
                end
                return true
            end
        }))
    end
    },
    true
)

-- Liquidation

SMODS.Voucher:take_ownership('liquidation',
    {
    key = 'liquidation',
    pos = { x = 3, y = 1 },
    config = { extra = { percent = 25 } },
    unlocked = false,
    requires = { 'v_vremade_clearance_sale' },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.percent } }
    end,
    redeem = function(self, card)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.discount_percent = 100 - (100 - G.GAME.discount_percent) * (100 - card.ability.extra.percent) / 100
                for _, v in pairs(G.I.CARD) do
                    if v.set_cost then v:set_cost() end
                end
                return true
            end
        }))
    end,
    locked_loc_vars = function(self, info_queue, card)
        return { vars = { 10 } }
    end,
    check_for_unlock = function(self, args)
        if args.type == 'run_redeem' then
            local vouchers_redeemed = 0
            for _, _ in pairs(G.GAME.used_vouchers) do
                vouchers_redeemed = vouchers_redeemed + 1
            end
            return vouchers_redeemed >= 10
        end
        return false
    end
    },
    true
)