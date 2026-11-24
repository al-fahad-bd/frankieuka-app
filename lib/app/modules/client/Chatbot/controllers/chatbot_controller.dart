import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../home/controllers/home_controller.dart';

class ChatbotController extends GetxController {
  final ScrollController scrollController = ScrollController();
  final TextEditingController messageController = TextEditingController();

  final RxList<ChatMessage> messages = <ChatMessage>[].obs;

  RxBool isLoading = false.obs;

  // Keep track of the session ID
  String sessionId = "";

  static const String chatBotUrl = 'http://206.162.244.134:8011/chat';

  /// Without a timeout the app waits forever when the AI server is down,
  /// leaving the spinner on and the input disabled.
  static const Duration _requestTimeout = Duration(seconds: 15);

  @override
  void onInit() {
    super.onInit();
    fetchInitialMessage();
  }

  void _log(String message) => debugPrint('🤖 [Chatbot] $message');

  Future<void> fetchInitialMessage() async {
    isLoading.value = true;
    _log('➡️ POST $chatBotUrl (initial greeting, timeout ${_requestTimeout.inSeconds}s)');
    final stopwatch = Stopwatch()..start();
    try {
      final response = await http.post(
        Uri.parse(chatBotUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({"session_id": "", "message": ""}),
      ).timeout(_requestTimeout);

      _log('⬅️ status ${response.statusCode} in ${stopwatch.elapsedMilliseconds}ms');
      _log('⬅️ body: ${response.body}');
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _handleAIResponse(data);
      } else {
        _log('⚠️ non-200 status, showing default greeting');
        _addDefaultGreeting();
      }
    } on TimeoutException {
      _log('⏱️ TIMEOUT after ${stopwatch.elapsedMilliseconds}ms - AI server not responding, showing default greeting');
      _addDefaultGreeting();
    } catch (e) {
      _log('❌ ERROR (${e.runtimeType}) after ${stopwatch.elapsedMilliseconds}ms: $e');
      _addDefaultGreeting();
    } finally {
      isLoading.value = false;
      _scrollToBottom();
    }
  }

  void _addDefaultGreeting() {
    messages.add(
      ChatMessage(
        text: "Hi! I'm your AI booking assistant. How can I help you today?",
        isUser: false,
      ),
    );
  }

  void _handleAIResponse(Map<String, dynamic> data) {
    if (data['session_id'] != null) {
      sessionId = data['session_id'].toString();
    }
    _log('✅ parsed response, session_id="$sessionId", professionalId=${data['professionalId']}');

    String aiText =
        data['message'] ?? data['response'] ?? "I couldn't process that.";

    // Handle professionalId matching
    final List<dynamic>? responseProfessionalIds = data['professionalId'];
    if (responseProfessionalIds != null && responseProfessionalIds.isNotEmpty) {
      final homeController = Get.find<HomeController>();
      List<String> foundLocations = [];

      for (var id in responseProfessionalIds) {
        final idStr = id.toString();
        for (var clientData in homeController.clientServices) {
          if (clientData.services != null) {
            for (var service in clientData.services!) {
              if (service.professionalId == idStr) {
                if (service.serviceLocations != null) {
                  foundLocations.addAll(service.serviceLocations!);
                }
              }
            }
          }
        }
      }

      if (foundLocations.isNotEmpty) {
        final uniqueLocations = foundLocations.toSet().toList();
        aiText += "\n\nAvailable Locations: ${uniqueLocations.join(", ")}";
      }
    }

    messages.add(ChatMessage(text: aiText, isUser: false));
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final userMessage = text;
    messages.add(ChatMessage(text: userMessage, isUser: true));
    messageController.clear();
    _scrollToBottom();

    isLoading.value = true;
    _log('➡️ POST $chatBotUrl session_id="$sessionId" message="$userMessage"');
    final stopwatch = Stopwatch()..start();

    try {
      final response = await http.post(
        Uri.parse(chatBotUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({"session_id": sessionId, "message": userMessage}),
      ).timeout(_requestTimeout);

      _log('⬅️ status ${response.statusCode} in ${stopwatch.elapsedMilliseconds}ms');
      _log('⬅️ body: ${response.body}');
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _handleAIResponse(data);
      } else {
        _log('⚠️ non-200 status from AI server');
        messages.add(
          ChatMessage(
            text: "Sorry, I am having trouble connecting to the server.",
            isUser: false,
          ),
        );
      }
    } on TimeoutException {
      _log('⏱️ TIMEOUT after ${stopwatch.elapsedMilliseconds}ms - AI server not responding');
      messages.add(
        ChatMessage(
          text:
              "The AI assistant isn't responding right now. Please try again in a moment.",
          isUser: false,
        ),
      );
    } catch (e, st) {
      _log('❌ ERROR (${e.runtimeType}): $e');
      _log('Stack trace: $st');
      messages.add(
        ChatMessage(
          text: "An error occurred while sending the message.",
          isUser: false,
        ),
      );
    } finally {
      isLoading.value = false;
      _scrollToBottom();
    }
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
