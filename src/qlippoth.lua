-- Thaumiel
SMODS.Consumable {
    key = 'thaumiel',
    set = 'hatch_qlippoth',
    pos = { x = 0, y = 1 },
    cost = 5,
    atlas = 'HatchetConsumables',

    config = { max_highlighted = 1, extra = { cards = 1 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.cards, card.ability.max_highlighted } }
    end,

    use = function(self, card, area, copier)
        local card_to_copy = pseudorandom_element(G.hand.cards, 'hatch_thaumiel')
        G.E_MANAGER:add_event(Event({
            func = function()
                local _first_dissolve = nil
                local new_cards = {}
                for i = 1, card.ability.extra.cards do
                    local _card = SMODS.copy_card(card_to_copy)
                    _card:start_materialize(nil, _first_dissolve)
                    _first_dissolve = true
                    new_cards[#new_cards + 1] = _card
                end
                SMODS.calculate_context({ playing_card_added = true, cards = new_cards })
                return true
            end
        }))
    end,

    can_use = function(self, card)
        return G.hand and #G.hand.cards > 1
    end,
}

-- Ghogiel
SMODS.Consumable {
    key = 'ghogiel',
    set = 'hatch_qlippoth',
    pos = { x = 1, y = 1 },
    cost = 5,
    atlas = 'HatchetConsumables',
    config = { max_highlighted = 1, extra = { cards = 1 }, mod_conv = 'm_hatch_hindered' },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.extra.cards, card.ability.max_highlighted } }
    end,

    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                local eligible_card = pseudorandom_element(G.hand.cards, 'hatch_ghogiel')
                eligible_card:set_ability(card.ability.mod_conv)
                play_sound('timpani')            -- Sound to alert the conversion
                eligible_card:juice_up(0.3, 0.5) -- Juices up eligible card
                return true
            end
        }))
    end,

    can_use = function(self, card)
        return G.hand and #G.hand.cards > 1
    end,
}

-- Satariel
SMODS.Consumable {
    key = 'satariel',
    set = 'hatch_qlippoth',
    pos = { x = 2, y = 1 },
    cost = 5,
    atlas = 'HatchetConsumables',
    config = { max_highlighted = 1, extra = { cards = 1 }, mod_conv = 'm_hatch_concealed' },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.extra.cards, card.ability.max_highlighted } }
    end,

    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                local eligible_card = pseudorandom_element(G.hand.cards, 'hatch_satariel')
                eligible_card:set_ability(card.ability.mod_conv)
                play_sound('timpani')            -- Sound to alert the conversion
                eligible_card:juice_up(0.3, 0.5) -- Juices up eligible card
                return true
            end
        }))
    end,

    can_use = function(self, card)
        return G.hand and #G.hand.cards > 1
    end,
}

