import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:osta_app/data/models/favorites/favorites.dart';
import 'package:osta_app/data/models/favorites/favorites_controller.dart';
import 'package:osta_app/screen/widget/progress_dialog.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit() : super(FavoriteInitial());
  List<Favorite> listFavorit = [];

  Future<List<Favorite>> getFavorite() async {
    listFavorit = await FavoritesController().getFavorite();
    return listFavorit;
  }

  Future<void> addToFavorite(int id) async {
    progressDialog();
    var b = await FavoritesController().addToFavorit(id);
    if (b) {
      if (listFavorit.any((element) => element.id == id)) {
        listFavorit.removeWhere((element) => element.id == id);
      } else {
        listFavorit.add(Favorite(id: id, name: '', profileImage: ''));
      }
    }
    emit(FavoriteInitial());
  }
}
