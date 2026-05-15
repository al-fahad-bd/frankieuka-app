import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/core/utils/utils.dart';
import 'package:get/get.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../routes/app_pages.dart';
import '../../controllers/upload_certificate_porfolio_controller.dart';

class UploadCertificatePortfolioView
    extends GetView<UploadCertificatePorfolioController> {
  const UploadCertificatePortfolioView({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                32.h.verticalSpace,
                // Title
                Text(
                  'Upload Certificates or Portfolio',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryColor,
                    fontFamily: 'Black Sans',
                  ),
                ),
                14.h.verticalSpace,

                // Description
                Text(
                  'Showcase your expertise and achievements by uploading your professional certificates or portfolio samples. This helps clients trust your skills and choose you for the right jobs.',
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                40.h.verticalSpace,

                // Upload area
                Obx(
                  () => controller.hasUploadedFiles
                      ? _buildUploadedFilesList(controller)
                      : _buildEmptyState(
                          context: context,
                          controller: controller,
                        ),
                ),

                20.verticalSpace,
                // Continue button
                Obx(
                  () => Utils.primaryButton(
                    context: context,
                    title: controller.isUploading.value ? null : 'Continue',
                    child: controller.isUploading.value
                        ? CircularProgressIndicator(
                            color: AppColors.backgroundColor,
                          )
                        : null,
                    onTap: controller.isUploading.value
                        ? null
                        : () {
                            controller.submitPortfolio();
                          },
                  ),
                ),
                const SizedBox(height: 16),

                // Skip button
                Obx(
                  () => Utils.primaryButton(
                    context: context,
                    title: 'Skip',
                    backgroundColor: Colors.transparent,
                    borderColor: AppColors.primaryColor,
                    textColor: AppColors.primaryColor,
                    onTap: controller.isUploading.value
                        ? null
                        : () {
                            Get.offAllNamed(Routes.PARENT_SCREEN);
                          },
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState({
    required BuildContext context,
    required UploadCertificatePorfolioController controller,
  }) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        dashPattern: [6.w, 6.h],
        strokeWidth: 2.w,
        color: AppColors.primaryColor,
        radius: Radius.circular(16.r),
        padding: EdgeInsets.all(24.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon
          Container(
            width: 76.w,
            height: 76.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primaryColor, width: 3.w),
            ),
            child: Icon(
              Icons.workspace_premium,
              size: 44.r,
              color: AppColors.primaryColor,
            ),
          ),
          24.verticalSpace,

          // Text
          Text(
            'No Certificates or Portfolio\nadded',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.primaryColor,
            ),
          ),
          12.verticalSpace,

          Text(
            'Upload your certificates (JPG)',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color: AppColors.textColorWhite,
            ),
          ),
          30.verticalSpace,

          // Upload button
          Utils.primaryButton(
            context: context,
            title: 'Upload',
            onTap: () {
              controller.showUploadOptions();
              debugPrint('upload button : Tapped');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildUploadedFilesList(
    UploadCertificatePorfolioController controller,
  ) {
    return Column(
      children: [
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.uploadedFiles.length,
          itemBuilder: (context, index) {
            final file = controller.uploadedFiles[index];
            final fileName = file.path.split('/').last;

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: EdgeInsets.all(4.r),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFFFF),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: const Color(0xFFD4A574),
                  width: 1.w,
                ),
              ),
              child: Row(
                children: [
                  // File preview or icon
                  Container(
                    width: 50.w,
                    height: 50.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0A1628),
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: AppColors.inputTextColor,
                        width: 1.w,
                      ),
                    ),
                    child: fileName.toLowerCase().endsWith('.pdf')
                        ? const Icon(
                            Icons.picture_as_pdf,
                            color: Color(0xFFD4A574),
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(8.r),
                            child: Image.file(
                              file,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.image,
                                  color: Color(0xFFD4A574),
                                );
                              },
                            ),
                          ),
                  ),
                  SizedBox(width: 12.w),

                  // File name
                  Expanded(
                    child: Text(
                      fileName,
                      style: const TextStyle(fontSize: 14, color: Colors.black87),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,

                    ),
                  ),

                  // Remove button
                  IconButton(
                    onPressed: () => controller.removeFile(index),
                    icon: const Icon(Icons.close, color: Color(0xFF8A9AB0)),
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 16),

        // Add more button
        SizedBox(
          width: double.infinity,
          height: 50,
          child: OutlinedButton.icon(
            onPressed: controller.showUploadOptions,
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFFD4A574), width: 2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            icon: const Icon(Icons.add, color: Color(0xFFD4A574)),
            label: const Text(
              'Add More',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFFD4A574),
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
