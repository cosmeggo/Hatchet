-- Sulfur 🜍
SMODS.Enhancement {
    key = 'sulfur',
    pos = { x = 0, y = 0 },
    config = { extra = { sulfur = 0 } },
    atlas = 'HatchetEnhancements',
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.sulfur } }
    end,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            card.ability.extra.sulfur = (card.ability.extra.sulfur) + 1
            return {
                message = "Upgrade!",
                extra = {
                    mult = card.ability.extra.sulfur
                }
            }
        end
    end
}

-- Mercury ☿
SMODS.Enhancement {
    key = 'mercury',
    pos = { x = 1, y = 0 },
    config = { extra = { min = 0, max = 75 } },
    atlas = 'HatchetEnhancements',
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            return {
                chips = pseudorandom('m_hatch_mercury', card.ability.extra.min, card.ability.extra.max)
            }
        end
    end
}

-- Salt 🜔
SMODS.Enhancement {
    key = 'salt',
    pos = { x = 2, y = 0 },
    config = { extra = { odds = 2, repetitions = 2 } },
    atlas = 'HatchetEnhancements',
    loc_vars = function(self, info_queue, card)
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'm_hatch_salt')
        return { vars = { numerator, denominator, card.ability.extra.repetitions } }
    end,

    calculate = function(self, card, context)
        if context.repetition and card.should_retrigger then
            return { repetitions = card.ability.extra.repetitions }
        end
        if context.main_scoring and context.cardarea == G.play then
            card.should_retrigger = false
            if SMODS.pseudorandom_probability(card, 'm_hatch_salt', 1, card.ability.extra.odds, 'm_hatch_salt') then
                card.should_retrigger = true
                card.ability.extra.repetitions = 2
            end
        end
    end
}

-- Hindered
SMODS.Enhancement {
    key = 'hindered',
    pos = { x = 3, y = 0 },
    config = { extra = { mult = 20, xmult = 0 } },
    atlas = 'HatchetEnhancements',
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult, card.ability.extra.xmult } }
    end,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            return {
                xmult = card.ability.extra.xmult
            }
        end
        if context.main_scoring and context.cardarea == G.hand and not context.end_of_round then
            return {
                mult = card.ability.extra.mult
            }
        end
    end
}

-- Concealed
SMODS.Enhancement {
    key = 'concealed',
    pos = { x = 4, y = 0 },
    config = { extra = { h_size = 1 } },
    atlas = 'HatchetEnhancements',
    replace_base_card = true,
    no_rank = false,
    no_suit = false,
    always_scores = true,

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.h_size } }
    end,

    calculate = function(self, card, context)
        if context.discard and context.other_card == card then
            G.hand:change_size(card.ability.extra.h_size)
            G.GAME.round_resets.temp_handsize = (G.GAME.round_resets.temp_handsize or 0) + card.ability.extra.h_size
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.FILTER
            }
        end
    end
}

-- Obscene
SMODS.Enhancement {
    key = 'obscene',
    pos = { x = 5, y = 0 },
    config = { extra = { odds = 4, dollarsub = 2, dollars = 8 } },
    atlas = 'HatchetEnhancements',

    loc_vars = function(self, info_queue, card)
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'm_hatch_obscene')
        return { vars = { numerator, denominator, card.ability.extra.dollarsub, card.ability.extra.dollars } }
    end,

    calculate = function(self, card, context) -- Credit to N' for helping me
        if context.main_scoring and context.cardarea == G.play and
            SMODS.pseudorandom_probability(card, 'm_hatch_obscene', 1, card.ability.extra.odds) then
            return {
                dollars = card.ability.extra.dollars
            }
        else
            if context.main_scoring and context.cardarea == G.play then
            return {
                dollars = -card.ability.extra.dollarsub
            }
            end
        end
    end
}
