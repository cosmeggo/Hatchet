-- Black Seal
SMODS.Seal {
    key = 'Black',
    pos = { x = 0, y = 0 },
    config = { extra = { levels = 1 } },
    badge_colour = G.C.BLACK,
    atlas = 'HatchetSeals',

    loc_vars = function(self, info_queue, card)
        return { vars = { self.config.extra.levels } }
    end,

    calculate = function(self, card, context) -- Credit to Team Shrug's Nebulous Enhancement from Wormhole
        if context.cardarea == G.play then
            if context.before then
                return {
                    level_up = self.config.extra.levels,
                }
            end
            if context.after then
                return {
                    level_up = -(self.config.extra.levels),
                }
            end
        end
    end,
}
