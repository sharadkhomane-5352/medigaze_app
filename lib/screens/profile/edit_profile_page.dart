import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:medigaze_app/model/user.dart';
import 'package:medigaze_app/utils/app_colors.dart';
import 'package:medigaze_app/utils/country_code_dropdown.dart';
import 'package:medigaze_app/view_model/change_password_view_model.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'dart:typed_data';
import 'package:crop_your_image/crop_your_image.dart';
import 'package:path_provider/path_provider.dart';
import '../../utils/api_constants.dart';
import 'package:path/path.dart' as path;

class EditProfilePage extends StatefulWidget {
  final User user;

  const EditProfilePage({super.key, required this.user});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController countryCodeController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController specializationController =
  TextEditingController();
  final TextEditingController qualificationsController =
  TextEditingController();

  final ImagePicker _picker = ImagePicker();
  final CropController _cropController = CropController();

  Uint8List? _imageBytes; // for UI
  File? _imageFile; // for upload

  @override
  void initState() {
    super.initState();
    nameController.text = widget.user.name;
    emailController.text = widget.user.email;
    phoneController.text = widget.user.phone;
    addressController.text = widget.user.address;
    specializationController.text = widget.user.specialization;
    qualificationsController.text = widget.user.qualifications;
  }

  /// Pick image from gallery
  Future<void> _pickImage() async {
    final XFile? picked =
    await _picker.pickImage(source: ImageSource.gallery);

    if (picked == null) return;

    final bytes = await picked.readAsBytes();
    _openCropDialog(bytes);
  }

  /// Save Uint8List → File
  Future<File> _saveBytesToFile(Uint8List bytes) async {
    final dir = await getTemporaryDirectory();
    final path =
        '${dir.path}/profile_${DateTime.now().millisecondsSinceEpoch}.jpg';

    final file = File(path);
    await file.writeAsBytes(bytes);
    return file;
  }

  void _openCropDialog(Uint8List imageBytes) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          content: SizedBox(
            width: double.maxFinite,
            height: 420,
            child: Column(
              children: [
                Expanded(
                  child: Crop(
                    image: imageBytes,
                    controller: _cropController,
                    aspectRatio: 1,
                    withCircleUi: false, // set true for circular crop
                    onCropped: (Uint8List croppedBytes) async {
                      final file = await _saveBytesToFile(croppedBytes);
                      setState(() {
                        _imageBytes = croppedBytes;
                        _imageFile = file;
                      });
                      Navigator.pop(context);

                      if (file.path != null) {
                        await uploadProfileImage(
                          imageFile: _imageFile!,
                          id: widget.user.id.toString(),
                        );
                      }

                      debugPrint("UPLOAD PATH => ${file.path}");
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Cancel"),
                        ),
                      ),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => _cropController.crop(),
                          child: const Text("Crop"),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// ---------------- IMAGE UPLOAD ----------------
  Future<bool> uploadProfileImage({
    required File imageFile,
    required String id,
  }) async {
    try {
      final uri = Uri.parse("${ApiConstants.baseUrl}/upload-image.php");
      final request = http.MultipartRequest("POST", uri);

      request.fields['id'] = id;

      request.files.add(
        await http.MultipartFile.fromPath(
          'image',
          imageFile.path,
          filename: path.basename(imageFile.path),
        ),
      );

      final response = await request.send();
      return response.statusCode == 200;
    } catch (e) {
      debugPrint("Image upload error: $e");
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final authViewModel = Provider.of<ChangePasswordViewModel>(context);

    final ImageProvider imageProvider =
    _imageBytes != null
        ? MemoryImage(_imageBytes!)
        : ( widget.user.photo != null && widget.user.photo!.isNotEmpty)
        ? NetworkImage(widget.user.photo!)
        : const AssetImage('assets/logo.png');

    return Scaffold(
      backgroundColor: AppColors.grey,
      appBar: AppBar(
        title: const Text(
          "Edit Profile",
          style: TextStyle(color: AppColors.white),
        ),
        backgroundColor: AppColors.green,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: "Name",
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: "Email",
                  prefixIcon: const Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              CountryCodeDropdown(
                codeController: countryCodeController,
                user: widget.user,
              ),
              const SizedBox(height: 10),

              TextField(
                controller: phoneController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Phone",
                  prefixIcon: const Icon(Icons.phone),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              TextField(
                controller: addressController,
                decoration: InputDecoration(
                  labelText: "Address",
                  prefixIcon: const Icon(Icons.location_city),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              /// IMAGE PICK (crop opens in popup)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Profile Image"),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey),
                        image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: const Align(
                        alignment: Alignment.bottomRight,
                        child: Padding(
                          padding: EdgeInsets.all(6),
                          child: CircleAvatar(
                            radius: 14,
                            backgroundColor: Colors.black54,
                            child: Icon(
                              Icons.edit,
                              size: 14,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),


              const SizedBox(height: 20),

              authViewModel.isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                onPressed: () {
                  if (_imageFile != null) {
                    debugPrint(
                        "FINAL IMAGE PATH => ${_imageFile!.path}");
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.green,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
                child: const Text("Update Profile"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
