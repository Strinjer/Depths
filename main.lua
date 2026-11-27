SMODS.Atlas {
    key = 'stickers',
    path = 'Stickers.png',
    px = 20,
    py = 20
}

SMODS.Atlas {
    key = 'seals',
    path = 'InfinitySeal.png',
    px = 28,
    py = 28
}

SMODS.Atlas {
    key = 'TEST_JOKER',
    path = 'TEST_JOKER.png',
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = 'TEST_VOUCHER',
    path = 'TEST_VOUCHER.png',
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = 'cake',
    path = 'Cake.png',
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = 'showstopper',
    path = 'Showstopper.png',
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = 'snowball',
    path = 'Snowball.png',
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = 'cinema',
    path = 'Cinema.png',
    px = 71,
    py = 95
}

local jokers_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/jokers")
for _, file in ipairs(jokers_src) do
    assert(SMODS.load_file("src/jokers/" .. file))()
end

local vouchers_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/vouchers")
for _, file in ipairs(vouchers_src) do
    assert(SMODS.load_file("src/vouchers/" .. file))()
end

local spectrals_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/spectrals")
for _, file in ipairs(spectrals_src) do
    assert(SMODS.load_file("src/spectrals/" .. file))()
end

local seals_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/seals")
for _, file in ipairs(seals_src) do
    assert(SMODS.load_file("src/seals/" .. file))()
end

local tarots_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/tarots")
for _, file in ipairs(tarots_src) do
    assert(SMODS.load_file("src/tarots/" .. file))()
end

SMODS.current_mod.optional_features = function()
    return {
        retrigger_joker = true,
        post_trigger = true,
    }
end