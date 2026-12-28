-- The way up to Aldo: every person and job in the ladder fits, and Lenny's job can be checked by the server.
Config = Config or {}
local quests = {}
do
    local keep = Config.Quests
    local text = assert(io.open("quests.lua")):read("a")
    check("Lenny has a job", text:find("Config.Quests.petty = {", 1, true))
    assert(load(text))()
    quests = Config.Quests
    Config.Quests = keep
end
local mail = quests.petty[1]
eq("mail job", mail.id, "petty_mail")
eq("counts what the script reports", mail.objectives[1].report, "crime.mailbox")
check("then back to him", mail.objectives[2].toGiver)
dofile("data/ladders.lua")
local rung = Config.Ladders.marchetti.little_italy.rungs[1]
eq("Lenny is first", rung.npc, "lenny")
eq("his first job is on it", rung.quests[1], mail.id)

-- every job in the ladder that is written says where to go, away from Aldo's blocks
dofile("data/people/little_italy_more.lua")
for _, q in ipairs(quests.petty) do
    check(q.id .. " names a street", q.go and type(q.go.street) == 'string' and q.description:find(q.go.street:match('^[^,]+'), 1, true))
    check(q.id .. " is off Aldo's blocks", math.sqrt((q.go.x - 726) ^ 2 + (q.go.y + 745) ^ 2) > 140)
    local lines = EarlyMore.lenny['go_' .. q.id]
    check(q.id .. ": Lenny says where", lines and #lines >= 3)
    for _, l in ipairs(lines or {}) do check("with the street in it: " .. l[1], l[1]:find('West Mirror Drive', 1, true)) end
end
