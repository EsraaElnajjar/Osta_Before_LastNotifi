import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/home_screen/widget/service_provider_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ServiceProviderRow extends StatelessWidget {
  const ServiceProviderRow({super.key, required this.byRate});
  final bool byRate;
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
                child: ListView.builder(
                  itemCount: snapshot.data?.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return ServiceProviderCard(
                        isFirst: true,
                        serverProviderModel: snapshot.data?[index],
                      );
                    }
                    if (index == (snapshot.data?.length ?? 0)) {
                      return ServiceProviderCard(
                        isEnd: true,
                        serverProviderModel: snapshot.data?[index],
                      );
                    }
                    return ServiceProviderCard(
                      serverProviderModel: snapshot.data?[index],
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
