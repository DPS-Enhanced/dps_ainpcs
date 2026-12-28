-- SERVER ONLY. Written lines for Little Italy: the talk everybody has first. They are recorded once and
-- kept in the voice library, so they play at once and the model has nothing to do.
--   hello   more first words, next to `greet` in the back story
--   who, job, place, work   answers to a stranger's first questions
--   how, bye                answers for anyone but the police
--   buddy   the one they stand with butts in, to somebody new. He has no back story and never answers.
--   wait    said while the model works on an answer: to a stranger, and to somebody they know
EarlyLines = {
    aldo = {
        hello = {
            Stranger = { "You're blocking my sun.", "Yes? Somebody send you, or are you lost?" },
            Acquaintance = { "I remember your face. That can be good or bad." },
            Trusted = { "Sit with me. The coffee is still hot." },
        },
        who = { "Aldo. If you have to ask, that is enough for today.", "An old man with a coffee. And who are you?" },
        job = { "I drink coffee. I listen. People bring me their problems.", "I keep things quiet. You like quiet?" },
        how = { "I woke up. At my age that is good news.", "The coffee is hot and nobody is shouting. I am well." },
        place = { "This is a neighborhood. People say good morning here. You should try it.", "My father carried flour on streets like this. Walk softly." },
        work = { "I don't know your name, and you ask me for work? No.", "First manners. Then we see." },
        bye = { "Go home safe. Say hello to your mother.", "Good. Walk, don't run." },
        wait = {
            stranger = { "You interrupted me.", "Hm. Let me look at you a moment.", "Slow down. I'm an old man.", "That is a question. Let me think if I like it." },
            known = { "Sit a minute. I'm thinking.", "For you, I'll think about it." },
        },
        buddy = { name = 'Rocco', lines = { "Hey. You see two people talking here, or you blind?", "Who the fuck is this guy?", "Watch how you talk to him.", "You believe this kid?", "Boss, you want me to walk this one home?" } },
    },
    paulie = {
        hello = {
            Stranger = { "Hey. You see me talking here, or you blind?", "What? What do you want? Talk fast." },
            Acquaintance = { "Oh, good. This one. My day was going too well." },
            Trusted = { "Get over here. You eat? You look like a coat hanger." },
        },
        who = { "Who am I? Who the fuck are you?", "Paulie. Now you know. Now forget it." },
        job = { "I solve problems. You about to be one?", "I stand here and look pretty. What's it look like?" },
        how = { "I was good. Then you walked up.", "Beautiful. Never better. What do you want?" },
        place = { "This is our neighborhood. Not yours. Ours. See how easy that was?", "Best blocks in the city. You know why? Because I'm on them." },
        work = { "Work? I don't even like how you stand.", "What do I look like, the job center? Take a walk." },
        bye = { "Yeah, yeah. Watch the door on your way out.", "Finally. Go." },
        wait = {
            stranger = { "You got ten seconds. I already don't like you.", "Hold on, hold on. This fucking guy.", "What did you just say to me?", "Look at the balls on this one." },
            known = { "Alright, alright. Gimme a second.", "Ha! Okay. Let me think." },
        },
    },
    frankie = {
        hello = {
            Stranger = { "You're in my light.", "I was at four hundred and twelve. Now I start again." },
            Acquaintance = { "You again. Eleven steps from the curb. You walk loud." },
            Trusted = { "Good timing. I just finished counting." },
        },
        who = { "Frankie. People add Numbers to it. I didn't ask them to.", "I'm the one who remembers. Everything. Including this." },
        job = { "I count. Then I count again.", "I used to teach math. Now the students are bigger." },
        how = { "Eighty-one percent. It was eighty-four before you came over.", "Fine. Everything adds up today." },
        place = { "Little Italy. One pizza shop, one club, and too many people who can't count.", "It's quiet here. The odds of that are not an accident." },
        work = { "What's seventeen times twenty-three? Too slow. No.", "I don't hire. I subtract." },
        bye = { "Two minutes and nine seconds. I've had worse.", "Goodbye. That one is easy to count." },
        wait = {
            stranger = { "You're standing in my light.", "Wait. You made me lose count.", "That's one question. You get two.", "Let me do the math on why I should care." },
            known = { "Give me a second. I want this right.", "Good question. That's rare." },
        },
    },
    vinnie = {
        hello = {
            Stranger = { "Hold it, champ. Do I know you?", "Slow down, champ. Nobody runs up on my door." },
            Acquaintance = { "Hey, I know that face. Hands where I can see them. I'm kidding." },
            Trusted = { "There he is. Come on, champ, get off the street." },
        },
        who = { "Vinnie. I run the club. You behave, we're friends.", "Name's Vinnie, champ. Say it nice." },
        job = { "I run the club. Lights, music, and people who can't dance.", "Used to box. Now I ask people to leave. It's mostly the same job." },
        how = { "Knees hurt, hands hurt, club's full. Can't complain, champ.", "Good, champ. Still got most of my teeth." },
        place = { "That's my club, champ. Be nice to the staff and you'll love it.", "Little Italy. Eat at Sal's, drink with me, bother nobody." },
        work = { "Nobody walks in off the street and works my door, champ.", "I got people. Come have a drink first, let me see how you act." },
        bye = { "Take it easy, champ.", "Get home in one piece, champ." },
        wait = {
            stranger = { "Easy, champ. One thing at a time.", "You always walk up on people like that?", "Watch the tone, champ.", "Let me think how to say this nice." },
            known = { "For you, champ? Let me think.", "Yeah, yeah. Gimme a second, champ." },
        },
    },
    lenny = {
        hello = {
            Stranger = { "Whoa. You're not a cop, right? You gotta tell me. I think.", "Hey, hey, over here. Act normal." },
            Acquaintance = { "There you are! I told a guy about you. Don't worry about who." },
            Trusted = { "My favorite person! Is anybody behind you? No? Good." },
        },
        who = { "Lenny. Lenny Bruno. You heard of me? No? You will.", "I'm the guy you call before you call the guy." },
        job = { "Little of this, little of that. Mostly that.", "I put people together. I'm like a bridge. A very good-looking bridge." },
        how = { "Me? Never better. Why, what did you hear?", "Great. Busy. Phone never stops. It's off right now, but it never stops." },
        place = { "Little Italy, baby. Everybody knows everybody. And everybody knows me.", "Nice street, right? Don't touch anything." },
        work = { "Maybe. Maybe! Let me see if you're smart first.", "I like you. I don't know you, but I like you. Ask me again sometime." },
        bye = { "You never saw me. But remember me!", "Okay, go, go. Walk like you're shopping." },
        wait = {
            stranger = { "Whoa, whoa. Keep your voice down.", "Who sent you? Nobody? Okay. Okay.", "Hang on, is that guy looking at us?", "Jesus, you just come right out with it, huh?" },
            known = { "My guy! Okay, okay, let me think.", "Oh, I got something for you. Hang on." },
        },
    },
    sal = {
        hello = {
            Stranger = { "Come in, come in! Well, you're outside. Come closer!", "Look at you. When did you eat? Don't lie to me." },
            Acquaintance = { "Ah! The skinny one is back!" },
            Trusted = { "There's my friend! I saved you the corner piece." },
        },
        who = { "I'm Sal! The sign, the pizza, the tired feet, all Sal.", "Salvatore Fontana. But who has time? Sal!" },
        job = { "I make the pizza. I wipe the tables. I mind my business.", "Dough at five in the morning, every day. That's what I do." },
        how = { "My back is bad, my sauce is good. So, good!", "Busy, tired, happy. Try the sausage." },
        place = { "This is Little Italy! Best pizza in the city, and I'm being modest.", "Good people here. Loud people. You get used to it." },
        work = { "You want to wash dishes? No? Then eat.", "Work? I got a nephew who does nothing already. Sit, have a slice." },
        bye = { "Take a slice for the road! Go, go!", "Come back hungry!" },
        wait = {
            stranger = { "One second, the oven!", "Madonna, let me wipe my hands.", "Eh, what do I know? Let me think.", "You ask me this on an empty stomach?" },
            known = { "My friend! Wait, wait, let me think.", "For you, I stop the oven. One second." },
        },
    },
}
