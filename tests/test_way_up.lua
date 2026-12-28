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
