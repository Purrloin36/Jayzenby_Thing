SMODS.Joker {
    key = 'sol',
    atlas = 'joker_spritesheet_real',
    blueprint_compat = true,
    rarity = 2,
    cost = 6,
    pos = { x = 1, y = 0 },
    config = { extra = { 
        chips = 15
 } },
    loc_vars = function(self, info_queue, card)
         local steel_tally = 0
        if G.playing_cards then
            for _, playing_card in ipairs(G.playing_cards) do
                if playing_card:get_id() == 11 then steel_tally = steel_tally + 1 
                elseif playing_card:get_id() == 13 then steel_tally = steel_tally + 1
                end
            end
        end
        return { vars = { card.ability.extra.chips,  card.ability.extra.chips * steel_tally } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            local steel_tally = 0
            for _, playing_card in ipairs(G.playing_cards) do
                if playing_card:get_id() == 11 then steel_tally = steel_tally + 1
                elseif playing_card:get_id() == 13 then steel_tally = steel_tally + 1
                 end end
            return {
                chips =  card.ability.extra.chips * steel_tally,
            }
        end
    end,
    in_pool = function(self, args) 
        for _, playing_card in ipairs(G.playing_cards or {}) do
            if playing_card:get_id() == 11 then
        elseif playing_card:get_id() == 13 then
                return true
            end
        end
        return false
    end

    }
