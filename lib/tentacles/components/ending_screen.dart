import 'package:flutter/material.dart';
import 'start_screen.dart';

class EndingScreen extends StatefulWidget {
  const EndingScreen({super.key});

  @override
  State<EndingScreen> createState() => _EndingScreenState();
}

class _EndingScreenState extends State<EndingScreen> {
  double _opacity = 0.0;
  bool _restarting = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() => _opacity = 1.0);
      }
    });
  }

  void _backToStart() {
    if (_restarting) return;
    _restarting = true;
    Navigator.of(context).pushAndRemoveUntil(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 650),
        pageBuilder: (_, __, ___) => const StartScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _backToStart,
      child: AnimatedOpacity(
        opacity: _opacity,
        duration: const Duration(milliseconds: 120000),
        child: Scaffold(
          backgroundColor: Colors.black,
          body: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'MORSELESS',
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: 'Courier',
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 7,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        '\n\n'
                            'Made by : Hamza Saif (SoulsHarvester)'
                            '\n\nProgrammed by : Hamza Saif'
                            '\n\nArt & Maps : Hamza Saif \n Creators from Itch.io'
                            '\n\nAnimations : Hamza Saif'
                            '\n\nAudio : ElevenLabs',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                          fontFamily: 'Courier',
                          fontSize: 15,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 36),
                      const Text(
                        'Was made as a submission for the GameOff 2026 \n by Github and Lee Reilly.'
                        '\n\nThis is my first published game that i would consider nearly finished.'
                        '\n\nIm pretty open to criticism so please email me \n for improvements or bugs'
                        '\n\nMassive respect to every other participant, and to the asset creators.'
                        '\n\nIf you created any of the assets, please email me so i can give you credit.'
                        '\n\n\nhamzasaifworking@gmail.com',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                          fontFamily: 'Courier',
                          fontSize: 15,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}