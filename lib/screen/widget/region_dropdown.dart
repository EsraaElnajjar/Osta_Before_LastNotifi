import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/data/models/governorates/cubit/governorates_cubit.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../service_provider_screen/cubit/service_provider_cubit.dart';

class RegionDropdown extends StatelessWidget {
  const RegionDropdown({super.key, this.color, this.value});
  final Color? color;
  final int? value;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 5),
        Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
          ),
          child: FutureBuilder(
            future:
                BlocProvider.of<GovernoratesCubit>(context).getGovernorate(),
            builder: (context, snapshot) {
              var storeg = GetStorage();
              var regionId = storeg.read("regionId");
              var item =
                  BlocProvider.of<GovernoratesCubit>(
                    context,
                  ).regionDropDownList;
              var val = (regionId == null ? null : regionId['id']);
              if (item.isNotEmpty && value != null) {
                val = value;
              }
              return Skeletonizer(
                enabled: snapshot.connectionState == ConnectionState.waiting,
                child: DropdownButtonFormField<int>(
                  value: val,
                  items: item,
                  onChanged: (val) {
                    BlocProvider.of<HomeCubit>(context).regionId = val;
                    BlocProvider.of<GovernoratesCubit>(
                      context,
                    ).changeGovernorate(val);
                    BlocProvider.of<ServiceProviderCubit>(context)
                        .serviseProviderModel
                        .governorateId = val;
                  },
                  decoration: InputDecoration(hintText: TextManager.region),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
