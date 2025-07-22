import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:osta_app/data/models/technicians/technicians_profile.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/service_provider_screen/cubit/service_provider_cubit.dart';
import 'package:osta_app/screen/widget/array_dropdown.dart';
import 'package:osta_app/screen/widget/progress_dialog.dart';
import 'package:osta_app/screen/widget/region_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ServiceProviderSetting extends StatelessWidget {
  const ServiceProviderSetting({super.key, this.technician});
  final TechnicianProfile? technician;
  @override
  Widget build(BuildContext context) {
    BlocProvider.of<ServiceProviderCubit>(context).mediaList = null;
    BlocProvider.of<ServiceProviderCubit>(context).clearList();
    // ignore: unused_local_variable
    LatLng? location;
    return Scaffold(
      body: SingleChildScrollView(
        child: FutureBuilder(
          future: BlocProvider.of<ServiceProviderCubit>(
            context,
          ).autoFull(context, technician),
          initialData: null,
          builder: (context, snapshot) {
            return Container(
              padding: const EdgeInsets.all(30),
              width: MediaQuery.sizeOf(context).width,
              child: Skeletonizer(
                enabled: snapshot.connectionState == ConnectionState.waiting,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CategorySettingScreen(technician: technician),
                    RegionSettingScreen(technician: technician),
                    SizedBox(height: 20),
                    Text('أدخل العنوان بالتفصيل *', style: FontManager.s12w700()),
                    SizedBox(height: 5,),
                    TextFormField(
                      initialValue: technician?.address,
                      onChanged:
                          (val) =>
                              BlocProvider.of<ServiceProviderCubit>(context)
                                  .serviseProviderModel
                                  .address = val,
                      decoration: InputDecoration(
                        hintText: 'العنوان بالتفصيل',
                        hintStyle: FontManager.s12w400(
                          color: ColorManager.textHint2,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text('الموقع على الخريطة', style: FontManager.s14w700()),
                    SizedBox(height: 5),
                    Container(
                      decoration: BoxDecoration(
                        color: ColorManager.primary,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      padding: EdgeInsets.all(3),
                      height: 200,
                      child: Container(
                        color: ColorManager.white2,
                        child: FutureBuilder(
                          future: Geolocator.getCurrentPosition(),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return ProgressWidget();
                            }
                            BlocProvider.of<ServiceProviderCubit>(
                              context,
                            ).markers.add(
                              Marker(
                                markerId: MarkerId('my'),
                                position: LatLng(
                                  snapshot.data?.latitude ?? 37,
                                  snapshot.data?.longitude ?? 37,
                                ),
                              ),
                            );
                            return BlocBuilder<
                              ServiceProviderCubit,
                              ServiceProviderState
                            >(
                              builder: (context, state) {
                                return GoogleMap(
                                  markers:
                                      BlocProvider.of<ServiceProviderCubit>(
                                        context,
                                      ).markers,
                                  myLocationButtonEnabled: true,
                                  onCameraMove: (position) {
                                    BlocProvider.of<ServiceProviderCubit>(
                                      context,
                                    ).changeLocation(position.target);
                                    location = position.target;
                                  },
                                  initialCameraPosition: CameraPosition(
                                    zoom: 8,
                                    target: LatLng(
                                      snapshot.data?.latitude ?? 0,
                                      snapshot.data?.longitude ?? 0,
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ),
                    ServiceProviderType(technician: technician),
                    UplodeImage(technician: technician),
                    SizedBox(height: 30),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width - 60,
                      height: 40,
                      child: ElevatedButton(
                        onPressed:
                            () => BlocProvider.of<ServiceProviderCubit>(
                              context,
                            ).contenueBotton(context, technician),
                        child: Text(
                          'استمرار',
                          style: FontManager.s12w700(color: ColorManager.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class UplodeImage extends StatelessWidget {
  const UplodeImage({super.key, this.technician});
  final TechnicianProfile? technician;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20),
        Container(
          width: MediaQuery.sizeOf(context).width - 60,
          height: 125,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: ColorManager.lightGrey,
          ),
          child: Stack(
            children: [
              Positioned(
                top: 10,
                right: 10,
                child: Text('رفع وثيقة', style: FontManager.s12w700()),
              ),
              BlocBuilder<ServiceProviderCubit, ServiceProviderState>(
                builder: (context, state) {
                  if (BlocProvider.of<ServiceProviderCubit>(
                        context,
                      ).mediaList ==
                      null) {
                    return Positioned(
                      top: 50,
                      right: 15,
                      child: Text(
                        BlocProvider.of<ServiceProviderCubit>(
                                  context,
                                ).serviseProviderModel.providerType ==
                                'company'
                            ? 'ارفع ما يثبت انك تملك شركة رسمية'
                            : 'ارفع ما يثبت شخصيتك(هوية شخصية - جواز سفر ...)',
                        style: FontManager.s8w400,
                      ),
                    );
                  } else {
                    return Positioned(
                      top: 50,
                      right: 15,
                      child: SizedBox(
                        height: 30,
                        width: MediaQuery.sizeOf(context).width - 40,
                        child: TextButton(
                          style: ButtonStyle(
                            padding: WidgetStatePropertyAll(
                              EdgeInsets.symmetric(horizontal: 5),
                            ),
                          ),
                          onPressed:
                              () => BlocProvider.of<ServiceProviderCubit>(
                                context,
                              ).showImage(
                                context,
                                technician?.documents != null,
                              ),
                          child: Text(
                            (BlocProvider.of<ServiceProviderCubit>(
                                          context,
                                        ).mediaList?.name ==
                                        null ||
                                    BlocProvider.of<ServiceProviderCubit>(
                                      context,
                                    ).mediaList!.name.isEmpty)
                                ? "image"
                                : BlocProvider.of<ServiceProviderCubit>(
                                      context,
                                    ).mediaList?.name ??
                                    "image",
                          ),
                        ),
                      ),
                    );
                  }
                },
              ),
              Positioned(
                bottom: 10,
                right: 10,
                child: InkWell(
                  onTap:
                      () =>
                          BlocProvider.of<ServiceProviderCubit>(
                            context,
                          ).uplodeImage(),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: ColorManager.lightPrimary1,
                    ),
                    child: Icon(Icons.add, color: ColorManager.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ServiceProviderType extends StatelessWidget {
  const ServiceProviderType({super.key, this.technician});
  final TechnicianProfile? technician;
  @override
  Widget build(BuildContext context) {
    if (technician?.type != null) {
      BlocProvider.of<ServiceProviderCubit>(
        context,
      ).changeType(technician!.type == "company");
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20),
        Text('نوع مزود الخدمة', style: FontManager.s12w700()),
        SizedBox(height: 10),
        BlocBuilder<ServiceProviderCubit, ServiceProviderState>(
          builder: (context, state) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.sizeOf(context).width / 2 - 35,
                  height: 31,
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        BlocProvider.of<ServiceProviderCubit>(context).type
                            ? ColorManager.primary
                            : ColorManager.lightPrimary2,
                      ),
                    ),
                    onPressed:
                        () => BlocProvider.of<ServiceProviderCubit>(
                          context,
                        ).changeType(true),
                    child: Text(
                      'شركة',
                      style: FontManager.s12w700(
                        color:
                            BlocProvider.of<ServiceProviderCubit>(context).type
                                ? ColorManager.white
                                : ColorManager.primary,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: MediaQuery.sizeOf(context).width / 2 - 35,
                  height: 31,
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        !BlocProvider.of<ServiceProviderCubit>(context).type
                            ? ColorManager.primary
                            : ColorManager.lightPrimary2,
                      ),
                    ),
                    onPressed:
                        () => BlocProvider.of<ServiceProviderCubit>(
                          context,
                        ).changeType(false),
                    child: Text(
                      'فردي',
                      style: FontManager.s12w700(
                        color:
                            !BlocProvider.of<ServiceProviderCubit>(context).type
                                ? ColorManager.white
                                : ColorManager.primary,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class RegionSettingScreen extends StatelessWidget {
  const RegionSettingScreen({super.key, this.technician});
  final TechnicianProfile? technician;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(' اختر المحافظة * ', style: FontManager.s12w700()),
        RegionDropdown(value: technician?.region?.id),
        SizedBox(height: 10),
        Text('اختر المنطقة *', style: FontManager.s12w700()),
        ArrayDropdown(),
      ],
    );
  }
}

class CategorySettingScreen extends StatelessWidget {
  const CategorySettingScreen({super.key, this.technician});
  final TechnicianProfile? technician;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 50),
        Text('الخدمات', style: FontManager.s12w700()),
        SizedBox(height: 5),
        Text(
          'اختر مجال الخدمات التي تقدمها ( اجبارى )',
          style: FontManager.s10w400(color: ColorManager.textHint2),
        ),
        FutureBuilder(
          future: BlocProvider.of<ServiceProviderCubit>(
            context,
          ).getCategory(context),
          builder:
              (context, snapshot) =>
                  BlocBuilder<ServiceProviderCubit, ServiceProviderState>(
                    builder: (context, state) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: MediaQuery.sizeOf(context).width,
                            margin: EdgeInsets.only(top: 10, bottom: 10),
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: ColorManager.lightGrey,
                            ),
                            child: Wrap(
                              spacing: 5,
                              runSpacing: 5,
                              children: BlocProvider.of<ServiceProviderCubit>(
                                context,
                              ).buildListWidget(
                                BlocProvider.of<ServiceProviderCubit>(
                                  context,
                                ).activeListCategory,
                                true,
                                "addCategory",
                              ),
                            ),
                          ),
                          Wrap(
                            spacing: 5,
                            runSpacing: 5,
                            children: BlocProvider.of<ServiceProviderCubit>(
                              context,
                            ).buildListWidget(
                              BlocProvider.of<ServiceProviderCubit>(
                                context,
                              ).getListCategory,
                              false,
                              "removeCategory",
                            ),
                          ),
                          SizedBox(height: 20),
                          Row(
                            children: [
                              Text(
                                TextManager.chooseSubCategory,
                                style: FontManager.s12w700(),
                              ),
                              Text("*"),
                            ],
                          ),
                          Container(
                            width: MediaQuery.sizeOf(context).width,
                            margin: EdgeInsets.only(bottom: 10, top: 10),
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: ColorManager.darkGrey),
                            ),
                            child: Wrap(
                              spacing: 5,
                              runSpacing: 5,
                              children: BlocProvider.of<ServiceProviderCubit>(
                                context,
                              ).buildListWidget(
                                BlocProvider.of<ServiceProviderCubit>(
                                  context,
                                ).activeListSubCategory,
                                true,
                                "addSubCategory",
                              ),
                            ),
                          ),
                          Wrap(
                            spacing: 5,
                            runSpacing: 5,
                            children: BlocProvider.of<ServiceProviderCubit>(
                              context,
                            ).buildListWidget(
                              BlocProvider.of<ServiceProviderCubit>(
                                context,
                              ).getListSubCategory,
                              false,
                              "removeSubCategory",
                            ),
                          ),
                          SizedBox(height: 20),
                        ],
                      );
                    },
                  ),
        ),
      ],
    );
  }
}
