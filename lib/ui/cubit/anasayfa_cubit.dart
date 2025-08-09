import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:filmler_uygulamasi/data/entity/filmler.dart';
import 'package:filmler_uygulamasi/data/repo/filmlerdao_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnaSayfaCubit extends Cubit<List<Filmler>>{
  AnaSayfaCubit():super([]);

  var collectionFilmler = FirebaseFirestore.instance.collection("Filmler");
  var frepo = FilmlerRepo();

  Future<void> filmleriYukle() async{
    collectionFilmler.orderBy('ad', descending: false).get().then((value) {
      var filmlerListesi = <Filmler>[];

      var documents = value.docs;
      for (var document in documents) {
        var key = document.id;
        var data = document.data();
        var film = Filmler.fromJson(data, key);
        filmlerListesi.add(film);
      }
      emit(filmlerListesi);
    });
  }

}