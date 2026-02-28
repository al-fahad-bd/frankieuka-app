import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatbotController extends GetxController {
  final ScrollController scrollController = ScrollController();
  final TextEditingController messageController = TextEditingController();

  final RxList<ChatMessage> messages = <ChatMessage>[
    ChatMessage(
      text:
      "Hi! I'm your AI booking assistant. I can help you find the perfect professional. What service are you looking for today?",
      isUser: false,
    ),
  ].obs;

  void sendMessage(String text) {
    if (text.trim().isEmpty) return;

    messages.add(ChatMessage(text: text, isUser: true));
    messageController.clear();

    Future.delayed(const Duration(milliseconds: 100), () {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void onClose() {
    scrollController.dispose();
    messageController.dispose();
    super.onClose();
  }
}

class ChatMessage {
  final String text;
  final bool isUser;

  ChatMessage({required this.text, required this.isUser});
}
