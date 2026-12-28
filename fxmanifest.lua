fx_version 'cerulean'
games { 'gta5', 'gta5enhanced' }

name 'dps_ainpcs'
author 'DPS Enhanced'
description 'AI-powered NPC conversation system with trust, quests, and intel'
version '3.7.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

client_scripts {
    'client/main.lua',
    'client/spots.lua'            -- staff-set NPC spots laid over config.lua, and the /npcspots menu
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    '@dps_npc/shared/gangs.lua',  -- the roster needs it
    '@dps_npc/shared/roster.lua',
    'server/config_ai.lua',       -- the model, and the lines for when it is down
    'quests.lua',                 -- on the server only: players do not get to read the jobs
    'data/people/*.lua',          -- back stories: nobody talks without one
    'data/places.lua',            -- DPS 2026-09-27: real places a local NPC knows
    'server/main.lua',
    'server/systems/spots.lua',    -- staff-set NPC spots (database), laid over config.lua
    'server/systems/external.lua', -- NPCs another resource spawns (shop clerks), see RegisterExternalNPC
    'server/systems/memory.lua',  -- mold engine: what the NPC remembers about a character
    'server/systems/ledger.lua',  -- mold engine: what the NPC heard lately (city records as hearsay)
    'server/systems/facts.lua',   -- mold engine: written facts per trust tier
    'data/onmind.lua',            -- real-people pass: one thing on each NPC's mind per day
    'server/systems/situation.lua', -- real-people pass: where the NPC is, what it is doing, everyday basics
    'server/ai_handler.lua',
    'server/systems/early.lua',   -- the first talk, from written and recorded lines
    -- v2.5 Systems
    'server/systems/rumor_mill.lua',
    'server/systems/faction_trust.lua',
    'server/systems/npc_mood.lua',
    'server/systems/notifications.lua',
    'server/systems/intel.lua',
    'server/systems/coop_quests.lua',
    'server/systems/interrogation.lua',
    'server/systems/discord_logs.lua',
    -- v2.6 quest engine (must load after main.lua + faction_trust for its globals/exports)
    'server/systems/quest_engine.lua',
    -- mold engine: ladders (data first, then the engine; needs quest_engine + main.lua globals)
    'data/ladders.lua',
    'server/systems/ladders.lua'
}

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js'
}

lua54 'yes'

dependencies {
    'ox_lib',
    'ox_target',
    'ox_inventory',
    'oxmysql',
    'qbx_core',
    'dps_core',
    'dps_npc'
}

-- Exports for other resources
exports {
    -- Trust (Individual NPC)
    'GetPlayerTrustWithNPC',
    'AddPlayerTrustWithNPC',
    'SetPlayerTrustWithNPC',

    -- Faction Trust (v2.5)
    'GetNPCFaction',
    'GetFactionTrust',
    'AddFactionTrust',
    'RecordFactionKill',
    'GetNPCFactionView',
    'BuildFactionContext',

    -- Rumor Mill (v2.5)
    'RecordPlayerAction',
    'GetRumorsAboutPlayer',
    'BuildRumorContext',

    -- NPC Mood (v2.5)
    'GetNPCMood',
    'SetNPCTempMood',
    'SetGlobalMoodEvent',
    'BuildMoodContext',

    -- Notifications (v2.5)
    'CreateNPCNotification',
    'SendIntelNotification',
    'SendQuestNotification',
    'SendDebtReminder',
    'SendWarningNotification',
    'SendOpportunityNotification',

    -- Intel (v2.5)
    'CreateIntel',
    'GetAvailableIntel',
    'PurchaseIntel',
    'BuildIntelContext',
    'GenerateIntelForNPC',

    -- Co-op Quests (v2.5)
    'CreateCoopQuest',
    'JoinCoopQuest',
    'LeaveCoopQuest',
    'StartCoopQuest',
    'UpdateCoopContribution',
    'CompleteCoopQuest',
    'CancelCoopQuest',
    'GetPlayerCoopQuests',
    'InviteToCoopQuest',

    -- Interrogation (v2.5)
    'CanInterrogate',
    'PerformInterrogation',
    'GetNPCResistance',

    -- Quests
    'OfferQuestToPlayer',
    'CompletePlayerQuest',
    'GetPlayerQuestStatus',
    -- Quest engine (v2.6)
    'GetOfferableQuests',
    'GrantQuestReward',

    -- Referrals
    'CreatePlayerReferral',
    'HasPlayerReferral',

    -- Debts
    'CreatePlayerDebt',
    'GetPlayerDebts',
    'PayPlayerDebt',

    -- Memories
    'AddNPCMemoryAboutPlayer',
    'GetNPCMemoriesAboutPlayer',

    -- Discord Logging
    'LogConversation',
    'LogTrustChange',
    'LogIntelPurchase',
    'LogQuestCompletion',
    'LogError',
    'FlushLogs'
}
