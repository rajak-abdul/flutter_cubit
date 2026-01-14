import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cubit_crud/models/profile_cubit.dart';
import 'package:flutter_cubit_crud/models/profile_state.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class MyProfilePage extends StatefulWidget {
  const MyProfilePage({super.key});

  @override
  State<MyProfilePage> createState() => _MyProfilePageState();
}

class _MyProfilePageState extends State<MyProfilePage> {
  bool isEditing = false;

  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController emailController;
  late TextEditingController addressController;
  late TextEditingController phoneNumberController;
  final _formKey = GlobalKey<FormState>();

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();

    final profile = context.read<ProfileCubit>().state;

    firstNameController = TextEditingController(text: profile.firstName);
    lastNameController = TextEditingController(text: profile.lastName);
    emailController = TextEditingController(text: profile.email);
    //phoneNumberController = TextEditingController(text: profile.phoneNumber);
    addressController = TextEditingController(text: profile.address);
    phoneNumberController = TextEditingController(text: profile.phoneNumber);
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    addressController.dispose();
    phoneNumberController.dispose();
    super.dispose();
  }

  // 📸 PICK IMAGE + CAMERA/GALLERY + SAVE LOCALLY + UPDATE CUBIT
  Future<void> pickProfileImage() async {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text("Gallery"),
              onTap: () async {
                Navigator.pop(context);
                await _pickImage(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text("Camera"),
              onTap: () async {
                Navigator.pop(context);
                await _pickImage(ImageSource.camera);
              },
            ),
          ],
        ),
      ),
    );
  }

  //  PICK IMAGE + SAVE LOCALLY + UPDATE CUBIT
  Future<void> _pickImage(ImageSource source) async {
    final XFile? pickedImage = await _picker.pickImage(source: source);

    if (pickedImage == null) return;

    final directory = await getApplicationDocumentsDirectory();
    final savedPath = '${directory.path}/profile_avatar.jpg';

    final savedImage = await File(pickedImage.path).copy(savedPath);

    // ✅ THIS IS THE REAL UPDATE
    context.read<ProfileCubit>().updateAvatar(savedImage.path);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile"),
        backgroundColor: cs.primary,
        foregroundColor: cs.onPrimary,
        actions: [
          IconButton(
            icon: Icon(isEditing ? Icons.close : Icons.edit),
            onPressed: () {
              setState(() => isEditing = !isEditing);
            },
          ),
        ],
      ),

      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, profile) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Profile iamge
                  GestureDetector(
                    onTap: isEditing ? pickProfileImage : null,
                    child: CircleAvatar(
                      radius: 48,
                      backgroundColor: cs.surfaceContainerHighest,
                      backgroundImage: profile.avatarPath.isNotEmpty
                          ? FileImage(File(profile.avatarPath))
                          : null,
                      child: profile.avatarPath.isEmpty
                          ? Text(
                              profile.firstName.isNotEmpty
                                  ? profile.firstName[0]
                                  : "?",
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: cs.primary,
                              ),
                            )
                          : null,
                    ),
                  ),

                  if (isEditing) ...[
                    const SizedBox(height: 8),
                    Text(
                      "Tap image to change",
                      style: TextStyle(
                        fontSize: 12,
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                  ],

                  const SizedBox(height: 30),

                  // First Name
                  isEditing
                      ? Column(
                          children: [
                            _editField(
                              controller: firstNameController,
                              label: "First Name",
                              context: context,
                              maxLength: 10,
                              inputFormatters: [
                                FilteringTextInputFormatter
                                    .singleLineFormatter, // numbers only
                                FilteringTextInputFormatter.deny(RegExp(r'\s')),
                              ],
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "First name is required";
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),

                            //Last Name
                            _editField(
                              controller: lastNameController,
                              label: "Last Name",
                              context: context,
                              maxLength: 10,
                              inputFormatters: [
                                FilteringTextInputFormatter.singleLineFormatter,
                                FilteringTextInputFormatter.deny(RegExp(r'\s')),
                              ],
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Last name is required";
                                }
                                return null;
                              },
                            ),
                          ],
                        )
                      : _viewTile(
                          label: "Name",
                          value: profile.fullName, // Combined full name
                          context: context,
                        ),

                  const SizedBox(height: 16),

                  // Email
                  isEditing
                      ? _viewTile(
                          label: "Email",
                          value: profile.email,
                          context: context,
                        )
                      : _viewTile(
                          label: "Email",
                          value: profile.email,
                          context: context,
                        ),

                  //Phone Number
                  const SizedBox(height: 16),

                  isEditing
                      ? _editField(
                          controller: phoneNumberController,
                          label: "Phone Number",
                          context: context,
                          keyboardType: TextInputType.phone,
                          maxLength: 10,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            FilteringTextInputFormatter.deny(RegExp(r'\s')),
                          ],
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Phone number is required";
                            }
                            if (value.length != 10) {
                              return "Phone number must be 10 digits";
                            }
                            return null;
                          },
                        )
                      : _viewTile(
                          label: "Phone Number",
                          value: profile.phoneNumber,
                          context: context,
                        ),
                  const SizedBox(height: 16),
                  //Address
                  isEditing
                      ? _editField(
                          controller: addressController,
                          label: "Address",
                          context: context,
                          keyboardType: TextInputType.text,
                          maxLength: 40,
                          inputFormatters: [
                            FilteringTextInputFormatter.singleLineFormatter,
                            FilteringTextInputFormatter.deny(RegExp(r'\s')),
                          ],
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Address is required";
                            }
                            return null;
                          },
                        )
                      : _viewTile(
                          label: "Address",
                          value: profile.address,
                          context: context,
                        ),

                  const SizedBox(height: 32),

                  // save Button
                  if (isEditing)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          if (!_formKey.currentState!.validate()) {
                            return;
                          }
                          context.read<ProfileCubit>().updateProfile(
                            firstNameController.text.trim(),
                            lastNameController.text.trim(),
                            emailController.text.trim(),
                            addressController.text.trim(),
                            phoneNumberController.text.trim(),
                          );

                          setState(() => isEditing = false);

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Profile updated successfully"),
                            ),
                          );
                        },
                        child: const Text("Save Changes"),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // edit field
  Widget _editField({
    required TextEditingController controller,
    required String label,
    required BuildContext context,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
    required inputFormatters,
    required int maxLength,
  }) {
    final cs = Theme.of(context).colorScheme;

    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: cs.surfaceContainerHighest,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  //view tile
  Widget _viewTile({
    required String label,
    required String value,
    required BuildContext context,
  }) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 4),
          Text(value, style: TextStyle(fontSize: 16, color: cs.onSurface)),
        ],
      ),
    );
  }
}
