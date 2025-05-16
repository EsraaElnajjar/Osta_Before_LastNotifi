import 'package:osta_app/data/model/chat_model/chat_model.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/chat/widget/chat_person_widget.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:osta_app/screen/widget/screen_app.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
        future: ChatController.getAllChat(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Skeletonizer(
              enabled: true,
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) => ChatPersonWidget(),
              ),
            );
          }
          return ListView.builder(
            itemCount: snapshot.data?.data.length ?? 0,
            itemBuilder:
                (context, index) => ChatPersonWidget(
                  chat: snapshot.data?.data[index].participants.first,
                ),
          );
        },
      ),
    );
  }
}
