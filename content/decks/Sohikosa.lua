SMODS.Atlas {
    key = 'Sohikosa',
    path = 'Sohikosa.png',
    px = 71,
    py = 95
}
SMODS.Atlas {
    key = 'sohiSleeve',
    path = 'sohiSleeve.png',
    px = 71,
    py = 95
}
SMODS.Back {
    key = 'sohikosa',
    atlas = 'Sohikosa',
    unlocked = false,
    apply = function(self, back)
        if G.GAME.starting_params.no_faces ~= true then
            G.GAME.selected_back_key.initial_deck = {
                Ranks = {'Ace', '5', '6', '7', '8', '9', '10', 'Jack', 'Queen', 'King' }
            }
        else
            G.GAME.selected_back_key.initial_deck = {
                Ranks = { 'Ace', '5', '6', '7', '8', '9', '10' }
            }
        end
    end,
    check_for_unlock = function(self, args)
        return args.type == 'win_deck' and get_deck_win_stake('b_abandoned') > 0
    end
}
if CardSleeves then
    CardSleeves.Sleeve {
        key = "sohiSleeve",
        unlocked = false,
        unlock_condition = { deck = "b_goob_sohikosa", stake = "stake_red" },
        atlas = "sohiSleeve",
        pos = { x = 0, y = 0 },
        loc_vars = function(self)
            local key
            if self.get_current_deck_key() == "b_goob_sohikosa" then
                key = self.key .. "_alt"
            else
                key = self.key
            end
            return { key = key }
        end,
        apply = function(self, sleeve)
            if self.get_current_deck_key() == "b_goob_sohikosa" then
                G.GAME.selected_back_key.initial_deck = {
                    Ranks = { 'Ace', '6', '7', '8', '9', '10', 'Jack', 'Queen', 'King'}
                }
                CardSleeves.Sleeve.apply(self, sleeve)
            else
                G.GAME.selected_back_key.initial_deck = {
                    Ranks = { 'Ace', '5', '6', '7', '8', '9', '10', 'Jack', 'Queen','King'}
                }
                CardSleeves.Sleeve.apply(self, sleeve)
            end
        end,
    }
end
