SMODS.Atlas {
    key = 'springblinds',
    path = 'blinds.png',
    atlas_table = 'ANIMATION_ATLAS',
    frames = 21,
    px = 34,
    py = 34
}

SMODS.Blind {
    key = "immigration_test",
    loc_txt = {
        name = 'Immigration Test',
        text = {
            'All cards debuffed until',
            'you play a #1#'
        },
    },
    dollars = 5,
    mult = 2,
    atlas = 'springblinds',
    set = 'Blind',
    pos = { x = 0, y = 1 },
    discovered = true,
    boss = { min = 2 },
    config = { extra = {  } },
    loc_vars = function(self)
        return { vars = { SIMPSONS_IMMIGRATION_HAND } }
    end,
    boss_colour = HEX("9b9cbb"),
    calculate = function(self, blind, context)
        if not blind.disabled then
            if context.debuff_card and context.debuff_card.area ~= G.jokers then
                return {
                    debuff = true
                }
            end
            if context.after and context.main_eval and context.scoring_name == SIMPSONS_IMMIGRATION_HAND then
                G.E_MANAGER:add_event(Event({
                    trigger = 'immediate',
                    func = function()
                        blind:disable()
                        return true
                    end
                }))
            end
        end
    end,
    defeat = function(self)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            func = function()
                SIMPSONS_IMMIGRATION_ACTIVE = false
                return true
            end
        }))
    end
}

SMODS.Blind {
    key = "100_days_in_office",
    loc_txt = {
        name = '100 Days in Office',
        text = {
            'Lose $1 for every',
            'discarded card'
        },
    },
    dollars = 6,
    mult = 2,
    atlas = 'springblinds',
    set = 'Blind',
    pos = { x = 0, y = 2 },
    discovered = true,
    boss = { min = 1 },
    config = { extra = {  } },
    loc_vars = function(self)
        return { vars = { } }
    end,
    boss_colour = HEX("dd8d43"),
    calculate = function(self, blind, context)
        if not blind.disabled then
            if context.pre_discard then
                for i = 1, #context.full_hand do
                    G.E_MANAGER:add_event(Event({
                        trigger = 'immediate',
                        delay = 0.2,
                        func = function()
                            context.full_hand[i]:juice_up()
                            return true
                        end
                    }))
                    ease_dollars(-1)
                    delay(0.23)
                end
            end
        end
    end,
}