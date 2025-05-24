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
    return ScreenApp(
      appbar: offerAppBar(context),
      body: SingleChildScrollView(
        child: FutureBuilder(
          future: BlocProvider.of<OrderCubit>(context).getOrder(context),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Skeletonizer(
                enabled: true,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: 5,
                  itemBuilder:
                      (context, index) => OrderWidget(
                        id: -1,
                        catygory: "صيانة غسالة",
                        ditals:
                            'الغسالة لا تعمل أظن أنها تحتاج لتبديل قطعة معينة داخلية أحتاج لفني يستطيع فحصها الغسالة لا تعمل أظن أنها تحتاج لتبديل قطعة معينة داخلية أحتاج',
                        location: "اللاذقية-شارع 8 اذار",
                        media: 3,
                        nameOrNumOrder: "أحمد الأحمد",
                        offer: false,
                        state: "",
                        subCategory: "صيانة غسالة",
                      ),
                ),
              );
            }
            var storage = GetStorage();
            bool isServiesProvider = storage.read('type') != 'client';
            return ListView.builder(
              shrinkWrap: true,
              itemCount: snapshot.data?.length ?? 0,
              itemBuilder: (context, index) {
                return OrderWidget(
                  id: snapshot.data![index].id,
                  isServiesProvider: isServiesProvider,
                  catygory: snapshot.data![index].categoryName,
                  ditals: snapshot.data![index].details,
                  location: snapshot.data![index].address,
                  media: snapshot.data![index].orderImages.length,
                  nameOrNumOrder:
                      snapshot.data![index].technicianId == null
                          ? snapshot.data![index].offers.length.toString()
                          : snapshot.data![index].technicianName ?? "",
                  offer: snapshot.data![index].technicianId == null,
                  state: snapshot.data![index].status,
                  subCategory: snapshot.data![index].subCategoryName,
                );
              },
            );
          },
        ),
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
