-- The talk everybody has first: hello, who are you, what do you do. Written lines (data/people/*_lines.lua)
-- that are recorded once and kept, so the answer is there at once and the model has nothing to do.
-- Anything else, and the same question asked twice, goes to the model.
--
-- EarlyMore (data/people/*_more.lua) holds more of them, words and tone together: { words, tone }.
for id, topics in pairs(EarlyMore or {}) do
    local mine, tones = EarlyLines[id], EarlyTones[People[id].name].lines
    for topic, list in pairs(topics) do
        local set, key = topic:match('^(%l+)_(%a+)$')
        local to = set and mine[set] or mine
        to[key or topic] = to[key or topic] or {}
        for _, l in ipairs(list) do
            table.insert(to[key or topic], l[1])
            tones[l[1]] = l[2]
        end
    end
end

-- Everybody his own person (data/people/*_selves.lua): habits and memories for the model, own sounds.
for id, self in pairs(EarlySelves or {}) do
    local p = People[id]
    p.systemPrompt = ('%s\n\nWHAT YOU REMEMBER (small talk, bring it up when it fits): %s\n%s')
        :format(p.systemPrompt, self.past, LocalLife or '')
    local mine = {}
    for _, s in ipairs(self.sounds) do mine[#mine + 1] = { when = s[1], words = s[2], tone = s[3] } end
    EarlyTones[p.name].own = mine
end

--- Two of his habits, others every time: the same one in every answer is a broken record.
function EarlyHabits(id)
    local self, all = EarlySelves and EarlySelves[id], {}
    if not self then return '' end
    for h in self.habits:gmatch('[^%.]+%.') do all[#all + 1] = h:match('^%s*(.-)$') end
    local one = table.remove(all, math.random(#all))
    return ('Your ways, for this answer only, if they fit: %s %s Do not repeat a trick from your last answers.\n'):format(one, all[math.random(#all)])
end

-- The words of the talks between two of them are spoken like any other line.
for _, talks in ipairs(EarlyChats or {}) do
    for _, kind in ipairs({ 'street', 'about' }) do
        for _, talk in ipairs(talks[kind]) do
            for _, l in ipairs(talk) do EarlyTones[People[l[1]].name].lines[l[2]] = l[3] end
        end
    end
end

for id, lines in pairs(EarlyLines or {}) do
    if People and People[id] then People[id].early = lines end
end

--- How a written line is spoken, or nil when nobody wrote that down.
function EarlyTone(name, text)
    local t = EarlyTones and EarlyTones[name]
    if not t then return nil end
    local tone = t.lines[text]
    for _, l in ipairs(tone and {} or EarlyTones.shared) do if l[2] == text then tone = l[3] end end
    return tone and t.sound .. ', ' .. tone or t.sound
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

local sharedAt = {}   -- a shared line -> when somebody said it: two of them do not say the same thing in a row
local SHARED_PAUSE = 5 * 60000

--- The person's own lines for a topic and the ones everybody has.
local function withShared(topic, own)
    local out = {}
    for _, l in ipairs(own or {}) do out[#out + 1] = l end
    for _, l in ipairs(EarlyTones and EarlyTones.shared or {}) do
        if l[1] == topic and GetGameTimer() - (sharedAt[l[2]] or -SHARED_PAUSE) >= SHARED_PAUSE then out[#out + 1] = l[2] end
    end
    return out
end

local function wasSaid(line)
    for _, l in ipairs(EarlyTones and EarlyTones.shared or {}) do if l[2] == line then sharedAt[line] = GetGameTimer() end end
end

--- A sound instead of words: a sigh, a scoff, a gasp. True when there was one.
local lastSound = {}
function EarlyReaction(playerId, conversation, when)
    local npc = conversation.npc
    if not EarlyTones or not EarlyTones[npc.name] or GetResourceState('dps-voice') ~= 'started' then return false end
    local function fitting(list)
        local out = {}
        for _, r in ipairs(list or {}) do
            if r.when == when and r.words ~= lastSound[npc.id] then out[#out + 1] = r end
        end
        return out
    end
    local own, open = fitting(EarlyTones[npc.name].own), fitting(EarlyTones.reactions)
    -- mostly his own: two people should not sound like one
    if #own > 0 and math.random(100) <= 70 then open = own end
    local r = open[math.random(math.max(1, #open))]
    local ped = GetPlayerPed(playerId)
    if not r or not ped or ped == 0 then return false end
    lastSound[npc.id] = r.words
    exports['dps-voice']:Say({
        npc = npc.name, text = r.words, how = EarlyTones[npc.name].sound .. ', ' .. r.tone, keep = true, topic = 'reaction', mood = when,
        coords = GetEntityCoords(ped), range = 10.0,
    })
    return true
end

-- gesture -> which sound, and how often out of 100
local GESTURE_SOUND = {
    laugh = { 'laugh', 80 }, shocked = { 'shock', 80 }, damn = { 'anger', 70 }, grunt = { 'anger', 60 },
    shrug = { 'doubt', 45 }, wave_off = { 'brush', 45 }, no = { 'brush', 35 }, nod = { 'agree', 35 }, easy = { 'calm', 50 },
}
--- The sound that goes with the gesture of an answer, not every time.
function EarlyGestureSound(playerId, conversation, gesture)
    local when = GESTURE_SOUND[gesture]
    if when and math.random(100) <= when[2] then EarlyReaction(playerId, conversation, when[1]) end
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

--- Says where to go, when somebody takes a job from him.
function EarlyGo(playerId, npc, questId)
    local line = npc and npc.early and pick(npc.id .. ':go:' .. questId, npc.early['go_' .. questId])
    if line then SpeakNPCLine(playerId, npc, line, 'job details') end
    return line
end

--- Answers with a written line. False: this one is for the model.
function EarlyAnswer(playerId, conversation, message)
    local npc = conversation.npc
    if not npc.early or (conversation.playerContext and conversation.playerContext.isCop) then return false end
    if HasPendingRequest and HasPendingRequest(playerId) then return false end
    local ask = EarlyAsk(message)
    if not ask or not (ANYONE[ask] or conversation.trustLevel == 'Stranger') then return false end
    if ask == 'work' then
        if npc.questSet then conversation.wantsWork = true end   -- his list opens when the talk is over
        -- the written lines send you to the first step; later on the model knows who is next
        local rung, who = nil, nil
        if NextStepFor then rung, who = NextStepFor(npc, conversation.identifier) end
        if rung and who.id ~= 'lenny' then return false end
    end
    conversation.early = conversation.early or {}
    if conversation.early[ask] then return false end
    local line = pick(npc.id .. ':' .. ask, withShared(ask, npc.early[ask]))
    if not line then return false end
    wasSaid(line)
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
    if conversation.waited then
        conversation.waited = false
        if math.random(100) <= 60 then EarlyReaction(playerId, conversation, 'wait') end
        return
    end
    if math.random(100) > 75 then
        EarlyReaction(playerId, conversation, 'wait')
        return
    end
    local used = conversation.waitUsed or {}
    conversation.waitUsed = used
    local open = {}
    local set = conversation.trustLevel == 'Stranger' and 'stranger' or 'known'
    for _, l in ipairs(withShared(set, sets[set])) do
        if not used[l] then open[#open + 1] = l end
    end
    if #open == 0 then return end
    local line = open[math.random(#open)]
    used[line], conversation.waited = true, true
    wasSaid(line)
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
    -- somebody else is talking with him
    if buddy.id and IsNPCLockedByOther and IsNPCLockedByOther(buddy.id, playerId) then return end
    if math.random(100) > chance then return end
    conversation.buddySpoke = true
    local line = pick(npc.id .. ':buddy', buddy.lines)
    SetTimeout(math.floor(#(after or '') / 14 * 1000) + 700, function()
        exports['dps-voice']:Say({
            npc = buddy.name, text = line, how = EarlyTone(buddy.name, line), keep = true, topic = 'buddy', mood = 'stranger',
            coords = vector3(at.coords.x, at.coords.y, at.coords.z), range = 10.0,
            turn = npc.name,   -- waits for the one you talk to, and the other way round
            ped = { model = joaat(at.model), look = playerId },
        })
        TriggerClientEvent('ai-npcs:client:buddyLine', playerId, line, npc.id, buddy.name, joaat(at.model), at.coords)
    end)
end

local chatOrder = {}   -- "pair:kind" -> numbers still to play, shuffled: nothing comes back before all were used
local function nextTalk(talks, kind)
    local key = talks.pair[1] .. ':' .. talks.pair[2] .. ':' .. kind
    local left = chatOrder[key]
    if not left or #left == 0 then
        left = {}
        for i = 1, #talks[kind] do left[i] = i end
        for i = #left, 2, -1 do
            local j = math.random(i)
            left[i], left[j] = left[j], left[i]
        end
        chatOrder[key] = left
    end
    return talks[kind][table.remove(left)]
end

--- Where the two of a pair stand and what they look like, or nil when they do not stand together.
local function pairSpots(talks)
    local a, b = GetNPCById(talks.pair[1]), GetNPCById(talks.pair[2])
    if not a or not b or not a.standsWith or not b.standsWith then return nil end
    return {
        [talks.pair[1]] = { name = a.name, at = b.standsWith.coords, model = b.standsWith.model },
        [talks.pair[2]] = { name = b.name, at = a.standsWith.coords, model = a.standsWith.model },
    }
end

--- Says the lines of a talk one after the other and returns how long it takes. `go` is asked before every line.
local function sayTalk(talk, spots, turn, look, start, go)
    local at = start
    for _, l in ipairs(talk) do
        local one = spots[l[1]]
        SetTimeout(at, function()
            if not go() then return end
            exports['dps-voice']:Say({
                npc = one.name, text = l[2], how = EarlyTone(one.name, l[2]), keep = true, topic = 'chat', mood = 'anyone',
                coords = vector3(one.at.x, one.at.y, one.at.z), range = 12.0, turn = turn,
                ped = { model = joaat(one.model), look = look },
            })
        end)
        at = at + math.floor(#l[2] / 14 * 1000) + 350
    end
    return at
end

--- The friend next to him has an opinion on the player, and he answers it.
function EarlyAside(playerId, conversation, after)
    local npc, said = conversation.npc, conversation.messageCount or 0
    if GetResourceState('dps-voice') ~= 'started' or (conversation.playerContext and conversation.playerContext.isCop) then return end
    if said - (conversation.asideAt or 0) < 3 or math.random(100) > 55 then return end
    for _, talks in ipairs(EarlyChats or {}) do
        local other = talks.pair[1] == npc.id and talks.pair[2] or talks.pair[2] == npc.id and talks.pair[1]
        if other then
            local spots = not IsNPCLockedByOther(other, playerId) and pairSpots(talks)
            if not spots then return end
            conversation.asideAt = said
            sayTalk(nextTalk(talks, 'about'), spots, npc.name, playerId, math.floor(#(after or '') / 14 * 1000) + 600, function()
                -- the player went on talking or left: the moment is gone
                return conversation.messageCount == said and GetNPCLockOwner(npc.id) == playerId
            end)
            return
        end
    end
end

--- Two who stand together and are left alone talk to each other, for whoever walks by.
CreateThread(function()
    local quietTill = {}
    while true do
        Wait(5000)
        local now = GetGameTimer()
        for i, talks in ipairs(GetResourceState('dps-voice') == 'started' and EarlyChats or {}) do
            local spots = (quietTill[i] or 0) <= now and pairSpots(talks)
            local a, b = talks.pair[1], talks.pair[2]
            local function free() return not GetNPCLockOwner(a) and not GetNPCLockOwner(b) end
            if spots and free() then
                local spot = vector3(spots[a].at.x, spots[a].at.y, spots[a].at.z)
                for _, id in ipairs(GetPlayers()) do
                    local ped = GetPlayerPed(id)
                    if ped ~= 0 and #(GetEntityCoords(ped) - spot) <= 12.0 then
                        local long = sayTalk(nextTalk(talks, 'street'), spots, a .. '+' .. b, nil, 0, free)
                        quietTill[i] = now + long + math.random(25000, 60000)
                        break
                    end
                end
            end
        end
    end
end)

--- Every written line of everybody who has them, for the recorder.
function EarlyAll()
    local out = {}
    local function add(npc, topic, mood, lines)
        for _, l in ipairs(type(lines) == 'table' and lines or { lines }) do
            out[#out + 1] = { npc = npc.name, text = l, how = EarlyTone(npc.name, l), topic = topic, mood = mood, replace = true }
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
        for key, lines in pairs(p.early) do
            if key:sub(1, 3) == 'go_' then add(p, 'job details', 'anyone', lines) end
        end
        add(p, 'waiting', 'stranger', p.early.wait.stranger)
        add(p, 'waiting', 'known', p.early.wait.known)
        add(p, 'set answer', 'anyone', p.lines)
        if EarlyTones and EarlyTones[p.name] then
            for _, l in ipairs(EarlyTones.shared) do add(p, (l[1] == 'stranger' or l[1] == 'known') and 'waiting' or l[1], ANYONE[l[1]] and 'anyone' or l[1], l[2]) end
            local sounds = {}
            for _, list in ipairs({ EarlyTones.reactions, EarlyTones[p.name].own or {} }) do
                for _, r in ipairs(list) do sounds[#sounds + 1] = r end
            end
            for _, r in ipairs(sounds) do
                out[#out + 1] = { npc = p.name, text = r.words, how = EarlyTones[p.name].sound .. ', ' .. r.tone, topic = 'reaction', mood = r.when, replace = true }
            end
        end
        if p.early.buddy then add(p.early.buddy, 'buddy', 'stranger', p.early.buddy.lines) end
    end
    for _, talks in ipairs(EarlyChats or {}) do
        for _, kind in ipairs({ 'street', 'about' }) do
            for _, talk in ipairs(talks[kind]) do
                for _, l in ipairs(talk) do add(People[l[1]], 'chat', 'anyone', l[2]) end
            end
        end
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
