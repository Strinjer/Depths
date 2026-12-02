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

local enhancements_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/enhancements")
for _, file in ipairs(enhancements_src) do
    assert(SMODS.load_file("src/enhancements/" .. file))()
end

local rarities_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/rarities")
for _, file in ipairs(rarities_src) do
    assert(SMODS.load_file("src/rarities/" .. file))()
end

SMODS.current_mod.optional_features = function()
    return {
        retrigger_joker = true,
        post_trigger = true,
    }
end