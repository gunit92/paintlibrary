import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/customer_more_details_model.dart';
import 'package:paint_lib/provider/customer_provider.dart';
import 'package:http/http.dart' as http;
import 'package:responsive_framework/responsive_framework.dart';

class CustomerMoreDetail extends HookConsumerWidget {
  final String customerId;

  CustomerMoreDetail({required this.customerId, super.key});

  final TextEditingController alternateContactNoController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController preferenceCategoryController = TextEditingController();
  final TextEditingController interiorTypeController = TextEditingController();
  final TextEditingController territoryCodeController = TextEditingController();
  final TextEditingController monthlyRentalController = TextEditingController();
  final TextEditingController reference1Controller = TextEditingController();
  final TextEditingController reference2Controller = TextEditingController();

  // Additional Fields
  DateTime? selectedDob;

  PlatformFile? uploadedAadharFile;
  PlatformFile? aadharFile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    print(customerId);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(customerStateProvider.notifier).fetchCustomerMoreDetails(context, customerId);
      });
      return null;
    }, []);

    final aadharFileName = useState<String?>(null);

    final customerMoreDetailsAsyncValue = ref.watch(customerStateProvider);

    if(customerMoreDetailsAsyncValue.customerMoreDetails != null){
      alternateContactNoController.text = (customerMoreDetailsAsyncValue.customerMoreDetails?.alternateContactNo ?? "").toString();
      dobController.text = customerMoreDetailsAsyncValue.customerMoreDetails!.dob?.substring(0,10) ?? "";
      preferenceCategoryController.text = customerMoreDetailsAsyncValue.customerMoreDetails!.preferenceCategory ?? "";
      interiorTypeController.text = customerMoreDetailsAsyncValue.customerMoreDetails!.interiorType ?? "";
      territoryCodeController.text = customerMoreDetailsAsyncValue.customerMoreDetails!.franchiseTerritoryCode ?? "";
      monthlyRentalController.text = (customerMoreDetailsAsyncValue.customerMoreDetails?.monthlyRental ?? "").toString();
      reference1Controller.text = customerMoreDetailsAsyncValue.customerMoreDetails!.reference1 ?? "" ;
      reference2Controller.text = customerMoreDetailsAsyncValue.customerMoreDetails!.reference2 ?? "";
    }

    return Scaffold(
      body: Form(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 10.0,right: 20),
            child: Column(
              children: [
                Text("Add More Details", style: TextStyle(fontSize: 20)),
                SizedBox(height: 10),
                Divider(height: 5),
                SizedBox(height: 10),
                _buildTextFormField(alternateContactNoController, "Alternate Contact No", "Enter Alternate Contact No", null, isNumber: true),
                SizedBox(height: 10,),
                TextFormField(
                  readOnly: true,
                  controller: dobController,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white54.withAlpha(100),
                    labelText: "Date of Birth",
                  ),
                  onTap: () => _selectDate(context),
                ),
                SizedBox(height: 10,),
              if (customerMoreDetailsAsyncValue.customerMoreDetails != null)
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: Colors.grey, width: 1),
                  ),
                  elevation: 3,
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Subscription Details",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Divider(color: Colors.grey),
                        SizedBox(height: 10),
                        if (customerMoreDetailsAsyncValue.customerMoreDetails!.subscription == null ||
                            customerMoreDetailsAsyncValue.customerMoreDetails!.subscription!.isActive == false)
                          Text(
                            "Subscription is Not Active",
                            style: TextStyle(color: Colors.red),
                          )
                        else
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Subscription is Active",
                                style: TextStyle(color: Colors.green),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Plan Name: ${customerMoreDetailsAsyncValue.customerMoreDetails!.planName.toString()}",
                              ),
                              SizedBox(height: 10),
                              Text(
                                "From - ${customerMoreDetailsAsyncValue.customerMoreDetails!.subscription!.startDate.toString().substring(0, 10)} "
                                    "to ${customerMoreDetailsAsyncValue.customerMoreDetails!.subscription!.endDate.toString().substring(0, 10)}",
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Remaining Painting Count - ${customerMoreDetailsAsyncValue.customerMoreDetails!.subscription!.remainingPaintingCountPerMonth.toString()}",
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Deposit Amount - ${customerMoreDetailsAsyncValue.customerMoreDetails!.subscription!.deposite.toString()}",
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Wallet Balance - ${customerMoreDetailsAsyncValue.customerMoreDetails!.subscription!.walletBalance.toString()}",
                              ),
                            ],
                          )
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10,),
                _buildTextFormField(preferenceCategoryController, "Preference Category", "Enter Painting Preference", 64),
                _buildTextFormField(interiorTypeController, "Interior Type", "Enter Interior Type", 250),
                _buildTextFormField(territoryCodeController, "Franchisee Territory / Library Code", "Enter Code", 250),
                _buildTextFormField(monthlyRentalController, "Monthly Rental (500/600/700)", "Enter Monthly Rental", null, isNumber: true),
                SizedBox(height: 10,),
                _buildTextFormField(reference1Controller, "Reference 1", "Enter Reference 1", 250),
                _buildTextFormField(reference2Controller, "Reference 2", "Enter Reference 2", 250),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Row(
                    children: [
                      Text(
                        "Address Proof",
                        style: const TextStyle(fontSize: 16),
                      ),
                      SizedBox(
                        width: 50,
                      ),
                      SizedBox(
                          width: 50,
                          child: IconButton(
                            onPressed: () async {
                              FilePickerResult? result =
                              await FilePicker.platform.pickFiles(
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
                            }, icon: Icon(Icons.cloud_upload),)
                      ),
                    ],
                  ),
                ),
                ResponsiveRowColumnItem(
                      child: Text(
                        aadharFileName.value != null && aadharFileName.value!.isNotEmpty
                            ? '${aadharFileName.value}'
                            : '',
                      )
                  ),
                if(customerMoreDetailsAsyncValue.customerMoreDetails != null)
                  InkWell(
                    onTap: () {
                      if (customerMoreDetailsAsyncValue.customerMoreDetails!.addressProof != null &&
                          customerMoreDetailsAsyncValue.customerMoreDetails!.addressProof!.isNotEmpty) {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              content: Container(
                                child: Image.network(
                                  ApiConfig.moreDetailsAdharCustomerUrl +
                                      customerMoreDetailsAsyncValue.customerMoreDetails!.addressProof.toString(),
                                  width: 300,
                                  height: 300,
                                ),
                              ),
                            );
                          },
                        );
                      }
                    },
                    child: customerMoreDetailsAsyncValue.customerMoreDetails!.addressProof != null &&
                        customerMoreDetailsAsyncValue.customerMoreDetails!.addressProof!.isNotEmpty
                        ? Image.network(
                      ApiConfig.moreDetailsAdharCustomerUrl +
                          customerMoreDetailsAsyncValue.customerMoreDetails!.addressProof.toString(),
                      height: 50,
                      width: 50,
                    )
                        : SizedBox.shrink(), // Show empty SizedBox if no image
                  ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    CustomerMoreDetailsModel customerMoreDetailsModel = CustomerMoreDetailsModel(
                        customerId: customerId,
                        customerName: "customerName",
                        contactNo: 0,
                        alternateContactNo: int.tryParse(alternateContactNoController.text) ?? 0,
                        email: "email",
                        address: "address",
                        interiorType: interiorTypeController.text,
                        monthlyRental: int.tryParse(monthlyRentalController.text) ?? 0,
                        pinCode: 0,
                        preferenceCategory: preferenceCategoryController.text,
                        dob: dobController.text,
                        franchiseTerritoryCode: territoryCodeController.text,
                        reference1: reference1Controller.text,
                        reference2: reference2Controller.text,
                    );
                    FormData data = FormData.fromMap(customerMoreDetailsModel.toJson());

                    PlatformFile? item = uploadedAadharFile;
                    final fileReadStream = item?.readStream;
                    data.fields.remove('addressProof');
                    if (fileReadStream != null) {
                      final stream = http.ByteStream(fileReadStream);

                      MultipartFile multipartFile = MultipartFile(
                        stream,
                        uploadedAadharFile!.size,
                        filename: uploadedAadharFile!.name,
                        contentType: DioMediaType.parse('image/${uploadedAadharFile!.extension}'),
                      );

                      data.files.add(MapEntry('addressProof', multipartFile));
                    }else{
                      data.fields.remove('addressProof');
                    }

                    ref.read(customerStateProvider.notifier).addCustomerMoreDetails(data, context);

                    Fluttertoast.showToast(msg: "Details Submitted Successfully");
                    Navigator.of(context).pop();
                  },
                  child: const Text("Submit"),
                ),
              ],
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
      ),
    );
  }

  // Widget _buildFileUploadField(String label) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(vertical: 8.0),
  //     child: Row(
  //       children: [
  //         Text(
  //           label,
  //           style: const TextStyle(fontSize: 16),
  //         ),
  //         SizedBox(
  //           width: 50,
  //         ),
  //         SizedBox(
  //           width: 20,
  //           child: IconButton(
  //               onPressed: () async {
  //             FilePickerResult? result =
  //                 await FilePicker.platform.pickFiles(
  //               type: FileType.image,
  //               withReadStream: true,
  //             );
  //             if (result != null && result.files.isNotEmpty) {
  //               String uploadedAadhar = result.files.first.name;
  //               uploadedAadharFile = result.files.first;
  //               log('────୨ৎ────FILE NAME ::: $uploadedAadhar ::: FILE NAME────୨ৎ────');
  //               aadharFileName.value = uploadedAadhar;
  //             } else {
  //               print('User canceled the picker');
  //               aadharFileName.value = null;
  //               aadharFile = null;
  //             }
  //           }, icon: Icon(Icons.cloud_upload),)
  //         ),
  //       ],
  //     ),
  //   );
  // }

  void _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDob ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      selectedDob = picked;
      dobController.text = DateFormat('yyyy-MM-dd').format(picked);
    }
  }
}
