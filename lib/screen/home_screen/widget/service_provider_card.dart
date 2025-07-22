import 'package:osta_app/data/models/order/order.dart';
import 'package:osta_app/data/models/technicians/technicians_profile.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/home_screen/widget/service_provider_card_button.dart';
import 'package:osta_app/screen/home_screen/widget/service_provider_card_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:osta_app/screen/service_provider_screen/add_service.dart';

// class ServiceProviderCard extends StatelessWidget {
//   const ServiceProviderCard({
//     super.key,
//     this.withOutAddOrder,
//     this.isFirst,
//     this.isEnd,
//     this.serverProviderModel,
//     this.order,
//   });
//   final bool? withOutAddOrder;
//   final bool? isFirst;
//   final bool? isEnd;
//   final TechnicianProfile? serverProviderModel;
//   final Order? order;
//   @override
//   Widget build(BuildContext context) {
//     var marging = EdgeInsets.all(8);
//     if (isFirst ?? false) {
//       marging = EdgeInsets.only(bottom: 8, left: 8, top: 8, right: 20);
//     }
//     if (isEnd ?? false) {
//       marging = EdgeInsets.only(bottom: 8, left: 20, top: 8, right: 8);
//     }
//     return InkWell(
//       onTap: () {
//         BlocProvider.of<HomeCubit>(context).showDetails(serverProviderModel?.id ?? -1);
//       },
//       child: Container(
//         margin: marging,
//         padding: EdgeInsets.all(10),
//         height: 263,
//         width: 215,
//         decoration: BoxDecoration(
//           color: ColorManager.lightGrey,
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             //صورة نت
//             ServiceProviderCardInfo(serverProviderModel: serverProviderModel),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   serverProviderModel?.name ?? "",
//                   style: FontManager.s12w700(),
//                 ),
//                 Text(
//                   serverProviderModel?.address ?? "",
//                   style: FontManager.s10w400(color: ColorManager.darkGrey),
//                 ),
//               ],
//             ),
//
//             SizedBox(
//               height: 42,
//               child: SingleChildScrollView(
//                 child: Wrap(
//                   direction: Axis.horizontal,
//                   spacing: 5,
//                   runSpacing: 5,
//                   children: BlocProvider.of<HomeCubit>(
//                     context,
//                   ).toDoList(serverProviderModel, isCard: true),
//                 ),
//               ),
//             ),
//             SizedBox(
//               height: 52,
//               child: Wrap(
//                 direction: Axis.horizontal,
//                 spacing: 5,
//                 runSpacing: 5,
//                 children: BlocProvider.of<HomeCubit>(
//                   context,
//                 ).notesList(serverProviderModel).take(4).toList(),
//               ),
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 ServiceProviderCardButton(
//                   press:
//                       () => BlocProvider.of<HomeCubit>(
//                         context,
//                       ).showDetails(serverProviderModel?.id ?? -1),
//                   text: TextManager.viewDetails,
//                   color:
//                       withOutAddOrder ?? false
//                           ? ColorManager.primary
//                           : ColorManager.lightPrimary2,
//                   textColor:
//                       withOutAddOrder ?? false
//                           ? ColorManager.lightPrimary2
//                           : ColorManager.primary,
//                 ),
//                 SizedBox(width: 5),
//                 Visibility(
//                   visible: !(withOutAddOrder ?? false),
//                   child: ServiceProviderCardButton(
//                     press:
//                         () => BlocProvider.of<HomeCubit>(context).addRequst(
//                           AddServiceScreen(ticnecal: serverProviderModel),
//                           context,
//                         ),
//                     text: TextManager.serviceRequest,
//                     color: ColorManager.primary,
//                     textColor: ColorManager.white,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
class ServiceProviderCard extends StatelessWidget {
  const ServiceProviderCard({
    super.key,
    this.withOutAddOrder,
    this.isFirst,
    this.isEnd,
    this.serverProviderModel,
    this.order,
  });

  final bool? withOutAddOrder;
  final bool? isFirst;
  final bool? isEnd;
  final TechnicianProfile? serverProviderModel;
  final Order? order;

  @override
  Widget build(BuildContext context) {
    var margin = EdgeInsets.all(8);
    if (isFirst ?? false) {
      margin = EdgeInsets.only(bottom: 8, left: 8, top: 8, right: 20);
    }
    if (isEnd ?? false) {
      margin = EdgeInsets.only(bottom: 8, left: 20, top: 8, right: 8);
    }

    // ✅ عرض كارت الطلب الفني (في حالة البحث للفني)
    if (order != null) {
      return Container(
        margin: margin,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: ColorManager.lightGrey,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("رقم الطلب: ${order!.id}", style: FontManager.s12w700()),
            SizedBox(height: 8),
            // Text("اسم العميل: ${order!.client.name }", style: FontManager.s12w700()),
            // SizedBox(height: 8),
            // Text("رقم هاتف العميل: ${order!.client.phone }", style: FontManager.s12w700()),
            // SizedBox(height: 8),
            Text("عنوان الطلب: ${order!.address}", style: FontManager.s12w700()),
            SizedBox(height: 8),
            Text("الوصف: ${order!.details ?? "لا يوجد"}", style: FontManager.s12w700()),
            SizedBox(height: 8),




            // ... ممكن تضيفي بيانات أكتر حسب التصميم
          ],
        ),
      );
    }

    // ✅ كارت الفني الحالي (زي ما هو)
    return InkWell(
      onTap: () {
        BlocProvider.of<HomeCubit>(context).showDetails(serverProviderModel?.id ?? -1);
      },
      child: Container(
        margin: margin,
        padding: EdgeInsets.all(10),
        height: 263,
        width: 215,
        decoration: BoxDecoration(
          color: ColorManager.lightGrey,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ServiceProviderCardInfo(serverProviderModel: serverProviderModel),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  serverProviderModel?.name ?? "",
                  style: FontManager.s12w700(),
                ),
                Text(
                  serverProviderModel?.address ?? "",
                  style: FontManager.s10w400(color: ColorManager.darkGrey),
                ),
              ],
            ),
            SizedBox(
              height: 42,
              child: SingleChildScrollView(
                child: Wrap(
                  direction: Axis.horizontal,
                  spacing: 5,
                  runSpacing: 5,
                  children: BlocProvider.of<HomeCubit>(
                    context,
                  ).toDoList(serverProviderModel, isCard: true),
                ),
              ),
            ),
            SizedBox(
              height: 52,
              child: Wrap(
                direction: Axis.horizontal,
                spacing: 5,
                runSpacing: 5,
                children: BlocProvider.of<HomeCubit>(
                  context,
                ).notesList(serverProviderModel).take(4).toList(),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ServiceProviderCardButton(
                  press: () => BlocProvider.of<HomeCubit>(
                    context,
                  ).showDetails(serverProviderModel?.id ?? -1),
                  text: TextManager.viewDetails,
                  color: withOutAddOrder ?? false
                      ? ColorManager.primary
                      : ColorManager.lightPrimary2,
                  textColor: withOutAddOrder ?? false
                      ? ColorManager.lightPrimary2
                      : ColorManager.primary,
                ),
                SizedBox(width: 5),
                Visibility(
                  visible: !(withOutAddOrder ?? false),
                  child: ServiceProviderCardButton(
                    press: () => BlocProvider.of<HomeCubit>(context).addRequst(
                      AddServiceScreen(ticnecal: serverProviderModel),
                      context,
                    ),
                    text: TextManager.serviceRequest,
                    color: ColorManager.primary,
                    textColor: ColorManager.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

