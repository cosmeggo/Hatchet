-- Chevron Deck
SMODS.Back {
    key = 'chevron',
    pos = { x = 0, y = 0 },
    config = { hand_size = -2, discards = 2 },
    unlocked = true,
    discovered = true,
    no_collection = false,
    atlas = 'HatchetDecks',
    loc_vars = function(self, info_queue, back)
        return { vars = { self.config.hand_size, self.config.discards } }
    end,
}

-- Holy Deck
SMODS.Back {
    key = 'holy',
    pos = { x = 1, y = 0 },
    config = { sephirot_rate = 4, consumables = { 'c_hatch_kether' } },
    unlocked = true,
    discovered = true,
    atlas = 'HatchetDecks',

    apply = function(self, back)
        -- Apply the spectral rate
        G.GAME.hatch_sephirot_rate = self.config.sephirot_rate
    end,
    loc_vars = function(self, info_queue, back)
        return { vars = { self.config.sephirot_rate, self.config.consumables[1] } }
    end,
}

-- Harlequin Deck
SMODS.Back {
    key = 'harlequin',
    pos = { x = 2, y = 0 },
    unlocked = true,
    no_collection = false,
    atlas = 'HatchetDecks',

    apply = function(self, back)
        SMODS.change_booster_limit(1)
    end,
}

-- Pilot Deck
SMODS.Back {
    key = 'pilot',
    pos = { x = 3, y = 0 },
    config = { vouchers = { 'v_reroll_surplus', 'v_clearance_sale' } },
    unlocked = true,
    no_collection = false,
    atlas = 'HatchetDecks',

    loc_vars = function(self, info_queue, back)
        return {
            vars = { localize { type = 'name_text', key = self.config.vouchers[1], set = 'Voucher' },
                localize { type = 'name_text', key = self.config.vouchers[2], set = 'Voucher' },
            }
        }
    end
}

-- Argyle Deck
SMODS.Back {
    key = 'argyle',
    pos = { x = 4, y = 0 },
    unlocked = true,
    no_collection = false,
    atlas = 'HatchetDecks',
    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.modifiers.booster_size_mod = (G.GAME.modifiers.booster_size_mod or 0) + 1
                return true
            end
        }))
    end,
}

-- Damask Deck
SMODS.Back {
    key = 'damask',
    pos = { x = 5, y = 0 },
    config = { tags = { 'tag_orbital' } },
    unlocked = true,
    no_collection = false,
    atlas = 'HatchetDecks',

    apply = function(self, back)
        delay(0.4)
        G.E_MANAGER:add_event(Event({
            func = function()
                add_tag({ key = 'tag_orbital' })
                play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
                play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
                return true
            end

        }))
    end,
    loc_vars = function(self, info_queue, back)
        return { vars = { localize { type = 'name_text', key = 'tag_orbital', set = 'Tag' } } }
    end
}

-- Sinful Deck
SMODS.Back {
    key = 'sinful',
    pos = { x = 6, y = 0 },
    config = { qlippoth_rate = 4, consumables = { 'c_hatch_thaumiel' } },
    unlocked = true,
    discovered = true,
    atlas = 'HatchetDecks',

    apply = function(self, back)
        -- Apply the "spectral" rate
        G.GAME.hatch_qlippoth_rate = self.config.qlippoth_rate
    end,
    loc_vars = function(self, info_queue, back)
        return { vars = { self.config.qlippoth_rate, self.config.consumables[1] } }
    end,
}

-- Plaid Deck
SMODS.Back {
    key = 'plaid',
    pos = { x = 7, y = 0 },
    unlocked = true,
    no_collection = false,
    atlas = 'HatchetDecks',

    apply = function(self, back)
        SMODS.change_voucher_limit(1)
    end
}
