SMODS.Joker {
    key = 'jay',
    atlas = 'joker_spritesheet_real',
    pos = {
        x = 0,
        y = 0 },
    config = {
        extra = {
            xmult = 1,
            extra = 0.25,
        }
    },
    rarity = 3,
    cost = 8,
    loc_vars = function (self, info_queue, card)
        return {
           vars = {
            (card.ability.extra.xmult),
            (card.ability.extra.extra),
        }
        }
    end,
    calculate = function(self, card, context)
        local has_ace = false
			local has_7 = false
            local has_j = false
		if context.cardarea == G.jokers and context.before and context.full_hand then
			for i = 1, #context.full_hand do
				if context.full_hand[i]:get_id() == 14 then
					has_ace = true
				elseif context.full_hand[i]:get_id() == 7 then
					has_7 = true
                elseif context.full_hand[i]:get_id() == 11 then
					has_j = true
			end
         end
         if has_ace and has_7 and has_j then
            SMODS.scale_card(card, {
				ref_table = card.ability.extra,
				ref_value = "xmult",
				scalar_value = "extra",
			})
            
		end
        end
        if context.joker_main then
            return{
                  xmult = card.ability.extra.xmult
            }
        end

        end
       
    }