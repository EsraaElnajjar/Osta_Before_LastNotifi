//import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:osta_app/data/local/localizations_manager.dart';
import 'package:osta_app/data/models/categories/cubit/categories_cubit.dart';
import 'package:osta_app/data/models/chats/cubit/chats_cubit.dart';
import 'package:osta_app/data/models/favorites/cubit/favorite_cubit.dart';
import 'package:osta_app/data/models/governorates/cubit/governorates_cubit.dart';
import 'package:osta_app/data/models/order/cubit/order_cubit.dart';
import 'package:osta_app/data/setting/theme_manager.dart';
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';
import 'package:osta_app/screen/chat/cubit/chat_cubit.dart';
import 'package:osta_app/screen/choice_screen/cubit/choice_cubit.dart';
import 'package:osta_app/screen/filter_screen/cubit/filter_cubit.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/offer/cubit/offer_cubit.dart';
import 'package:osta_app/screen/service_provider_screen/cubit/service_provider_cubit.dart';
import 'package:osta_app/screen/splash_screen/cubit/splash_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:osta_app/screen/start/start.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  // InternetConnection().onStatusChange.listen((InternetStatus status) {
  //   switch (status) {
  //     case InternetStatus.connected:
  //       Get.snackbar('ملاحظة', 'تم استعادة الاتصال');
  //       break;
  //     case InternetStatus.disconnected:
  //       Get.snackbar('خطأ', 'تم فقدان الاتصال');
  //       break;
  //   }
  // });
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ChoiceCubit(), lazy: true),
        BlocProvider(create: (context) => HomeCubit(), lazy: true),
        BlocProvider(create: (context) => SplashCubit(), lazy: true),
        BlocProvider(create: (context) => AuthCubit(), lazy: true),
        BlocProvider(create: (context) => ServiceProviderCubit(), lazy: true),
        BlocProvider(create: (context) => ChatCubit(), lazy: true),
        BlocProvider(create: (context) => OfferCubit(), lazy: true),
        BlocProvider(create: (context) => FilterCubit(), lazy: true),
        BlocProvider(create: (context) => CategoriesCubit(), lazy: true),
        BlocProvider(create: (context) => GovernoratesCubit(), lazy: true),
        BlocProvider(create: (context) => OrderCubit(), lazy: true),
        BlocProvider(create: (context) => FavoriteCubit(), lazy: true),
        BlocProvider(create: (context) => ChatsCubit(), lazy: true),
      ],

      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      locale: LocalizationsManager.locale,
      translations: LocalizationsManager.translations,
      fallbackLocale: LocalizationsManager.fallbackLocale,
      defaultTransition: LocalizationsManager.defaultTransition,
      supportedLocales: LocalizationsManager.supportedLocales,
      localizationsDelegates: LocalizationsManager.localizationsDelegates,
      theme: ThemeManager.theme,
      darkTheme: ThemeManager.dark,
      themeMode: ThemeMode.light,
      home: Start(),
    );
  }
}
