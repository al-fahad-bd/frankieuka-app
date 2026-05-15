import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/utils/utils.dart';
import 'package:get/get.dart';

class StripeWebView extends StatefulWidget {
  const StripeWebView({super.key});

  @override
  State<StripeWebView> createState() => _StripeWebViewState();
}

class _StripeWebViewState extends State<StripeWebView> {
  final GlobalKey webViewKey = GlobalKey();
  InAppWebViewController? webViewController;
  double progress = 0;
  late String url;

  @override
  void initState() {
    super.initState();
    url = Get.arguments ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundColor : Colors.white,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.backgroundColor : Colors.white,
        elevation: 0,
        leading: Utils.backButton(
          iconColor: isDark ? Colors.white : Colors.black,
        ),
        title: Text(
          'Stripe Onboarding',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.primaryColor,
                fontFamily: 'Urbanist',
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
              ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          InAppWebView(
            key: webViewKey,
            initialUrlRequest: URLRequest(url: WebUri(url)),
            initialSettings: InAppWebViewSettings(
              javaScriptEnabled: true,
              domStorageEnabled: true,
              databaseEnabled: true, // Some Stripe features might need this
              supportZoom: true,
              useShouldOverrideUrlLoading: true,
              mediaPlaybackRequiresUserGesture: false,
              allowsInlineMediaPlayback: true,
              useOnLoadResource: true,
              javaScriptCanOpenWindowsAutomatically: true,
              // Try disabling Hybrid Composition for better rendering on some Android devices
              useHybridComposition: false, 
              // Standard User Agent to avoid being blocked by Stripe
              userAgent: "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/116.0.0.0 Mobile Safari/537.36",
              thirdPartyCookiesEnabled: true,
              safeBrowsingEnabled: true,
              mixedContentMode: MixedContentMode.MIXED_CONTENT_ALWAYS_ALLOW,
            ),
            onWebViewCreated: (controller) {
              webViewController = controller;
            },
            onProgressChanged: (controller, progress) {
              setState(() {
                this.progress = progress / 100;
              });
            },
            onLoadStart: (controller, url) {
              log("WebView started loading: $url");
              setState(() {
                progress = 0.1;
              });
            },
            onLoadStop: (controller, url) async {
              log("WebView stopped loading: $url");
              setState(() {
                progress = 1.0;
              });
              
              // Handle completion URL
              if (url != null) {
                String urlString = url.toString();
                if (urlString.contains('/onboarding/done') || urlString.contains('/onboarding/success')) {
                  Get.back();
                  Get.snackbar(
                    'Success',
                    'Stripe process completed successfully!',
                    snackPosition: SnackPosition.TOP,
                    backgroundColor: Colors.green,
                    colorText: Colors.white,
                  );
                }
              }
            },
            onReceivedError: (controller, request, error) {
              log("WebView Error: ${error.description}");
              setState(() {
                progress = 1.0;
              });
              Get.snackbar('WebView Error', error.description, snackPosition: SnackPosition.BOTTOM);
            },
            onReceivedHttpError: (controller, request, errorResponse) {
              log("WebView HTTP Error: ${errorResponse.statusCode}");
            },
            onConsoleMessage: (controller, consoleMessage) {
              log("JS Console: ${consoleMessage.message}");
            },
          ),
          if (progress < 1.0)
            Container(
              color: isDark ? AppColors.backgroundColor : Colors.white,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(color: AppColors.primaryColor),
                    SizedBox(height: 20.h),
                    Text(
                      "Connecting to Secure Stripe Terminal...",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black,
                        fontFamily: 'Urbanist',
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      "Please wait while we verify your session",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isDark ? AppColors.appGrey : Colors.grey,
                        fontFamily: 'Urbanist',
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
