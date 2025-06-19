import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:osta_app/data/models/chats/cubit/chats_cubit.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:flutter/material.dart';

class SentMessageWidget extends StatelessWidget {
  const SentMessageWidget({super.key, required this.conversationId});
  final int conversationId;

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
              BlocProvider.of<ChatsCubit>(context).uplodeImage(conversationId);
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
            onPressed: () async {
              if (message.text.isNotEmpty) {
                var mes = message.text;
                message.text = "";
                await BlocProvider.of<ChatsCubit>(context).sendMessage(
                  conversationId,
                  mes,
                  BlocProvider.of<ChatsCubit>(context).image,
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
