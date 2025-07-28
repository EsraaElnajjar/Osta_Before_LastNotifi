import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:osta_app/data/models/technicians/technicians_profile.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/offer/cubit/offer_cubit.dart';
import 'package:osta_app/screen/service_provider_screen/cubit/service_provider_cubit.dart';
import 'package:osta_app/screen/widget/array_dropdown.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:osta_app/screen/widget/progress_dialog.dart';
import 'package:osta_app/screen/widget/region_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddServiceScreen extends StatelessWidget {
  const AddServiceScreen({super.key, this.ticnecal});
  final TechnicianProfile? ticnecal;
  @override
  Widget build(BuildContext context) {
    //BlocProvider.of<OfferCubit>(context).clearImages();
    BlocProvider.of<OfferCubit>(context).clearImages();
    TextEditingController details = TextEditingController();
    TextEditingController adress = TextEditingController();

    LatLng? location;
    if (ticnecal != null) {
      BlocProvider.of<HomeCubit>(context).regionId = ticnecal!.region?.id;
      BlocProvider.of<HomeCubit>(context).areaId = ticnecal!.area?.id;
    }
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                bottom: 5,
                top: 50,
                left: 10,
                right: 10,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  LeadingButton(),
                  SizedBox(
                    height: 53,
                    width: 53,
                    child: Image.asset(ImageManager.im3, fit: BoxFit.fill),
                  ),
                  SizedBox(width: 37),
                ],
              ),
            ),
            Text(
              'إضافة طلب',
              style: FontManager.s16w700(color: ColorManager.darkGrey),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                children: [
                  ServiceProviderCategory(technician: ticnecal),
                  Visibility(
                    visible: ticnecal == null,
                    child: Column(
                      children: [
                        TextRowSize12(text: ' اختر المحافظة *'),
                        RegionDropdown(),
                        SizedBox(height: 10),
                        TextRowSize12(text: 'اختر المنطقة *'),
                        ArrayDropdown(),
                        SizedBox(height: 10),
                      ],
                    ),
                  ),
                  TextRowSize12(text: ' ادخل العنوان بالتفصيل *'),
                  SizedBox(height: 5),
                  TextFormField(
                    controller: adress,
                    decoration: InputDecoration(
                      hintText: " العنوان بالتفصيل",
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                      color: ColorManager.primary,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    padding: EdgeInsets.all(3),
                    height: 200,
                    width: MediaQuery.sizeOf(context).width - 26,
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
                                snapshot.data?.latitude ?? 0,
                                snapshot.data?.longitude ?? 0,
                              ),
                            ),
                          );
                          return BlocBuilder<
                            ServiceProviderCubit,
                            ServiceProviderState
                          >(
                            builder: (context, state) {
                              return GestureDetector(
                                child: GoogleMap(
                                  markers:
                                      BlocProvider.of<ServiceProviderCubit>(
                                        context,
                                      ).markers,
                                  myLocationButtonEnabled: true,
                                  myLocationEnabled: true,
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
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  //TextRowSize12(text: 'لماذا تحتاج هذه الخدمة'),
                  TextRowSize12(text: 'لماذا تحتاج هذه الخدمة (اختياري)'),
                  SizedBox(height: 5),
                  Container(
                    margin: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: ColorManager.lightGrey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    height: 160,
                    child: TextFormField(
                      controller: details,
                      maxLines: 6,
                      minLines: 6,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        hintText: "اصف بشكل مختصر لماذا تحتاج هذه الخدمة",
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  //TextRowSize12(text: 'وثق هذه الحالة بالصور'),
                  TextRowSize12(text: 'وثق هذه الحالة بالصور (اختياري)'),
                  SizedBox(height: 5),
                  Container(
                    padding: EdgeInsets.all(10),
                    margin: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: ColorManager.lightGrey,
                      border: Border.all(color: Colors.transparent),
                    ),
                    height: 160,
                    child: Stack(
                      children: [
                        InkWell(
                          onTap: () async {
                            BlocProvider.of<OfferCubit>(
                              context,
                            ).addImageToOrder();
                          },
                          child: Center(
                            child: Image.asset(
                              ImageManager.imageShape,
                              height: 60,
                              width: 60,
                            ),
                          ),
                        ),
                        BlocBuilder<OfferCubit, OfferState>(
                          builder: (context, state) {
                            if (BlocProvider.of<OfferCubit>(
                                  context,
                                ).listImage?.isEmpty ??
                                true) {
                              return Text(
                                'ارفع 3 صور على الأكثر',
                                style: FontManager.s12w400(),
                              );
                            } else {
                              return SizedBox(
                                height: 30,
                                width: MediaQuery.sizeOf(context).width - 40,
                                child: ListView.builder(
                                  itemCount:
                                      BlocProvider.of<OfferCubit>(
                                        context,
                                      ).listImage?.length,
                                  scrollDirection: Axis.horizontal,
                                  itemBuilder:
                                      (context, index) => TextButton(
                                        style: ButtonStyle(
                                          padding: WidgetStatePropertyAll(
                                            EdgeInsets.symmetric(horizontal: 5),
                                          ),
                                        ),
                                        onPressed:
                                            () => BlocProvider.of<OfferCubit>(
                                              context,
                                            ).showImageWithFile(context, index),
                                        child: Text(
                                          BlocProvider.of<OfferCubit>(
                                                context,
                                              ).listImage?[index].name ??
                                              "",
                                        ),
                                      ),
                                ),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),


                  SizedBox(height: 20),
                  ElevatedButton(
                    // onPressed: () {
                    //   BlocProvider.of<OfferCubit>(context).addOrder(
                    //     context,
                    //     adress.text,
                    //     //details.text,
                    //     details.text.trim().isEmpty ? 'لا يوجد تفاصيل لعرضها فى هذا الطلب' : details.text,
                    //     location ?? LatLng(0, 0),
                    //     tId: ticnecal?.id,
                    //   );
                    // },
                    onPressed: () {
                      final offerCubit = BlocProvider.of<OfferCubit>(context);
                      final serviceCubit = BlocProvider.of<ServiceProviderCubit>(context);
                      final homeCubit = BlocProvider.of<HomeCubit>(context);

                      // بناء البيانات
                      String region = homeCubit.regionId?.toString() ?? 'غير محددة';
                      String area = homeCubit.areaId?.toString() ?? 'غير محددة';
                      String addressText = adress.text.trim().isEmpty ? 'يرجى ادخال العنوان' : adress.text;
                      String detailsText = details.text.trim().isEmpty ? 'يرجى ادخال تفاصيل الطلب' : details.text;
                      String locationText = location == null
                          ? 'لم يتم تحديد الموقع'
                          : '${location!.latitude}, ${location!.longitude}';
                      String categories = serviceCubit.activeListCategory.map((e) => e.name).join(', ');
                      String subCategories = serviceCubit.activeListSubCategory.map((e) => e.name).join(', ');
                      String images = (offerCubit.listImage?.isEmpty ?? true)
                          ? 'لا يوجد صور'
                          : '${offerCubit.listImage!.length} صورة مرفوعة';

                      // عرض التنبيه قبل الإرسال
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Center(child: Text('هل انت متأكد من هذا الطلب ؟ فى حال إضافته لا يمكنك التعديل عليه !',
                              style: TextStyle(
                                fontSize: 18,
                                color: ColorManager.primary,
                              ),)),
                            content: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(' العنوان: $addressText'),
                                  // Text('🧭 الموقع: $locationText'),
                                  // Text('🏙️ المحافظة: $region'),
                                  // Text('🗺️ المنطقة: $area'),
                                  Text(' الفئات: $categories'),
                                  Text(' الفئات الفرعية: $subCategories'),
                                  Text(' تفاصيل الطلب : $detailsText'),
                                  // Text('🖼️ الصور: $images'),
                                ],
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text(
                                  'الغاء',
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: ColorManager.primary,
                                  foregroundColor: Colors.white,
                                ),
                                onPressed: () {
                                  Navigator.pop(context);
                                  offerCubit.addOrder(
                                    context,
                                    addressText,
                                    detailsText,
                                    location ?? LatLng(0, 0),
                                    tId: ticnecal?.id,
                                  );
                                },
                                child: Text('تأكيد الإرسال'),
                              ),
                            ],

                          );
                        },
                      );
                    },

                    style: ButtonStyle(
                      fixedSize: WidgetStatePropertyAll(
                        Size(MediaQuery.sizeOf(context).width - 40, 42),
                      ),
                    ),
                    child: Text(
                      'ارسال طلب',
                      style: FontManager.s16w700(color: ColorManager.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ServiceProviderCategory extends StatelessWidget {
  const ServiceProviderCategory({super.key, this.technician});
  final TechnicianProfile? technician;
  @override
  Widget build(BuildContext context) {
    BlocProvider.of<ServiceProviderCubit>(context).clearList();
    return FutureBuilder(
      future: BlocProvider.of<ServiceProviderCubit>(
        context,
      ).getCategory(context),
      builder:
          (
            context,
            snapshot,
          ) => BlocBuilder<ServiceProviderCubit, ServiceProviderState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //TextRowSize12(text: TextManager.whatServices),
                  TextRowSize12(text: '${TextManager.whatServices} *'),
                  Container(
                    width: MediaQuery.sizeOf(context).width - 40,
                    margin: EdgeInsets.all(5),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: ColorManager.lightGrey,
                    ),
                    child:
                        BlocProvider.of<ServiceProviderCubit>(
                              context,
                            ).activeListCategory.isEmpty
                            ? Text(
                              'الرجاء اختيار فئة',
                              style: FontManager.s11w400(
                                color: ColorManager.textHint2,
                              ),
                            )
                            : Wrap(
                              alignment: WrapAlignment.start,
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
                                technician: technician,
                              ),
                            ),
                  ),
                  Wrap(
                    spacing: 5,
                    runSpacing: 5,
                    alignment: WrapAlignment.start,
                    children: BlocProvider.of<ServiceProviderCubit>(
                      context,
                    ).buildListWidget(
                      BlocProvider.of<ServiceProviderCubit>(
                        context,
                      ).getListCategory,
                      false,
                      "removeCategory",
                      technician: technician,
                    ),
                  ),
                  SizedBox(height: 20),
                  //TextRowSize12(text: TextManager.chooseSubCategory),
                  TextRowSize12(text: '${TextManager.chooseSubCategory} *'),
                  Container(
                    width: MediaQuery.sizeOf(context).width - 40,
                    margin: EdgeInsets.all(5),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: ColorManager.darkGrey),
                    ),
                    child:
                        BlocProvider.of<ServiceProviderCubit>(
                              context,
                            ).activeListSubCategory.isEmpty
                            ? Text(
                              'الرجاء اختيار فئة فرعية',
                              style: FontManager.s11w400(
                                color: ColorManager.textHint2,
                              ),
                            )
                            : Wrap(
                              spacing: 5,
                              runSpacing: 5,
                              alignment: WrapAlignment.start,
                              children: BlocProvider.of<ServiceProviderCubit>(
                                context,
                              ).buildListWidget(
                                BlocProvider.of<ServiceProviderCubit>(
                                  context,
                                ).activeListSubCategory,
                                true,
                                "addSubCategory",
                                technician: technician,
                              ),
                            ),
                  ),
                  Wrap(
                    spacing: 5,
                    runSpacing: 5,
                    alignment: WrapAlignment.start,
                    children: BlocProvider.of<ServiceProviderCubit>(
                      context,
                    ).buildListWidget(
                      BlocProvider.of<ServiceProviderCubit>(
                        context,
                      ).getListSubCategory,
                      false,
                      "removeSubCategory",
                      technician: technician,
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              );
            },
          ),
    );
  }
}

class ServiesTextWidget extends StatelessWidget {
  const ServiesTextWidget({
    super.key,
    required this.press,
    required this.text,
    this.active,
  });
  final String text;
  final void Function()? press;
  final bool? active;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: press,
      child: Container(
        decoration: BoxDecoration(
          color:
              active ?? false
                  ? ColorManager.lightPrimary2
                  : ColorManager.lightPrimary3,
          borderRadius: BorderRadius.circular(3),
        ),
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text, style: FontManager.s10w400(color: ColorManager.primary)),
            SizedBox(width: 5),
            Text(
              'X',
              style: FontManager.s10w700(color: ColorManager.darkPrimary),
            ),
          ],
        ),
      ),
    );
  }
}

class TextRowSize12 extends StatelessWidget {
  const TextRowSize12({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            text,
            style: FontManager.s12w700(color: ColorManager.darkGrey),
          ),
        ),
      ],
    );
  }
}
