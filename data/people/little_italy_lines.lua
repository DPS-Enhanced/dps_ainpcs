-- SERVER ONLY. Written lines for Little Italy: the talk everybody has first. They are recorded once and
-- kept in the voice library, so they play at once and the model has nothing to do.
--   hello   more first words, next to `greet` in the back story
--   who, job, place, work   answers to a stranger's first questions
--   how, bye                answers for anyone but the police
--   buddy   the one they stand with butts in, to somebody new
--   wait    said while the model works on an answer: to a stranger, and to somebody they know
EarlyLines = {
    aldo = {
        hello = {
            Stranger = { "You're blocking my sun.", "Yes? Somebody send you, or are you lost?" },
            Acquaintance = { "I remember your face. That can be good or bad." },
            Trusted = { "Sit with me. The coffee is still hot." },
        },
        who = { "Aldo. If you have to ask, that is enough for today.", "An old man with a coffee. And who are you?" },
        job = { "I drink coffee. I listen. People bring me their problems.", "I keep things quiet. You fuck with quiet, you meet me." },
        how = { "I woke up. At my age that is good news.", "The coffee is hot and nobody is shouting. I am well." },
        place = { "This is a neighborhood. People say good morning here. You should try it.", "My father carried flour on streets like this. Walk softly." },
        work = { "I don't know your fucking name, and you ask me for work? No.", "You start at the bottom, like everybody. When my people say your name, you come back.", "You came to me first. That was a mistake. Go meet my people. Then we see." },
        bye = { "Go home safe. Say hello to your mother.", "Good. Walk, don't run." },
        wait = {
            stranger = { "You interrupted me.", "Hm. Let me look at you a moment.", "Slow down. I'm an old man.", "That is a question. Let me think if I like it." },
            known = { "Sit a minute. I'm thinking.", "For you, I'll think about it." },
        },
        buddy = { id = 'rocco', name = 'Rocco Santoro', lines = { "Hey. You see two people talking here, or you fucking blind?", "Who the fuck is this guy?", "Watch your fucking mouth, motherfucker. You know who that is?", "You believe this fucking kid?", "Boss, you want me to walk this asshole home?" } },
    },
    paulie = {
        hello = {
            Stranger = { "Hey. You see me talking here, or you fucking blind?", "What? What the fuck do you want? Talk fast." },
            Acquaintance = { "Oh, good. This motherfucker. My day was going too fucking well." },
            Trusted = { "Get the fuck over here. You eat? You look like a coat hanger." },
        },
        who = { "Who am I? Who the fuck are you?", "Paulie. Now you know. Now fucking forget it." },
        job = { "I solve problems. You about to be one, motherfucker?", "I stand here and look pretty. What the fuck's it look like?" },
        how = { "I was good. Then your ass walked up.", "Fucking beautiful. Never better. What do you want?" },
        place = { "This is our fucking neighborhood. Not yours. Ours. See how easy that was?", "Best fucking blocks in the city. You know why? Because I'm on them." },
        work = { "Work? I don't even like how you fucking stand.", "What do I look like, the fucking job center? Take a walk." },
        bye = { "Yeah, yeah. Don't let the door hit you in the ass.", "Fucking finally. Go." },
        wait = {
            stranger = { "You got ten seconds. I already don't like you.", "Hold on, hold on. This fucking guy. This motherfucker right here.", "What the fuck did you just say to me?", "Look at the balls on this motherfucker." },
            known = { "Alright, alright. Gimme a fucking second.", "Ha! You son of a bitch. Let me think." },
        },
    },
    rocco = {
        hello = {
            Stranger = { "Hands. Let me see the fucking hands.", "That your car? Why the fuck's it facing that way?" },
            Acquaintance = { "I know you. You walked past here twice yesterday, motherfucker." },
            Trusted = { "Get in here. You see anybody out there? No? Good." },
        },
        who = { "Rocco. That's all you fucking need.", "I'm the guy who's looking at you. Who the fuck are you?" },
        job = { "I watch. Doors, cars, motherfuckers like you.", "I keep people breathing. It's a full-time fucking job." },
        how = { "I slept two hours. It was fucking great.", "I'm not nervous. Who said I was nervous?" },
        place = { "This street? Three ways in, two ways out. Remember that shit.", "It's quiet here. I fucking hate quiet." },
        work = { "Work? I don't know who the fuck you talk to at night. No.", "First I find out who you are. That takes a while, motherfucker." },
        bye = { "Go straight. Don't stop at the fucking corner.", "Yeah. Keep your hands out of your pockets." },
        wait = {
            stranger = { "Hold on. You see that fucking car?", "Shh. Shut up a second.", "Why the fuck you want to know that?", "Who told you to ask me that?" },
            known = { "Wait. Let that guy walk past first.", "Okay. Okay, shit, lemme think." },
        },
    },
    frankie = {
        hello = {
            Stranger = { "You're in my light.", "I was at four hundred and twelve. Now I start the whole damn thing again." },
            Acquaintance = { "You again. Eleven steps from the curb. You walk like a goddamn horse." },
            Trusted = { "Good timing. I just finished counting." },
        },
        who = { "Frankie. People add Numbers to it. I didn't ask them to.", "I'm the one who remembers. Everything. Including this." },
        job = { "I count. Then I count again.", "I used to teach math. Now the students are bigger." },
        how = { "Eighty-one percent. It was eighty-four before you came over.", "Fine. Everything adds up today." },
        place = { "Little Italy. One pizza shop, one club, and too many assholes who can't count.", "It's quiet here. The odds of that are not an accident." },
        work = { "What's seventeen times twenty-three? Too fucking slow. No.", "I don't hire. I subtract." },
        bye = { "Two minutes and nine seconds. I've had worse.", "Goodbye. That one is easy to count." },
        wait = {
            stranger = { "You're standing in my light.", "Shit. You made me lose count.", "That's one question. You get two.", "Let me do the math on why I should give a shit." },
            known = { "Give me a second. I want this right.", "Good question. That's rare." },
        },
    },
    vinnie = {
        hello = {
            Stranger = { "Hold it, champ. Do I fucking know you?", "Slow the fuck down. Nobody runs up on my door, motherfucker." },
            Acquaintance = { "Hey, I know that face. Hands where I can see them. I'm kidding." },
            Trusted = { "Look at this motherfucker! Come on, champ, get off the street." },
        },
        who = { "Vinnie. I run the club. You don't fuck around, we're friends.", "Name's Vinnie, champ. Say it nice." },
        job = { "I run the club. Lights, music, and people who can't dance for shit.", "Used to box. Now I throw motherfuckers out. It's the same fucking job." },
        how = { "Knees are shit, hands are shit, club's full. Can't complain, champ.", "Good, champ. Still got most of my fucking teeth." },
        place = { "That's my club, champ. Fuck with my staff and I break your hand. Otherwise, you'll love it.", "Little Italy. Eat at Sal's, drink with me, don't fuck with nobody." },
        work = { "Nobody walks in off the fucking street and works my door, champ.", "I got people. Come have a drink first, let me see how you act." },
        bye = { "Take it easy, champ.", "Get home in one piece, champ." },
        wait = {
            stranger = { "Easy, champ. One fucking thing at a time.", "You always walk up on people like that? Good way to lose teeth.", "Watch your fucking tone, champ.", "Let me think how to say this nice." },
            known = { "For you, champ? Let me think.", "Yeah, yeah. Gimme a second, champ." },
        },
    },
    lenny = {
        hello = {
            Stranger = { "Oh fuck. You're not a cop, right? You gotta tell me. I think.", "Hey, hey, over here. Act fucking normal." },
            Acquaintance = { "There you are! I told a guy about you. Don't worry about who." },
            Trusted = { "My favorite person! Is anybody behind you? No? Good." },
        },
        who = { "Lenny. Lenny fucking Bruno. You heard of me? No? You will.", "I'm the motherfucker you call before you call the guy." },
        job = { "Little of this, little of that. Mostly that.", "I put people together. I'm like a bridge. A very good-looking fucking bridge." },
        how = { "Me? Never better. Why, what the fuck did you hear?", "Great. Busy. Phone never stops. It's off right now, but it never stops." },
        place = { "Little Italy, baby. Everybody knows everybody. And everybody knows me.", "Nice street, right? Don't touch shit." },
        work = { "I got something small. Ask me about work. And keep your fucking voice down.", "You want in? Everybody wants in. Start small, ask me about work." },
        bye = { "You never saw me. But remember me!", "Okay, go, go. Walk like you're fucking shopping." },
        wait = {
            stranger = { "Whoa, whoa. Keep your fucking voice down.", "Who the fuck sent you? Nobody? Okay. Okay.", "Oh shit, is that guy looking at us?", "Jesus Christ, you just come right the fuck out with it, huh?" },
            known = { "My guy! Okay, okay, shit, let me think.", "Oh, I got something for you. Hang on." },
        },
    },
    sal = {
        hello = {
            Stranger = { "Come in, come in! Well, you're outside. Come closer!", "Look at you. When did you eat? Don't lie to me." },
            Acquaintance = { "Ah! The skinny one is back!" },
            Trusted = { "There's my friend! I saved you the corner piece." },
        },
        who = { "I'm Sal! The sign, the pizza, the tired feet, all Sal.", "Salvatore Fontana. But who has time? Sal!" },
        job = { "I make the pizza. I wipe the tables. I mind my business.", "Dough at five in the goddamn morning, every day. That's what I do." },
        how = { "My back is shit, my sauce is good. So, good!", "Busy, tired, happy. Try the sausage." },
        place = { "This is Little Italy! Best pizza in the city, and I'm being modest.", "Good people here. Loud bastards. You get used to it." },
        work = { "You want to wash dishes? No? Then eat.", "Work? I got a nephew who does shit already. Sit, have a slice." },
        bye = { "Take a slice for the road! Go, go!", "Come back hungry!" },
        wait = {
            stranger = { "Shit, the oven! One second!", "Madonna, let me wipe my hands.", "Eh, what do I know? Let me think.", "You ask me this on an empty stomach?" },
            known = { "My friend! Wait, wait, let me think.", "For you, I stop the oven. One second." },
        },
    },
}
