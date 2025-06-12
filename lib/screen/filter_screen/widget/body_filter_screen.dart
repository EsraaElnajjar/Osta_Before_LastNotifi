import 'package:osta_app/data/models/technicians/server_provider_controller.dart';
import 'package:osta_app/screen/home_screen/widget/service_provider_card.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BodyFilterScreen extends StatelessWidget {
  const BodyFilterScreen({
    super.key,
    required this.type,
    this.area,
    this.region,
    this.subCat,
    this.text,
  });
  final String type;
  final String? text;
  final int? region;
  final int? area;
  final int? subCat;
  @override
  Widget build(BuildContext context) {
    Future future = ServerProviderController().getServerProvederFilterByText(
      text ?? "",
    );
    switch (type) {
      case "text":
        {
          future = ServerProviderController().getServerProvederFilterByText(
            text ?? "",
          );
        }
      case "region":
        {
          future = ServerProviderController().getServerProvederByRegion(
            context,
          );
        }
      case "regionSubCAt":
        {
          future = ServerProviderController()
              .getServerProvederFilterByRegionAndCat(
                region ?? 0,
                area ?? 0,
                subCat ?? 0,
              );
        }
      default:
        {
          future = ServerProviderController().getServerProvederFilterByText(
            text ?? "",
          );
        }
    }
    return Padding(
      padding: const EdgeInsets.all(20),
      child: FutureBuilder(
        future: future,
        builder:
            (context, snapshot) => Skeletonizer(
              enabled: snapshot.connectionState == ConnectionState.waiting,
              child: ListView.builder(
                itemCount: snapshot.data?.length,
                itemBuilder:
                    (context, index) => ServiceProviderCard(
                      serverProviderModel: snapshot.data?[index],
                    ),
              ),
            ),
      ),
    );
  }
}
