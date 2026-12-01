import '../dialogue/dialogue_model.dart';

class CutsceneDialogue {
  static final Map<String, List<DialogueLine>> scripts = {
    'scene2_leave_office': [
      DialogueLine(
          speaker: 'James', text: "An early leave."),
      DialogueLine(
          speaker: 'James', text: "I can't remember the last time."),
      DialogueLine(
          speaker: 'James',
          text: "Hadel's probably at the cafe by now..."),
      DialogueLine(
          speaker: 'James', text: " I should go and see him."),
      DialogueLine(
          speaker: 'James',
          text: "Hope hes paying, i dont have anything right now."),
    ],

    'scene6_bed_hungry': [
      DialogueLine(
          speaker: 'James',
          text: "I haven't eaten all day..."),
      DialogueLine(
          speaker: 'James',
          text: "I should check the fridge before I try to sleep."),
      DialogueLine(
          speaker: 'James',
          text: "I gotta have atleast a morsel of food."),
    ],
    'scene6_fridge_early': [
      DialogueLine(
          speaker: 'James',
          text: "I'm too tired to think about food."),
      DialogueLine(
          speaker: 'James',
          text: "Maybe I should lie down first."),
    ],
    'scene6_bed_notyet': [
      DialogueLine(speaker: 'James', text: "My stomach won't let me sleep. Fridge first."),
    ],

    'scene4_cafe_hadel': [
      DialogueLine(
          speaker: 'Hadel',
          text: "How's everything been?"),
      DialogueLine(
          speaker: 'Hadel',
          text: "It's been a week since we met."),
      DialogueLine(
          speaker: 'James',
          text:
          'Things have been... alright.'),
      DialogueLine(
          speaker: 'James',
          text:
          'You know how it is.'),
      DialogueLine(
          speaker: 'James',
          text:
          'Working your backside off to make some money.'),
      DialogueLine(
          speaker: 'Hadel',
          text:
          "Yeah, I've got some stuff to share too."),
      DialogueLine(
          speaker: 'Hadel',
          text:
          "Work has been a pain in my backside."),
      DialogueLine(
          speaker: 'Hadel',
          text:
          "Like literally."),
      DialogueLine(
          speaker: 'James',
          text:
          "The hell does bro mean?"),
      DialogueLine(
          speaker: 'Hadel',
          text:
          'We signed with multiple agencies at work.'),
      DialogueLine(
          speaker: 'Hadel',
          text:
          'So we are basically in the trenches.'),
      DialogueLine(
          speaker: 'James',
          text: "Your boss sounds horrendous."),
      DialogueLine(speaker: 'Hadel', text: 'How come?'),
      DialogueLine(
          speaker: 'James',
          text:
          'My boss is usually pretty lenient and understanding.'),
      DialogueLine(
          speaker: 'James',
          text:
          'Doesnt change how i have practically nothing to my name though.'),
      DialogueLine(
          speaker: 'James',
          text:
          'The interest on my loan has increased.'),
      DialogueLine(
          speaker: 'James',
          text:
          'I dont think ill ever have any stability Hadel.'),
      DialogueLine(
          speaker: 'Hadel',
          text:
          "It's not that bad... I, I mean, my interest had also increased slightly."),
      DialogueLine(
          speaker: 'Hadel',
          text:
          "I've been struggling to eat even a morsel."),
      DialogueLine(
          speaker: 'Hadel',
          text:
          "Also, the food bank we always drive to might close down due to lack of funding in their small town."),
      DialogueLine(
          speaker: 'Hadel',
          text:
          "We might gotta lowkey go to a drive to a completely different city every week."),
      DialogueLine(
          speaker: 'James', text: "Have you ever considered giving up?"),
      DialogueLine(
          speaker: 'James', text: "Is it even worth it?"),
      DialogueLine(
          speaker: 'James', text: "There's nowhere to turn for help anymore."),
      DialogueLine(
          speaker: 'Hadel', text: 'Dont be like that James.'),
      DialogueLine(
          speaker: 'Hadel', text: 'Every tunnel, will always have an exit.'),
      DialogueLine(
          speaker: 'James',
          text: "I guess your right."),
      DialogueLine(
          speaker: 'James',
          text: "I dont know how much more i can bear."),
      DialogueLine(
          speaker: 'James',
          text: "Life is morseless to everyone."),
      DialogueLine(
          speaker: 'Hadel',
          text:
          "Hey look, if your landlord kicks you out, you can temporarily stay at my place."),
      DialogueLine(
          speaker: 'James', text: 'I have no idea where you live bruh.'),
      DialogueLine(
          speaker: 'Hadel',
          text:
          "Let's hope I don't have to tell you. Have you finished your coffee?"),
      DialogueLine(speaker: 'James', text: 'Yes.'),
      DialogueLine(speaker: 'Hadel', text: 'Its on me.'),
      DialogueLine(speaker: 'James', text: 'Youve always had my back man, appreciate you.'),
      DialogueLine(speaker: 'James', text: 'Ill head out first bro, see ya.'),
      DialogueLine(
        speaker: 'James',
        text: 'You too bruh.',
        setFlag: 'cafe_complete',
        setScene: 5,
      ),
    ],

    'scene5_paranoia': [
      DialogueLine(
        speaker: 'James',
        text: 'AHH!',
        triggerJumpscare: true,
        jumpscareAsset: 'assets/images/Jumpscare.png',
        audioAsset: 'jumpscare.wav',
      ),
      DialogueLine(
          speaker: 'James',
          text:
          "I can't get this out of my head! it's been bothering me for so long."),
      DialogueLine(
          speaker: 'James',
          text:
          "It's been bothering me for so long."),
      DialogueLine(speaker: 'James', text: 'Should I be getting worried?'),
      DialogueLine(
          speaker: 'James',
          text:
          'Hadel did say I should visit a therapist, so did the receptionist.'),
      DialogueLine(
          speaker: 'James',
          text:
          'The receptionist is a weirdo though, should I really be listening to her?'),
      DialogueLine(
          speaker: 'James',
          text:
          "It's probably just a weird sleep paralysis demon thing."),
      DialogueLine(
          speaker: 'James',
          text:
          "Without the sleep paralysis."),
      DialogueLine(
          speaker: 'James',
          text:
          "That dream couldn't possibly mean anything, right?"),
      DialogueLine(
          speaker: 'James',
          text:
          "Right?"),
      DialogueLine(
          speaker: 'James',
          text:
          "Talking to myself is probably a issue in and of itself."),
      DialogueLine(
        speaker: 'James',
        text:
        "Why am I even wondering if the dream means anything, I'm just pathetic.",
        setScene: 6,
      ),
    ],

    'scene6_dream_bank': [
      DialogueLine(speaker: 'James', text: 'What... is this?'),
      DialogueLine(
          speaker: 'Hadel', text: "I'm here to pay my monthly term."),
      DialogueLine(
          speaker: 'Banker',
          text: 'Okay Hadel, your amount this month is £2301.92.'),
      DialogueLine(
          speaker: 'Hadel',
          text:
          "That's a lot of money, haha, here it is."),
      DialogueLine(
          speaker: 'Hadel',
          text:
          "I already requested for his interest to be raised, he's on his last legs haha."),
      DialogueLine(
        speaker: 'Hadel',
        text:
        "Could you guys try to keep it constant for a while?",
      ),
      DialogueLine(
        speaker: 'Hadel',
        text:
        "Another rise and I won't be able to keep up.",
        setScene: 7,
      ),
    ],

    'scene7_wake': [
      DialogueLine(speaker: 'James', text: 'Was... no...'),
      DialogueLine(
          speaker: 'James', text: 'Was that my payments he had in his hand?'),
      DialogueLine(
          speaker: 'James',
          text:
          'I worked so hard though, how could he just use my money like that?'),
      DialogueLine(
          speaker: 'James',
          text: 'I trusted him.'),
      DialogueLine(
          speaker: 'James',
          text: 'Can I really not trust anyone anymore?'),
      DialogueLine(
        speaker: 'James',
        text: "It's just a dream James, just a dream.",
        setFlag: 'woke_from_bank_dream',
        setScene: 8,
      ),
    ],

    'scene8_go_to_work': [
      DialogueLine(
          speaker: 'James',
          text: "Nothing in the fridge still. I may as well just go to work."),
    ],
    'scene8_fridge_empty': [
      DialogueLine(
          speaker: 'James',
          text: "Still nothing but ketchup. I may as well just go to work."),
    ],
    'receptionist_idle': [
      DialogueLine(speaker: 'Receptionist', text: 'Have a good day.'),
    ],

    'scene9_research': [
      DialogueLine(
          speaker: 'James',
          text:
          'About last night, should I really check if my friend did that?'),
      DialogueLine(
          speaker: 'James',
          text:
          'It was just a dream probably. But... it wouldn’t hurt to check.'),
      DialogueLine(
          speaker: 'James',
          text:
          'Damn im a terrible friend.'),
      DialogueLine(
          speaker: 'James',
          text:
          'Alright so lets see, hm...'),
      DialogueLine(
          speaker: 'James',
          text: "These are all the records of where hes lived..."),
    ],

    'scene9_research_completed': [
      DialogueLine(
          speaker: 'James',
          text: "Found it!"),
      DialogueLine(
          speaker: 'James',
          text: "That's... not that far actually. I'll head to his after work."),
      DialogueLine(
          speaker: 'James',
          text: "All if have to do... is follow the roads after the cafe."),
      DialogueLine(
          speaker: 'James',
          text: "Its the second to last house before the place where road networks is blocked."),
    ],

    'scene9_boss_checkin' : [
      DialogueLine(
        speaker: 'Boss',
        text:
        'I just saw you completed the spreadsheet matrices, good work today. Rest well.',
        setFlag: 'found_hadels_address',
        setScene: 10,
      ),
    ],

    'scene13_confront': [
      DialogueLine(
          speaker: 'Man with Bat',
          text:
          'Stop there or else I’ll... oh you must be James. I’ve heard great, great things about you.'),
      DialogueLine(
          speaker: 'Man with Bat',
          text:
          "I heard what you did up there, it was marvellous, brilliant. But you can't let these witnesses leave freely, we have to cover up everything don't we? Here, come on, deprive them of their existence, it only makes sense."),
      DialogueLine(
          speaker: 'James',
          text:
          "I... Hadel didn't tell me he had a family? Yeah... these are just witnesses."),
      DialogueLine(
          speaker: 'Man with Bat',
          text:
          'Exactly, exactly! These guys... just wanted to get the last bit of your wages. Finish them.'),
      DialogueLine(speaker: 'Mother', text: "Don't...!"),
    ],

    // Basement in the dark (second half): played by dark_explanation
    'scene13_explanation': [
      DialogueLine(
          speaker: 'Man with Bat', text: 'Haha... how foolish you are James.'),
      DialogueLine(speaker: 'James', text: 'What do you mean?'),
      DialogueLine(
          speaker: 'Man with Bat',
          text:
          'You really think your weak friend over there wanted to steal from you? His heart is too... pure and fragile for that.'),
      DialogueLine(speaker: 'James', text: 'So... what... who are you?'),
      DialogueLine(
          speaker: 'Man with Bat',
          text:
          "I kept his family hostage for... less than two years, until he'd pay up a ransom. If he missed a payment then he was to consider his family non-existent, even mentioning his family to others would result in the same fate."),
      DialogueLine(
          speaker: 'Man with Bat',
          text:
          'I was... generous... I only raised the asking amount every month.'),
      DialogueLine(speaker: 'James', text: 'You...'),
      DialogueLine(
          speaker: 'Man with Bat',
          text:
          "What? He just used you as a pawn to pay up. Not my problem. If you get home right now, you won't even need to see my face ever again. Go."),
      DialogueLine(
        speaker: 'James',
        text: '...',
        setFlag: 'truth_revealed',
        setScene: 14,
      ),
    ],

    'scene14_sleep_a': [
      DialogueLine(speaker: 'Narrator', text: 'And just like that...'),
      DialogueLine(speaker: 'Narrator', text: 'He was no longer morseless.'),
    ],
    'scene14_sleep_b': [
      DialogueLine(speaker: 'Narrator', text: 'He was...'),
    ],
    'scene14_sleep_c': [
      DialogueLine(speaker: 'Narrator', text: 'Much'),
      DialogueLine(speaker: 'Narrator', text: 'Worse.'),
    ],
  };
}