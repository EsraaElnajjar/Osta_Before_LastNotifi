import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:osta_app/data/models/governorates/governorates.dart';
import 'package:osta_app/data/models/governorates/governorates_controller.dart';

part 'governorates_state.dart';

class GovernoratesCubit extends Cubit<GovernoratesState> {
  GovernoratesCubit() : super(GovernoratesInitial());
  List<DropdownMenuItem<int>> regionDropDownList = [];
  List<DropdownMenuItem<int>> areaDropDownList = [];
  int? governorateChoise;
  List<Governorate> listGovernorate = [];
  List<AreaRegion> listArea = [];

  Future<List<Governorate>> getGovernorate() async {
    if (listGovernorate.isEmpty) {
      listGovernorate = await GovernoratesController().get();
      getDropDownListGovernorate();
    }
    emit(GovernoratesisReady());
    return listGovernorate;
  }

  List<AreaRegion> changeGovernorate(int? governorateId) {
    listArea = [];
    if (governorateId != null) {
      governorateChoise = governorateId;
      listArea =
          listGovernorate
              .singleWhere((element) => element.id == governorateId)
              .areas;
      getDropDownListAria();
    }
    emit(ChangeGovernorates());
    return listArea;
  }

  void getDropDownListGovernorate() {
    for (var element in listGovernorate) {
      regionDropDownList.add(
        DropdownMenuItem<int>(value: element.id, child: Text(element.name)),
      );
    }
  }

  void getDropDownListAria() {
    areaDropDownList = [];
    for (var element in listArea) {
      areaDropDownList.add(
        DropdownMenuItem<int>(value: element.id, child: Text(element.name)),
      );
    }
  }
}
