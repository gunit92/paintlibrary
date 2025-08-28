import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/delivery_more_details_model.dart';
import 'package:paint_lib/provider/delivery_provider.dart';
import 'package:http/http.dart' as http;
import 'package:responsive_framework/responsive_framework.dart';

class DeliveryMoreDetail extends HookConsumerWidget {
  final String deliveryId;

  DeliveryMoreDetail({required this.deliveryId, super.key});

  // Controllers for text fields
  final TextEditingController deliveryBoyIdController = TextEditingController();
  final TextEditingController deliveryBoyNameController = TextEditingController();
  final TextEditingController franchiseLocationController = TextEditingController();
  final TextEditingController contactNoController = TextEditingController();
  final TextEditingController alternateContactNoController = TextEditingController();
  final TextEditingController emailIdController = TextEditingController();
  final TextEditingController aadharCardController = TextEditingController();
  final TextEditingController panCardController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController reference1Controller = TextEditingController();
  final TextEditingController reference2Controller = TextEditingController();
  final TextEditingController requirementGatepostController = TextEditingController();

  // Dropdown values
  String? selectedLocation;
  String countryValue = "";
  String stateValue = "";
  String cityValue = "";

  PlatformFile? uploadedAadharFile;
  PlatformFile? aadharFile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(deliveryStateProvider.notifier).fetchDeliveryMoreDetails(context, deliveryId);
      });
      return null;
    }, []);

    final aadharFileName = useState<String?>(null);

    final deliveryMoreDetailsAsyncValue = ref.watch(deliveryStateProvider);

    if (deliveryMoreDetailsAsyncValue.deliveryMoreDetails != null) {
      deliveryBoyIdController.text = deliveryMoreDetailsAsyncValue.deliveryMoreDetails!.deliveryBoyId.toString();
      deliveryBoyNameController.text = deliveryMoreDetailsAsyncValue.deliveryMoreDetails!.deliveryBoyName ?? "";
      contactNoController.text = deliveryMoreDetailsAsyncValue.deliveryMoreDetails!.contactNo.toString();
      alternateContactNoController.text = deliveryMoreDetailsAsyncValue.deliveryMoreDetails!.alternateContactNo.toString();
      emailIdController.text = deliveryMoreDetailsAsyncValue.deliveryMoreDetails!.email ?? "";
      addressController.text = deliveryMoreDetailsAsyncValue.deliveryMoreDetails!.address ?? "";
      cityController.text = deliveryMoreDetailsAsyncValue.deliveryMoreDetails!.city ?? "";
      reference1Controller.text = deliveryMoreDetailsAsyncValue.deliveryMoreDetails!.reference1 ?? "";
      reference2Controller.text = deliveryMoreDetailsAsyncValue.deliveryMoreDetails!.reference2 ?? "";
    } else {
      deliveryBoyIdController.text = deliveryId;
    }

    // CHANGE: Add a GlobalKey for form validation
    final _formKey = GlobalKey<FormState>();

    return Scaffold(
      body: Form(
        key: _formKey, // CHANGE: Assign the form key
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(right: 25.0),
            child: SizedBox(
              width: 400,
              child: Column(
                children: [
                  Text("Add Delivery Details", style: TextStyle(fontSize: 20)),
                  SizedBox(height: 10),
                  Divider(height: 5),
                  SizedBox(height: 10),
                  SizedBox(height: 10),
                  _buildTextFormField(alternateContactNoController, "Alternate Contact No", "Enter Alternate Contact No", null, isNumber: true),
                  SizedBox(height: 10),
                  _buildTextFormField(cityController, "City", "Enter City", 64),
                  _buildTextFormField(reference1Controller, "Reference 1", "Enter Reference 1", 250),
                  _buildTextFormField(reference2Controller, "Reference 2", "Enter Reference 2", 250),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Row(
                      children: [
                        Expanded(child: Text("Pan Card", style: TextStyle(fontSize: 16))),
                        ElevatedButton(
                          onPressed: () async {
                            FilePickerResult? result = await FilePicker.platform.pickFiles(
                              type: FileType.image,
                              withReadStream: true,
                            );
                            if (result != null && result.files.isNotEmpty) {
                              String uploadedAadhar = result.files.first.name;
                              uploadedAadharFile = result.files.first;
                              log('────୨ৎ────FILE NAME ::: $uploadedAadhar ::: FILE NAME────୨ৎ────');
                              aadharFileName.value = uploadedAadhar;
                            } else {
                              print('User canceled the picker');
                              aadharFileName.value = null;
                              aadharFile = null;
                            }
                          },
                          child: Text("Upload Pan Card"),
                        ),
                      ],
                    ),
                  ),
                  ResponsiveRowColumnItem(
                    child: Text(
                      aadharFileName.value != null && aadharFileName.value!.isNotEmpty
                          ? '${aadharFileName.value}'
                          : '',
                    ),
                  ),
                  if (deliveryMoreDetailsAsyncValue.deliveryMoreDetails != null)
                    InkWell(
                      onTap: () {
                        if (deliveryMoreDetailsAsyncValue.deliveryMoreDetails?.panCard != null &&
                            deliveryMoreDetailsAsyncValue.deliveryMoreDetails!.panCard!.isNotEmpty) {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                content: Container(
                                  child: Image.network(
                                    ApiConfig.moreDetailsPanCardDeliveryUrl +
                                        deliveryMoreDetailsAsyncValue.deliveryMoreDetails!.panCard.toString(),
                                    width: 300,
                                    height: 300,
                                  ),
                                ),
                              );
                            },
                          );
                        }
                      },
                      child: deliveryMoreDetailsAsyncValue.deliveryMoreDetails!.panCard != null &&
                          deliveryMoreDetailsAsyncValue.deliveryMoreDetails!.panCard!.isNotEmpty
                          ? Image.network(
                        ApiConfig.moreDetailsPanCardDeliveryUrl +
                            deliveryMoreDetailsAsyncValue.deliveryMoreDetails!.panCard.toString(),
                        width: 100,
                        height: 100,
                      )
                          : SizedBox.shrink(),
                    ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () async {
                      // CHANGE: Validate the form before submission
                      if (_formKey.currentState!.validate()) {
                        // CHANGE: Use controller values instead of hardcoded ones
                        DeliveryMoreDetailsModel deliveryMoreDetailsModel = DeliveryMoreDetailsModel(
                          deliveryBoyId: deliveryId,
                          deliveryBoyName: deliveryBoyNameController.text.isNotEmpty
                              ? deliveryBoyNameController.text
                              : "Unknown",
                          contactNo: contactNoController.text.isNotEmpty
                              ? int.parse(contactNoController.text)
                              : 0,
                          alternateContactNo: alternateContactNoController.text.isNotEmpty
                              ? int.parse(alternateContactNoController.text)
                              : 0,
                          email: emailIdController.text.isNotEmpty ? emailIdController.text : "N/A",
                          address: addressController.text.isNotEmpty ? addressController.text : "N/A",
                          city: cityController.text.isNotEmpty ? cityController.text : "N/A",
                          reference1: reference1Controller.text,
                          reference2: reference2Controller.text,
                          aadharCard: aadharCardController.text.isNotEmpty ? aadharCardController.text : "N/A",
                          panCard: uploadedAadharFile != null ? uploadedAadharFile!.name : "N/A",
                          createdAt: DateTime.now().toIso8601String(), // CHANGE: Use current timestamp
                          updatedAt: DateTime.now().toIso8601String(), // CHANGE: Use current timestamp
                        );

                        FormData data = FormData.fromMap(deliveryMoreDetailsModel.toJson());

                        // CHANGE: Improved file upload handling
                        if (uploadedAadharFile != null && uploadedAadharFile!.readStream != null) {
                          final stream = http.ByteStream(uploadedAadharFile!.readStream!);
                          MultipartFile multipartFile = MultipartFile(
                            stream,
                            uploadedAadharFile!.size,
                            filename: uploadedAadharFile!.name,
                            contentType: DioMediaType.parse('image/${uploadedAadharFile!.extension ?? 'jpeg'}'),
                          );
                          data.files.add(MapEntry('panCard', multipartFile));
                          log("MultipartFile created: ${multipartFile.filename}");
                        }

                        // CHANGE: Await the provider call and handle response
                        try {
                          await ref.read(deliveryStateProvider.notifier).addDeliveryMoreDetails(data, context);
                          Fluttertoast.showToast(msg: "Details Submitted Successfully");

                          // Refresh data after submission
                          await ref.read(deliveryStateProvider.notifier).fetchDeliveryMoreDetails(context, deliveryId);
                          Navigator.of(context).pop();
                        } catch (e) {
                          Fluttertoast.showToast(msg: "Submission Failed: $e");
                          log("Submission Error: $e");
                        }
                      } else {
                        Fluttertoast.showToast(msg: "Please fill all required fields correctly");
                      }
                    },
                    child: Text("Submit"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextFormField(TextEditingController controller, String label, String hint, int? maxLength,
      {bool isNumber = false, bool isEmail = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        maxLength: maxLength,
        keyboardType:
        isNumber ? TextInputType.number : (isEmail ? TextInputType.emailAddress : TextInputType.text),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter $label';
          }
          if (isEmail && !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
            return 'Please enter a valid email';
          }
          return null;
        },
        buildCounter: null,
      ),
    );
  }
}