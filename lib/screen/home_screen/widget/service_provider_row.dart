    import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
    import 'package:osta_app/screen/home_screen/widget/service_provider_card.dart';
    import 'package:flutter/material.dart';
    import 'package:flutter_bloc/flutter_bloc.dart';
    import 'package:skeletonizer/skeletonizer.dart';

// class ServiceProviderRow extends StatefulWidget {
//   const ServiceProviderRow({super.key, required this.byRate, this.withFilter});
//   final bool byRate;
//   final bool? withFilter;
//
//   @override
//   State<ServiceProviderRow> createState() => _ServiceProviderRowState();
// }
//
// class _ServiceProviderRowState extends State<ServiceProviderRow> {
//   @override
//   Widget build(BuildContext context) {
//     print("🔥 Row => byRate: ${widget.byRate}, withFilter: ${widget.withFilter}");
//     return Row(
//       children: [
//         SizedBox(
//           width: MediaQuery.sizeOf(context).width,
//           height: 300,
//           child: FutureBuilder(
//             future: BlocProvider.of<HomeCubit>(
//               context,
//             ).getServirProvider(context, widget.byRate).then((value) {
//     print("✅ Providers count: ${value.length}");
//     if ((widget.withFilter ?? false) && BlocProvider.of<HomeCubit>(context).textCategoryChaice != null) {
//       BlocProvider.of<HomeCubit>(context).categoryTextButton(
//         BlocProvider.of<HomeCubit>(context).textCategoryChaice,
//       );
//     }
//
//     return value;
//
//     }),
//             initialData: [],
//             builder: (BuildContext context, snapshot) {
//               return Skeletonizer(
//                 enabled: snapshot.connectionState == ConnectionState.waiting,
//                 child: BlocBuilder<HomeCubit, HomeState>(
//                   builder: (context, state) {
//                     if (widget.byRate) {
//                       if (snapshot.data?.isEmpty ?? true) {
//                         return Center(child: Text('لا يوجد بيانات لعرضها'));
//                       }
//                     } else {
//                       if (BlocProvider.of<HomeCubit>(
//                         context,
//                       ).listServerProviderByLocationWithFilter.isEmpty) {
//                         return Center(child: Text('لا يوجد بيانات لعرضها'));
//                       }
//                     }
//                     return ListView.builder(
//                       itemCount:
//                           widget.withFilter ?? false
//                               ? BlocProvider.of<HomeCubit>(
//                                 context,
//                               ).listServerProviderByLocationWithFilter.length
//                               : snapshot.data?.length,
//                       scrollDirection: Axis.horizontal,
//                       itemBuilder: (context, index) {
//                         if (index == 0) {
//                           return ServiceProviderCard(
//                             isFirst: true,
//                             serverProviderModel:
//                                 widget.withFilter ?? false
//                                     ? BlocProvider.of<HomeCubit>(
//                                       context,
//                                     ).listServerProviderByLocationWithFilter[index]
//                                     : snapshot.data?[index],
//                           );
//                         }
//                         if (index == (widget.withFilter ?? false
//                             ? BlocProvider.of<HomeCubit>(context).listServerProviderByLocationWithFilter.length - 1
//                             : (snapshot.data?.length ?? 1) - 1)) {
//                           return ServiceProviderCard(
//                             isEnd: true,
//                             serverProviderModel:
//                                 widget.withFilter ?? false
//                                     ? BlocProvider.of<HomeCubit>(
//                                       context,
//                                     ).listServerProviderByLocationWithFilter[index]
//                                     : snapshot.data?[index],
//                           );
//                         }
//                         return ServiceProviderCard(
//                           serverProviderModel:
//                               widget.withFilter ?? false
//                                   ? BlocProvider.of<HomeCubit>(
//                                     context,
//                                   ).listServerProviderByLocationWithFilter[index]
//                                   : snapshot.data?[index],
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
    class ServiceProviderRow extends StatefulWidget {
    const ServiceProviderRow({super.key, required this.byRate, this.withFilter});
    final bool byRate;
    final bool? withFilter;

    @override
    State<ServiceProviderRow> createState() => _ServiceProviderRowState();
    }

    class _ServiceProviderRowState extends State<ServiceProviderRow> {
    @override
    Widget build(BuildContext context) {
    print("🔥 Row => byRate: ${widget.byRate}, withFilter: ${widget.withFilter}");

    return Row(
    children: [
    SizedBox(
    width: MediaQuery.sizeOf(context).width,
    height: 300,
    child: FutureBuilder(
    future: BlocProvider.of<HomeCubit>(context)
        .getServirProvider(context, widget.byRate)
        .then((list) {
    final homeCubit = BlocProvider.of<HomeCubit>(context);

    // Apply filter if needed
    if ((widget.withFilter ?? false) && homeCubit.textCategoryChaice != null) {
    homeCubit.categoryTextButton(homeCubit.textCategoryChaice! as String);
    } else {
    homeCubit.listServerProviderByLocationWithFilter = list;
    }

    return list;
    }),
    initialData: const [],
    builder: (context, snapshot) {
    return Skeletonizer(
    enabled: snapshot.connectionState == ConnectionState.waiting,
    child: BlocBuilder<HomeCubit, HomeState>(
    builder: (context, state) {
    final homeCubit = BlocProvider.of<HomeCubit>(context);
    final dataToDisplay = widget.withFilter ?? false
    ? homeCubit.listServerProviderByLocationWithFilter
        : snapshot.data ?? [];

    if (dataToDisplay.isEmpty) {
    return const Center(child: Text('لا يوجد بيانات لعرضها'));
    }

    return ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: dataToDisplay.length,
    itemBuilder: (context, index) {
    return ServiceProviderCard(
    isFirst: index == 0,
    isEnd: index == dataToDisplay.length - 1,
    serverProviderModel: dataToDisplay[index],
    );
    },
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
    }