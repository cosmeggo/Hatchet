HATCH = SMODS.current_mod

--ATLASES
SMODS.Atlas({
    key = "modicon",
    path = "ModIcon.png",
    px = 34,
    py = 34,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "balatro",
    path = "balatro.png",
    px = 333,
    py = 216,
    prefix_config = { key = false },
    atlas_table = "ASSET_ATLAS"
})


SMODS.Atlas({
    key = "HatchetJokers",
    path = "HatchetJokers.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "HatchetConsumables",
    path = "HatchetConsumables.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "HatchetBoosters",
    path = "HatchetBoosters.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "HatchetEnhancements",
    path = "HatchetEnhancements.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "HatchetDecks",
    path = "HatchetDecks.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "HatchetStickers",
    path = "HatchetStickers.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "HatchetStakes",
    path = "HatchetStakes.png",
    px = 29,
    py = 29,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "HatchetBlinds",
    path = "HatchetBlinds.png",
    px = 34,
    py = 34,
    frames = 21,
    atlas_table = "ANIMATION_ATLAS"
})

SMODS.Atlas({ -- Crossmod Content
    key = "HatchetCrossJokers",
    path = "HatchetCrossJokers.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({ -- Crossmod Content
    key = "HatchetCrossConsumables",
    path = "HatchetCrossConsumables.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})


SMODS.Atlas({ -- Crossmod Content
    key = "HatchetCrossSleeves",
    path = "HatchetCrossSleeves.png",
    px = 73,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})


--loading src files
assert(SMODS.load_file("src/backs.lua"))()
assert(SMODS.load_file("src/blinds.lua"))()
assert(SMODS.load_file("src/boosters.lua"))()
assert(SMODS.load_file("src/challenges.lua"))()
assert(SMODS.load_file("src/crossmod.lua"))() -- crossmod content
assert(SMODS.load_file("src/divine.lua"))()
assert(SMODS.load_file("src/editions.lua"))()
assert(SMODS.load_file("src/enhancements.lua"))()
assert(SMODS.load_file("src/jokers.lua"))()
assert(SMODS.load_file("src/rarities.lua"))()
assert(SMODS.load_file("src/sephirot.lua"))()
assert(SMODS.load_file("src/sounds.lua"))()
assert(SMODS.load_file("src/stakes.lua"))()
assert(SMODS.load_file("src/stickers.lua"))()
assert(SMODS.load_file("src/ui.lua"))()

-- Optional load
if HATCH.config.evolutions == true then
    assert(SMODS.load_file("src/evojokers.lua"))()
    assert(SMODS.load_file("src/numinous.lua"))()
end

-- Consumable Definitions
SMODS.ConsumableType {
    key = 'hatch_sephirot',
    default = 'c_hatch_kether',
    primary_colour = HEX('0ebab2'),
    secondary_colour = HEX('0ebab2'),
    collection_rows = { 5, 5 },
    shop_rate = 0,
    loc_txt = {
        name = "Sephirot",
        collection = "Sephirot Cards",
    }
}

SMODS.ConsumableType {
    key = 'hatch_divine',
    default = 'c_hatch_daat',
    primary_colour = HEX('484cdb'),
    secondary_colour = HEX('484cdb'),
    collection_rows = { 5, 5 },
    shop_rate = 0,
    no_collection = not HATCH.config.evolutions, -- credit to All in Jest
    loc_txt = {
        name = "Divine",
        collection = "Divine Cards",
    },
    select_card = function(self, card, pack)
        return "consumeables"
    end
}

--- Main Menu Colours (Credit to Cryptid and JoyousSpring)
local game_main_menu_ref = Game.main_menu
function Game:main_menu(change_context)
    local ret = game_main_menu_ref(self, change_context)

    local colours = { c1 = HEX("4d5670"), c2 = HEX("fd5f55") }
    G.SPLASH_BACK:define_draw_steps({
        {
            shader = "splash",
            send = {
                { name = "time",       ref_table = G.TIMERS, ref_value = "REAL_SHADER" },
                { name = "vort_speed", val = 0.4 },
                { name = "colour_1",   ref_table = colours,  ref_value = "c1" },
                { name = "colour_2",   ref_table = colours,  ref_value = "c2" },
            },
        },
    })
    return ret
end

-- SMODS Optional Features
SMODS.current_mod.optional_features = {
    retrigger_joker = true,
    post_trigger = true,
    quantum_enhancements = true,
    cardareas = {
        discard = true,
        deck = true
    }
}

-- Credit to NopeTooFast
SMODS.current_mod.menu_cards = function()
    return {
        { key = 'j_hatch_hatchet' },
        remove_original = true
    }
end

-- Evolved Jokers pool
SMODS.ObjectType({
    key = "hatch_evojokers", -- The prefix is not added automatically so it's recommended to add it yourself
    default = "j_hatch_divine_mime",
    cards = {
        j_hatch_divine_hatchet = true,
        j_hatch_divine_loveletter = true,
        j_hatch_divine_wildside = true,
        j_hatch_divine_fourleaf = true,
        j_hatch_divine_ball = true,
        j_hatch_divine_trousers = true,
        j_hatch_divine_banner = true,
        j_hatch_divine_mime = true,
        j_hatch_divine_fist = true,
        j_hatch_divine_space = true,
        j_hatch_divine_musketeer = true,
        j_hatch_divine_guard = true,
        j_hatch_divine_ritual = true,
        j_hatch_divine_ballot = true,
        j_hatch_divine_tree = true,
        j_hatch_divine_summit = true,
        j_hatch_divine_8_ball = true,
        j_hatch_divine_scholar = true,
        j_hatch_divine_fibonacci = true,
        j_hatch_divine_hiker = true,
        j_hatch_divine_riffraff = true,
        j_hatch_divine_vagabond = true,
        j_hatch_divine_baseball = true,
        j_hatch_divine_ticket = true,
        j_hatch_divine_stuntman = true,
        j_hatch_divine_smeared = true,
        j_hatch_divine_walkie_talkie = true,
        j_hatch_divine_buckler = true,
        j_hatch_divine_mail = true,
        j_hatch_divine_license = true,
    },
})
