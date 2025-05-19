import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/offer/cubit/offer_cubit.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:osta_app/screen/widget/progress_dialog.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Completer<GoogleMapController> mapController =
        Completer<GoogleMapController>();
    Set<Marker> marker = <Marker>{};
    return Scaffold(
      body: Stack(
        children: [
          FutureBuilder(
            future: Geolocator.getCurrentPosition(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return ProgressWidget();
              }
              return GoogleMap(
                onTap: (location) {
                  marker.clear();
                  marker.add(
                    Marker(markerId: MarkerId('my'), position: location),
                  );
                },
                markers: marker,
                initialCameraPosition: CameraPosition(
                  target: LatLng(
                    snapshot.data?.latitude ?? 36,
                    snapshot.data?.longitude ?? 39,
                  ),
                  zoom: snapshot.data?.latitude == null ? 6 : 13,
                ),
                onMapCreated:
                    (controller) => mapController.complete(controller),
              );
            },
          ),
          Positioned(
            top: 100,
            left: 10,
            right: 10,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7.5),
                  child: LeadingButton(),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: ColorManager.white,
                  ),
                  width: MediaQuery.sizeOf(context).width - 80,
                  child: TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.search,
                        color: ColorManager.textHint2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 100,
            child: Padding(
              padding: EdgeInsets.all(20),
              child: SizedBox(
                width: MediaQuery.sizeOf(context).width - 40,
                child: ElevatedButton(
                  onPressed: () {
                    Get.bottomSheet(
                      BottomSheet(
                        builder:
                            (context) => SizedBox(
                              height: 250,
                              width: MediaQuery.sizeOf(context).width,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    TextManager.addMoreDetailsToYourAddress,
                                    style: FontManager.s14w700(),
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    TextManager.addNearYou,
                                    style: FontManager.s12w400(
                                      color: ColorManager.darkGrey,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Container(
                                    height: 39,
                                    width:
                                        MediaQuery.sizeOf(context).width - 40,
                                    decoration: BoxDecoration(
                                      color: ColorManager.grey,
                                      borderRadius: BorderRadius.circular(7),
                                    ),
                                    child: TextFormField(),
                                  ),
                                  SizedBox(height: 10),
                                  Container(
                                    height: 45,
                                    width:
                                        MediaQuery.sizeOf(context).width - 40,
                                    decoration: BoxDecoration(
                                      color: ColorManager.grey,
                                      borderRadius: BorderRadius.circular(7),
                                    ),
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      child: Text(
                                        TextManager.confirmCurrentLocation,
                                        style: FontManager.s12w700(
                                          color: ColorManager.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        onClosing: () {
                          if (marker.isNotEmpty) {
                            BlocProvider.of<OfferCubit>(context).location =
                                marker.first.position;
                            Get.back();
                          } else {
                            Get.snackbar('خطأ', 'يجب تحديد موقع');
                          }
                        },
                      ),
                    );
                  },
                  child: Text(
                    TextManager.confirmCurrentLocation,
                    style: FontManager.s12w700(color: ColorManager.white),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
