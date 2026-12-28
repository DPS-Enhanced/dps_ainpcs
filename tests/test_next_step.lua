-- Nobody is a dead end: everybody in Little Italy knows who can help next, and the no's run out.
local keepNpc = GetNPCById
dofile("data/people/little_italy.lua")
dofile("data/ladders.lua")
dofile("server/systems/ladders.lua")
GetNPCById = function(id) return People[id] end
MySQL.__rows = {}
for id, p in pairs(People) do
    local rung, who = NextStepFor(p, "cid")
    check(id .. " knows the next step", rung and who.id == "lenny")
    local hard, soft, last = NextStepContext(p, "cid", 1), NextStepContext(p, "cid", 2), NextStepContext(p, "cid", 3)
    if id == "lenny" then
        check("Lenny has the work himself", hard:find("That is you", 1, true))
    else
        if p.helpful then
            check(id .. " helps from the first word", hard:find("straight away", 1, true) and hard:find("Lenny Bruno", 1, true) and not hard:find("say no", 1, true))
        else
            check(id .. " may say no at first", hard:find("say no", 1, true))
            check(id .. " lets it slip", soft:find("let it slip", 1, true))
            check(id .. " then sends you on", last:find("NOW", 1, true) and last:find("Lenny Bruno", 1, true))
        end
    end
    check(id .. " knows who handles what", p.systemPrompt:find("WHO HANDLES WHAT", 1, true))
end
local kind = 0
for _, p in pairs(People) do if p.helpful then kind = kind + 1 end end
check("not everybody is mean", kind >= 2)
eq("somebody else has no such step", NextStepContext({ id = "x" }, "cid", 5), "")
MySQL.__rows = { ["FROM ai_npc_ladders"] = { { rung = 1, status = "done" } } }
eq("nothing to say when it is done", NextStepContext(People.paulie, "cid", 5), "")
MySQL.__rows = {}
GetNPCById = keepNpc
