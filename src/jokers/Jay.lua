SMODS.Joker {
    key = 'Jay',
    atlas = 'placeholders',
    pos = { x = 0, y = 0 },
    Rarity = 2,
    cost = 6,
    config = { extra = { xmult = 3 } },
    loc_vars = function (self, info_queue, card)
        return {vars = {card.ability.extra.xmult}}
    end
}