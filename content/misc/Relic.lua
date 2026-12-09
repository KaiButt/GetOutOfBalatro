SMODS.Atlas {
    key = 'relic',
    path = 'Relic.png',
    px = 71,
    py = 95
}

SMODS.Enhancement {
    key = 'relic',
    atlas = "relic",
    from = "m_goob_flower",
    pos = { x = 0, y = 0 },
    config = {multDieToRoll=1, multSidesOfDie=10, chipsDieToRoll=1, chipsSidesOfDie=15, repetitionDieToRoll = 1, repetitionSidesOfDie = 3},
    loc_vars = function(self, info_queue, card)
        return { vars = {card.ability.multDieToRoll, card.ability.multSidesOfDie, card.ability.chipsDieToRoll, card.ability.chipsSidesOfDie,card.ability.repetitionDieToRoll, card.ability.repetitionSidesOfDie,} }
    end,
    dependencies = "RevosVault",
    calculate = function(self, card, context)
        if context.before and context.cardarea == G.play then
            theMult = roll_die(card.ability.multDieToRoll, card.ability.multSidesOfDie)
            theChip = roll_die(card.ability.chipsDieToRoll, card.ability.chipsSidesOfDie)
        end
        if context.cardarea == G.play and context.main_scoring then
            return {
                mult = theMult,
                chips = theChip,
            }
        end
        if context.repetition and context.cardarea == G.play then
            return {
                repetitions = roll_die(card.ability.repetitionDieToRoll, card.ability.repetitionSidesOfDie )
            }
        end

    end
}