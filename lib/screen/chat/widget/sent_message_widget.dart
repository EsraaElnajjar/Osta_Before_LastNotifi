import 'package:osta_app/data/model/chat_model/chat_model.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/screen/chat/cubit/chat_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SentMessageWidget extends StatelessWidget {
  const SentMessageWidget({super.key, required this.userId});
  final int userId;

  @override
  Widget build(BuildContext context) {
    TextEditingController message = TextEditingController();
    return Container(
      color: ColorManager.lightGrey,
      height: 58,
      width: MediaQuery.sizeOf(context).width,
      child: Row(
        children: [
          IconButton(
            onPressed: () async {
              var data = await ChatController.sendMessage(userId, message.text);
              if (data.status) {}
            },
            icon: Icon(
              Icons.camera_enhance_outlined,
              color: ColorManager.primary,
            ),
          ),
          SizedBox(
            height: 32,
            width: MediaQuery.sizeOf(context).width - 100,
            child: TextFormField(controller: message),
          ),
          IconButton(
            onPressed: () {
              if (message.text.isNotEmpty) {
                BlocProvider.of<ChatCubit>(
                  context,
                ).sendMessage(message.text, userId);
                message.text = "";
                WidgetsBinding.instance.addPostFrameCallback(
                  (_) => BlocProvider.of<ChatCubit>(
                    context,
                  ).scrollController.jumpTo(
                    BlocProvider.of<ChatCubit>(
                      context,
                    ).scrollController.position.maxScrollExtent,
                  ),
                );
              }
            },
            icon: Icon(Icons.send, color: ColorManager.primary),
          ),
        ],
      ),
    );
  }
}
