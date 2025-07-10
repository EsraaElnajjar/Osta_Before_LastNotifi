import 'package:get_storage/get_storage.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/chats/cubit/chats_cubit.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/chat/cubit/chat_cubit.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/service_provider_screen/service_provider_screen.dart';
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

AppBar chatAppbar(BuildContext context) {
  var storeg = GetStorage();
  var type = storeg.read('type');
  return AppBar(
    toolbarHeight: 102,
    backgroundColor: ColorManager.lightGrey,
    leading: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: BlocBuilder<ChatsCubit, ChatsState>(
        builder: (context, state) {
          return CircleAvatar(
            maxRadius: 5,
            minRadius: 5,
            foregroundImage: NetworkImage(
              Api.imagePath +
                  (BlocProvider.of<ChatsCubit>(context).chatImage ?? ""),
            ),
          );
        },
      ),
    ),
    title: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BlocBuilder<ChatsCubit, ChatsState>(
          builder: (context, state) {
            return Text(
              BlocProvider.of<ChatsCubit>(context).chatName ?? "",
              style: FontManager.s16w400(),
            );
          },
        ),
        Visibility(
          visible: type == 'client',
          child: InkWell(
            onTap: () {
              getTo(
                ServiceProviderScreen(
                  id: BlocProvider.of<ChatCubit>(context).serverProvederId,
                ),
              );
            },
            child: Text(
              TextManager.clickToViewDetails,
              style: FontManager.s12w400(color: ColorManager.textHint2),
            ),
          ),
        ),
      ],
    ),
    actions: [
      InkWell(
        onTap: () => BlocProvider.of<HomeCubit>(context).allMessageButtom(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                ImageManager.chat2,
                fit: BoxFit.fill,
                height: 24,
                width: 24,
              ),
              Text(TextManager.allChats, style: FontManager.s8w400),
            ],
          ),
        ),
      ),
    ],
    bottom: PreferredSize(
      preferredSize:
          BlocProvider.of<ChatsCubit>(context).hasOrder != 0
              ? Size(MediaQuery.sizeOf(context).width, 27)
              : Size(MediaQuery.sizeOf(context).width, 0),
      child: AcceptOrder(isTechnical: type == 'technical'),
    ),
  );
}

class AcceptOrder extends StatelessWidget {
  const AcceptOrder({super.key, required this.isTechnical});
  final bool isTechnical;
  @override
  Widget build(BuildContext context) {
    if (isTechnical) {
      return BlocBuilder<ChatsCubit, ChatsState>(
        builder:
            (context, state) => Visibility(
              visible: BlocProvider.of<ChatsCubit>(context).hasOrder != 0,
              child: SizedBox(
                height: 27,
                child: Row(
                  children: [
                    ElevatedButton(
                      onPressed: () async {
                        if (BlocProvider.of<ChatsCubit>(context).hasOrder == 1) {
                          bool success = await BlocProvider.of<ChatCubit>(context).requestAccept(
                            BlocProvider.of<ChatsCubit>(context).orderId,
                            true,
                          );
                          if (success) {
                            BlocProvider.of<ChatsCubit>(context).changeHasOrder(0);
                          }
                        }
                      },
                      style: ButtonStyle(
                        padding: WidgetStatePropertyAll(EdgeInsets.zero),
                        shadowColor: WidgetStatePropertyAll(Colors.transparent),
                        elevation: WidgetStatePropertyAll(0),
                        shape: WidgetStatePropertyAll(
                          ContinuousRectangleBorder(
                            borderRadius: BorderRadius.circular(0),
                          ),
                        ),
                        fixedSize: WidgetStatePropertyAll(
                          Size(MediaQuery.sizeOf(context).width / 2 - 1, 27),
                        ),
                      ),
                      child: Text(
                        BlocProvider.of<ChatsCubit>(context).hasOrder == 1
                            ? TextManager.requestAccept
                            : "تقديم طلب",
                        style: FontManager.s12w700(color: ColorManager.white),
                      ),
                    ),
                    SizedBox(width: 2),
                    // ElevatedButton(
                    //   onPressed:
                    //       () =>
                    //           BlocProvider.of<ChatCubit>(context).requestAccept(
                    //             BlocProvider.of<ChatsCubit>(context).orderId,
                    //             false,
                    //           ),
                    //   style: ButtonStyle(
                    //     padding: WidgetStatePropertyAll(EdgeInsets.zero),
                    //     shadowColor: WidgetStatePropertyAll(Colors.transparent),
                    //     elevation: WidgetStatePropertyAll(0),
                    //     backgroundColor: WidgetStatePropertyAll(
                    //       ColorManager.lightPrimary4,
                    //     ),
                    //     shape: WidgetStatePropertyAll(
                    //       ContinuousRectangleBorder(
                    //         borderRadius: BorderRadius.circular(0),
                    //       ),
                    //     ),
                    //     fixedSize: WidgetStatePropertyAll(
                    //       Size(MediaQuery.sizeOf(context).width / 2 - 1, 27),
                    //     ),
                    //   ),
                    //   child: Text(
                    //     TextManager.requestRejected,
                    //     style: FontManager.s12w700(color: ColorManager.primary),
                    //   ),
                    // ),
                    ElevatedButton(
                      onPressed: () async {
                        bool success = await BlocProvider.of<ChatCubit>(context).requestAccept(
                          BlocProvider.of<ChatsCubit>(context).orderId,
                          false,
                        );
                        if (success) {
                          BlocProvider.of<ChatsCubit>(context).changeHasOrder(0);
                        }
                      },
                      style: ButtonStyle(
                        padding: WidgetStatePropertyAll(EdgeInsets.zero),
                        shadowColor: WidgetStatePropertyAll(Colors.transparent),
                        elevation: WidgetStatePropertyAll(0),
                        backgroundColor: WidgetStatePropertyAll(ColorManager.lightPrimary4),
                        shape: WidgetStatePropertyAll(
                          ContinuousRectangleBorder(
                            borderRadius: BorderRadius.circular(0),
                          ),
                        ),
                        fixedSize: WidgetStatePropertyAll(
                          Size(MediaQuery.sizeOf(context).width / 2 - 1, 27),
                        ),
                      ),
                      child: Text(
                        TextManager.requestRejected,
                        style: FontManager.s12w700(color: ColorManager.primary),
                      ),
                    ),
                  ],
                ),
              ),
            ),
      );
    } else {
      return Container();
    }
  }
}
