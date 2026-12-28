Config = {}

-----------------------------------------------------------
-- Trust/Reputation System
-----------------------------------------------------------
Config.Trust = {
    enabled = true,
    -- Trust levels and what they unlock
    levels = {
        { name = "Stranger", minTrust = 0, maxTrust = 10 },
        { name = "Acquaintance", minTrust = 11, maxTrust = 30 },
        { name = "Trusted", minTrust = 31, maxTrust = 60 },
        { name = "Inner Circle", minTrust = 61, maxTrust = 100 }
    },
    -- How trust is earned
    earnRates = {
        conversation = 1,       -- Per successful conversation
        goodStory = 3,          -- On top of it when the player said at least goodStoryLines things
        goodStoryLines = 6,
        payment = 5,            -- Per payment made
        correctItem = 10,       -- Bringing requested item
        repeatVisit = 2,        -- Coming back to same NPC
        referral = 15           -- Referred by another NPC
    },
    -- Trust decay (per real day of inactivity)
    decayRate = 2,
    decayCheckInterval = 86400000 -- 24 hours in ms
}

-----------------------------------------------------------
-- Intel/Clue System
-----------------------------------------------------------
Config.Intel = {
    -- Price ranges for intel by category
    prices = {
        low = { min = 500, max = 2000 },
        medium = { min = 2000, max = 10000 },
        high = { min = 10000, max = 50000 },
        premium = { min = 50000, max = 200000 }
    },
    -- Trust requirements for intel tiers
    trustRequirements = {
        rumors = 0,          -- Anyone can hear rumors
        basic = 10,          -- Basic info needs some trust
        detailed = 30,       -- Detailed intel needs more
        sensitive = 60,      -- Sensitive stuff needs high trust
        exclusive = 80       -- Exclusive intel needs inner circle
    },
    -- Cooldowns for intel (prevent farming)
    cooldowns = {
        rumors = 300000,      -- 5 minutes
        basic = 600000,       -- 10 minutes
        detailed = 1800000,   -- 30 minutes
        sensitive = 3600000,  -- 1 hour
        exclusive = 7200000   -- 2 hours
    }
}

-----------------------------------------------------------
-- Movement/Patrol System
-----------------------------------------------------------
Config.Movement = {
    enabled = true,
    -- Types of movement patterns
    patterns = {
        stationary = { move = false },
        wander = {
            move = true,
            radius = 20.0,       -- Wander radius from home
            minWait = 30000,     -- Min time at each spot
            maxWait = 120000     -- Max time at each spot
        },
        patrol = {
            move = true,
            useWaypoints = true, -- Uses defined waypoints
            waitAtPoints = 60000 -- Time at each waypoint
        },
        schedule = {
            move = true,
            timeBasedLocations = true -- Different spots at different times
        }
    }
}

-----------------------------------------------------------
-- Interaction Settings
-----------------------------------------------------------
Config.Interaction = {
    distance = 3.0,
    cooldown = 3000,              -- Cooldown between messages (ms)
    maxConversationLength = 15,   -- Max exchanges per conversation
    showSubtitles = true,
    idleTimeout = 900000,         -- Safety only (15 min). Talks end when the player walks off, not on a timer (client watch).
    modelGreeting = true,         -- The opening line comes from the model with memory in front of it
    -- Payment integration
    paymentMethods = {
        cash = true,
        bank = false,    -- Set to true if you want bank payments
        crypto = false   -- Set to true for crypto payments
    }
}

-----------------------------------------------------------
-- Player Context Settings
-----------------------------------------------------------
Config.PlayerContext = {
    -- What player info to include in NPC context
    includeJob = true,
    includeJobGrade = true,
    includeMoney = true,         -- Cash amount affects NPC behavior
    includeItems = true,         -- Certain items change NPC reactions
    includeGang = true,          -- Gang affiliation (if using gang system)
    includeCriminalRecord = true, -- Police records affect reactions

    -- Jobs that make NPCs suspicious
    suspiciousJobs = {
        "police", "sheriff", "statepolice", "ranger",
        "roxwoodpd", "paletopd", "sandypd", "fbi", "doj"
    },

    -- Items that unlock special dialogue
    specialItems = {
        -- Drugs unlock drug dealer talk
        drugs = {"weed", "coke", "meth", "crack", "oxy", "lean"},
        -- Weapons make some NPCs nervous, others respectful
        weapons = {"weapon_pistol", "weapon_smg", "weapon_rifle"},
        -- Tools suggest criminal intent
        crimeTools = {"lockpick", "thermite", "laptop", "drill"},
        -- Money items
        valuables = {"goldbar", "diamond", "rolex", "cash_bag"}
    }
}

-----------------------------------------------------------
-- Debug Settings
-----------------------------------------------------------
Config.Debug = {
    enabled = false,
    printResponses = true,
    printPlayerContext = false
}

-----------------------------------------------------------
-- Talking NPCs this script places by itself. Empty: every talking NPC belongs to another
-- script, which hands it over with RegisterExternalNPC. Back stories never go in this file,
-- because every player downloads it.
-----------------------------------------------------------
Config.NPCs = {}
