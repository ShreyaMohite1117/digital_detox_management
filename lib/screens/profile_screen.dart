// // import 'package:flutter/material.dart';
// //
// // class ProfileScreen extends StatelessWidget {
// //   const ProfileScreen({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text("Profile")),
// //       body: const Center(
// //         child: Text(
// //           "User profile details here",
// //           style: TextStyle(fontSize: 18),
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({super.key});
//
//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }
//
// class _ProfileScreenState extends State<ProfileScreen> {
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//
//   File? imageFile;
//   final picker = ImagePicker();
//
//   bool isEditingImage = false;
//
//   DateTime? dob;
//   int age = 0;
//   String gender = "Male";
//
//   @override
//   void initState() {
//     super.initState();
//     loadData();
//   }
//
//   /// 🔥 LOAD DATA
//   Future<void> loadData() async {
//     final prefs = await SharedPreferences.getInstance();
//
//     setState(() {
//       nameController.text = prefs.getString("name") ?? "";
//       emailController.text = prefs.getString("email") ?? "";
//       gender = prefs.getString("gender") ?? "Male";
//
//       int? dobMillis = prefs.getInt("dob");
//       if (dobMillis != null) {
//         dob = DateTime.fromMillisecondsSinceEpoch(dobMillis);
//         calculateAge();
//       }
//
//       String? path = prefs.getString("image");
//       if (path != null && File(path).existsSync()) {
//         imageFile = File(path);
//       }
//     });
//   }
//
//   /// 🔥 SAVE DATA
//   Future<void> saveData() async {
//     final prefs = await SharedPreferences.getInstance();
//
//     await prefs.setString("name", nameController.text);
//     await prefs.setString("email", emailController.text);
//     await prefs.setString("gender", gender);
//
//     if (dob != null) {
//       await prefs.setInt("dob", dob!.millisecondsSinceEpoch);
//     }
//
//     if (imageFile != null) {
//       await prefs.setString("image", imageFile!.path);
//     }
//
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Profile Saved ✅")),
//     );
//   }
//
//   /// 📸 PICK IMAGE FIXED
//   Future<void> pickImage() async {
//     try {
//       final picked = await picker.pickImage(
//         source: ImageSource.gallery,
//         imageQuality: 80,
//       );
//
//       if (picked != null) {
//         setState(() {
//           imageFile = File(picked.path);
//           isEditingImage = false;
//         });
//
//         saveData();
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Image pick failed ❌")),
//       );
//     }
//   }
//
//   /// 📅 DOB
//   Future<void> pickDOB() async {
//     final picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime(2005),
//       firstDate: DateTime(1950),
//       lastDate: DateTime.now(),
//     );
//
//     if (picked != null) {
//       setState(() {
//         dob = picked;
//         calculateAge();
//       });
//
//       saveData();
//     }
//   }
//
//   void calculateAge() {
//     if (dob == null) return;
//
//     final now = DateTime.now();
//     age = now.year - dob!.year;
//
//     if (now.month < dob!.month ||
//         (now.month == dob!.month && now.day < dob!.day)) {
//       age--;
//     }
//   }
//
//   String formatDate(DateTime? d) {
//     if (d == null) return "Select DOB";
//     return "${d.day}/${d.month}/${d.year}";
//   }
//
//   /// 🔥 AUTO SAVE ON BACK
//   Future<bool> onBack() async {
//     await saveData();
//     return true;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: onBack,
//       child: Scaffold(
//         appBar: AppBar(title: const Text("Profile")),
//
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//
//           child: Column(
//             children: [
//
//               /// 🔥 IMAGE SECTION
//               Column(
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       if (imageFile == null || isEditingImage) {
//                         pickImage();
//                       }
//                     },
//                     child: CircleAvatar(
//                       radius: 60,
//                       backgroundColor: Colors.grey[300],
//                       backgroundImage:
//                       imageFile != null ? FileImage(imageFile!) : null,
//                       child: imageFile == null
//                           ? const Icon(Icons.camera_alt, size: 40)
//                           : null,
//                     ),
//                   ),
//
//                   const SizedBox(height: 10),
//
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//
//                       if (imageFile != null)
//                         TextButton.icon(
//                           onPressed: () {
//                             setState(() {
//                               isEditingImage = true;
//                             });
//                             pickImage();
//                           },
//                           icon: const Icon(Icons.edit),
//                           label: const Text("Edit"),
//                         ),
//
//                       if (imageFile != null)
//                         TextButton.icon(
//                           onPressed: () async {
//                             final prefs =
//                             await SharedPreferences.getInstance();
//
//                             setState(() {
//                               imageFile = null;
//                             });
//
//                             await prefs.remove("image");
//
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                   content: Text("Image Deleted")),
//                             );
//                           },
//                           icon:
//                           const Icon(Icons.delete, color: Colors.red),
//                           label: const Text("Delete"),
//                         ),
//                     ],
//                   ),
//                 ],
//               ),
//
//               const SizedBox(height: 20),
//
//               /// NAME
//               TextField(
//                 controller: nameController,
//                 decoration: InputDecoration(
//                   labelText: "Name",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//                 onChanged: (_) => saveData(),
//               ),
//
//               const SizedBox(height: 15),
//
//               /// EMAIL
//               TextField(
//                 controller: emailController,
//                 decoration: InputDecoration(
//                   labelText: "Email",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//                 onChanged: (_) => saveData(),
//               ),
//
//               const SizedBox(height: 15),
//
//               /// DOB
//               ListTile(
//                 title: const Text("Date of Birth"),
//                 subtitle: Text(formatDate(dob)),
//                 trailing: const Icon(Icons.calendar_today),
//                 onTap: pickDOB,
//               ),
//
//               if (dob != null)
//                 Text("Age: $age years"),
//
//               const SizedBox(height: 15),
//
//               /// GENDER
//               DropdownButtonFormField<String>(
//                 value: gender,
//                 items: ["Male", "Female", "Other"]
//                     .map((g) => DropdownMenuItem(
//                   value: g,
//                   child: Text(g),
//                 ))
//                     .toList(),
//                 onChanged: (v) {
//                   setState(() {
//                     gender = v!;
//                   });
//                   saveData();
//                 },
//                 decoration: InputDecoration(
//                   labelText: "Gender",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//               ),
//
//               const SizedBox(height: 25),
//
//               /// SAVE BUTTON
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: saveData,
//                   child: const Text("Save Profile"),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();

  File? imageFile;
  final picker = ImagePicker();

  DateTime? dob;
  int age = 0;
  String gender = "Male";

  @override
  void initState() {
    super.initState();
    loadData();
  }

  /// LOAD DATA
  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();

    nameController.text = prefs.getString("name") ?? "";
    emailController.text = prefs.getString("email") ?? "";
    gender = prefs.getString("gender") ?? "Male";

    String? path = prefs.getString("image");
    if (path != null && File(path).existsSync()) {
      imageFile = File(path);
    }

    int? dobMillis = prefs.getInt("dob");
    if (dobMillis != null) {
      dob = DateTime.fromMillisecondsSinceEpoch(dobMillis);
      calculateAge();
    }

    setState(() {});
  }

  /// SAVE PROFILE
  Future<void> saveProfile() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("name", nameController.text);
    await prefs.setString("email", emailController.text);
    await prefs.setString("gender", gender);

    if (dob != null) {
      await prefs.setInt("dob", dob!.millisecondsSinceEpoch);
    }

    if (imageFile != null) {
      await prefs.setString("image", imageFile!.path);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Profile Updated ✅")),
    );
  }

  /// PICK + CROP IMAGE
  Future<void> pickAndCropImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked == null) return;

    CroppedFile? cropped = await ImageCropper().cropImage(
      sourcePath: picked.path,
      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: "Crop Image",
          lockAspectRatio: true,
        )
      ],
    );

    if (cropped != null) {
      setState(() {
        imageFile = File(cropped.path);
      });
    }
  }

  /// IMAGE OPTIONS
  void showImageOptions() {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Wrap(
          children: [

            ListTile(
              leading: const Icon(Icons.photo),
              title: const Text("Choose Image"),
              onTap: () {
                Navigator.pop(context);
                pickAndCropImage();
              },
            ),

            if (imageFile != null)
              ListTile(
                leading: const Icon(Icons.edit),
                title: const Text("Edit / Change"),
                onTap: () {
                  Navigator.pop(context);
                  pickAndCropImage();
                },
              ),

            if (imageFile != null)
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: const Text("Delete"),
                onTap: () async {
                  Navigator.pop(context);

                  final confirm = await showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text("Delete Image?"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: const Text("Cancel"),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: const Text("Delete"),
                        ),
                      ],
                    ),
                  );

                  if (confirm == true) {
                    final prefs =
                    await SharedPreferences.getInstance();

                    await prefs.remove("image");

                    setState(() {
                      imageFile = null;
                    });
                  }
                },
              ),
          ],
        );
      },
    );
  }

  /// DOB
  Future<void> pickDOB() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2005),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      dob = picked;
      calculateAge();
      setState(() {});
    }
  }

  void calculateAge() {
    final now = DateTime.now();
    age = now.year - dob!.year;

    if (now.month < dob!.month ||
        (now.month == dob!.month && now.day < dob!.day)) {
      age--;
    }
  }

  String formatDate() {
    if (dob == null) return "Select DOB";
    return "${dob!.day}/${dob!.month}/${dob!.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            /// IMAGE
            GestureDetector(
              onTap: showImageOptions,
              child: CircleAvatar(
                radius: 60,
                backgroundImage:
                imageFile != null ? FileImage(imageFile!) : null,
                child: imageFile == null
                    ? const Icon(Icons.camera_alt, size: 40)
                    : null,
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Name"),
            ),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),

            ListTile(
              title: const Text("DOB"),
              subtitle: Text(formatDate()),
              onTap: pickDOB,
            ),

            if (dob != null) Text("Age: $age"),

            DropdownButtonFormField<String>(
              value: gender,
              items: ["Male", "Female", "Other"]
                  .map((e) =>
                  DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setState(() => gender = v!),
            ),

            const SizedBox(height: 20),

            /// 🔥 UPDATE BUTTON
            ElevatedButton(
              onPressed: saveProfile,
              child: const Text("Update Profile"),
            ),
          ],
        ),
      ),
    );
  }
}