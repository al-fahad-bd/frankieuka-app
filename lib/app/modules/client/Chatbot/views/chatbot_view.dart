import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../core/constants/app_colors.dart';
import 'package:lavishly/app/modules/parent_screen/controllers/parent_screen_controller.dart';
import '../controllers/chatbot_controller.dart';

class ChatbotView extends GetView<ChatbotController> {
  const ChatbotView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundColor
          : AppColors.lightBackgroundColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.h),
        child: AppBar(
          backgroundColor: isDark ? AppColors.surfaceColor : Colors.white,
          centerTitle: true,
          automaticallyImplyLeading: false,
          elevation: 0,
          title: Stack(
            alignment: Alignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () {
                    if (Get.isRegistered<ParentScreenController>() &&
                        Get.find<ParentScreenController>().selectedIndex.value == 3) {
                      Get.find<ParentScreenController>().changeIndex(0);
                    } else if (Navigator.of(context).canPop()) {
                      Get.back();
                    } else {
                      Get.back();
                    }
                  },
                  icon: Image.asset(
                    "assets/icons/back.png",
                    width: 24.w,
                    height: 24.h,
                    color: isDark ? Colors.white : const Color(0xFF001A51),
                  ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    "assets/icons/chatbot.png",
                    width: 24.w,
                    height: 24.h,
                    color: isDark ? null : const Color(0xFF001A51),
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    'AI Assistant',
                    style: TextStyle(
                      color: isDark ? Colors.white : const Color(0xFF001A51),
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Urbanist',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(
              () => ListView.builder(
                controller: controller.scrollController,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                itemCount:
                    controller.messages.length +
                    (controller.isLoading.value ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == controller.messages.length &&
                      controller.isLoading.value) {
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 8.h),
                        padding: EdgeInsets.all(16.r),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF293A61)
                              : Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(4.r),
                            topRight: Radius.circular(16.r),
                            bottomRight: Radius.circular(16.r),
                            bottomLeft: Radius.circular(16.r),
                          ),
                          boxShadow: isDark
                              ? null
                              : [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.05),
                                    blurRadius: 5,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                          border: isDark
                              ? null
                              : Border.all(color: const Color(0xFFE8E8E8)),
                        ),
                        child: SizedBox(
                          width: 20.w,
                          height: 20.w,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        ),
                      ),
                    );
                  }
                  final message = controller.messages[index];
                  return ChatBubble(message: message);
                },
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceColor : Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF1A2942)
                          : const Color(0xFFF0F2F5),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: AppColors.primaryColor.withValues(alpha: 0.5),
                        width: 1,
                      ),
                    ),
                    child: Obx(
                      () => TextField(
                        controller: controller.messageController,
                        enabled: !controller.isLoading.value,
                        style: TextStyle(
                          color: isDark
                              ? Colors.white
                              : const Color(0xFF001A51),
                          fontFamily: 'Urbanist',
                          fontWeight: FontWeight.w500,
                        ),
                        decoration: InputDecoration(
                          hintText: controller.isLoading.value
                              ? 'AI is typing...'
                              : 'Type your message',
                          hintStyle: TextStyle(
                            color: isDark
                                ? Colors.white54
                                : const Color(0xFF717182),
                            fontFamily: 'Urbanist',
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 12.h,
                          ),
                        ),
                        onSubmitted: controller.sendMessage,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Obx(
                  () => GestureDetector(
                    onTap: controller.isLoading.value
                        ? null
                        : () {
                            controller.sendMessage(
                              controller.messageController.text,
                            );
                          },
                    child: Container(
                      width: 48.r,
                      height: 48.r,
                      decoration: BoxDecoration(
                        color: controller.isLoading.value
                            ? Colors.grey
                            : const Color(0xFFD4A574),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFD4A574).withValues(
                              alpha: controller.isLoading.value ? 0.0 : 0.3,
                            ),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Image.asset(
                          "assets/icons/sends.png",
                          width: 20.w,
                          height: 20.h,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  final ChatMessage message;

  const ChatBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final bool isUser = message.isUser;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        children: [
          // AI MESSAGE
          if (!isUser) ...[
            Flexible(
              child: Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF293A61) : Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(4.r),
                    topRight: Radius.circular(16.r),
                    bottomRight: Radius.circular(16.r),
                    bottomLeft: Radius.circular(16.r),
                  ),
                  boxShadow: isDark
                      ? null
                      : [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 5,
                            offset: const Offset(0, 2),
                          ),
                        ],
                  border: isDark
                      ? null
                      : Border.all(color: const Color(0xFFE8E8E8)),
                ),
                child: Text(
                  message.text,
                  style: TextStyle(
                    color: isDark ? Colors.white : const Color(0xFF001A51),
                    fontSize: 14.sp,
                    fontFamily: 'Urbanist',
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],

          // USER MESSAGE
          if (isUser) ...[
            Flexible(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.r),
                    topRight: Radius.circular(4.r),
                    bottomLeft: Radius.circular(16.r),
                    bottomRight: Radius.circular(16.r),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryColor.withValues(alpha: 0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Text(
                  message.text,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14.sp,
                    fontFamily: 'Urbanist',
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
