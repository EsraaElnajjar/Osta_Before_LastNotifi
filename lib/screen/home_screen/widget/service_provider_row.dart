import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/home_screen/widget/service_provider_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ServiceProviderRow extends StatelessWidget {
  const ServiceProviderRow({super.key, required this.byRate, this.withFilter});
  final bool byRate;
  final bool? withFilter;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: MediaQuery.sizeOf(context).width,
          height: 300,
          child: FutureBuilder(
            future: BlocProvider.of<HomeCubit>(
              context,
            ).getServirProvider(context, byRate),
            initialData: [],
            builder: (BuildContext context, snapshot) {
              return Skeletonizer(
                enabled: snapshot.connectionState == ConnectionState.waiting,
                child: BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (byRate) {
                      if (snapshot.data?.isEmpty ?? true) {
                        return Center(child: Text('لا يوجد بيانات لعرضها'));
                      }
                    } else {
                      if (BlocProvider.of<HomeCubit>(
                        context,
                      ).listServerProviderByLocationWithFilter.isEmpty) {
                        return Center(child: Text('لا يوجد بيانات لعرضها'));
                      }
                    }
                    return ListView.builder(
                      itemCount:
                          withFilter ?? false
                              ? BlocProvider.of<HomeCubit>(
                                context,
                              ).listServerProviderByLocationWithFilter.length
                              : snapshot.data?.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return ServiceProviderCard(
                            isFirst: true,
                            serverProviderModel:
                                withFilter ?? false
                                    ? BlocProvider.of<HomeCubit>(
                                      context,
                                    ).listServerProviderByLocationWithFilter[index]
                                    : snapshot.data?[index],
                          );
                        }
                        if (index == (snapshot.data?.length ?? 0)) {
                          return ServiceProviderCard(
                            isEnd: true,
                            serverProviderModel:
                                withFilter ?? false
                                    ? BlocProvider.of<HomeCubit>(
                                      context,
                                    ).listServerProviderByLocationWithFilter[index]
                                    : snapshot.data?[index],
                          );
                        }
                        return ServiceProviderCard(
                          serverProviderModel:
                              withFilter ?? false
                                  ? BlocProvider.of<HomeCubit>(
                                    context,
                                  ).listServerProviderByLocationWithFilter[index]
                                  : snapshot.data?[index],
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
