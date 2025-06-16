import 'package:dio/dio.dart' as dio;
import 'package:image_picker/image_picker.dart';

class UserUpdata {
  late String name;
  late String email;
  late String phone;
  late XFile profileImage;
  UserUpdata({
    required this.email,
    required this.name,
    required this.phone,
    required this.profileImage,
  });
  Future<dio.FormData> toFormData() async {
    var body = dio.FormData.fromMap({
      'name': name,
      'email': email,
      'phone': phone,
    });
    body.files.add(
      MapEntry(
        'profile_image',
        await dio.MultipartFile.fromFile(
          profileImage.path,
          filename: profileImage.name,
        ),
      ),
    );
    return body;
  }
}
