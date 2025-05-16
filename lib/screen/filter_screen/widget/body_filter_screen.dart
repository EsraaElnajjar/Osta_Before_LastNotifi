import 'package:osta_app/data/model/server_provider/server_provider_model.dart';
import 'package:osta_app/screen/home_screen/widget/service_provider_card.dart';
import 'package:flutter/material.dart';

class BodyFilterScreen extends StatelessWidget {
  const BodyFilterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: FutureBuilder(
        future: ServerProviderController().getServerProvederByRegion(context),
        builder:
            (context, snapshot) => ListView.builder(
              itemCount: snapshot.data?.data?.length ?? 0,
              itemBuilder:
                  (context, index) => ServiceProviderCard(
                    serverProviderModel: snapshot.data!.data![index],
                  ),
            ),
      ),
    );
  }
}