-- Agshekeloh
SMODS.Consumable {
    key = 'agshekeloh',
    set = 'hatch_qlippoth',
    pos = { x = 3, y = 1 },
    cost = 5,
    atlas = 'HatchetConsumables',
    config = { extra = { debuff = 3, dollars = 15 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.debuff, card.ability.extra.dollars } }
    end,
    use = function(self, card, area, copier)
        local debuffed_cards = {}
        local temp_hand = {}

        for _, playing_card in ipairs(G.hand.cards) do temp_hand[#temp_hand + 1] = playing_card end
        table.sort(temp_hand,
            function(a, b)
                return not a.playing_card or not b.playing_card or a.playing_card < b.playing_card
            end
        ) -- Credit to N' and Crazy Dave for help

        for _, playing_card in ipairs(G.hand.cards) do debuffed_cards[#debuffed_cards + 1] = playing_card end
        table.sort(debuffed_cards,
            function(a, b)
                return not a.playing_card or not b.playing_card or a.playing_card < b.playing_card
            end
        )

        pseudoshuffle(temp_hand, 'hatch_agshekeloh')

        for i = 1, card.ability.extra.debuff do debuffed_cards[#debuffed_cards + 1] = temp_hand[i] end

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        for i = 1, 3 do
            SMODS.debuff_card(debuffed_cards[i], true, "hatch_agshekeloh")
        end

        delay(0.5)
        ease_dollars(card.ability.extra.dollars)
        delay(0.3)
    end,
    can_use = function(self, card)
        return G.hand and #G.hand.cards > 1
    end,
}

-- Golohab
SMODS.Consumable {
    key = 'golohab',
    set = 'hatch_qlippoth',
    pos = { x = 4, y = 1 },
    cost = 5,
    atlas = 'HatchetConsumables',
    config = { extra = { debuff = 3 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = 'tag_buffoon', set = 'Tag' }
        return { vars = { localize { type = 'name_text', set = 'Tag', key = 'tag_buffoon' }, card.ability.extra.debuff } }
    end,
    use = function(self, card, area, copier)
        local debuffed_cards = {}
        local temp_hand = {}

        for _, playing_card in ipairs(G.hand.cards) do temp_hand[#temp_hand + 1] = playing_card end
        table.sort(temp_hand,
            function(a, b)
                return not a.playing_card or not b.playing_card or a.playing_card < b.playing_card
            end
        )

        for _, playing_card in ipairs(G.hand.cards) do debuffed_cards[#debuffed_cards + 1] = playing_card end
        table.sort(debuffed_cards,
            function(a, b)
                return not a.playing_card or not b.playing_card or a.playing_card < b.playing_card
            end
        )

        pseudoshuffle(temp_hand, 'hatch_golohab')

        for i = 1, card.ability.extra.debuff do debuffed_cards[#debuffed_cards + 1] = temp_hand[i] end

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        for i = 1, 2 do
            SMODS.debuff_card(debuffed_cards[i], true, "hatch_golohab")
        end

        G.E_MANAGER:add_event(Event({
            func = (function()
                add_tag({ key = 'tag_buffoon' })
                play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
                play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
                return true
            end)
        }))
    end,
    can_use = function(self, card)
        return G.hand and #G.hand.cards > 1
    end,
}

-- Tagiriron
SMODS.Consumable {
    key = 'tagiriron',
    set = 'hatch_qlippoth',
    pos = { x = 5, y = 1 },
    cost = 5,
    atlas = 'HatchetConsumables',
    config = { extra = { seal = 'hatch_black' }, max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
        return { vars = { card.ability.max_highlighted } }
    end,
    use = function(self, card, area, copier)
        local conv_card = G.hand.highlighted[1]
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                conv_card:set_seal(card.ability.extra.seal, nil, true)
                return true
            end
        }))

        delay(0.5)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
    end,
}

-- Gharab Tzerek
SMODS.Consumable {
    key = 'gharab',
    set = 'hatch_qlippoth',
    pos = { x = 6, y = 1 },
    cost = 5,
    atlas = 'HatchetConsumables',
    config = { extra = { qlippoth = 2, dollars = 4 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.cost, card.ability.extra.hatch_qlippoth } }
    end,
    use = function(self, card, area, copier)
        for i = 1, math.min(card.ability.extra.qlippoth, G.consumeables.config.card_limit - #G.consumeables.cards) do
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    if G.consumeables.config.card_limit > #G.consumeables.cards then
                        play_sound('timpani')
                        SMODS.add_card({ set = 'hatch_qlippoth', key_append = "hatch_gharab" })
                        card:juice_up(0.3, 0.5)
                    end
                    return true
                end
            }))
        end

        delay(0.5)
        ease_dollars(-card.ability.extra.dollars)
        delay(0.3)
    end,
    can_use = function(self, card)
        return (G.consumeables and #G.consumeables.cards < G.consumeables.config.card_limit) or
            (card.area == G.consumeables)
    end
}

-- Samael
SMODS.Consumable {
    key = 'samael',
    set = 'hatch_qlippoth',
    pos = { x = 7, y = 1 },
    cost = 5,
    atlas = 'HatchetConsumables',
    config = { extra = { debuff = 3, rank = 1 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.debuff, card.ability.extra.rank } }
    end,
    use = function(self, card, area, copier)
        local debuffed_cards = {}
        local temp_hand = {}

        for _, playing_card in ipairs(G.hand.cards) do temp_hand[#temp_hand + 1] = playing_card end
        table.sort(temp_hand,
            function(a, b)
                return not a.playing_card or not b.playing_card or a.playing_card < b.playing_card
            end
        ) -- Credit to N' and Crazy Dave for help

        for _, playing_card in ipairs(G.hand.cards) do debuffed_cards[#debuffed_cards + 1] = playing_card end
        table.sort(debuffed_cards,
            function(a, b)
                return not a.playing_card or not b.playing_card or a.playing_card < b.playing_card
            end
        )

        pseudoshuffle(temp_hand, 'hatch_samael')

        for i = 1, card.ability.extra.debuff do debuffed_cards[#debuffed_cards + 1] = temp_hand[i] end

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        for i = 1, 2 do
            SMODS.debuff_card(debuffed_cards[i], true, "hatch_samael")
        end

        for i = 1, #G.hand.cards do
            local percent = 1.15 - (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.hand.cards[i]:flip()
                    play_sound('card1', percent)
                    G.hand.cards[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        for i = 1, #G.hand.cards do
            G.E_MANAGER:add_event(Event({
                func = function()
                    local _card = G.hand.cards[i]
                    assert(SMODS.modify_rank(_card, 1))
                    return true
                end
            }))
        end
        for i = 1, #G.hand.cards do
            local percent = 0.85 + (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.hand.cards[i]:flip()
                    play_sound('tarot2', percent, 0.6)
                    G.hand.cards[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.5)

    end,
    can_use = function(self, card)
        return G.hand and #G.hand.cards > 1
    end,
}

-- Gamaliel
SMODS.Consumable {
    key = 'gamaliel',
    set = 'hatch_qlippoth',
    pos = { x = 8, y = 1 },
    cost = 5,
    atlas = 'HatchetConsumables',
    config = { max_highlighted = 1, extra = { cards = 1 }, mod_conv = 'm_hatch_obscene' },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.extra.cards, card.ability.max_highlighted } }
    end,

    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                local eligible_card = pseudorandom_element(G.hand.cards, 'hatch_gamaliel')
                eligible_card:set_ability(card.ability.mod_conv)
                play_sound('timpani')            -- Sound to alert the conversion
                eligible_card:juice_up(0.3, 0.5) -- Juices up eligible card
                return true
            end
        }))
    end,

    can_use = function(self, card)
        return G.hand and #G.hand.cards > 1
    end,
}

-- Lilith
SMODS.Consumable {
    key = 'lilith',
    set = 'hatch_qlippoth',
    pos = { x = 9, y = 1 },
    cost = 5,
    atlas = 'HatchetConsumables',
    config = { extra = { joker = 1, h_size = 2 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.joker, card.ability.h_size } }
    end,

    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            func = function()
                if G.jokers then
                    G.jokers.config.card_limit = G.jokers.config.card_limit + 1
                end
                return true
            end,
        }))

        G.hand:change_size(-card.ability.extra.h_size)
    end,

    can_use = function(self, card)
        return G.hand and #G.hand.cards > 1
    end,
}
