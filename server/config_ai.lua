-- SERVER ONLY. Where the model is, how it answers, and what is said when it is down.
-- The address and the key are read from server.cfg with `set`, never `setr`:
--   set dps_ai_url "http://address:11434"
--   set dps_ai_model "model:tag"
--   set dps_ai_key ""
Config.AI = {
    provider = GetConvar('dps_ai_provider', 'ollama'),   -- ollama, openai or anthropic
    apiUrl = GetConvar('dps_ai_url', ''),                -- empty: NPCs use their written lines only
    apiKey = GetConvar('dps_ai_key', ''),
    model = GetConvar('dps_ai_model', ''),
    maxTokens = 120,          -- a spoken reply is one or two sentences
    temperature = 0.9,
    contextLength = 8192,
    repeatPenalty = 1.15,     -- small models loop without it
    ollamaNativeApi = true,

    globalBudget = {
        enabled = true,
        maxTokensPerMinute = 2000,   -- for the whole server
    },
}

-----------------------------------------------------------
-- Mold engine (2026-09-27): memory and city ledger
-----------------------------------------------------------
Config.Memory = {
    maxLines = 5,            -- memories read into the prompt
    talkSummary = true,      -- one extra model call after a talk writes a one-line memory
    minMessages = 2,         -- talks shorter than this are not remembered
    summaryMaxTokens = 60,
    summaryExpiresDays = 30,
}

Config.Ledger = {
    maxLines = 6,            -- lines of "what you heard lately"
    hours = 48,              -- how far back the dispatch feed reaches
}

-----------------------------------------------------------
-- Voice IDs for ElevenLabs (customize per NPC type)
-----------------------------------------------------------
Config.Voices = {
    male_gruff = "VR6AewLTigWG4xSOukaG",      -- Arnold
    male_calm = "ErXwobaYiN019PkySvjV",        -- Antoni
    female_young = "21m00Tcm4TlvDq8ikWAM",    -- Rachel
    female_mature = "EXAVITQu4vr4xnSDxMaL",   -- Bella
    male_old = "GBv7mTt0atIp3Br8iCZE",        -- Thomas
    male_street = "TxGEqnHWrfWFTfGW9XjX",     -- Josh
    female_street = "jBpfuIE2acCO8z3wKNLl"    -- Gigi
}

-----------------------------------------------------------
-- Fallback Responses (used when AI API fails or times out)
-----------------------------------------------------------
Config.FallbackResponses = {
    -- Generic fallbacks for any NPC type
    generic = {
        "*scratches head* What were we talking about again?",
        "*looks around nervously* I... forgot what I was saying.",
        "Hmm? Sorry, got distracted for a second there.",
        "*clears throat* Anyway, what did you want to know?",
        "*shifts weight* My mind wandered for a bit there...",
    },
    -- For criminal/underground NPCs
    criminal = {
        "*glances around* Can't talk right now, too many eyes.",
        "*lowers voice* Not a good time. Come back later.",
        "I don't know nothing about nothing, capisce?",
        "*shrugs* Street's been quiet. Nothing to report.",
        "*spits* Ask someone else, I got my own problems.",
    },
    -- For legitimate/professional NPCs
    legitimate = {
        "I'm sorry, I'm quite busy at the moment.",
        "*checks phone* I have another appointment, can we continue later?",
        "Is there something specific I can help you with?",
        "*smiles politely* Why don't we pick this up another time?",
        "I'm not sure I understand what you're asking.",
    },
    -- For service industry NPCs (bartenders, etc)
    service = {
        "How can I help you today?",
        "*nods* What can I get for you?",
        "Need anything else?",
        "*wipes counter* Just let me know if you need something.",
        "Anything on your mind?",
    },
    -- For when API is actually down/erroring
    api_error = {
        "*holds head* Sorry, not feeling well right now. Come back later.",
        "*waves dismissively* Bad timing, friend. Maybe later.",
        "*turns away* I've got nothing for you today.",
        "*sighs* Too much on my mind right now. Another day.",
        "*looks tired* Not now. I need a break.",
    }
}
