import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:your_gate/features/controllers/dashboard_controllers/profile_controller.dart';
import 'package:your_gate/features/views/dashboard/profile/edit_profile_view.dart';
import 'package:your_gate/routes/app_routes.dart';
import 'package:your_gate/utils/popups/dialogs.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.userData.isEmpty) {
          return const Center(child: Text("No user data found"));
        }

        final data = controller.userData;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Avatar & Info
              CircleAvatar(
                radius: 45,
                backgroundImage: data['image'] != null && data['image'].toString().isNotEmpty
                    ? NetworkImage(data['image'])
                    : const NetworkImage(
                        'https://cdn-icons-png.flaticon.com/512/149/149071.png'),
              ),
              const SizedBox(height: 12),
              Text(
                data['name'] ?? 'Guest User',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                data['email'] ?? '',
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),
              const Divider(),

              // Profile Actions
              ListTile(
                leading: const Icon(Icons.edit),
                title: const Text('Edit Profile'),
                onTap: () {
                  Get.to(()=>EditProfileView());
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline),
                title: const Text('Delete Account'),
                onTap: () async {
                  await controller.deleteAccount();
                  TDialogs.customToast(message: "Your account has been deleted.",isSucces: true);
                  Get.offAllNamed(AppRoutes.loginView);
                },
              ),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: () async {
                  await controller.logout();
                },
              ),
            ],
          ),
        );
      }),
    );
  }
}
