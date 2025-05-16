import 'package:osta_app/data/hostting/api.dart';
import 'package:flutter/material.dart';

class GovernoratesWithAreas {
  late int id;
  late String name;
  late List<Areas> areas;

  GovernoratesWithAreas({
    required this.areas,
    required this.id,
    required this.name,
  });

  factory GovernoratesWithAreas.fromJson(Map<String, dynamic> json) {
    List<Areas> areas = [];
    for (var element in json['areas']) {
      areas.add(Areas.fromJson(element));
    }
    return GovernoratesWithAreas(
      areas: areas,
      id: json['id'],
      name: json['name'],
    );
  }
}

class Areas {
  late int id;
  late String name;

  Areas({required this.id, required this.name});

  factory Areas.fromJson(Map<String, dynamic> json) {
    return Areas(id: json['id'], name: json['name']);
  }
}

class AreasController {
  static List<DropdownMenuItem<int>> regionDropDownList = [];
  static List<DropdownMenuItem<int>> areaDropDownList = [];

  Future<List<GovernoratesWithAreas>> getAreas() async {
    final response = await Api.dioWithOutToken.get(Api.areas);
    List<GovernoratesWithAreas> regions =
        (response.data as List)
            .map((e) => GovernoratesWithAreas.fromJson(e))
            .toList();
    for (var element in regions) {
      regionDropDownList.add(
        DropdownMenuItem<int>(value: element.id, child: Text(element.name)),
      );
    }
    return regions;
  }

  void changeArea(int? id, List<GovernoratesWithAreas> list) {
    areaDropDownList = [];
    if (id != null) {
      GovernoratesWithAreas region = list.singleWhere(
        (element) => element.id == id,
      );
      for (var element in region.areas) {
        areaDropDownList.add(
          DropdownMenuItem<int>(value: element.id, child: Text(element.name)),
        );
      }
    }
  }
}
