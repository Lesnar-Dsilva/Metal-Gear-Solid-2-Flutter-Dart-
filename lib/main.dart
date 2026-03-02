import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  MainApp({super.key});
  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  late AudioPlayer audioPlayer;
  late AudioPlayer alert;
  @override
  void initState() {
    super.initState();
    // initState in the mainState worked to allow background menu music to PLAY
    audioPlayer = AudioPlayer();
    alert = AudioPlayer();
    audioPlayer.play(AssetSource('SFX/menu.mp3'));
  }

  alertPlay() async {
    print('Play ALERT');
    AudioPlayer().play(AssetSource('SFX/alert.mp3'));

    // This structure is important to make sure the menu.mp3 AudioPlayer remains uninterrupted by the alert.mp3 AudioPlayer.
    // 2 AudioPlayers can't run simulatneously.
    await Future.delayed(Duration(seconds: 1));
    await audioPlayer.play(AssetSource('SFX/menu.mp3'));
  }

  List<String> frequencies = [
    '141.12',
    '140.96',
    '140.85',
    '141.80',
    '140.25',
    '140.48',
    '141.52',
    '140.72',
    '141.37',
  ];
  int frequencyState = 0;
  int dialogueState = 0;
  List<String> otaconDialogue = [
    'Snake, you of course know the saying "One for all, all for one."',
    'What is this, all of a sudden?',
    'Oh, I figured you\'d need a lot of motivation, so I came prepared. It\'s from \'The Three Musketeers\' -- the book, not the candy bar. Anyway, it means that if you go up against everyone by yourself, they\'ll gang up on you too. I think. Since you\'re on your own on that ship, you need to take this to heart and avoid confrontations. How was that? Just like the old days, huh?',
    'Almost reminds me of Mei Ling, but... You sure you got it right?',
    'Of course! And I\'ll teach you a lot more of these, you can count on it.',
    'Great...',
  ];
  List<String> colonelDialogue = [
    'You\'re currently using artificial blood primed with nanomachines.',
    'What did you do with my own blood?',
    'It\'s being kept in cold storage. It will be circulated back into your body when you return. If the Life Gauge drops to the red zone, you won\'t be able to stop the bleeding by yourself. Bloodstains can give your presence away to the enemy; be careful. To stop the flow, select the Bandage from among your items... You can also go into a crouch or crawl and stay completely still for a while. All you have to do is stop moving for a duration of time and your nanomachines will arrange for platelets to be produced in large numbers. The bleeding will stop as a result.',
  ];

  List<String> pliskinDialogue = [
    'Pliskin, I saw someone wearing a cardboard box just now...?',
    'A box? I don\'t know anything about that. You sure you weren\'t imagining things?',
    'Of course I\'m sure. Do you think it\'s one of the members of Dead Cell?',
    'How should I know?',
    'I don\'t want to fight someone like that...',
    'Why not?',
    'Because it looked so dumb. Anyone who\'s willing to be seen like that must be completely insane. I mean, he\'s a psycho; there\'s no question about it.',
    'Um, yeah...',
  ];

  List<String> stillmanDialogue = [
    'About this bomb... it\'s been placed in a somewhat strange location...',
    'Agreed. It doesn\'t make sense. Not for him, anyway.',
    'You sound like you\'ve got everything figured out.',
    'That\'s because I do. I know exactly how his mind works.',
  ];

  List<String> misterXDialogue = [
    'This is safer, I think',
    'Safe from what?',
    'Eavesdropping, of course.',
    'All right -- why did you contact me?',
    'I\'ve been ordered to give you backup, including the relaying of necessary intel.',
  ];

  List<String> emmaDialogue = [
    'Can you hear me, now?',
    'Nanocommunication...?',
    'That\'s right. I have nanomachines, too.',
    'Then you\'re not one of them...',
    'That\'s what I\'ve been trying to tell you.',
    'And you came to rescue me?',
    'Actually, I need your help to stop Arsenal...',
  ];

  List<String> amesDialogue = [
    'Are you on?',
    'Right here. Do you really know where the President is?',
    'Almost certainly. He was moved to the first floor of Shell 2\'s core section.',
    'The first floor, the core of Shell 2... Is he still there?',
  ];

  List<String> johnsonDialogue = [
    'Do you read me, sir?',
    'Uh... yes.',
    'Mr. President. It\'s my understanding that the terrorists have managed to input the code sequence necessary for launching a nuclear strike...',
    'That\'s correct. I punched the sequence in myself.',
  ];

  Map<String, String> characterIMGs = {
    'snake': 'assets/IMGs/snakeIMG.png',
    'raiden': 'assets/IMGs/raidenIMG.png',
    'static': 'assets/IMGs/static.png',
    'colonel': 'assets/IMGs/colonelIMG.png',
    'rose': 'assets/IMGs/roseIMG.png',
    'otacon': 'assets/IMGs/otaconIMG.png',
    'emma': 'assets/IMGs/emmaIMG.png',
  };

  int r = Random().nextInt(2);
  // have to declare and init Random here because otherwise there is a mis-match between the characters displayed.

  List<Object> dialogue() {
    // otacon frequency
    if (frequencies[frequencyState] == '141.12') {
      //randomize between raiden and snake
      return [
        otaconDialogue[dialogueState],
        otaconDialogue.length,
        characterIMGs['otacon'].toString(),
        r == 0
            ? characterIMGs['snake'].toString()
            : characterIMGs['raiden'].toString(),
      ];
    } else if (frequencies[frequencyState] == '140.96') {
      return [
        'SAVING GAME DATA',
        0,
        r == 0
            ? characterIMGs['otacon'].toString()
            : characterIMGs['rose'].toString(),
        r == 0
            ? characterIMGs['snake'].toString()
            : characterIMGs['raiden'].toString(),
      ];
    } else if (frequencies[frequencyState] == '140.85') {
      return [
        colonelDialogue[dialogueState],
        colonelDialogue.length,
        characterIMGs['colonel'].toString(),
        characterIMGs['raiden'].toString(),
      ];
    } else if (frequencies[frequencyState] == '141.80') {
      return [
        pliskinDialogue[dialogueState],
        pliskinDialogue.length,
        characterIMGs['static'].toString(),
        characterIMGs['raiden'].toString(),
      ];
    } else if (frequencies[frequencyState] == '140.25') {
      return [
        stillmanDialogue[dialogueState],
        stillmanDialogue.length,
        characterIMGs['static'].toString(),
        characterIMGs['raiden'].toString(),
      ];
    } else if (frequencies[frequencyState] == '140.48') {
      return [
        misterXDialogue[dialogueState],
        misterXDialogue.length,
        characterIMGs['static'].toString(),
        characterIMGs['raiden'].toString(),
      ];
    } else if (frequencies[frequencyState] == '141.52') {
      return [
        emmaDialogue[dialogueState],
        emmaDialogue.length,
        characterIMGs['emma'].toString(),
        characterIMGs['raiden'].toString(),
      ];
    } else if (frequencies[frequencyState] == '140.72') {
      return [
        amesDialogue[dialogueState],
        amesDialogue.length,
        characterIMGs['static'].toString(),
        characterIMGs['raiden'].toString(),
      ];
    } else if (frequencies[frequencyState] == '141.37') {
      return [
        johnsonDialogue[dialogueState],
        johnsonDialogue.length,
        characterIMGs['static'].toString(),
        characterIMGs['raiden'].toString(),
      ];
    } else {
      return ['EMPTY!!!!', 0];
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 100),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Image.asset(dialogue()[2].toString(), scale: 2),
                    Text(
                      frequencies[frequencyState],
                      style: TextStyle(fontSize: 14),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {
                            alertPlay();
                            setState(() {
                              0 < frequencyState
                                  ? frequencyState--
                                  : frequencyState = frequencies.length - 1;
                              dialogueState = 0;
                            });
                          },
                          icon: Icon(Icons.arrow_left),
                        ),
                        Text('TUNE'),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              // REMEMBER: close emulator and re-run code for AudioPlayer to work
                              alertPlay();
                              frequencies.length - 1 > frequencyState
                                  ? frequencyState++
                                  : frequencyState = 0;
                              dialogueState = 0;
                            });
                          },
                          icon: Icon(Icons.arrow_right),
                        ),
                      ],
                    ),
                    Image.asset(dialogue()[3].toString(), scale: 2),
                  ],
                ),
              ),
              Expanded(
                child: Align(
                  alignment: FractionalOffset.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 100),
                    child: MaterialButton(
                      onPressed: () {
                        setState(() {
                          int.parse(dialogue()[1].toString()) - 1 >
                                  dialogueState
                              ? dialogueState++
                              : dialogueState = 0;
                        });
                      },
                      child: Text(dialogue()[0].toString()),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
