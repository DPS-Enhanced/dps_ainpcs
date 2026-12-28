-- Every back story is whole, and a locked level never reaches the model.
People = nil
dofile("data/people/little_italy.lua")
dofile("server/systems/facts.lua")

local LEVELS = { "Stranger", "Acquaintance", "Trusted", "Inner Circle" }
local TIERS = { "rumors", "basic", "detailed", "secret" }

local count = 0
for id, p in pairs(People) do
    count = count + 1
    check(id .. " has a story", type(p.systemPrompt) == "string" and #p.systemPrompt > 400)
    check(id .. " sounds like somebody", #p.voiceSamples >= 3)
    check(id .. " has written lines", #p.lines >= 3)
    check(id .. " greets the police", type(p.greet.cop) == "string")
    for i, level in ipairs(LEVELS) do
        check(id .. " greets " .. level, type(p.greet[level]) == "string")
        local sent = p.systemPrompt .. BuildFactsContext(p, level)
        for t, tier in ipairs(TIERS) do
            for _, fact in ipairs(p.facts[tier]) do
                eq(id .. " " .. tier .. " at " .. level, sent:find(fact, 1, true) ~= nil, t <= i)
            end
        end
    end
end
eq("seven people", count, 7)
