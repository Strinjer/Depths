SMODS.Atlas {
    key = 'stickers',
    path = 'stickers.png',
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = 'seals',
    path = 'infinity_seal.png',
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = 'TEST_JOKER',
    path = 'TEST_JOKER.png',
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = 'vouchers',
    path = 'vouchers.png',
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = 'jokers',
    path = 'jokers.png',
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = 'enhancements',
    path = 'crystal_take2.png',
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = 'spectrals',
    path = 'spectrals.png',
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = 'deity',
    path = 'deity_take_1.png',
    px = 71,
    py = 95
}

local src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src")
for _, file in ipairs(src) do
    assert(SMODS.load_file("src/" .. file))()
end

SMODS.current_mod.optional_features = function()
    return {
        retrigger_joker = true,
        post_trigger = true,
    }
end

