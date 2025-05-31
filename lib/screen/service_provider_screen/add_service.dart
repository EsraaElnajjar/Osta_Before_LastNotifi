import 'package:image_picker/image_picker.dart';
import 'package:osta_app/data/model/server_provider/server_provider_model.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/map/map_permission.dart';
import 'package:osta_app/screen/offer/cubit/offer_cubit.dart';
import 'package:osta_app/screen/service_provider_screen/cubit/service_provider_cubit.dart';
import 'package:osta_app/screen/widget/array_dropdown.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:osta_app/screen/widget/region_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:osta_app/screen/widget/transition_page.dart';

class AddServiceScreen extends StatelessWidget {
  const AddServiceScreen({super.key, this.ticnecal});
  final Technician? ticnecal;
  @override
  Widget build(BuildContext context) {
    TextEditingController details = TextEditingController();
    TextEditingController location = TextEditingController();
    if (ticnecal != null) {
      BlocProvider.of<ServiceProviderCubit>(context)
          .serviseProviderModel
          .governorateId = ticnecal!.region!.id;
      BlocProvider.of<ServiceProviderCubit>(context)
          .serviseProviderModel
          .areaId = ticnecal!.area!.id;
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
                        TextRowSize12(text: 'اختر المحافظة'),
                        RegionDropdown(),
                        SizedBox(height: 10),
                        TextRowSize12(text: 'اختر المنطقة'),
                        ArrayDropdown(),
                        SizedBox(height: 10),
                      ],
                    ),
                  ),
                  TextFormField(
                    controller: location,
                    decoration: InputDecoration(
                      hintText: "ادخل العنوان بالتفصيل",
                    ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 30,
                    child: ElevatedButton(
                      onPressed: () => getTo(MapPermission()),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'حدد المنطقة على الخريطة',
                            style: FontManager.s10w700(
                              color: ColorManager.white,
                            ),
                          ),
                          SizedBox(width: 10),
                          Icon(Icons.maps_home_work, color: ColorManager.white),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextRowSize12(text: 'لماذا تحتاج هذه الخدمة'),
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
                  TextRowSize12(text: 'وثق هذه الحالة بالصور'),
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
                            var image = ImagePicker();
                            var images = await image.pickMultiImage(limit: 3);
                            // ignore: use_build_context_synchronously
                            BlocProvider.of<OfferCubit>(context).listImage =
                                images;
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
                                      ).listImage!.length,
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
                                          ).listImage![index].name,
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
                    onPressed:
                        () {}, //BlocProvider.of<OfferCubit>(context).addOrder(
                    //   context: context,
                    //   detsils: details.text,
                    //   withTicnical: ticnecalId != null,
                    //   technicianID: ticnecalId,
                    //   textLocation: location.text,
                    //   location: LatLng(0, 0),
                    // ),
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
  final Technician? technician;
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
                  TextRowSize12(text: TextManager.whatServices),
                  Container(
                    width: MediaQuery.sizeOf(context).width - 40,
                    margin: EdgeInsets.all(5),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: ColorManager.lightGrey,
                    ),
                    child: Wrap(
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
                  TextRowSize12(text: TextManager.chooseSubCategory),
                  Container(
                    width: MediaQuery.sizeOf(context).width - 40,
                    margin: EdgeInsets.all(5),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: ColorManager.darkGrey),
                    ),
                    child: Wrap(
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
