SMODS.Joker {
    key = 'fem',
    atlas = 'joker_spritesheet_real',
    blueprint_compat = true,
    rarity = 2,
    cost = 6,
    pos = { x = 2, y = 0 },
    config = { extra = { 
        dollars = 1
 } },
 loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.dollars } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card:get_id() == 12 then 
            return {
                dollars = card.ability.extra.dollars,
                func = function()
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            G.GAME.dollar_buffer = 0
                            return true
                        end
                    }))
                end
            }
        end
    end,   
}