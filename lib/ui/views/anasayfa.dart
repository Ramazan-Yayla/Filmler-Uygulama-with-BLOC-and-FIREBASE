import 'package:filmler_uygulamasi/data/entity/filmler.dart';
import 'package:filmler_uygulamasi/ui/cubit/anasayfa_cubit.dart';
import 'package:filmler_uygulamasi/ui/views/detay_sayfa.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnaSayfa extends StatefulWidget {
  const AnaSayfa({super.key});

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {

  @override
  void initState() {
    super.initState();
    context.read<AnaSayfaCubit>().filmleriYukle();

    /*  Bu yorum içindeki kodları kod ile firebasede Filmler adında bir tablo oluşturup içini doldurmak için yazdık ve 1 kere çalıştırdıktan sonra kapattım.
    var collectionFilmler = FirebaseFirestore.instance.collection("Filmler");
    var f1 = {"id": "", "ad": "After", "resim": "after.jpg", "fiyat": 63};
    var f2 = {"id": "", "ad": "Harry Potter", "resim": "harry_potter.jpeg", "fiyat": 85};
    var f3 = {"id": "", "ad": "Labirent", "resim": "labirent.jpeg", "fiyat": 70};
    var f4 = {"id": "", "ad": "Lord Of The Rings", "resim": "lotr.jpg", "fiyat": 90};
    var f5 = {"id": "", "ad": "Peekay", "resim": "pk.jpg", "fiyat": 42};
    var f6 = {"id": "", "ad": "Transformers", "resim": "transformers.jpg", "fiyat": 100};

    collectionFilmler.add(f1);
    collectionFilmler.add(f2);
    collectionFilmler.add(f3);
    collectionFilmler.add(f4);
    collectionFilmler.add(f5);
    collectionFilmler.add(f6);*/
  }

  @override
  Widget build(BuildContext context) {
    var ekranGenisligi = MediaQuery.of(context).size.width;
    var ekranYuksekligi = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(title: const Text("Filmler")),
      body: BlocBuilder<AnaSayfaCubit, List<Filmler>>(
        builder: (context, filmlerListesi) {
          if (filmlerListesi.isNotEmpty) {
            return RefreshIndicator(
              onRefresh: () async {
                await context.read<AnaSayfaCubit>().filmleriYukle();
              },
              child: GridView.builder(
                itemCount: filmlerListesi.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1 / 1.8,
                ),
                itemBuilder: (context, filmIndeks) {
                  var film = filmlerListesi[filmIndeks];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => DetaySayfa(film: film)),
                      ).then((value) => context.read<AnaSayfaCubit>().filmleriYukle());
                    },
                    child: Card(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Image.asset(
                              "resimler/${film.resim}",
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 2.5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "${film.fiyat} ₺",
                                  style: TextStyle(
                                    fontSize: ekranYuksekligi / 32,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        Future.delayed(const Duration(seconds: 2), () {
                                          Navigator.of(context).pop();
                                        });
                                        return AlertDialog(
                                          title: Text(
                                            "${film.ad} başarıyla sepete eklendi :)",
                                            style: const TextStyle(
                                              color: Colors.green,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                          backgroundColor: Colors.white,
                                        );
                                      },
                                    );
                                  },
                                  child: const Text("Sepete Ekle"),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          } else {
            return const Center();
          }
        },
      ),
    );
  }
}
