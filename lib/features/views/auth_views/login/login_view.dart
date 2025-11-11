// ignore_for_file: avoid_print

import 'package:your_gate/common/widgets/app_button/t_app_button.dart';
import 'package:your_gate/common/widgets/text_fields/text_field.dart';
import 'package:your_gate/features/controllers/auth_controllers/login_controller.dart';
import 'package:your_gate/utils/constants/colors.dart';
import 'package:your_gate/utils/helpers/helper_functions.dart';
import 'package:your_gate/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:your_gate/utils/constants/sizes.dart';
import 'package:get/get.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});

  final LoginController controller = Get.find<LoginController>();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    final screenWidth = MediaQuery.of(context).size.width;

    // Responsive card width
    double cardWidth = screenWidth > 600 ? 400 : double.infinity;
    double cardHeight = 480;

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(TSizes.md/1.2),
            child: Center(
              child: Container(
                width: cardWidth,
                height: cardHeight,
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF2E2E2E) : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: TSizes.md,
                    vertical: TSizes.lg,
                  ),
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Title
                        Text(
                          'Sign In',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                color: TColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 10),

                        Text(
                          'Enter your email and password to continue',
                          textAlign: TextAlign.start,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 25),

                        // Email
                        TTextField(
                          controller: controller.emailController,
                          hintText: 'Email',
                          textCapitalization: TextCapitalization.none,
                          textInputType: TextInputType.emailAddress,
                          validator: (p0) =>
                              TValidator.validateEmail(p0 ?? ''),
                        ),
                        const SizedBox(height: 20),

                        // Password
                        TTextField(
                          maxLines: 1,
                          controller: controller.passwordController,
                          hintText: 'Password',
                          obscureText: false,
                          validator: (p0) =>
                              TValidator.validatePassword(p0 ?? ''),
                        ),
                        const SizedBox(height: 20),

                        // Login Button
                        Obx(
                          () => 
                          TAppButton(
                            text: "Sign In",
                            color: TColors.primary,
                            borderRadius: 12,
                            isLoading: controller.isLoading.value,
                            onPressed: () async {
                              if (formKey.currentState!.validate()) {
                                await controller.signInWithEmailAndPassword(context);
                              } else {
                                print("Validation failed");
                              }
                            },
                          ),
                        ),
                      SizedBox(height: TSizes.spaceBtwItems,),
                        Align(
                          alignment: Alignment.center,
                          child: Text("Or")),
                          SizedBox(height: TSizes.spaceBtwItems,),
                         TAppOutlinedButton(
                              text: "Google Sign In",
                              borderRadius: 12,
                              // isLoading: controller.isLoading.value,
                              onPressed: () async {
                                await controller.signInWithGoogle();
                              },
                            ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
