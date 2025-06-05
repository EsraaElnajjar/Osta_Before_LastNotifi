import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/data/models/governorates/cubit/governorates_cubit.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/service_provider_screen/cubit/service_provider_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ArrayDropdown extends StatelessWidget {
  const ArrayDropdown({super.key, this.color});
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
          child: BlocBuilder<GovernoratesCubit, GovernoratesState>(
            builder: (context, state) {
              return DropdownButtonFormField<int>(
                value: BlocProvider.of<GovernoratesCubit>(context).areaChoise,
                items:
                    BlocProvider.of<GovernoratesCubit>(
                      context,
                    ).areaDropDownList,
                onChanged: (val) {
                  BlocProvider.of<HomeCubit>(context).areaId = val;
                  BlocProvider.of<ServiceProviderCubit>(context)
                      .serviseProviderModel
                      .areaId = val;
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
