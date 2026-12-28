-- The talk everybody has first: hello, who are you, what do you do. Written lines (data/people/*_lines.lua)
-- that are recorded once and kept, so the answer is there at once and the model has nothing to do.
-- Anything else, and the same question asked twice, goes to the model.
for id, lines in pairs(EarlyLines or {}) do
    if People and People[id] then People[id].early = lines end
end

local ANYONE = { how = true, bye = true }   -- the rest is only for a stranger: a friend gets a real answer
local MAX_WORDS = 9

local ASKS = {
    { 'who', { 'who are you', 'whats your name', 'what is your name', 'who r u', 'who you are', 'do you have a name' } },
    { 'job', { 'what do you do', 'what you do here', 'what do u do', 'whats your job', 'what is your job', 'what are you doing here' } },
    { 'work', { 'got any work', 'any work', 'got work', 'have work', 'need a job', 'want a job', 'looking for work', 'looking for a job',
        'need work', 'you hiring', 'got a job for me', 'have a job for me', 'got any jobs', 'have any jobs' } },
    { 'place', { 'what is this place', 'whats this place', 'where am i', 'what neighborhood is this', 'about this place', 'about this neighborhood' } },
    { 'how', { 'how are you', 'how you doing', 'how are ya', 'hows it going', 'how is it going', 'whats up', 'how have you been', 'hows your day' } },
    { 'bye', { 'bye', 'goodbye', 'good bye', 'see you', 'see ya', 'gotta go', 'have to go', 'take care', 'good night' } },
}

--- What a short message asks, or nil. Two questions in one message is a real talk: nil.
function EarlyAsk(message)
    local words = {}
    for w in tostring(message):lower():gsub("['`’]", ''):gsub('[^%w%s]', ' '):gmatch('%S+') do words[#words + 1] = w end
    if #words == 0 or #words > MAX_WORDS then return nil end
    local said, found = ' ' .. table.concat(words, ' ') .. ' ', nil
    for _, ask in ipairs(ASKS) do
        for _, phrase in ipairs(ask[2]) do
            if said:find(' ' .. phrase .. ' ', 1, true) then
                if found then return nil end
                found = ask[1]
                break
            end
        end
    end
    -- "how are you" and nothing much more; "whats up with Paulie" is a question of its own
    if found and #words > 6 and ANYONE[found] then return nil end
    if found == 'how' and (said:find(' with ', 1, true) or said:find(' about ', 1, true)) then return nil end
    return found
end

local last = {}   -- "person:topic" -> the line said last there, so it is not said twice in a row
local function pick(key, lines)
    if not lines or #lines == 0 then return nil end
    local open = {}
    for _, l in ipairs(lines) do if l ~= last[key] or #lines == 1 then open[#open + 1] = l end end
    last[key] = open[math.random(#open)]
    return last[key]
end

--- A first line by trust: the one in the back story and the extra ones.
function EarlyHello(npc, level)
    local all = { npc.greet and npc.greet[level] }
    for _, l in ipairs(npc.early and npc.early.hello and npc.early.hello[level] or {}) do all[#all + 1] = l end
    return pick(npc.id .. ':hello:' .. level, all)
end

--- Answers with a written line. False: this one is for the model.
function EarlyAnswer(playerId, conversation, message)
    local npc = conversation.npc
    if not npc.early or (conversation.playerContext and conversation.playerContext.isCop) then return false end
    if HasPendingRequest and HasPendingRequest(playerId) then return false end
    local ask = EarlyAsk(message)
    if not ask or not (ANYONE[ask] or conversation.trustLevel == 'Stranger') then return false end
    conversation.early = conversation.early or {}
    if conversation.early[ask] then return false end
    local line = pick(npc.id .. ':' .. ask, npc.early[ask])
    if not line then return false end
    conversation.early[ask] = true
    table.insert(conversation.conversationHistory, { role = 'assistant', content = line })
    SetTimeout(math.random(300, 800), function()   -- nobody answers in no time at all
        TriggerClientEvent('ai-npcs:client:receiveMessage', playerId, line, npc.id, false, ask == 'bye' and 'nod' or nil)
        SpeakNPCLine(playerId, npc, line, ask)
        if ask ~= 'bye' then EarlyBuddy(playerId, conversation, line, 35) end
    end)
    return true
end

--- A line that covers the wait for the model, about every other time and never twice in one talk.
--- Sets conversation.speakUntil: the answer comes after it.
function EarlyWait(playerId, conversation)
    local npc = conversation.npc
    local sets = npc.early and npc.early.wait
    if not sets then return end
    if conversation.waited then conversation.waited = false return end
    if math.random(100) > 75 then return end
    local used = conversation.waitUsed or {}
    conversation.waitUsed = used
    local open = {}
    for _, l in ipairs(conversation.trustLevel == 'Stranger' and sets.stranger or sets.known) do
        if not used[l] then open[#open + 1] = l end
    end
    if #open == 0 then return end
    local line = open[math.random(#open)]
    used[line], conversation.waited = true, true
    conversation.speakUntil = GetGameTimer() + 300 + math.floor(#line / 14 * 1000)
    TriggerClientEvent('ai-npcs:client:waitLine', playerId, line, npc.id)
    SpeakNPCLine(playerId, npc, line, 'waiting')
end

--- The one they stand with says a line of his own: once in a talk, to somebody new, never to the
--- police. The voice script makes his mouth move and turns his eyes for everyone who hears it.
function EarlyBuddy(playerId, conversation, after, chance)
    local npc = conversation.npc
    local buddy, at = npc.early and npc.early.buddy, npc.standsWith
    if not buddy or not at or conversation.buddySpoke or GetResourceState('dps-voice') ~= 'started' then return end
    if conversation.playerContext and conversation.playerContext.isCop then return end
    if conversation.trustLevel ~= 'Stranger' and conversation.trustLevel ~= 'Acquaintance' then return end
    if math.random(100) > chance then return end
    conversation.buddySpoke = true
    local line = pick(npc.id .. ':buddy', buddy.lines)
    SetTimeout(math.floor(#(after or '') / 14 * 1000) + 700, function()
        exports['dps-voice']:Say({
            npc = buddy.name, text = line, keep = true, topic = 'buddy', mood = 'stranger',
            coords = vector3(at.coords.x, at.coords.y, at.coords.z), range = 10.0,
            turn = npc.name,   -- waits for the one you talk to, and the other way round
            ped = { model = joaat(at.model), look = playerId },
        })
        TriggerClientEvent('ai-npcs:client:buddyLine', playerId, line, npc.id, buddy.name, joaat(at.model), at.coords)
    end)
end

--- Every written line of everybody who has them, for the recorder.
function EarlyAll()
    local out = {}
    local function add(npc, topic, mood, lines)
        for _, l in ipairs(type(lines) == 'table' and lines or { lines }) do
            out[#out + 1] = { npc = npc.name, text = l, topic = topic, mood = mood }
        end
    end
    local ids = {}
    for id, p in pairs(People or {}) do if p.early then ids[#ids + 1] = id end end
    table.sort(ids)
    for _, id in ipairs(ids) do
        local p = People[id]
        for _, level in ipairs({ 'Stranger', 'Acquaintance', 'Trusted', 'Inner Circle', 'cop' }) do
            add(p, 'greeting', level:lower(), p.greet[level])
            add(p, 'greeting', level:lower(), p.early.hello[level] or {})
        end
        for _, ask in ipairs(ASKS) do add(p, ask[1], ANYONE[ask[1]] and 'anyone' or 'stranger', p.early[ask[1]] or {}) end
        add(p, 'waiting', 'stranger', p.early.wait.stranger)
        add(p, 'waiting', 'known', p.early.wait.known)
        add(p, 'set answer', 'anyone', p.lines)
        if p.early.buddy then add(p.early.buddy, 'buddy', 'stranger', p.early.buddy.lines) end
    end
    return out
end

-- New lines are recorded once after a start; lines that are there already cost nothing.
CreateThread(function()
    Wait(20000)
    if GetResourceState('dps-voice') ~= 'started' then return end
    local ok, err = pcall(function() exports['dps-voice']:LibraryRecord(EarlyAll()) end)
    if not ok then print('[AI NPCs] written lines not recorded: ' .. tostring(err)) end
end)
