
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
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

import '../../data/models/order/order.dart';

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
              //Text(TextManager.filter, style: FontManager.s12w700()),
            ],
          ),
        ),
      ),
    ],
  );
}
// class OfferClaintScreen extends StatefulWidget {
//   const OfferClaintScreen({super.key});
//
//   @override
//   State<OfferClaintScreen> createState() => _OfferClaintScreenState();
// }
//
// class _OfferClaintScreenState extends State<OfferClaintScreen> with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//   final List<String> tabs = ['الكل', 'قيد الانتظار', 'المؤكدة', 'الملغاة'];
//
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: tabs.length, vsync: this);
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       var type = GetStorage().read('type');
//       BlocProvider.of<OrderCubit>(context).getOrder(context, type);
//     });
//   }
//
//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var type = GetStorage().read('type');
//     bool isServiceProvider = type != 'client';
//
//     return ScreenApp(
//       isServiceProvider: isServiceProvider,
//       withoutFloatingButton: isServiceProvider,
//       appbar: offerAppBar(context),
//       body: Column(
//         children: [
//           Container(
//             color: ColorManager.lightGrey,
//             child: TabBar(
//               controller: _tabController,
//               labelColor: ColorManager.primary,
//               unselectedLabelColor: Colors.grey,
//               indicatorColor: ColorManager.primary,
//               tabs: tabs.map((tab) => Tab(text: tab)).toList(),
//               onTap: (index) {
//                 // هنا هتربطيها لاحقًا بالباك عن طريق status
//                 setState(() {});
//               },
//             ),
//           ),
//           Expanded(
//             child: FutureBuilder(
//               future: BlocProvider.of<OrderCubit>(context).getOrder(context, type),
//               builder: (context, snapshot) {
//                 bool isLoading = snapshot.connectionState == ConnectionState.waiting;
//                 var orders = snapshot.data ?? [];
//
//                 // مؤقتًا هنرجع كل الطلبات في كل tab
//                 // بعدين هتفلترى بالـ status لما توصلك من الباك
//                 return Skeletonizer(
//                   enabled: isLoading,
//                   child: ListView.builder(
//                     itemCount: orders.length,
//                     itemBuilder: (context, index) {
//                       return OrderWidget(
//                         order: orders[index],
//                         isServiesProvider: isServiceProvider,
//                       );
//                     },
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
class OfferClaintScreen extends StatefulWidget {
  const OfferClaintScreen({super.key});

  @override
  State<OfferClaintScreen> createState() => _OfferClaintScreenState();
}

class _OfferClaintScreenState extends State<OfferClaintScreen> with SingleTickerProviderStateMixin {
  TabController? _tabController;

  final List<Map<String, dynamic>> tabs = [
    {'title': 'الكل', 'status': null},
    {'title': 'قيد الانتظار', 'status': 'pending'},
    {'title': 'المؤكدة', 'status': 'confirmed'},
    {'title': 'الملغاة', 'status': 'canceled'},
    {'title': 'المكتملة', 'status': 'completed'},
  ];


  @override
  void initState() {
    super.initState();
    var type = GetStorage().read('type');
    if (type == 'client') {
      _tabController = TabController(length: tabs.length, vsync: this);
      BlocProvider.of<OrderCubit>(context).getOrder(context, type);
    }

    if (type != 'client') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.snackbar(
          "تنبيه",
          "قم بتغيير حالة الطلب إلى 'تمت الخدمة' عند إتمام الخدمة من الزر الموجود في أعلى يسار الطلب",
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade800,
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.all(16),
          duration: const Duration(seconds: 5),
          borderRadius: 12,
          icon: const Icon(Icons.info_outline, color: Colors.green),
        );
      });
    }


    WidgetsBinding.instance.addPostFrameCallback((_) {
      BlocProvider.of<OrderCubit>(context).getOrder(context, type);
    });
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var type = GetStorage().read('type');
    bool isClient = type == 'client';

    return ScreenApp(
      isServiceProvider: !isClient,
      withoutFloatingButton: !isClient,
      appbar: offerAppBar(context),
      body: Column(
        children: [
          if (isClient)
            Container(
              width: double.infinity,
              alignment: Alignment.centerRight,
              color: ColorManager.lightGrey,
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: TabBar(
                  isScrollable: false,
                  labelPadding: EdgeInsets.symmetric(horizontal: 2),
                  controller: _tabController,
                  labelColor: ColorManager.primary,
                  unselectedLabelColor: Colors.grey,
                  indicatorColor: ColorManager.primary,
                  tabs: tabs.map((tab) => Tab(text: tab['title'])).toList(),
                  onTap: (_) => setState(() {}),
                ),
              ),
              // child: TabBar(
              //   controller: _tabController,
              //   isScrollable: false, // خليها false عشان يتوزعوا تلقائي
              //   labelColor: ColorManager.primary,
              //   unselectedLabelColor: Colors.grey,
              //   indicatorColor: ColorManager.primary,
              //   tabs: tabs.map((tab) => Tab(text: tab['title'])).toList(),
              //   onTap: (_) => setState(() {}),
              // ),


            ),
          Expanded(
            child:BlocBuilder<OrderCubit, OrderState>(
              builder: (context, state) {
                if (state is OrderLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is OrderSuccess) {
                  final List<Order> allOrders = state.orders;

                  List<Order> filteredOrders = allOrders;
                  if (isClient && _tabController != null) {
                    final selectedStatus = tabs[_tabController!.index]['status'];
                    if (selectedStatus != null) {
                      filteredOrders = allOrders
                          .where((order) => order.status == selectedStatus)
                          .toList();
                    }
                  }

                  return filteredOrders.isEmpty
                      ? const Center(child: Text('لا توجد طلبات حالياً'))
                      : ListView.builder(
                    itemCount: filteredOrders.length,
                    itemBuilder: (context, index) {
                      return OrderWidget(
                        order: filteredOrders[index],
                        isServiesProvider: !isClient,
                      );
                    },
                  );
                }

                return const Center(child: Text('حدث خطأ أثناء تحميل الطلبات'));
              },
            )

            // child: FutureBuilder(
            //   future: BlocProvider.of<OrderCubit>(context).getOrder(context, type),
            //   builder: (context, snapshot) {
            //     bool isLoading = snapshot.connectionState == ConnectionState.waiting;
            //     var allOrders = snapshot.data ?? [];
            //
            //     // الفلترة لو المستخدم عميل واختار تبويبة محددة
            //     var filteredOrders = allOrders;
            //     if (isClient && _tabController != null) {
            //       var selectedStatus = tabs[_tabController!.index]['status'];
            //       if (selectedStatus != null) {
            //         filteredOrders = allOrders.where((order) => order.status == selectedStatus).toList();
            //       }
            //     }
            //
            //     return Skeletonizer(
            //       enabled: isLoading,
            //       child: filteredOrders.isEmpty
            //           ? Center(child: Text('لا توجد طلبات حالياً'))
            //           : ListView.builder(
            //         itemCount: filteredOrders.length,
            //         itemBuilder: (context, index) {
            //           return OrderWidget(
            //             order: filteredOrders[index],
            //             isServiesProvider: !isClient,
            //           );
            //         },
            //       ),
            //     );
            //   },
            // ),
          ),
        ],
      ),
    );
  }
}

