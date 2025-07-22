import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/chats/conversation.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:osta_app/screen/chat/chat_screen.dart';
import 'package:osta_app/screen/widget/transition_page.dart';

class ChatPersonWidget extends StatelessWidget {
  const ChatPersonWidget({super.key, this.chat, this.type});
  final Conversation? chat;
  final String? type;
  @override
  Widget build(BuildContext context) {

    String buildImageUrl(String? path) {
      if (path == null || path.isEmpty) return '';

      // لو الصورة كاملة من السيرفر
      if (path.startsWith('http')) return path;

      // نشيل storage/ لو موجود لأنها موجودة أصلاً في imagePath
      if (path.startsWith('storage/')) {
        path = path.replaceFirst('storage/', '');
      }

      return Api.imagePath + path;
    }


    ImageProvider getImage(String? image) {
      if (image == null || image.isEmpty) {
        return AssetImage(ImageManager.personLogo);
      } else {
        String cleanPath = image;
        if (image.startsWith('storage/')) {
          cleanPath = image.replaceFirst('storage/', '');
        }
        final fullUrl = Api.imagePath + cleanPath;
        print("✅ Corrected URL: $fullUrl");
        return NetworkImage(fullUrl);
      }
    }




    Participant? user;
    if (type == 'client') {
      user =
          chat?.participants
              .where(
                (element) =>
                    element.participantType == 'App\\Models\\Technician',
              )
              .singleOrNull;
    } else {
      user =
          chat?.participants
              .where(
                (element) => element.participantType == 'App\\Models\\User',
              )
              .singleOrNull;
    }
    print("📢 ChatPersonWidget build called");
    print("=== ALL PARTICIPANTS ===");
    chat?.participants.forEach((p) {
      print("Type: ${p.participantType}");
      print("Name: ${p.name}");
      print("Image: ${p.profileImage}");
    });
     String cleanImagePath(String? path) {
      if (path == null || path.isEmpty) return '';
      // إزالة "storage/" من البداية إذا كانت موجودة
      return path.startsWith('storage/')
          ? path.replaceFirst('storage/', '')
          : path;
    }
   // final imageUrl = Api.imagePath + cleanImagePath(user?.profileImage);
    final imageUrl = buildImageUrl(user?.profileImage);

   // print("🎯 Final Image URL: $imageUrl");
    print('🖼️ Cleaned path: ${user?.profileImage}');
    print('🌐 Final URL: ${buildImageUrl(user?.profileImage)}');



    return InkWell(
      onTap: () {
        getTo(ChatScreen(userId: user?.conversationId ?? 0, withUserId: false));
      },

      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10, left: 10, right: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    // CircleAvatar(
                    //   backgroundImage: NetworkImage(
                    //     Api.imagePath + (user?.profileImage ?? ""),
                    //   ),
                    //   onBackgroundImageError:
                    //       (exception, stackTrace) =>
                    //           AssetImage(ImageManager.personLogo),
                    //   maxRadius: 25,
                    //   minRadius: 25,
                    // ),
                    // CircleAvatar(
                    //   backgroundImage: (imageUrl != null && imageUrl.isNotEmpty)
                    //       ? NetworkImage(Api.imagePath + imageUrl)
                    //       : AssetImage(ImageManager.personLogo) as ImageProvider,
                    //   radius: 25,
                    // ),
                    // CircleAvatar(
                    //   backgroundImage: NetworkImage(imageUrl),
                    //   onBackgroundImageError: (exception, stackTrace) {
                    //     print("❌ Error loading image: $exception");
                    //   },
                    //   radius: 25,
                    // ),
                    CircleAvatar(
                      backgroundImage: getImage(user?.profileImage),
                      radius: 25,
                    ),

                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user?.name ?? "مستخدم بدون اسم",
                          style: FontManager.s14w400(),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          chat?.messages?.firstOrNull?.message ?? "",
                          style: FontManager.s12w400(
                            color: ColorManager.textHint2,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ],
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      DateFormat('yyyy/MM/dd').format(
                        DateTime.parse(
                          chat?.updatedAt.toString() ??
                              DateTime.now().toString(),
                        ),
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios, size: 15),
                  ],
                ),
              ],
            ),
          ),
          Divider(),
        ],
      ),
    );
  }
}
