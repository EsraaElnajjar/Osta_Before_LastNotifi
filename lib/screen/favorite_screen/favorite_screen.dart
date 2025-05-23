import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:osta_app/data/models/favorites/cubit/favorite_cubit.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';
import 'package:osta_app/screen/Auth/login_screen.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/home_screen/widget/service_provider_card.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:osta_app/screen/widget/screen_app.dart';
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:skeletonizer/skeletonizer.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenApp(
      appbar: AppBar(
        leading: LeadingButton(),
        backgroundColor: ColorManager.lightGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: FutureBuilder(
          future: BlocProvider.of<AuthCubit>(context).checkToken(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Skeletonizer(
                enabled: true,
                child: ListView.builder(
                  itemBuilder: (context, index) {
                    return ServiceProviderCard();
                  },
                ),
              );
            }
            if (!(snapshot.data ?? true)) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('الرجاء تسجيل الدخول'),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed:
                          () => getTo(LoginScreen(screen: FavoriteScreen())),
                      child: Text(
                        'تسجيل الدخول',
                        style: TextStyle(color: ColorManager.white),
                      ),
                    ),
                  ],
                ),
              );
            }
            var list =
                BlocProvider.of<HomeCubit>(context).listServerProviderByRate
                    .where(
                      (element) => BlocProvider.of<FavoriteCubit>(
                        context,
                      ).listFavorit.any((el) => el.id == element.id),
                    )
                    .toList();
            return ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                return ServiceProviderCard(serverProviderModel: list[index]);
              },
            );
          },
        ),
      ),
    );
  }
}
