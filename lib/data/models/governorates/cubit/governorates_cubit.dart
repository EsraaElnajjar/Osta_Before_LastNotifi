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
  int? areaChoise;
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

  void changeGovernorate(int? governorateId, {int? areaId}) {
    listArea = [];
    if (governorateId != null) {
      governorateChoise = governorateId;
      listArea =
          listGovernorate
              .singleWhere((element) => element.id == governorateId)
              .areas;
      getDropDownListAria();
    }
    areaChoise = areaId;
    emit(ChangeGovernorates());
    //return listArea;
  }

  void getDropDownListGovernorate() {
    for (var element in listGovernorate) {
      if (!(regionDropDownList.any((ele) => ele.value == element.id))) {
        regionDropDownList.add(
          DropdownMenuItem<int>(value: element.id, child: Text(element.name)),
        );
      }
    }
  }

  void getDropDownListAria() {
    areaDropDownList = [];
    for (var element in listArea) {
      if (!(areaDropDownList.any((ele) => ele.value == element.id))) {
        areaDropDownList.add(
          DropdownMenuItem<int>(value: element.id, child: Text(element.name)),
        );
      }
    }
  }
}
