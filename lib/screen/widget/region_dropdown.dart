import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/data/model/governorates_with_areas/governorates_with_areas.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/service_provider_screen/cubit/service_provider_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

class RegionDropdown extends StatelessWidget {
  const RegionDropdown({super.key, this.color});
  final Color? color;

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
            future: BlocProvider.of<ServiceProviderCubit>(context).getRegion(),
            initialData: [],
            builder: (BuildContext context, AsyncSnapshot snapshot) {
              var storeg = GetStorage();
              var regionId = storeg.read("regionId");
              return DropdownButtonFormField<int>(
                value: regionId == null ? null : regionId['id'],
                items: AreasController.regionDropDownList,
                onChanged: (val) {
                  BlocProvider.of<HomeCubit>(context).regionId = val;
                  BlocProvider.of<ServiceProviderCubit>(
                    context,
                  ).changeRegion(val);
                },
                decoration: InputDecoration(hintText: TextManager.region),
              );
            },
          ),
        ),
      ],
    );
  }
}
