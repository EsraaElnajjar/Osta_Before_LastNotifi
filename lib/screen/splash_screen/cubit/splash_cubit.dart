import 'dart:async';
import 'package:osta_app/data/models/technicians/server_provider_controller.dart';
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';
import 'package:osta_app/screen/Auth/login_screen.dart';
import 'package:osta_app/screen/choice_screen/choice_screen.dart';
import 'package:osta_app/screen/home_screen/home_client_screen.dart';
import 'package:osta_app/screen/home_screen/home_server_provider.dart';
import 'package:osta_app/screen/service_provider_screen/service_provider_setting.dart';
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(SplashInitial());
  void startSplash(BuildContext context) async {
    //check for update
    //check for login
    //check for type
    var storeg = GetStorage();
    var type = storeg.read('type');
    if (type == null) {
      Timer(Duration(seconds: 2), () => getOffAll(ChoiceScreen()));
    } else if (type == 'client') {
      await BlocProvider.of<AuthCubit>(context).checkToken();
      Timer(Duration(seconds: 2), () => getOffAll(HomeClientScreen()));
    } else {
      if (await BlocProvider.of<AuthCubit>(context).checkToken()) {
        if (context.mounted) {
          if (await ServerProviderController().checkProfile(context)) {
            getOffAll(HomeServerProvider());
          } else {
            getOffAll(ServiceProviderSetting());
          }
        }
      } else {
        getOffAll(LoginScreen(screen: HomeServerProvider()));
      }
    }
  }
}
