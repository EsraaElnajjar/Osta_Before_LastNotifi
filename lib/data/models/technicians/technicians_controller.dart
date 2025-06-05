import 'package:flutter/cupertino.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/technicians/technicians_profile.dart';

class TechniciansController {
  String _getProfileI(int id) => '/api/getalldetails?technician_id=$id';
  final String _getProfileT = '/api/getalldetails';
  Future<TechnicianProfile?> getProfileById(int id) async {
    var rest = await Api.dioWithOutToken.get(_getProfileI(id));
    if (rest.statusCode == 200) {
      return TechnicianProfile.fromJson(rest.data['data']);
    }
    return null;
  }

  Future<TechnicianProfile?> getProfileByToken(BuildContext context) async {
    var rest = await Api.dioWithToken.get(_getProfileT);
    if (rest.statusCode == 200) {
      var tec = TechnicianProfile.fromJson(rest.data['data']);
      return tec;
    }
    return null;
  }
}
