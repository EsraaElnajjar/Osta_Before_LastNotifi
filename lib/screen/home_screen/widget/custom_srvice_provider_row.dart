// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
// import 'package:osta_app/screen/home_screen/widget/service_provider_card.dart';
// import 'package:skeletonizer/skeletonizer.dart';
//
// class CustomServiceProviderRow extends StatefulWidget {
//   const CustomServiceProviderRow({super.key, required this.byRate});
//   final bool byRate;
//
//   @override
//   State<CustomServiceProviderRow> createState() => _CustomServiceProviderRowState();
// }
//
// class _CustomServiceProviderRowState extends State<CustomServiceProviderRow> {
//   @override
//   Widget build(BuildContext context) {
//     print("🔥 Custom Row => byRate: ${widget.byRate}");
//
//     return Row(
//       children: [
//         SizedBox(
//           width: MediaQuery.sizeOf(context).width,
//           height: 300,
//           child: FutureBuilder(
//             future: BlocProvider.of<HomeCubit>(context)
//                 .getServirProvider(context, widget.byRate)
//                 .then((value) {
//               print("✅ Providers count: ${value.length}");
//               return value;
//             }),
//             initialData: [],
//             builder: (BuildContext context, snapshot) {
//               return Skeletonizer(
//                 enabled: snapshot.connectionState == ConnectionState.waiting,
//                 child: BlocBuilder<HomeCubit, HomeState>(
//                   builder: (context, state) {
//                     final data = snapshot.data ?? [];
//
//                     if (data.isEmpty) {
//                       return Center(child: Text('لا يوجد بيانات لعرضها'));
//                     }
//
//                     return ListView.builder(
//                       scrollDirection: Axis.horizontal,
//                       itemCount: data.length,
//                       itemBuilder: (context, index) {
//                         return ServiceProviderCard(
//                           isFirst: index == 0,
//                           isEnd: index == data.length - 1,
//                           serverProviderModel: data[index],
//                         );
//                       },
//                     );
//                   },
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/home_screen/widget/service_provider_card.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../data/setting/color_manager.dart';
import '../../../data/setting/font_manager.dart';

// class CustomServiceProviderRow extends StatefulWidget {
//   const CustomServiceProviderRow({super.key, required this.byRate});
//   final bool byRate;
//
//   @override
//   State<CustomServiceProviderRow> createState() => _CustomServiceProviderRowState();
// }
//
// class _CustomServiceProviderRowState extends State<CustomServiceProviderRow> {
//   @override
//   void initState() {
//     super.initState();
//     BlocProvider.of<HomeCubit>(context).getServirProvider(context, widget.byRate);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         SizedBox(
//           width: MediaQuery.sizeOf(context).width,
//           height: 300,
//           child: BlocBuilder<HomeCubit, HomeState>(
//             builder: (context, state) {
//               final homeCubit = BlocProvider.of<HomeCubit>(context);
//               final data = homeCubit.listServerProviderByLocationWithFilter;
//
//               return Skeletonizer(
//                 enabled: state is HomeLoading,
//                 child: data.isEmpty
//                     ? Center(child: Text('لا يوجد بيانات لعرضها'))
//                     : ListView.builder(
//                   scrollDirection: Axis.horizontal,
//                   itemCount: data.length,
//                   itemBuilder: (context, index) {
//                     return ServiceProviderCard(
//                       isFirst: index == 0,
//                       isEnd: index == data.length - 1,
//                       serverProviderModel: data[index],
//                     );
//                   },
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
class CustomServiceProviderRow extends StatefulWidget {
  const CustomServiceProviderRow({super.key});

  @override
  State<CustomServiceProviderRow> createState() => _CustomServiceProviderRowState();
}

class _CustomServiceProviderRowState extends State<CustomServiceProviderRow> with TickerProviderStateMixin {
  late TabController _tabController;

  final List<String> categories = [
    'الكل', // 👈 تمت إضافته هنا
    'سباكة',
    'الأجهزة المنزلية',
    'كهرباء',
    'المنيوم وزجاج',
    'الديكور',
    'الحدادة',
    'تعهدات شاملة',
    'صيانة الأجهزة الالكترونية',
    'النجارة',
  ];

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: categories.length, vsync: this);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final cubit = BlocProvider.of<HomeCubit>(context);

      await cubit.getServerProviderByLocation(context); // ✅ تحميل البيانات أولًا

      cubit.filterProvidersByCategory(categories[0]); // ✅ فلترة بعد التحميل
    });

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        final selectedCategory = categories[_tabController.index];
        BlocProvider.of<HomeCubit>(context).filterProvidersByCategory(selectedCategory);
      }
    });

  }


  // @override
  // Widget build(BuildContext context) {
  //   return Column(
  //     children: [
  //       TabBar(
  //         controller: _tabController,
  //         isScrollable: true,
  //         labelColor: Colors.black,
  //         indicatorColor: Colors.amber,
  //         tabs: categories.map((name) => Tab(text: name)).toList(),
  //       ),
  //       SizedBox(
  //         height: 300,
  //         child: BlocBuilder<HomeCubit, HomeState>(
  //           builder: (context, state) {
  //             final data = BlocProvider.of<HomeCubit>(context).listServerProviderByLocationWithFilter;
  //
  //             return Skeletonizer(
  //               enabled: state is HomeLoading,
  //               child: data.isEmpty
  //                   ? const Center(child: Text('لا يوجد بيانات لعرضها'))
  //                   : ListView.builder(
  //                 scrollDirection: Axis.horizontal,
  //                 itemCount: data.length,
  //                 itemBuilder: (context, index) {
  //                   return ServiceProviderCard(
  //                     isFirst: index == 0,
  //                     isEnd: index == data.length - 1,
  //                     serverProviderModel: data[index],
  //                   );
  //                 },
  //               ),
  //             );
  //           },
  //         ),
  //       ),
  //     ],
  //   );
  // }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ✅ التابات بالدزاين الجديد
        SizedBox(
          height: 45,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final isSelected = _tabController.index == index;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _tabController.animateTo(index);
                  });
                  BlocProvider.of<HomeCubit>(context).filterProvidersByCategory(categories[index]);
                },
                child: Container(
                  height: 30,
                  margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: _tabController.index == index ? ColorManager.primary : ColorManager.lightGrey,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.transparent),
                  ),
                  child: Center(
                    child: Text(
                      categories[index],
                      style: FontManager.s10w400(
                        color: _tabController.index == index ? ColorManager.white : ColorManager.textHint,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        // ✅ مزودي الخدمة
        SizedBox(
          height: 300,
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              final data = BlocProvider.of<HomeCubit>(context).listServerProviderByLocationWithFilter;

              return Skeletonizer(
                enabled: state is HomeLoading,
                child: data.isEmpty
                    ? const Center(child: Text('لا يوجد بيانات لعرضها'))
                    : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return ServiceProviderCard(
                      isFirst: index == 0,
                      isEnd: index == data.length - 1,
                      serverProviderModel: data[index],
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }


  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
