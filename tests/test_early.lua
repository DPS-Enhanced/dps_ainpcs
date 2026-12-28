-- The first talk: the right questions get a written line, everything else goes to the model.
People = nil
dofile("data/people/little_italy.lua")
dofile("data/people/little_italy_lines.lua")
dofile("data/people/little_italy_tones.lua")
dofile("data/people/little_italy_more.lua")
local oldTimer, clock = GetGameTimer, 0
GetGameTimer = function() clock = clock + 6 * 60000 return clock end   -- nobody waits for a shared line here
SetTimeout = function(_, fn) fn() end
CreateThread = function() end
GetResourceState = function() return 'missing' end
local spoke, shown = {}, {}
SpeakNPCLine = function(_, _, text, topic) spoke[#spoke + 1] = { text, topic } end
local oldTrigger = TriggerClientEvent
TriggerClientEvent = function(name, _, text) shown[#shown + 1] = { name, text } end
dofile("server/systems/early.lua")

for msg, want in pairs({
    ["Who are you?"] = 'who', ["what's your name"] = 'who', ["So what do you do around here?"] = 'job', ["hey, how you doing"] = 'how',
    ["You got any work?"] = 'work', ["where am I?"] = 'place', ["ok bye"] = 'bye',
    ["Where can I buy a car?"] = false, ["Who burned down the bakery?"] = false, ["whats up with Paulie"] = false,
    ["Who are you and what do you do?"] = false, ["how are you going to pay me back the money you owe"] = false, ["Are you an AI?"] = false, [""] = false,
}) do eq("asks: " .. msg, EarlyAsk(msg) or false, want) end

local seen, chars, all = {}, 0, EarlyAll()
for _, l in ipairs(all) do
    chars = chars + #l.text
    check("a line has a person and a topic", l.npc and l.topic and l.mood)
    check("no dash or tag in a line: " .. l.text, (l.topic == 'reaction' or not l.text:find("[%[%]*]")) and not l.text:find("\xE2\x80\x94"))
    check("one voice, one line: " .. l.text, not seen[l.npc .. l.text]); seen[l.npc .. l.text] = true
end
for name, t in pairs(EarlyTones) do
    for text in pairs(t.lines or {}) do check("a tone belongs to a line that exists: " .. name .. ": " .. text, seen[name .. text]) end
end
for _, l in ipairs(all) do
    if l.topic ~= 'reaction' then check("somebody wrote how it sounds: " .. l.text, l.how and l.how ~= EarlyTones[l.npc].sound) end
    check("a tone is short and has no brackets: " .. l.text, #l.how < 110 and not l.how:find("[%[%]]"))
end
print(("   %d written lines, %d characters"):format(#all, chars))

for id, p in pairs(People) do
    for _, ask in ipairs({ 'who', 'job', 'how', 'place', 'work', 'bye' }) do check(id .. " has 8 answers or more: " .. ask, #p.early[ask] >= 8) end
    for level, n in pairs({ Stranger = 6, Acquaintance = 5, Trusted = 5 }) do check(id .. " has enough hellos: " .. level, #p.early.hello[level] >= n) end
    for set in pairs(p.early.wait) do check("a wait set is one of the two: " .. set, set == 'stranger' or set == 'known') end
end

local function talk(id, level, cop)
    People[id].name = People[id].name
    return { npc = People[id], trustLevel = level, playerContext = { isCop = cop }, conversationHistory = {} }
end
for id in pairs(People) do
    local c = talk(id, 'Stranger')
    check(id .. " answers a stranger", EarlyAnswer(1, c, "who are you") == true and #c.conversationHistory == 1)
    check(id .. " answers it once", EarlyAnswer(1, c, "who are you") == false)
    check(id .. " gives a friend a real answer", EarlyAnswer(1, talk(id, 'Trusted'), "who are you") == false)
    check(id .. " tells the police nothing written", EarlyAnswer(1, talk(id, 'Stranger', true), "who are you") == false)
    for _, level in ipairs({ 'Stranger', 'Acquaintance', 'Trusted', 'Inner Circle' }) do check(id .. " says hello " .. level, type(EarlyHello(People[id], level)) == 'string') end
    local w, before, run = talk(id, 'Stranger'), #spoke, 0
    for _ = 1, 400 do local n = #spoke EarlyWait(1, w) run = #spoke > n and run + 1 or 0 check(id .. " does not cover two waits in a row", run < 2) end
    check(id .. " uses every wait line once", #spoke - before == #People[id].early.wait.stranger + 4)
end

-- the one who stands with the boss butts in
local said, oldExports = {}, exports
joaat = function() return 7 end
GetResourceState = function() return 'started' end
exports = setmetatable({}, { __index = function() return { Say = function(_, o) said[#said + 1] = o end } end })
local function boss(level, cop, with) local c = talk('aldo', level, cop) c.npc = setmetatable({ standsWith = with }, { __index = People.aldo }) return c end
local rocco = { model = 'x', coords = { x = 1, y = 2, z = 3, w = 0 } }
local c = boss('Stranger', false, rocco)
for _ = 1, 5 do EarlyBuddy(1, c, 'Yes?', 100) end
check("the buddy butts in once in a talk", #said == 1 and said[1].npc == 'Rocco Santoro' and said[1].keep and said[1].turn == People.aldo.name)
EarlyBuddy(1, boss('Trusted', false, rocco), '', 100) EarlyBuddy(1, boss('Stranger', true, rocco), '', 100) EarlyBuddy(1, boss('Stranger', false, nil), '', 100)
check("not to a friend, not to the police, not when nobody stands there", #said == 1)
local before = #said
GetPlayerPed, GetEntityCoords = function() return 5 end, function() return { x = 0 } end
check("a gasp has its sound and its tone", EarlyReaction(1, boss('Stranger'), 'shock') and said[#said].text:find('gasps') and said[#said].how:find('gasp') and said[#said].keep)
for _ = 1, 30 do EarlyGestureSound(1, boss('Stranger'), 'nod') end
check("a nod makes no sound", #said == before + 1)
GetGameTimer = oldTimer
exports = oldExports
TriggerClientEvent = oldTrigger
