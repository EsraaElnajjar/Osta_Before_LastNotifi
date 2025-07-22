import 'package:get_storage/get_storage.dart';
import 'package:osta_app/data/models/chats/chats_controller.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/Auth/login_screen.dart';
import 'package:osta_app/screen/chat/widget/chat_person_widget.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:osta_app/screen/widget/screen_app.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AllChatsScreen extends StatelessWidget {
  const AllChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenApp(
      withoutFloatingButton: true,
      appbar: AppBar(
        leading: LeadingButton(),
        title: Center(
          child: Text(TextManager.chats, style: FontManager.s17w400()),
        ),
        actions: [
          // IconButton(
          //   onPressed: () => Get.back(),
          //   icon: Center(
          //     child: Icon(Icons.search, color: ColorManager.primary, size: 24),
          //   ),
          // ),
        ],
      ),
      body: FutureBuilder(
        future: ChatsController().getMyChats(context),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done &&
              snapshot.data == null) {
            return Center(
              child: ElevatedButton(
                onPressed: () {
                  getTo(LoginScreen(screen: AllChatsScreen()));
                },
                child: Text(
                  'تسجيل الدخول',
                  style: FontManager.s16w700(color: ColorManager.white),
                ),
              ),
            );
          }
          var storeg = GetStorage();
          var type = storeg.read('type');
          return Skeletonizer(
            enabled: snapshot.connectionState == ConnectionState.waiting,
            child: ListView.builder(
              itemCount: snapshot.data?.length,
              itemBuilder: (context, index) {
                return ChatPersonWidget(
                  type: type,
                  chat: snapshot.data == null ? null : snapshot.data?[index],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
