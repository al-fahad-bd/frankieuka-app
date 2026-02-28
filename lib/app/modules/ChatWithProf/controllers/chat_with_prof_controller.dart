import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Chat {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  Chat({
    required this.text,
    required this.isUser,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}

class ChatWithProfController extends GetxController {
  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  final RxList<Chat> messages = <Chat>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Add initial welcome message or load chat history
    _loadInitialMessages();
  }

  @override
  void onClose() {
    messageController.dispose();
    scrollController.dispose();
    super.onClose();
  }

  void _loadInitialMessages() {
    // You can load previous messages from storage here
    // For now, keeping it empty
  }

  void sendMessage(String text) {
    if (text.trim().isEmpty) return;

    // Add user message
    messages.add(Chat(
      text: text.trim(),
      isUser: true,
    ));

    // Clear input field
    messageController.clear();

    // Scroll to bottom
    _scrollToBottom();

    // Simulate AI response (replace with actual API call)
    _simulateAIResponse(text);
  }

  void _simulateAIResponse(String userMessage) {
    // Simulate typing delay
    Future.delayed(const Duration(milliseconds: 1000), () {
      messages.add(Chat(
        text: _generateResponse(userMessage),
        isUser: false,
      ));
      _scrollToBottom();
    });
  }

  String _generateResponse(String userMessage) {
    // Replace this with actual API call to your AI/Professor chat service
    // This is just a placeholder response
    return "Thank you for your message. I'm here to help you with your questions.";
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }
}