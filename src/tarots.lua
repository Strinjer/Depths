SMODS.Consumable {
    key = 'lattice',
    set = 'Tarot',
    pos = { x = 8, y = 0 },
    config = { max_highlighted = 1, mod_conv = 'm_strnjr_crystal' },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
    end,
}

-- Adjusted so that Hanged Man cannot be used on cards with an Infinity Seal
SMODS.Consumable:take_ownership('hanged_man', {
    can_use = function(self, card)
        local highlighted = G.hand and G.hand.highlighted or {}

        if #highlighted < 1 or #highlighted > 2 then
            return false
        end

        for _, target in ipairs(highlighted) do
            if target.seal == 'strnjr_infinity' then
                return false
            end
        end

        return true
    end
    },
    true
)

-- Adjusted so that Death cannot convert a card with and Infinity Seal into another card 
SMODS.Consumable:take_ownership('death', {
    can_use = function(self, card)
        local highlighted = G.hand and G.hand.highlighted or {}
        if #highlighted ~= 2 then
            return false
        end

        local first_index, second_index
        for i, hand_card in ipairs(G.hand.cards) do
            if hand_card == highlighted[1] then
                first_index = i
            elseif hand_card == highlighted[2] then
                second_index = i
            end
        end

        if not first_index or not second_index then
            return false
        end

        local left_card = first_index < second_index and highlighted[1] or highlighted[2]
        return left_card.seal ~= 'strnjr_infinity'
    end
    },
    true
)