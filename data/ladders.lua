--[[
    LADDERS (mold engine slice 3) — data only.
    A rung: the face that owns it, the quests that finish it, and either a breadcrumb
    (a referral to the next face plus the line the player hears) or a payoff.
    Rung 0, the hook, is the first face's rumors facts and hail line: nothing to track.
    Quest ids must exist in quests.lua under the owning face's quest set (role).
]]
Config = Config or {}
Config.Ladders = {
    -- The way up to Aldo. The next steps come in as their jobs are built.
    marchetti = {
        little_italy = {
            label = "The way up to Aldo",
            -- everybody here knows the player's next step and passes them on (NextStepContext)
            people = { "aldo", "paulie", "rocco", "frankie", "vinnie", "sal", "lenny" },
            rungs = {
                {
                    npc = "lenny",
                    where = "down the block from the club",
                    has = "small starter work, and doing it right is how anybody here starts to trust them",
                    quests = { "petty_mail", "petty_vending", "petty_cars", "petty_test" },
                    breadcrumb = { npc = "frankie", line = "Frankie needs somebody who can count and keep their mouth shut. I said your name." },
                },
            },
        },
    },
    score = {
        ls = {
            label = "Score, Los Santos",
            rungs = {
                {
                    npc = "pawn_shop_owner",
                    quests = { "pawn_collect_item", "pawn_stolen_goods" },
                    breadcrumb = { npc = "chop_shop_boss", line = "Sal says Tao in La Mesa needs drivers who don't ask questions." },
                },
                {
                    npc = "chop_shop_boss",
                    quests = { "chop_first_boost" },
                    breadcrumb = { npc = "arms_dealer_docks", line = "Tao says a Russian at the docks sells the tools for bigger work." },
                },
                {
                    npc = "arms_dealer_docks",
                    quests = { "arms_small_delivery" },
                    payoff = { kind = "items", items = { { name = "c4_bomb", amount = 2 }, { name = "usb_stick", amount = 1 }, { name = "drill", amount = 1 } } },
                },
            },
        },
    },
}
