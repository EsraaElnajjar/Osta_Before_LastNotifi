import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/auth/user_updata.dart';
import 'package:osta_app/data/models/technicians/technicians_profile.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';
import 'package:osta_app/screen/map/map_permission.dart';
import 'package:osta_app/screen/service_provider_screen/cubit/service_provider_cubit.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:flutter/material.dart';

import '../widget/progress_dialog.dart';

class UpdateProfile extends StatelessWidget {
  const UpdateProfile({super.key, this.technician});
  final TechnicianProfile? technician;
  @override
  Widget build(BuildContext context) {
    TextEditingController username = TextEditingController(
      text: technician?.name,
    );
    TextEditingController mobil = TextEditingController(
      text: technician?.mobile,
    );
    TextEditingController email = TextEditingController(
      text: technician?.email,
    );
    Future<Position?> _getCurrentLocation() async {
      bool serviceEnabled;
      LocationPermission permission;

      // هل خدمة الموقع شغالة؟
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        // رجع null لو مش شغالة
        print('❌ Location services are disabled.');
        return null;
      }

      // تحقق من الأذونات
      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          print('❌ Location permissions are denied');
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        print('❌ Location permissions are permanently denied.');
        return null;
      }

      // ✅ الحصول على الموقع الحالي
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    }
    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        leading: LeadingButton(),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(TextManager.account, style: FontManager.s14w700()),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 150,
                width: 150,
                child: Stack(
                  children: [
                    // BlocBuilder<ServiceProviderCubit, ServiceProviderState>(
                    //   builder: (context, state) {
                    //     return CircleAvatar(
                    //       foregroundImage: FileImage(
                    //         File(
                    //           BlocProvider.of<ServiceProviderCubit>(
                    //                 context,
                    //               ).profileImage?.path ??
                    //               "",
                    //         ),
                    //       ),
                    //       backgroundImage: NetworkImage(
                    //         Api.imagePath + (technician?.profileImage ?? ""),
                    //       ),
                    //       radius: 75,
                    //     );
                    //   },
                    // ),
                    BlocBuilder<ServiceProviderCubit, ServiceProviderState>(
                      builder: (context, state) {
                        final cubit = BlocProvider.of<ServiceProviderCubit>(context);
                        final profileImage = cubit.profileImage;
          
                        return CircleAvatar(
                          radius: 75,
                          backgroundImage: profileImage != null
                              ? FileImage(File(profileImage.path))
                              : NetworkImage(Api.imagePath + (technician?.profileImage ?? "")) as ImageProvider,
                        );
                      },
                    ),
          
                    Positioned(
                      right: 5,
                      bottom: 2,
                      child: Container(
                        height: 30,
                        width: 30,
                        color: ColorManager.white,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          onPressed:
                              () =>
                                  BlocProvider.of<ServiceProviderCubit>(
                                    context,
                                  ).uplodeProfileImage(),
                          icon: Icon(
                            Icons.edit,
                            color: ColorManager.primary,
                            size: 25,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  children: [
                    TextFormField(
                      controller: username,
                      decoration: InputDecoration(
                        hintText: TextManager.username,
                        hintStyle: FontManager.s12w400(
                          color: ColorManager.textHint2,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      controller: mobil,
                      enabled: false,
                      decoration: InputDecoration(
                        hintText: TextManager.mobileHint,
                        hintStyle: FontManager.s12w400(
                          color: ColorManager.textHint2,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      controller: email,
                      decoration: InputDecoration(
                        hintText: TextManager.email,
                        hintStyle: FontManager.s12w400(
                          color: ColorManager.textHint2,
                        ),
                      ),
                    ),
                    SizedBox(height: 30),
                    LoctionRow(),
                    SizedBox(height: 10),
                    TextFormField(
                      enabled: false,
                      decoration: InputDecoration(
                        hintText: TextManager.needLocation,
                        hintStyle: FontManager.s12w400(
                          color: ColorManager.textHint2,
                        ),
                        border: UnderlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 30),
                    Container(
                      decoration: BoxDecoration(
                        color: ColorManager.primary,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      padding: EdgeInsets.all(3),
                      height: 200,
                      width: MediaQuery.sizeOf(context).width - 26,
                      child: FutureBuilder<Position>(
                        future: Geolocator.getCurrentPosition(),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return ProgressWidget();
                          }

                          if (!snapshot.hasData) {
                            return Center(child: Text("تعذر الحصول على الموقع"));
                          }

                          final position = snapshot.data!;
                          final initialLatLng = LatLng(position.latitude, position.longitude);

                          return BlocBuilder<ServiceProviderCubit, ServiceProviderState>(
                            builder: (context, state) {
                              final cubit = BlocProvider.of<ServiceProviderCubit>(context);


                              final myMarkerExists = cubit.markers.any((m) => m.markerId.value == 'my');
                              if (!myMarkerExists) {
                                cubit.markers.add(
                                  Marker(
                                    markerId: MarkerId('my'),
                                    position: initialLatLng,
                                  ),
                                );
                              }

                              return GoogleMap(
                                initialCameraPosition: CameraPosition(
                                  target: initialLatLng,
                                  zoom: 15,
                                ),
                                myLocationEnabled: true,
                                myLocationButtonEnabled: true,
                                markers: cubit.markers,
                                onCameraMove: (cameraPosition) {
                                  cubit.changeLocation(cameraPosition.target);
                                 // location = cameraPosition.target;
                                },
                              );
                            },
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 30),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width - 40,
                      height: 36,
                      child: ElevatedButton(
                        onPressed: () {
                          if (BlocProvider.of<ServiceProviderCubit>(
                                context,
                              ).profileImage !=
                              null) {
                            BlocProvider.of<AuthCubit>(context).updateProfile(
                              UserUpdata(
                                email: email.text,
                                name: username.text,
                                phone: mobil.text,
                                profileImage:
                                    BlocProvider.of<ServiceProviderCubit>(
                                      context,
                                    ).profileImage!,
                              ),
                            );
                          }
                        },
                        child: Text(
                          TextManager.save,
                          style: FontManager.s12w700(color: ColorManager.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
