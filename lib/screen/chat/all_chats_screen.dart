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
      appbar: AppBar(
        leading: LeadingButton(),
        title: Center(
          child: Text(TextManager.chats, style: FontManager.s17w400()),
        ),
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: Center(
              child: Icon(Icons.search, color: ColorManager.primary, size: 24),
            ),
          ),
        ],
      ),
      body: FutureBuilder(
        future: ChatsController().getMyChats(),
        builder: (context, snapshot) {
          return Skeletonizer(
            enabled: snapshot.connectionState == ConnectionState.waiting,
            child: ListView.builder(
              itemCount:
                  snapshot.connectionState == ConnectionState.waiting
                      ? null
                      : snapshot.data?.data.length ?? 1,
              itemBuilder: (context, index) {
                if (snapshot.data == null &&
                    snapshot.connectionState != ConnectionState.waiting) {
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
                return ChatPersonWidget(
                  chat:
                      snapshot.data == null ? null : snapshot.data!.data[index],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
