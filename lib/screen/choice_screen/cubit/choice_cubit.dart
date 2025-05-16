import 'package:osta_app/screen/Auth/login_screen.dart';
import 'package:osta_app/screen/home_screen/home_client_screen.dart';
import 'package:osta_app/screen/service_provider_screen/service_provider_setting.dart';
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
part 'choice_state.dart';

class ChoiceCubit extends Cubit<ChoiceState> {
  ChoiceCubit() : super(ChoiceInitial());
  void client() {
    var storeg = GetStorage();
    storeg.write('type', 'client');
    getOffAll(HomeClientScreen());
  }

  void serviceprovider() {
    var storeg = GetStorage();
    storeg.write('type', 'technician');
    getOffAll(LoginScreen(screen: ServiceProviderSetting()));
  }
}
