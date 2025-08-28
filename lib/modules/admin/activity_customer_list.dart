import 'dart:async';
import 'dart:developer';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/location_model.dart';
import 'package:paint_lib/modules/admin/customer_more_detail.dart';
import 'package:paint_lib/provider/admin/login_provider.dart';
import 'package:paint_lib/provider/customer_provider.dart';
import 'package:paint_lib/provider/location_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityAdminCustomerList extends HookConsumerWidget {
  ActivityAdminCustomerList({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  PlatformFile? aadharFile;

  TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customerAsyncValue = ref.watch(customerStateProvider);
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(customerStateProvider.notifier).fetchCustomer(context);
        ref.read(customerStateProvider.notifier).fetchPendingRequests(context);
      });
      return null;
    }, []);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: CustomAppBar(4),
      ),
      drawerEnableOpenDragGesture: true,
      drawer: adminNavDrawer(index: 4),
      endDrawer: ResponsiveBreakpoints.of(context).isDesktop
          ? null
          : adminNavDrawer(index: 4),
      backgroundColor: KConstantColors.backgroundColor,
      body: ResponsiveBreakpoints.of(context).isDesktop
          ? _buildCustomerList(
          context, customerAsyncValue.franchises ?? [], ref)
          : Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 25.0, left: 15, right: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    "All Customers",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(
                  width: 140,
                  child: ElevatedButton(
                    onPressed: () {
                      ref.read(customerStateProvider.notifier).fetchPendingRequests(context);

                      final pendingRequestAsyncValue = ref.watch(customerStateProvider);

                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: Center(
                                child: Text(
                                  "Pending Requests",
                                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                            insetPadding: EdgeInsets.zero,
                            alignment: Alignment.centerRight,
                            content: SizedBox(
                              width: 400,
                              child: ListView.builder(
                                itemCount: pendingRequestAsyncValue.updateCustomers?.length ?? 0,
                                itemBuilder: (BuildContext context, int index) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                                    child: Card(
                                      elevation: 5,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(12.0),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "${pendingRequestAsyncValue.updateCustomers![index].custId}",
                                              style: const TextStyle(fontSize: 18),
                                            ),
                                            const SizedBox(height: 5),
                                            Text(
                                              "${pendingRequestAsyncValue.updateCustomers![index].newFirstName} ${pendingRequestAsyncValue.updateCustomers![index].newLastName}",
                                              style: const TextStyle(fontSize: 18),
                                            ),
                                            const SizedBox(height: 5),
                                            Text(
                                              "${pendingRequestAsyncValue.updateCustomers![index].newAddress}",
                                              style: const TextStyle(fontSize: 15),
                                            ),
                                            const SizedBox(height: 10),
                                            if (pendingRequestAsyncValue.updateCustomers![index].status == 0)
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.end,
                                                children: [
                                                  TextButton(
                                                    onPressed: () {
                                                      ref.read(customerStateProvider.notifier).rejectRequest(
                                                        context,
                                                        ref,
                                                        pendingRequestAsyncValue.updateCustomers![index].id.toString(),
                                                      );

                                                      Future.delayed(Duration(seconds: 1)).then((value) => {
                                                        ref.read(customerStateProvider.notifier).fetchPendingRequests(context)
                                                      });

                                                      Navigator.pop(context);
                                                    },
                                                    child: Text(
                                                      "Reject",
                                                      style: TextStyle(color: Colors.red),
                                                    ),
                                                  ),
                                                  TextButton(
                                                    onPressed: () {
                                                      ref.read(customerStateProvider.notifier).approveRequest(
                                                        context,
                                                        ref,
                                                        pendingRequestAsyncValue.updateCustomers![index].id.toString(),
                                                      );

                                                      Future.delayed(Duration(seconds: 1)).then((value) => {
                                                        ref.read(customerStateProvider.notifier).fetchPendingRequests(context)
                                                      });

                                                      Navigator.pop(context);
                                                    },
                                                    child: Text(
                                                      "Approve",
                                                      style: TextStyle(color: Colors.green),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            if (pendingRequestAsyncValue.updateCustomers![index].status == 1)
                                              Center(
                                                child: Text(
                                                  "Approved",
                                                  style: TextStyle(color: Colors.green),
                                                ),
                                              )
                                            else if (pendingRequestAsyncValue.updateCustomers![index].status == 2)
                                              Center(
                                                child: Text(
                                                  "Rejected",
                                                  style: TextStyle(color: Colors.red),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: KConstantColors.primaryColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: EdgeInsets.symmetric(vertical: 12),
                      elevation: 4,
                    ),
                    child: Text(
                      "Requests",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(width: 15),
              Container(
                height: 40,
                width: MediaQuery.of(context).size.width * 0.80,
                child: TextFormField(
                  controller: _searchController,
                  onEditingComplete: () {
                    ref.read(customerStateProvider.notifier).fetchCustomer(context);
                  },
                  onChanged: (val) {
                    ref.read(customerStateProvider.notifier).searchCustomers(_searchController.text, context);
                  },
                  style: KCustomTextStyle.kMedium(context, FontSize.kXLarge),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: "Search ",
                  ),
                ),
              ),
            ],
          ),
          if (customerAsyncValue.franchises != null)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  itemCount: customerAsyncValue.franchises!.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      final TextEditingController firstNameController =
                                      TextEditingController(text: customerAsyncValue.franchises![index].firstName);
                                      final TextEditingController lastNameController =
                                      TextEditingController(text: customerAsyncValue.franchises![index].lastName);
                                      final TextEditingController emailController =
                                      TextEditingController(text: customerAsyncValue.franchises![index].email);
                                      final TextEditingController phoneNumberController =
                                      TextEditingController(text: customerAsyncValue.franchises![index].mobNo);
                                      final TextEditingController addressController =
                                      TextEditingController(text: customerAsyncValue.franchises![index].address);

                                      LocationModel? selectedOption;
                                      List<LocationModel>? locationList = ref.watch(locationStateProvider).locationList;

                                      if (locationList != null && customerAsyncValue.franchises![index].location != null) {
                                        locationList.forEach((item) {
                                          if (item.id == customerAsyncValue.franchises![index].location!.id) {
                                            selectedOption = item;
                                          }
                                        });
                                      }

                                      showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return Center(
                                              child: FractionallySizedBox(
                                                widthFactor: MediaQuery.of(context).size.width * 0.5,
                                                child: AlertDialog(
                                                  title: const Text('Update Customer Details'),
                                                  content: SingleChildScrollView(
                                                    child: Column(
                                                      children: [
                                                        const SizedBox(height: 12),
                                                        SizedBox(
                                                          width: 350,
                                                          child: TextFormField(
                                                            controller: firstNameController,
                                                            decoration: const InputDecoration(
                                                              prefixIcon: Icon(Icons.abc),
                                                              hintText: "Enter First Name",
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(height: 12),
                                                        SizedBox(
                                                          width: 350,
                                                          child: TextFormField(
                                                            controller: lastNameController,
                                                            decoration: const InputDecoration(
                                                              prefixIcon: Icon(Icons.abc),
                                                              hintText: "Enter Last Name",
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(height: 12),
                                                        SizedBox(
                                                          width: 350,
                                                          child: TextFormField(
                                                            controller: phoneNumberController,
                                                            decoration: const InputDecoration(
                                                              prefixIcon: Icon(Icons.phone),
                                                              hintText: "Enter Number",
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(height: 12),
                                                        SizedBox(
                                                          width: 350,
                                                          child: TextFormField(
                                                            enabled: false,
                                                            controller: emailController,
                                                            decoration: const InputDecoration(
                                                              prefixIcon: Icon(Icons.email),
                                                              hintText: "Enter Email",
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(height: 12),
                                                        IgnorePointer(
                                                          ignoring: true,
                                                          child: SizedBox(
                                                            width: 350,
                                                            child: DropdownButtonFormField<LocationModel>(
                                                              value: selectedOption,
                                                              decoration: InputDecoration(
                                                                hintText: customerAsyncValue.franchises!.first.location != null
                                                                    ? "${customerAsyncValue.franchises!.first.location?.area.toString()} (${customerAsyncValue.franchises!.first.location?.pinCode})"
                                                                    : 'Select A Location',
                                                                border: OutlineInputBorder(),
                                                              ),
                                                              items: locationList!.map((LocationModel option) {
                                                                return DropdownMenuItem<LocationModel>(
                                                                  value: option,
                                                                  child: Text("${option.area.toString()} (${option.pinCode})"),
                                                                );
                                                              }).toList(),
                                                              onChanged: (LocationModel? newValue) {
                                                                selectedOption = newValue;
                                                              },
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(height: 12),
                                                        SizedBox(
                                                          width: 350,
                                                          child: TextFormField(
                                                            controller: addressController,
                                                            decoration: const InputDecoration(
                                                              prefixIcon: Icon(Icons.pin_drop),
                                                              hintText: "Enter Address",
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(height: 12),
                                                        ResponsiveRowColumnItem(
                                                          child: ElevatedButton(
                                                              onPressed: () async {
                                                                FilePickerResult? result = await FilePicker.platform.pickFiles(
                                                                  type: FileType.image,
                                                                  withReadStream: true,
                                                                );
                                                                if (result != null && result.files.isNotEmpty) {
                                                                  String uploadedAadhar = result.files.first.name;
                                                                  PlatformFile uploadedAadharFile = result.files.first;
                                                                  log('────୨ৎ────FILE NAME ::: $uploadedAadhar ::: FILE NAME────୨ৎ────');
                                                                  Future.delayed(Duration(milliseconds: 100)).then((value) => {
                                                                    ref.read(loginStateProvider.notifier).uploadCustomerAadharCard(
                                                                        customerAsyncValue.franchises![index].sId.toString(),
                                                                        uploadedAadharFile,
                                                                        context,
                                                                        ref)
                                                                  });
                                                                } else {
                                                                  print('User canceled the picker');
                                                                  aadharFile = null;
                                                                }
                                                              },
                                                              child: const Text("Upload aadhar card")),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  actions: [
                                                    TextButton(
                                                      onPressed: () {
                                                        Navigator.of(context).pop();
                                                      },
                                                      child: const Text('Cancel'),
                                                    ),
                                                    ElevatedButton(
                                                      onPressed: () {
                                                        if (firstNameController.text.isEmpty ||
                                                            lastNameController.text.isEmpty ||
                                                            phoneNumberController.text.isEmpty ||
                                                            emailController.text.isEmpty ||
                                                            addressController.text.isEmpty) {
                                                          Fluttertoast.showToast(msg: "Please enter all the details");
                                                        } else {
                                                          ref.read(customerStateProvider.notifier).updateCustomer(
                                                            customerAsyncValue.franchises![index].sId ?? "N/A",
                                                            firstNameController.text,
                                                            lastNameController.text,
                                                            emailController.text,
                                                            phoneNumberController.text,
                                                            addressController.text,
                                                            selectedOption!.id.toString(),
                                                            context,
                                                            ref,
                                                          );
                                                          Navigator.of(context).pop();
                                                          Fluttertoast.showToast(msg: "Updated successfully");
                                                        }
                                                      },
                                                      child: const Text('Update'),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          });
                                    },
                                    child: Container(
                                        alignment: Alignment.center,
                                        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                                        decoration: BoxDecoration(
                                            color: KConstantColors.primaryColor,
                                            border: Border.all(width: 1.5, color: KConstantColors.primaryColor),
                                            borderRadius: BorderRadius.circular(100)),
                                        child: const Icon(
                                          Icons.edit,
                                          color: KConstantColors.whiteColor,
                                          size: 20,
                                        )),
                                  ),
                                ],
                              ),
                              Text(
                                "${customerAsyncValue.franchises?[index].custId ?? "N/A"}",
                                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                "${customerAsyncValue.franchises![index].firstName ?? "N/A"} ${customerAsyncValue.franchises?[index].lastName ?? "N/A"}",
                                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                customerAsyncValue.franchises![index].email ?? "N/A",
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                customerAsyncValue.franchises![index].mobNo ?? "N/A",
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                "${customerAsyncValue.franchises![index].location?.area ?? "N/A"} ${customerAsyncValue.franchises?[index].location?.pinCode ?? "N/A"}",
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                customerAsyncValue.franchises![index].address ?? "N/A",
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    children: [
                                      if (customerAsyncValue.franchises![index].adharCard != null)
                                        InkWell(
                                          onTap: () {
                                            showDialog(
                                                context: context,
                                                builder: (BuildContext context) {
                                                  return AlertDialog(
                                                      content: Container(
                                                        child: Image.network(
                                                            ApiConfig.adharCustomerUrl +
                                                                customerAsyncValue.franchises![index].adharCard.toString(),
                                                            width: 300,
                                                            height: 300),
                                                      ));
                                                });
                                          },
                                          child: Image.asset(
                                            CustomAsset.aadharImg,
                                            width: 50,
                                            height: 50,
                                          ),
                                        ),
                                    ],
                                  ),
                                  if (customerAsyncValue.franchises![index].adharCard == null)
                                    SizedBox(
                                        width: 70,
                                        child: Text(
                                          "Not Uploaded",
                                          textAlign: TextAlign.center,
                                        )),
                                  InkWell(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AlertDialog(
                                              content: SizedBox(
                                                  width: 300,
                                                  child: CustomerMoreDetail(
                                                      customerId: customerAsyncValue.franchises![index].sId.toString())),
                                            );
                                          },
                                        );
                                      },
                                      child: Text(
                                        "More\nDetails",
                                        style: TextStyle(color: KConstantColors.primaryColor),
                                      )),
                                  SizedBox(
                                    width: 100,
                                    child: InkWell(
                                      onTap: () async {
                                        customerAsyncValue.franchises![index].status =
                                        customerAsyncValue.franchises![index].status == 1 ? 2 : 1;

                                        await ref
                                            .read(customerStateProvider.notifier)
                                            .toggleCustomer(
                                            context,
                                            customerAsyncValue.franchises![index].sId!,
                                            customerAsyncValue.franchises![index].status!);
                                      },
                                      child: Container(
                                          alignment: Alignment.center,
                                          padding: const EdgeInsets.symmetric(vertical: 5),
                                          decoration: BoxDecoration(
                                              border: Border.all(
                                                width: 1.5,
                                                color: customerAsyncValue.franchises![index].status == 1
                                                    ? KConstantColors.greenColor
                                                    : KConstantColors.darkRedColor,
                                              ),
                                              borderRadius: BorderRadius.circular(8)),
                                          child: Text(
                                            customerAsyncValue.franchises![index].status == 1 ? "Active" : "Inactive",
                                            style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                                          )),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCustomerList(
      BuildContext context,
      List<FranchiseModel> franchiseModel,
      WidgetRef ref,
      ) {
    return ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        if (ResponsiveBreakpoints.of(context).isDesktop)
          ResponsiveRowColumnItem(
            child: adminNavDrawer(index: 4),
          ),
        ResponsiveRowColumnItem(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              elevation: 10,
              color: Colors.white,
              child: ResponsiveRowColumnItem(
                child: ResponsiveRowColumn(
                  rowMainAxisAlignment: MainAxisAlignment.start,
                  columnCrossAxisAlignment: CrossAxisAlignment.start,
                  columnMainAxisAlignment: MainAxisAlignment.start,
                  rowMainAxisSize: MainAxisSize.max,
                  columnMainAxisSize: MainAxisSize.max,
                  layout: ResponsiveRowColumnType.COLUMN,
                  children: [
                    ResponsiveRowColumnItem(
                      child: Row(
                        children: [
                          const ResponsiveRowColumnItem(
                            child: Padding(
                              padding: EdgeInsets.only(top: 20.0, left: 20.0),
                              child: Text(
                                "All Customers",
                                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          ResponsiveRowColumnItem(
                              child: SizedBox(width: MediaQuery.of(context).size.width * 0.52)),
                          ResponsiveRowColumnItem(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: ResponsiveRowColumnItem(
                                child: SizedBox(
                                  width: 140,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      ref.read(customerStateProvider.notifier).fetchPendingRequests(context);

                                      final pendingRequestAsyncValue = ref.watch(customerStateProvider);

                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return AlertDialog(
                                            title: Padding(
                                              padding: const EdgeInsets.only(top: 20.0),
                                              child: Center(
                                                child: Text(
                                                  "Pending Requests",
                                                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                                                ),
                                              ),
                                            ),
                                            insetPadding: EdgeInsets.zero,
                                            alignment: Alignment.centerRight,
                                            content: SizedBox(
                                              width: 400,
                                              child: ListView.builder(
                                                itemCount: pendingRequestAsyncValue.updateCustomers?.length ?? 0,
                                                itemBuilder: (BuildContext context, int index) {
                                                  return Padding(
                                                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                                                    child: Card(
                                                      elevation: 5,
                                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                                      child: Padding(
                                                        padding: const EdgeInsets.all(12.0),
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            Text(
                                                              "${pendingRequestAsyncValue.updateCustomers![index].custId}",
                                                              style: const TextStyle(fontSize: 18),
                                                            ),
                                                            const SizedBox(height: 5),
                                                            Text(
                                                              "${pendingRequestAsyncValue.updateCustomers![index].newFirstName} ${pendingRequestAsyncValue.updateCustomers![index].newLastName}",
                                                              style: const TextStyle(fontSize: 18),
                                                            ),
                                                            const SizedBox(height: 5),
                                                            Text(
                                                              "${pendingRequestAsyncValue.updateCustomers![index].newAddress}",
                                                              style: const TextStyle(fontSize: 15),
                                                            ),
                                                            const SizedBox(height: 10),
                                                            if (pendingRequestAsyncValue.updateCustomers![index].status == 0)
                                                              Row(
                                                                mainAxisAlignment: MainAxisAlignment.end,
                                                                children: [
                                                                  TextButton(
                                                                    onPressed: () {
                                                                      ref.read(customerStateProvider.notifier).rejectRequest(
                                                                        context,
                                                                        ref,
                                                                        pendingRequestAsyncValue.updateCustomers![index].id.toString(),
                                                                      );

                                                                      Future.delayed(Duration(seconds: 1)).then((value) => {
                                                                        ref
                                                                            .read(customerStateProvider.notifier)
                                                                            .fetchPendingRequests(context)
                                                                      });

                                                                      Navigator.pop(context);
                                                                    },
                                                                    child: Text(
                                                                      "Reject",
                                                                      style: TextStyle(color: Colors.red),
                                                                    ),
                                                                  ),
                                                                  TextButton(
                                                                    onPressed: () {
                                                                      ref.read(customerStateProvider.notifier).approveRequest(
                                                                        context,
                                                                        ref,
                                                                        pendingRequestAsyncValue.updateCustomers![index].id.toString(),
                                                                      );

                                                                      Future.delayed(Duration(seconds: 1)).then((value) => {
                                                                        ref
                                                                            .read(customerStateProvider.notifier)
                                                                            .fetchPendingRequests(context)
                                                                      });

                                                                      Navigator.pop(context);
                                                                    },
                                                                    child: Text(
                                                                      "Approve",
                                                                      style: TextStyle(color: Colors.green),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            if (pendingRequestAsyncValue.updateCustomers![index].status == 1)
                                                              Center(
                                                                child: Text(
                                                                  "Approved",
                                                                  style: TextStyle(color: Colors.green),
                                                                ),
                                                              )
                                                            else if (pendingRequestAsyncValue.updateCustomers![index].status == 2)
                                                              Center(
                                                                child: Text(
                                                                  "Rejected",
                                                                  style: TextStyle(color: Colors.red),
                                                                ),
                                                              ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: KConstantColors.primaryColor,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                      padding: EdgeInsets.symmetric(vertical: 12),
                                      elevation: 4,
                                    ),
                                    child: Text(
                                      "Requests",
                                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const ResponsiveRowColumnItem(child: SizedBox(height: 15)),
                    ResponsiveRowColumnItem(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: SizedBox(
                          height: 40,
                          width: MediaQuery.of(context).size.width * 0.25,
                          child: TextFormField(
                            controller: _searchController,
                            onEditingComplete: () {
                              ref.read(customerStateProvider.notifier).searchCustomers(_searchController.text, context);
                            },
                            onChanged: (val) {
                              ref.read(customerStateProvider.notifier).searchCustomers(_searchController.text, context);
                            },
                            style: KCustomTextStyle.kMedium(context, FontSize.kXLarge),
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.search),
                              hintText: "Search ",
                            ),
                          ),
                        ),
                      ),
                    ),
                    const ResponsiveRowColumnItem(child: SizedBox(height: 15)),
                    ..._buildFranchiseTableHeader(context),
                    ResponsiveRowColumnItem(
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.78,
                        height: MediaQuery.of(context).size.height * 0.63,
                        child: ListView.builder(
                          itemCount: franchiseModel.length,
                          itemBuilder: (BuildContext context, int index) {
                            final franchise = franchiseModel[index];
                            return _buildFranchiseRow(context, franchise, ref, index);
                          },
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  List<ResponsiveRowColumnItem> _buildFranchiseTableHeader(BuildContext context) {
    return [
      ResponsiveRowColumnItem(
        rowFlex: 1,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Container(
            height: 40,
            width: ResponsiveBreakpoints.of(context).isDesktop
                ? MediaQuery.of(context).size.width * 0.756
                : MediaQuery.of(context).size.width * 0.97,
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.yellow.shade700),
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                SizedBox(width: 20),
                const Text(
                  'ID',
                  style: TextStyle(color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.start,
                ),
                SizedBox(width: 60),
                const Text(
                  'Name',
                  style: TextStyle(color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.start,
                ),
                SizedBox(width: ResponsiveBreakpoints.of(context).isDesktop ? 30 : MediaQuery.of(context).size.width * 0.20),
                const SizedBox(
                  width: 150,
                  child: Text(
                    "Email",
                    style: TextStyle(color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  width: 120,
                  child: Text(
                    "Phone number",
                    style: TextStyle(color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(width: 20),
                const SizedBox(
                  width: 90,
                  child: Text(
                    "Main Location",
                    style: TextStyle(color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(width: 60),
                const SizedBox(
                  width: 60,
                  child: Text(
                    "Address",
                    style: TextStyle(color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(width: 50),
                const SizedBox(
                  width: 60,
                  child: Text(
                    "Status",
                    style: TextStyle(color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 40),
                const SizedBox(
                  width: 100,
                  child: Text(
                    "Aadhaar Card",
                    style: TextStyle(color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      )
    ];
  }

  Widget _buildFranchiseRow(BuildContext context, FranchiseModel franchise, WidgetRef ref, int index) {
    return Card(
      elevation: 6,
      color: KConstantColors.whiteColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            SizedBox(
              width: 50,
              child: Text(
                  franchise.custId ?? "N/A",
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center),
            ),
            SizedBox(width: 15),
            SizedBox(
              width: 100,
              child: Text(
                  "${franchise.firstName} ${franchise.lastName}",
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center),
            ),
            SizedBox(width: 25),
            SizedBox(
              width: 100,
              child: Text(
                  franchise.email ?? "N/A",
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center),
            ),
            SizedBox(
              width: 150,
              child: Text(
                  franchise.mobNo ?? "N/A",
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center),
            ),
            SizedBox(width: 20),
            SizedBox(
              width: 80,
              child: Text(
                  "${franchise.location?.area} \n${franchise.location?.pinCode}",
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center),
            ),
            SizedBox(width: 40),
            SizedBox(
              width: 100,
              child: Text(
                  franchise.address ?? "N/A",
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center),
            ),
            SizedBox(width: 30),
            SizedBox(
              width: 70,
              child: InkWell(
                onTap: () async {
                  franchise.status = franchise.status == 1 ? 2 : 1;

                  await ref.read(customerStateProvider.notifier).toggleCustomer(context, franchise.sId!, franchise.status!);
                },
                child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    decoration: BoxDecoration(
                        border: Border.all(
                          width: 1.5,
                          color: franchise.status == 1 ? KConstantColors.greenColor : KConstantColors.darkRedColor,
                        ),
                        borderRadius: BorderRadius.circular(8)),
                    child: Text(
                      franchise.status == 1 ? "Active" : "Inactive",
                      style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                    )),
              ),
            ),
            SizedBox(width: 50),
            if (franchise.adharCard != null)
              SizedBox(
                width: 70,
                child: InkWell(
                  onTap: () {
                    showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                              content: Container(
                                child: Image.network(ApiConfig.adharCustomerUrl + franchise.adharCard.toString(), width: 300, height: 300),
                              ));
                        });
                  },
                  child: Image.asset(
                    CustomAsset.aadharImg,
                    width: 50,
                    height: 50,
                  ),
                ),
              ),
            if (franchise.adharCard == null)
              SizedBox(
                  width: 70,
                  child: Text(
                    "Not Uploaded",
                    textAlign: TextAlign.center,
                  )),
            SizedBox(width: 60),
            InkWell(
                onTap: () {
                  print(franchise.sId);
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        content: SizedBox(width: 300, child: CustomerMoreDetail(customerId: franchise.sId.toString())),
                      );
                    },
                  );
                },
                child: Text(
                  "More\nDetails",
                  style: TextStyle(color: KConstantColors.primaryColor),
                )),
            SizedBox(width: 55),
            InkWell(
              onTap: () {
                _showUpdateCustomersDialog(context, franchise, ref, index);
              },
              child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                  decoration: BoxDecoration(
                      color: KConstantColors.primaryColor,
                      border: Border.all(width: 1.5, color: KConstantColors.primaryColor),
                      borderRadius: BorderRadius.circular(100)),
                  child: const Icon(
                    Icons.edit,
                    color: KConstantColors.whiteColor,
                    size: 20,
                  )),
            ),
            const SizedBox(width: 40),
          ],
        ),
      ),
    );
  }

  void _showUpdateCustomersDialog(BuildContext context, FranchiseModel customer, WidgetRef ref, int index) {
    final TextEditingController firstNameController = TextEditingController(text: customer.firstName);
    final TextEditingController lastNameController = TextEditingController(text: customer.lastName);
    final TextEditingController emailController = TextEditingController(text: customer.email);
    final TextEditingController phoneNumberController = TextEditingController(text: customer.mobNo);
    final TextEditingController addressController = TextEditingController(text: customer.address);

    LocationModel? selectedOption;
    List<LocationModel>? locationList = ref.watch(locationStateProvider).locationList;

    if (locationList != null && customer.location != null) {
      locationList.forEach((item) {
        if (item.id == customer.location!.id) {
          selectedOption = item;
        }
      });
    }

    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Center(
            child: FractionallySizedBox(
              widthFactor: MediaQuery.of(context).size.width * 0.5,
              child: AlertDialog(
                title: const Text('Update Customer Details'),
                content: HookConsumer(
                  builder: (BuildContext context, WidgetRef ref, Widget? child) {
                    ValueNotifier<Uint8List?> cachedImageData = useState(null);
                    return SingleChildScrollView(
                        child: Column(
                          children: [
                            const SizedBox(height: 12),
                            SizedBox(
                              width: 350,
                              child: TextFormField(
                                controller: firstNameController,
                                decoration: const InputDecoration(
                                  prefixIcon: Icon(Icons.abc),
                                  hintText: "Enter First Name",
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: 350,
                              child: TextFormField(
                                controller: lastNameController,
                                decoration: const InputDecoration(
                                  prefixIcon: Icon(Icons.abc),
                                  hintText: "Enter Last Name",
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: 350,
                              child: TextFormField(
                                controller: phoneNumberController,
                                decoration: const InputDecoration(
                                  prefixIcon: Icon(Icons.phone),
                                  hintText: "Enter Number",
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: 350,
                              child: TextFormField(
                                enabled: false,
                                controller: emailController,
                                decoration: const InputDecoration(
                                  prefixIcon: Icon(Icons.email),
                                  hintText: "Enter Email",
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            IgnorePointer(
                              ignoring: true,
                              child: SizedBox(
                                width: 350,
                                child: DropdownButtonFormField<LocationModel>(
                                  value: selectedOption,
                                  decoration: InputDecoration(
                                    hintText: customer.location != null
                                        ? "${customer.location?.area.toString()} (${customer.location?.pinCode})"
                                        : 'Select A Location',
                                    border: OutlineInputBorder(),
                                  ),
                                  items: locationList != null
                                      ? locationList.map((LocationModel? option) {
                                    return DropdownMenuItem<LocationModel>(
                                      value: option,
                                      child: Text(
                                        (option != null && option.area != null && option.pinCode != null)
                                            ? "${option.area.toString()} (${option.pinCode})"
                                            : "N/A",
                                      ),
                                    );
                                  }).toList()
                                      : [],
                                  onChanged: (LocationModel? newValue) {
                                    selectedOption = newValue;
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: 350,
                              child: TextFormField(
                                controller: addressController,
                                decoration: const InputDecoration(
                                  prefixIcon: Icon(Icons.pin_drop),
                                  hintText: "Enter Address",
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            ResponsiveRowColumnItem(
                              child: ElevatedButton(
                                  onPressed: () async {
                                    FilePickerResult? result = await FilePicker.platform.pickFiles(
                                      type: FileType.image,
                                      withReadStream: true,
                                    );
                                    if (result != null && result.files.isNotEmpty) {
                                      String uploadedAadhar = result.files.first.name;
                                      PlatformFile uploadedAadharFile = result.files.first;
                                      log('────୨ৎ────FILE NAME ::: $uploadedAadhar ::: FILE NAME────୨ৎ────');
                                      Future.delayed(Duration(milliseconds: 100)).then((value) => {
                                        ref.read(loginStateProvider.notifier).uploadCustomerAadharCard(
                                            customer.sId.toString(), uploadedAadharFile, context, ref)
                                      });
                                    } else {
                                      print('User canceled the picker');
                                      aadharFile = null;
                                    }
                                  },
                                  child: const Text("Upload aadhar card")),
                            ),
                            SizedBox(height: 10),
                          ],
                        ));
                  },
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text('Cancel'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (firstNameController.text.isEmpty ||
                          lastNameController.text.isEmpty ||
                          phoneNumberController.text.isEmpty ||
                          emailController.text.isEmpty ||
                          addressController.text.isEmpty) {
                        Fluttertoast.showToast(msg: "Please enter all the details");
                      } else {
                        ref.read(customerStateProvider.notifier).updateCustomer(
                          customer.sId ?? "N/A",
                          firstNameController.text,
                          lastNameController.text,
                          emailController.text,
                          phoneNumberController.text,
                          addressController.text,
                          customer.location!.id.toString(),
                          context,
                          ref,
                        );
                        Navigator.of(context).pop();
                        Fluttertoast.showToast(msg: "Updated successfully");
                      }
                    },
                    child: const Text('Update'),
                  ),
                ],
              ),
            ),
          );
        });
  }

  Future<Uint8List> _loadImageBytes(Stream<List<int>> stream) async {
    final completer = Completer<Uint8List>();
    final byteData = <int>[];

    stream.listen(
          (chunk) {
        byteData.addAll(chunk);
      },
      onDone: () {
        completer.complete(Uint8List.fromList(byteData));
      },
      onError: (e) {
        completer.completeError(e);
      },
    );

    return completer.future;
  }
}