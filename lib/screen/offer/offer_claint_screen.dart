import 'package:get_storage/get_storage.dart';
import 'package:osta_app/data/models/order/cubit/order_cubit.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/offer/cubit/offer_cubit.dart';
import 'package:osta_app/screen/offer/widget/order_widget.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:osta_app/screen/widget/screen_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class OfferClaintScreen extends StatelessWidget {
  const OfferClaintScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var storage = GetStorage();
    var type = storage.read('type');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      BlocProvider.of<OrderCubit>(context).getOrder(context, type);
    });

    return ScreenApp(
      isServiceProvider: type != 'client',
      withoutFloatingButton: type != 'client',
      appbar: offerAppBar(context),
      body: FutureBuilder(
        future: BlocProvider.of<OrderCubit>(context).getOrder(context, type),
        builder: (context, snapshot) {
          var storage = GetStorage();
          bool isServiesProvider = storage.read('type') != 'client';
          return Skeletonizer(
            enabled: snapshot.connectionState == ConnectionState.waiting,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: snapshot.data?.length,
              itemBuilder: (context, index) {
                return OrderWidget(
                  order: snapshot.data?[index],
                  isServiesProvider: isServiesProvider,
                );
              },
            ),
          );
        },
      ),
    );
  }
}

AppBar offerAppBar(BuildContext context) {
  return AppBar(
    backgroundColor: ColorManager.lightGrey,
    leading: LeadingButton(),
    actions: [
      InkWell(
        onTap: () => BlocProvider.of<OfferCubit>(context).offerFilter(),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Icon(Icons.filter_list, color: ColorManager.lightPrimary),
              SizedBox(width: 5),
              Text(TextManager.filter, style: FontManager.s12w700()),
            ],
          ),
        ),
      ),
    ],
  );
}
