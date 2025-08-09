import 'package:filmler_uygulamasi/data/entity/filmler.dart';
import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';

class DetaySayfa extends StatefulWidget {
  Filmler film;  // Aşağıda bunu kullanabilmek için ve anasayfadan gelen film' i yakalayabilmek için burada bu nesneyti oluşturmalıyız!
  DetaySayfa({required this.film});

  @override
  State<DetaySayfa> createState() => _DetaySayfaState();

}

class _DetaySayfaState extends State<DetaySayfa> {
  Color golgeRengi = Colors.black;  // Gölgerenk değişkenini tanımlayıp ilk değer ataması yaptım.

  @override
  void initState() {
    super.initState();
    golgeRenginiBul();  // Sayfa açılır açılmaz ilk önce golge rengini bulma fonk calıştırdım.
  }

  Future<void> golgeRenginiBul() async {  // Gölge rengini resimdeki baskın renk olarak ayarlayıp setState ile arayüzde güncelledim.
    final PaletteGenerator paletteGenerator = await PaletteGenerator.fromImageProvider(
      AssetImage("resimler/${widget.film.resim}"),
    );

    List<Color> colors = [];
    if (paletteGenerator.dominantColor != null) colors.add(paletteGenerator.dominantColor!.color);
    if (paletteGenerator.vibrantColor != null) colors.add(paletteGenerator.vibrantColor!.color);
    if (paletteGenerator.lightVibrantColor != null) colors.add(paletteGenerator.lightVibrantColor!.color);
    if (paletteGenerator.darkVibrantColor != null) colors.add(paletteGenerator.darkVibrantColor!.color);
    if (paletteGenerator.mutedColor != null) colors.add(paletteGenerator.mutedColor!.color);
    if (paletteGenerator.lightMutedColor != null) colors.add(paletteGenerator.lightMutedColor!.color);
    if (paletteGenerator.darkMutedColor != null) colors.add(paletteGenerator.darkMutedColor!.color);

    int red = 0;
    int green = 0;
    int blue = 0;
    int alpha = 0;

    for (var color in colors) {
      red += color.red;
      green += color.green;
      blue += color.blue;
      alpha += color.alpha;
    }

    red = (red / colors.length).round();
    green = (green / colors.length).round();
    blue = (blue / colors.length).round();
    alpha = (alpha / colors.length).round();

    setState(() {
      golgeRengi = Color.fromARGB(alpha, red, green, blue);
    });
  }

  @override
  Widget build(BuildContext context) {
    var ekranGenisligi = MediaQuery.of(context).size.width;
    var ekranYuksekligi = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(title: Text(widget.film.ad),),
      body: Container(
        color: golgeRengi.withOpacity(0.8),  // Body rengi olarak golgeRengi'yi ayarladım
        child: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.spaceEvenly, crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: ekranGenisligi/1.25,
                height: ekranYuksekligi/1.5,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.0), // Yuvarlatılmış köşeler için yarıçap
                  image: DecorationImage(
                    image: AssetImage("resimler/${widget.film.resim}"),
                    fit: BoxFit.fill, // Görüntünün nasıl sığacağını belirler
                  ),
                ),
              ),
              Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.0),
                    color: golgeRengi.withOpacity(0.4),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(13),
                    child: Text("${widget.film.fiyat} ₺", style: TextStyle(fontWeight: FontWeight.bold, fontSize: ekranYuksekligi/20, color: Colors.black87),),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
