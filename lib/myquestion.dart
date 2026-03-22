import 'package:benimilksorucevapoyunum/Congratulations.dart';
import 'package:benimilksorucevapoyunum/home.dart';
import 'package:flutter/material.dart';

class Myquestion extends StatefulWidget {
  const Myquestion({super.key});
  @override
  State<Myquestion> createState() => _MyquestionState();
}

class _MyquestionState extends State<Myquestion> {
  Map<String, List<String>> sorular = {
    "Flutter nedir": [
      "web kütüphanesi",
      "hepsi",
      "mobil kütüphanesi",
      "oyun kütüphanesi",
    ],
    "Flutter ile neler yapilir": ["web ", "hepsi", "mobil", "masaüstü"],
    "flutter ile gta 5 yapilir mi": ["evet", "hayir"],
  };
  Map<String, String> cevaplar = {
    "Flutter nedir": "hepsi",
    "Flutter ile neler yapilir": "hepsi",
    "flutter ile gta 5 yapilir mi": "hayir",
  };
  late List<String> sorularim = [...sorular.keys];
  late int sorulariminIndexi = 0;
  late String? dogruCevap = cevaplar[sorularim[sorulariminIndexi]];
  late List<String> SoruCevaplari = sorular[sorularim[sorulariminIndexi]]!;
  late String sonuc = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurpleAccent,
      body: Center(
        child: Column(
          children: [
            Text(
              sorularim[sorulariminIndexi],
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
            Text(sonuc, style: TextStyle(color: Colors.white, fontSize: 22)),
            ...SoruCevaplari.map((cevap) {
              return Container(
                child: TextButton(
                  onPressed: () => {
                    if (cevap == dogruCevap)
                      {
                        setState(() {
                          SoruCevaplari =
                              sorular[sorularim[sorulariminIndexi]]!;
                          sonuc = "doğru";
                          if (sorulariminIndexi <= sorularim.length - 2) {
                            sorulariminIndexi += 1;
                          } else if (sorulariminIndexi > sorularim.length - 2) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Congratulations(),
                              ),
                            );
                          } else {
                            print("büyük değer");
                          }
                        }),
                      }
                    else
                      {
                        setState(() {
                          sonuc = "yanlış";
                        }),
                      },
                  },
                  child: Text(
                    cevap,
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
                decoration: BoxDecoration(
                  border: Border.all(style: BorderStyle.solid),
                  borderRadius: BorderRadius.circular(20),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
