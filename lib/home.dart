import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:loveweb/con1.dart';
import 'package:loveweb/contenat.dart';
import 'package:loveweb/heart.dart';
import 'package:marquee/marquee.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool play = false;
  bool teach = false;


  final AudioPlayer player = AudioPlayer();

  Future<void> playSound() async {
    await player.play(
      AssetSource(
        "Ehab Tawfik  Sana Helwa ( Official Music Video - 2022 )  ايهاب توفيق  سنة حلوة(MP3_160K).mp3",
      ),
    );
    play = true;
    setState(() {
      
    });
  }
  Future<void> startsound()async{
    if (teach)return ;
    teach = true ;
    playSound();
  }

  @override
  void initState() {
     playSound();
    // WidgetsBinding.instance.addPostFrameCallback((_) async {
    //   playSound();
    // });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: startsound,
      child: Scaffold(
        floatingActionButtonAnimator: FloatingActionButtonAnimator.noAnimation,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GlassContainer(
                borderRadius: 100,
                blur: 7,
                height: 75,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {
                          if (play == true) {
                            play = false;
                            player.pause();
                          } else {
                            play = true;
                            player.resume();
                          }
                          setState(() {});
                        },
                        child: Container(
                          height: 34,
                          width: 50,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                const Color.fromARGB(255, 221, 214, 214),
                                const Color.fromARGB(179, 17, 9, 9),
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: play
                              ? Icon(Icons.pause)
                              : Icon(Icons.play_arrow_sharp),
                        ),
                      ),
                      Expanded(
                        child: Marquee(
                          text: "Ehab Tawfik Sana Helwa ( Official Music Video - 2022 ) ايهاب توفيق سنة حلوة",
                          scrollAxis: Axis.horizontal,
                          blankSpace: 30,
                          velocity: 40,
                          pauseAfterRound: Duration(seconds: 1),
                        ),
                      ),
                      Image.asset("photos/photo.jpg", height: 40, width: 100),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      
        body: HeartRainBackground(
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 153, 4, 36),
                  Color.fromARGB(255, 75, 2, 38),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Scaffold(
              backgroundColor: const Color.fromARGB(0, 241, 241, 241),
              body: Center(
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Column(
                      children: [
                        Text(
                          "🎂",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 130,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        GlassContainer1(
                          borderRadius: 25,
                          blur: 20,
                        //  height: 800,
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              children: [
                                const Text(
                                  'كل سنة وإنتِ طيبة يا أجمل وأغلى أخت في الدنيا، وكل سنة وإنتِ منورة حياتنا بوجودك وضحكتك وروحك الحلوة ❤️🎂 مش عارف أقولك إيه ولا أبدأ منين، بس كل اللي أقدر أقوله إن وجودك في حياتي نعمة كبيرة، وإن مهما اتكلمت مش هقدر أوصف مكانتك عندي ولا قد إيه أنا بتمنى أشوفك دايمًا مبسوطة وناجحة ومرتاحة البال ❤️\n   \nربنا يجعل السنة الجديدة من عمرك بداية لكل حاجة حلوة، ويحققلك كل أمنياتك، ويعوضك عن أي تعب شوفتيه، ويفرح قلبك بأيام أحلى من كل اللي فات. أتمنى أشوفك دايمًا في أحسن حال، وتفضلي قوية وناجحة ومحققة كل اللي بتحلمي بيه 🤲🏻❤️\n \nعايزك تعرفي إنك مش مجرد أخت، إنتِ جزء كبير من حياتي، وليكي مكانة محدش يقدر ياخدها. ومهما حصل أو اختلفنا، هتفضلي أختي وحبيبتي، وهفضل دايمًا أتمنى ليكي الخير والفرحة من كل قلبي ❤️🫂\n \nربنا يخليكي لينا ويحفظك من كل شر، وميحرمنيش منك ولا من وجودك في حياتي، ويديم …',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 30,),
                        GlassContainer1(
                          borderRadius: 25,
                          blur: 20,
                        //  height: 800,
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              children: [
                                Image.asset("photos/image1.jpg"),
                              ],
                            ),
                          ),
                        ),
      
                        SizedBox(height: 30,),
                        GlassContainer1(
                          borderRadius: 25,
                          blur: 20,
                        //  height: 800,
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              children: [
                                Image.asset("photos/image2.jpg"),
                              ],
                            ),
                          ),
                        ),
      
                        SizedBox(height: 30,),
                        GlassContainer1(
                          borderRadius: 25,
                          blur: 20,
                        //  height: 800,
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              children: [
                                Image.asset("photos/image3.jpg"),
                              ],
                            ),
                          ),
                        ),
      
                        SizedBox(height: 30,),
                        GlassContainer1(
                          borderRadius: 25,
                          blur: 20,
                        //  height: 800,
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              children: [
                                Image.asset("photos/image4.jpg"),
                              ],
                            ),
                          ),
                        ),
      
      
                        SizedBox(height: 120,)
                      ],
                    ),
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
