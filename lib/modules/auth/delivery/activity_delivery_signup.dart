import 'dart:developer';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/provider/admin/login_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../../core/data/models/location_model.dart';
import '../../../core/data/models/user_model.dart';
import '../../../provider/location_provider.dart';
import '../../../provider/user_provider.dart';
import '../../../utils/constants/custom_assets.dart';
import '../../../utils/constants/font_size.dart';
import '../../../utils/constants/text_styles.dart';

class ActivityDeliverySignup extends HookConsumerWidget {
  ActivityDeliverySignup({super.key});

  TextEditingController emailController = TextEditingController();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  LocationModel? selectedOption; // Variable to hold the selected dropdown value

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  PlatformFile? aadharFile;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final aadharFileName = useState<String?>(null);
    final locationP = ref.watch(locationStateProvider);
    final locationList = locationP.locationList;
    useEffect(() {
      ref.read(locationStateProvider.notifier).getActiveLocation(context);
      return null;
    }, []);

    final emailProvider = ref.watch(authEmailProvider);
    emailController.text = emailProvider.email;
    final loginState = ref.watch(loginStateProvider);

    return Scaffold(
      backgroundColor: KConstantColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SizedBox(
          width: double.infinity,
          child: Form(
            key: _formKey,
            child: ResponsiveRowColumn(
              rowMainAxisAlignment: MainAxisAlignment.center,
              columnCrossAxisAlignment: CrossAxisAlignment.center,
              columnMainAxisAlignment: MainAxisAlignment.center,
              rowMainAxisSize: MainAxisSize.max,
              columnMainAxisSize: MainAxisSize.max,
              layout: ResponsiveRowColumnType.COLUMN,
              children: [
                ResponsiveRowColumnItem(
                  rowFlex: 1,
                  child: SizedBox(
                    height: 100, // Set your desired height here
                    child: Image.asset(
                      CustomAsset.splashLogo,
                      fit: BoxFit
                          .contain, // Adjust the fit as needed (e.g., BoxFit.cover)
                    ),
                  ),
                ),
                ResponsiveRowColumnItem(rowFlex: 1, child: SizedBox(height: 1)),
                ResponsiveRowColumnItem(
                  rowFlex: 1,
                  child: Text(
                    "Create your account",
                    style: KCustomTextStyle.kBold(
                        context,
                        FontSize.kNormal,
                        KConstantColors.bgColorFaint,
                        false,
                        FontWeight.w600,
                        0.9),
                    textAlign: TextAlign.center,
                  ),
                ),
                ResponsiveRowColumnItem(
                    rowFlex: 1, child: SizedBox(height: 15)),
                ResponsiveRowColumnItem(
                  child: TextFormField(
                    controller: firstNameController,
                    maxLength: 15,
                    style: KCustomTextStyle.kMedium(context, FontSize.kXLarge),
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.person),
                      hintText: "Enter First Name",
                      counterText:
                          "", // This will remove the default counter text
                    ),
                    buildCounter: (BuildContext context,
                        {required int currentLength,
                        required bool isFocused,
                        required int? maxLength}) {
                      return Text(
                        '$currentLength / $maxLength', // Custom counter text
                        style: TextStyle(
                            color:
                                Colors.grey), // Customize the style as needed
                      );
                    },
                  ),
                ),
                ResponsiveRowColumnItem(
                    child: SizedBox(
                  height: 15.0,
                )),
                ResponsiveRowColumnItem(
                  child: TextFormField(
                    controller: lastNameController,
                    maxLength: 15,
                    style: KCustomTextStyle.kMedium(context, FontSize.kXLarge),
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.person),
                      hintText: "Enter Last Name",
                      counterText: "",
                    ),
                    buildCounter: (BuildContext context,
                        {required int currentLength,
                        required bool isFocused,
                        required int? maxLength}) {
                      return Text(
                        '$currentLength / $maxLength', // Custom counter text
                        style: TextStyle(
                            color:
                                Colors.grey), // Customize the style as needed
                      );
                    },
                  ),
                ),
                ResponsiveRowColumnItem(
                    child: SizedBox(
                  height: 15.0,
                )),
                ResponsiveRowColumnItem(
                  child: TextFormField(
                    controller: emailController,
                    maxLength: 64,
                    enabled: false,
                    style: KCustomTextStyle.kMedium(context, FontSize.kXLarge),
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.mail),
                      hintText: "Enter Email",
                      counterText: "",
                    ),
                    buildCounter: (BuildContext context,
                        {required int currentLength,
                        required bool isFocused,
                        required int? maxLength}) {
                      return Text(
                        '$currentLength / $maxLength', // Custom counter text
                        style: TextStyle(
                            color:
                                Colors.grey), // Customize the style as needed
                      );
                    },
                  ),
                ),
                ResponsiveRowColumnItem(
                    child: SizedBox(
                  height: 15.0,
                )),
                ResponsiveRowColumnItem(
                  child: TextFormField(
                    controller: mobileController,
                    maxLength: 10,
                    keyboardType:
                        TextInputType.number, // Allow only numerical input
                    style: KCustomTextStyle.kMedium(context, FontSize.kXLarge),
                    decoration: const InputDecoration(
                      prefixIcon: Icon(
                          Icons.phone), // Updated to phone icon for clarity
                      hintText: "Enter Mobile Number",
                      counterText: "",
                    ),
                    buildCounter: (BuildContext context,
                        {required int currentLength,
                        required bool isFocused,
                        required int? maxLength}) {
                      return Text(
                        '$currentLength / $maxLength', // Custom counter text
                        style: TextStyle(
                            color:
                                Colors.grey), // Customize the style as needed
                      );
                    },
                  ),
                ),
                ResponsiveRowColumnItem(
                    child: SizedBox(
                  height: 15.0,
                )),
                if (locationList != null)
                  ResponsiveRowColumnItem(
                    child: DropdownButtonFormField<LocationModel>(
                      value: selectedOption, // Current selected value
                      decoration: const InputDecoration(
                        labelText: 'Select An Location',
                        labelStyle: TextStyle(fontSize: 14),
                        floatingLabelBehavior: FloatingLabelBehavior.never,
                        border: OutlineInputBorder(),
                      ),
                      items: locationList!.map((LocationModel option) {
                        return DropdownMenuItem<LocationModel>(
                          value: option,
                          child: Text(
                              "${option.area.toString()} (${option.pinCode})",
                              style: TextStyle(fontSize: 14),),
                        );
                      }).toList(),
                      onChanged: (LocationModel? newValue) {
                        selectedOption = newValue; // Update the selected option
                      },
                    ),
                  ),
                ResponsiveRowColumnItem(
                    child: SizedBox(
                  height: 15.0,
                )),
                ResponsiveRowColumnItem(
                  child: TextFormField(
                    controller: addressController,
                    maxLength: 250,
                    style: KCustomTextStyle.kMedium(context, FontSize.kXLarge),
                    decoration: const InputDecoration(
                      prefixIcon:
                          Icon(Icons.home), // Updated to phone icon for clarity
                      hintText: "Enter Address",
                      counterText: "",
                    ),
                    buildCounter: (BuildContext context,
                        {required int currentLength,
                        required bool isFocused,
                        required int? maxLength}) {
                      return Text(
                        '$currentLength / $maxLength', // Custom counter text
                        style: TextStyle(
                            color:
                                Colors.grey), // Customize the style as needed
                      );
                    },
                  ),
                ),
                ResponsiveRowColumnItem(
                    child: SizedBox(
                  height: 15.0,
                )),
                ResponsiveRowColumnItem(
                  child: Row(
                    children: [
                      ElevatedButton(
                          onPressed: () async {
                            // Use file picker to select a file
                            FilePickerResult? result =
                                await FilePicker.platform.pickFiles(
                              type: FileType.image,
                              withReadStream: true,
                            );
                            if (result != null && result.files.isNotEmpty) {
                              String uploadedAadhar = result.files.first.name;
                              PlatformFile uploadedAadharFile = result.files.first;
                              log('────୨ৎ────FILE NAME ::: $uploadedAadhar ::: FILE NAME────୨ৎ────');
                              aadharFileName.value = uploadedAadhar;
                              ref
                                  .read(loginStateProvider.notifier)
                                  .uploadDeliveryAadharCard(emailProvider.id,
                                      uploadedAadharFile, context, ref);
                            } else {
                              print('User canceled the picker');
                              aadharFileName.value = null;
                              aadharFile = null;
                            }
                          },
                          child: const Text("Upload aadhar card")),
                      SizedBox(width: 10,),
                      ResponsiveRowColumnItem(
                          child: Text(
                            aadharFileName.value != null && aadharFileName.value!.isNotEmpty
                                ? '${aadharFileName.value}'
                                : '',
                          )
                      ),
                    ],
                  ),
                ),
                if (aadharFileName.value != null)
                  const ResponsiveRowColumnItem(
                      child: SizedBox(
                    height: 15.0,
                  )),
                // ResponsiveRowColumnItem(child: Text('${aadharFileName.value}')),
                const ResponsiveRowColumnItem(
                    child: SizedBox(
                  height: 15.0,
                )),
                ResponsiveRowColumnItem(
                    child: ElevatedButton(
                  onPressed: () {
                    if (validateFrom()) {
                      UserModel userModel = UserModel(
                        mobileController.text,
                        firstNameController.text,
                        lastNameController.text,
                        addressController.text,
                        emailController.text.trim().toLowerCase(), // 👈 important
                        selectedOption!.id,
                      );
                      ref
                          .read(loginStateProvider.notifier)
                          .deliveryCompleteProfile(emailProvider.id, userModel,
                              "delivery", context, ref);
                      Fluttertoast.showToast(
                          msg: "Form Submitted successfully",
                          timeInSecForIosWeb: 3);
                    }
                  },
                  child: Text('Submit'),
                ))
              ],
            ),
          ),
        ),
      ),
    );
  }

  bool validateFrom() {
    if (firstNameController.text.trim().isEmpty) {
      Fluttertoast.showToast(
          msg: "Please enter your first name", timeInSecForIosWeb: 3);
      return false;
    } else if (lastNameController.text.trim().isEmpty) {
      Fluttertoast.showToast(
          msg: "Please enter your last name", timeInSecForIosWeb: 3);
      return false;
    } else if (emailController.text.trim().isEmpty) {
      Fluttertoast.showToast(
          msg: "Please enter your email", timeInSecForIosWeb: 3);
      return false;
    } else if (mobileController.text.trim().isEmpty) {
      Fluttertoast.showToast(
          msg: "Please enter your mobile number", timeInSecForIosWeb: 3);
      return false;
    } else if (selectedOption == null) {
      Fluttertoast.showToast(
          msg: "Please enter the user type", timeInSecForIosWeb: 3);
      return false;
    } else if (addressController.text.trim().isEmpty) {
      Fluttertoast.showToast(
          msg: "Please enter your address", timeInSecForIosWeb: 3);
      return false;
    }
    return true;
  }
}
