import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:your_gate/common/widgets/app_button/t_app_button.dart';
import 'package:your_gate/common/widgets/text_fields/text_field.dart';
import 'package:your_gate/features/controllers/dashboard_controllers/profile_controller.dart';
import 'package:your_gate/utils/popups/dialogs.dart';

class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    final nameController =
        TextEditingController(text: controller.userData['name'] ?? '');
    final emailController =
        TextEditingController(text: controller.userData['email'] ?? '');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(
                  'https://cdn-icons-png.flaticon.com/512/149/149071.png',
                ),
              ),
              const SizedBox(height: 12),

              const Text(
                "Profile picture editing is disabled (Firebase Storage is paid).",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
              const SizedBox(height: 30),

              TTextField(
                controller: nameController,
              ),
              const SizedBox(height: 20),

              TTextField(
                controller: emailController,
                readOnly: true,
                
              ),
              const SizedBox(height: 30),

             Obx(()=>
                TAppButton(
                isLoading: controller.isLoading.value,
                text: "Save Changes", onPressed: ()async{
                  final name = nameController.text.trim();
                            if (name.isEmpty) {
                              TDialogs.customToast(message: "Name cannot be empty");
                              return;
                            }
                            await controller.updateUserDetails(name: name);
                            Get.back();
               },),
             )
            ],
          ),
        );
      }),
    );
  }
}
