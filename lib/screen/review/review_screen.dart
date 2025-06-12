import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:osta_app/data/models/order/cubit/order_cubit.dart';
import 'package:osta_app/screen/home_screen/home_server_provider.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:osta_app/screen/widget/screen_app.dart';
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key, this.url, this.userId});
  final String? url;
  final int? userId;
  @override
  Widget build(BuildContext context) {
    return ScreenApp(
      withoutFloatingButton: true,
      appbar: AppBar(leading: LeadingButton()),
      body: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: FutureBuilder(
          future: BlocProvider.of<OrderCubit>(
            context,
          ).getReview(userId: userId),
          builder:
              (context, snapshot) => Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: snapshot.data?.data.comments.length ?? 5,
                      itemBuilder: (context, index) {
                        return Skeletonizer(
                          enabled:
                              snapshot.connectionState ==
                              ConnectionState.waiting,
                          child: Column(
                            children: [
                              CommentWidget(
                                review: snapshot.data,
                                index: index,
                              ),
                              SizedBox(height: 10),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      PageReview(
                        text: "Previous",
                        url: snapshot.data?.data.links[0].url ?? "",
                      ),
                      PageReview(
                        text: snapshot.data?.data.links[1].label ?? "",
                        url: "",
                      ),
                      PageReview(
                        text: "Next",
                        url: snapshot.data?.data.links[2].url ?? "",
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

class PageReview extends StatelessWidget {
  const PageReview({super.key, required this.text, required this.url});
  final String url;
  final String text;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      width: 60,
      child: TextButton(
        onPressed: () => getOff(ReviewScreen(url: url)),
        style: ButtonStyle(padding: WidgetStatePropertyAll(EdgeInsets.zero)),
        child: Text(text),
      ),
    );
  }
}
