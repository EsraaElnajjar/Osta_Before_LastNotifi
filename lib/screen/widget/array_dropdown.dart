import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/data/model/governorates_with_areas/governorates_with_areas.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/service_provider_screen/cubit/service_provider_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

class ArrayDropdown extends StatelessWidget {
  const ArrayDropdown({super.key, this.color});
  final Color? color;
  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    int? value;
    return Column(
      children: [
        SizedBox(height: 5),
        Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
          ),
          child: BlocBuilder<ServiceProviderCubit, ServiceProviderState>(
            builder: (context, state) {
              var storeg = GetStorage();
              var areaId = storeg.read("areaId");
              return DropdownButtonFormField<int>(
                value: areaId == null ? null : areaId['id'],
                items: AreasController.areaDropDownList,
                onChanged: (val) {
                  BlocProvider.of<HomeCubit>(context).areaId = val;
                  BlocProvider.of<ServiceProviderCubit>(context)
                      .serviseProviderModel
                      .areaId = val;
                  value = val;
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
