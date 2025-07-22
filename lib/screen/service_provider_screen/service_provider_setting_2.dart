import 'package:osta_app/data/models/technicians/technicians_profile.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/service_provider_screen/cubit/service_provider_cubit.dart';
import 'package:osta_app/screen/widget/screen_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'dart:typed_data';

class ServiceProviderSetting2 extends StatelessWidget {
  const ServiceProviderSetting2({super.key, this.technician});
  final TechnicianProfile? technician;
  @override
  Widget build(BuildContext context) {
    var storge = GetStorage();
    return ScreenApp(
      withoutFloatingButton: true,
      appbar: setting2Appbar(context, technician),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('الاسم الكامل *', style: FontManager.s14w700()),
              SizedBox(height: 5),
              TextFormField(
                initialValue: technician?.name,
                onChanged:
                    (val) =>
                        BlocProvider.of<ServiceProviderCubit>(context)
                            .serviseProviderModel
                            .name = val,
                decoration: InputDecoration(
                  hintText: 'ادخل الاسم كامل',
                  hintStyle: FontManager.s12w400(color: ColorManager.black),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text('رقم الهاتف', style: FontManager.s14w700()),
              SizedBox(height: 5),
              TextFormField(
                enabled: false,
                initialValue: storge.read('phone'),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: ColorManager.grey.withOpacity(0.4),
                  hintText: TextManager.mobileHint,
                  hintStyle: FontManager.s12w400(color: ColorManager.textHint2),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(' الوصف *', style: FontManager.s14w700()),
              SizedBox(height: 5),
              Container(
                height: 124,
                width: MediaQuery.of(context).size.width - 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: ColorManager.lightGrey,
                ),
                child: TextFormField(
                  initialValue: technician?.description,
                  onChanged:
                      (val) =>
                          BlocProvider.of<ServiceProviderCubit>(context)
                              .serviseProviderModel
                              .description = val,
                  maxLines: 5,
                  minLines: 5,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: ColorManager.white,
                    hintText: 'اكتب شرح للخدمة بما لا يتجاوز 10 أسطر',
                    hintStyle: FontManager.s14w400(
                      color: ColorManager.textHint2,
                    ),
                  ),
                ),
              ),
              Features(),
              SizedBox(height: 20),
              Text('أسئلة شائعة:', style: FontManager.s14w700()),
              SizedBox(height: 5),
              Text(
                'اسأل وجاوب عن أكثر الأسئلة التي يمكن أن يتسائل عنها العميل',
                style: FontManager.s8w400,
              ),
              QutionList(),
              FloatingActionButton(
                onPressed:
                    () =>
                        BlocProvider.of<ServiceProviderCubit>(
                          context,
                        ).addNewQution(),
                backgroundColor: ColorManager.primary,
                shape: CircleBorder(),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Icons.add, color: ColorManager.white, size: 15),
                      Text(
                        'أضف\nسؤال',
                        overflow: TextOverflow.fade,
                        style: FontManager.s8w600(color: ColorManager.white),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.all(20),
                    child: ElevatedButton(
                      onPressed: () {
                        BlocProvider.of<ServiceProviderCubit>(
                          context,
                        ).saveInfo();
                      },
                      child: Text(
                        'حفظ المعلومات',
                        style: TextStyle(color: ColorManager.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Features extends StatelessWidget {
  const Features({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: BlocProvider.of<ServiceProviderCubit>(context).getFeatures(),
      builder:
          (
            context,
            snapshot,
          ) => BlocBuilder<ServiceProviderCubit, ServiceProviderState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  Text('ما الميزات التي تملكها؟ * ', style: FontManager.s14w700()),
                  SizedBox(height: 5),
                  Container(
                    width: MediaQuery.sizeOf(context).width - 40,
                    margin: EdgeInsets.all(5),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: ColorManager.inputText),
                      color: ColorManager.white,
                    ),
                    child: Wrap(
                      spacing: 5,
                      runSpacing: 5,
                      children: BlocProvider.of<ServiceProviderCubit>(
                        context,
                      ).buildListWidget(
                        BlocProvider.of<ServiceProviderCubit>(
                          context,
                        ).activeListfeatures,
                        true,
                        "addFeatures",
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
                      ).getListFeatures,
                      false,
                      "removeFeatures",
                    ),
                  ),
                ],
              );
            },
          ),
    );
  }
}

AppBar setting2Appbar(BuildContext context, TechnicianProfile? technician) {
  return AppBar(
    leadingWidth: 0,
    leading: SizedBox(),
    elevation: 0,
    shadowColor: Colors.transparent,
    toolbarHeight: 179,
    shape: OutlineInputBorder(
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(18),
        bottomRight: Radius.circular(18),
      ),
    ),
    backgroundColor: ColorManager.primary,
    title: SizedBox(
      height: 179,
      width: MediaQuery.of(context).size.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          SizedBox(
            height: 179,
            width: MediaQuery.of(context).size.width / 2,
            child: Stack(
              children: [
                Positioned(
                  bottom: 90,
                  right: 20,
                  child: Icon(
                    Icons.circle,
                    color: ColorManager.circal,
                    size: 14,
                  ),
                ),
                Positioned(
                  bottom: 112,
                  right: 30,
                  child: Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: ColorManager.white,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: CircleAvatar(
                          backgroundImage: AssetImage(ImageManager.testImage),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 130,
                  right: 68,
                  child: Icon(
                    Icons.circle,
                    color: ColorManager.circal,
                    size: 8,
                  ),
                ),
                Positioned(
                  bottom: 123,
                  right: 85,
                  child: Container(
                    height: 35,
                    width: 35,
                    decoration: BoxDecoration(
                      color: ColorManager.white,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(2),
                        child: CircleAvatar(
                          backgroundImage: AssetImage(ImageManager.testImage),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 110,
                  right: 120,
                  child: Container(
                    height: 24,
                    width: 24,
                    decoration: BoxDecoration(
                      color: ColorManager.gold,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(2),
                        child: CircleAvatar(
                          backgroundImage: AssetImage(ImageManager.testImage),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 100,
                  right: 140,
                  child: Icon(
                    Icons.circle,
                    color: ColorManager.circal,
                    size: 10,
                  ),
                ),
                Positioned(
                  bottom: 20,
                  right: 40,
                  child:
                      BlocBuilder<ServiceProviderCubit, ServiceProviderState>(
                        builder: (context, state) {
                          return FutureBuilder(
                            future:
                                BlocProvider.of<ServiceProviderCubit>(
                                  context,
                                ).profileImage?.readAsBytes(),
                            builder:
                                (context, snapshot) => CircleAvatar(
                                  backgroundImage: AssetImage(
                                    ImageManager.profileEmpty,
                                  ),
                                  // foregroundImage:
                                  //     snapshot.data != null
                                  //         ? MemoryImage(snapshot.data!)
                                  //         : AssetImage(
                                  //           ImageManager.profileEmpty,
                                  //         ),
                                  foregroundImage: AssetImage(ImageManager.profileEmpty),
                                  radius: 50,
                                ),
                          );
                        },
                      ),
                ),
                Positioned(
                  bottom: 18,
                  right: 52,
                  child: InkWell(
                    onTap:
                        () =>
                            BlocProvider.of<ServiceProviderCubit>(
                              context,
                            ).uplodeProfileImage(),
                    child: Container(
                      padding: EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: ColorManager.white2,
                      ),
                      child: Icon(
                        Icons.add,
                        color: ColorManager.primary,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Icon(Icons.circle, color: ColorManager.white, size: 12),
                  SizedBox(width: 5),
                  Text(
                    'شروط الصورة:',
                    style: FontManager.s12w700(color: ColorManager.white),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8, top: 3),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'واضحة',
                      style: FontManager.s8w400wC(color: ColorManager.white),
                    ),
                    Text(
                      'رسمية',
                      style: FontManager.s8w400wC(color: ColorManager.white),
                    ),
                    Text(
                      'لا تنافي الاخلاق العامة',
                      style: FontManager.s8w400wC(color: ColorManager.white),
                    ),
                    Text(
                      'تحتوي على شخص واحد فقط',
                      style: FontManager.s8w400wC(color: ColorManager.white),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Text(
                'انظر إلى الأمثلة الموجودة فوق الصورة',
                style: FontManager.s8w400wC(color: ColorManager.black),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

class QutionList extends StatelessWidget {
  const QutionList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 10),
        BlocBuilder<ServiceProviderCubit, ServiceProviderState>(
          builder: (context, state) {
            return ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              itemCount:
                  BlocProvider.of<ServiceProviderCubit>(context).qutionNumber,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                TextEditingController q = TextEditingController(
                  text:
                      BlocProvider.of<ServiceProviderCubit>(
                        context,
                      ).serviseProviderModel.questions?[index]['question'],
                );
                TextEditingController a = TextEditingController(
                  text:
                      BlocProvider.of<ServiceProviderCubit>(
                        context,
                      ).serviseProviderModel.questions?[index]['answer'],
                );
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('السؤال', style: FontManager.s8w700),
                        Visibility(
                          visible: index != 0,
                          child: Row(
                            children: [
                              SizedBox(
                                height: 25,
                                width: 25,
                                child: IconButton(
                                  style: ButtonStyle(
                                    padding: WidgetStatePropertyAll(
                                      EdgeInsets.all(0),
                                    ),
                                  ),
                                  onPressed:
                                      () =>
                                          BlocProvider.of<ServiceProviderCubit>(
                                            context,
                                          ).addNewQution(
                                            delete: true,
                                            index: index,
                                          ),
                                  padding: EdgeInsets.only(left: 10),
                                  icon: Icon(
                                    Icons.delete_outline,
                                    size: 20,
                                    color: ColorManager.primary,
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 25,
                                width: 35,
                                child: IconButton(
                                  padding: EdgeInsets.only(left: 10),
                                  onPressed: () {},
                                  icon: Icon(
                                    Icons.edit_note_outlined,
                                    size: 20,
                                    color: ColorManager.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Container(
                      height: 27,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: ColorManager.lightGrey,
                      ),
                      child: TextFormField(
                        style: TextStyle(fontSize: 12),
                        controller: q,
                        onChanged:
                            (val) => BlocProvider.of<ServiceProviderCubit>(
                              context,
                            ).addQution(index, q.text, a.text),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                          isDense: true,
                          hintText: "مثال: هل تشمل الخدمة سعر فطع التبديل؟",
                          hintStyle: FontManager.s8w400,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text('الجواب', style: FontManager.s8w700),
                    SizedBox(height: 5),
                    Container(
                      height: 27,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: ColorManager.lightGrey,
                      ),
                      child: TextFormField(
                        style: TextStyle(fontSize: 12),
                        controller: a,
                        onChanged:
                            (val) => BlocProvider.of<ServiceProviderCubit>(
                              context,
                            ).addQution(index, q.text, a.text),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                          isDense: true,
                          hintText:
                              "مثال: لا تشمل الخدمة سعر القطع ولكن يمكن تأمينها",
                          hintStyle: FontManager.s8w400,
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
        SizedBox(height: 10),
      ],
    );
  }
}
