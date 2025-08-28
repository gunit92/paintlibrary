import 'dart:developer';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/location_model.dart';
import 'package:paint_lib/modules/admin/delivery_more_detail.dart';
import 'package:paint_lib/provider/admin/login_provider.dart';
import 'package:paint_lib/provider/delivery_provider.dart';
import 'package:paint_lib/provider/location_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityAdminDeliveryBoyList extends HookConsumerWidget {
   ActivityAdminDeliveryBoyList({super.key});

   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
   PlatformFile? aadharFile;

   TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final deliveryAsyncValue = ref.watch(deliveryStateProvider);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(deliveryStateProvider.notifier).fetchDeliveryBoy(context);
        ref.read(locationStateProvider.notifier).getActiveLocation(context);
      });
      return null;
    }, []);
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: CustomAppBar(5),
      ),
      drawerEnableOpenDragGesture: true,
      endDrawer: ResponsiveBreakpoints.of(context).isDesktop
          ? null
          : adminNavDrawer(index: 5),
      drawer: adminNavDrawer(index: 5),
      backgroundColor: KConstantColors.backgroundColor,
      body: deliveryAsyncValue.franchises == null
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : ResponsiveBreakpoints.of(context).isDesktop
              ? _deliveryBoyList(context, deliveryAsyncValue.franchises ?? [], ref)
              : Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 25.0, left: 15),
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          "Delivery Boy List",
                          style: TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(
                          width: 15,
                        ),
                        Container(
                          height: 45,
                          width: MediaQuery.of(context).size.width * 0.80,
                          color: Colors.transparent,
                          child: TextFormField(
                            controller: _searchController,
                            onEditingComplete: () {
                              ref.read(deliveryStateProvider.notifier).fetchDeliveryBoy(context);
                            },
                            onChanged: (val) {
                              ref.read(deliveryStateProvider.notifier).searchDeliveryBoy(context, _searchController.text);
                            },
                            decoration: const InputDecoration(
                                prefixIcon: Icon(
                                  Icons.search,
                                  color: KConstantColors.greyButton,
                                ),
                                hintStyle: TextStyle(
                                    color: KConstantColors.greyButton),
                                hintText: "Search"),
                          ),
                        ),
                      ],
                    ),
                    if (deliveryAsyncValue.franchises != null)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ListView.builder(
                            itemCount: deliveryAsyncValue.franchises!.length,
                            itemBuilder: (BuildContext context, int index) {
                              // final deli = _getList[index];
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8.0),
                                child: Card(
                                  elevation: 2,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            const Spacer(),
                                            InkWell(
                                              onTap: () {
                                                final TextEditingController firstNameController =
                                                TextEditingController(text: deliveryAsyncValue.franchises![index].firstName);
                                                final TextEditingController lastNameController =
                                                TextEditingController(text: deliveryAsyncValue.franchises![index].lastName);
                                                final TextEditingController emailController =
                                                TextEditingController(text: deliveryAsyncValue.franchises![index].email);
                                                final TextEditingController phoneNumberController =
                                                TextEditingController(text: deliveryAsyncValue.franchises![index].mobNo);
                                                final TextEditingController addressController =
                                                TextEditingController(text: deliveryAsyncValue.franchises![index].address);

                                                LocationModel? selectedOption;
                                                List<LocationModel>? locationList = ref.watch(locationStateProvider).locationList;
                                                if(locationList!=null &&deliveryAsyncValue.franchises![index].location?.area!=null) {
                                                  locationList.forEach((item){
                                                    if(item.id==deliveryAsyncValue.franchises![index].location!.id){
                                                      selectedOption=item;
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
                                                            title: const Text('Update Delivery Boy Details'),
                                                            content: SingleChildScrollView(
                                                              child: Column(
                                                                children: [
                                                                  const SizedBox(
                                                                    height: 12,
                                                                  ),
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
                                                                  const SizedBox(
                                                                    height: 12,
                                                                  ),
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
                                                                  const SizedBox(
                                                                    height: 12,
                                                                  ),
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
                                                                  const SizedBox(
                                                                    height: 12,
                                                                  ),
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
                                                                  const SizedBox(
                                                                    height: 12,
                                                                  ),
                                                                  IgnorePointer(
                                                                    ignoring:true,
                                                                    child: SizedBox(
                                                                      width: 350,
                                                                      child: DropdownButtonFormField<LocationModel>(
                                                                        value: selectedOption,
                                                                        decoration: InputDecoration(
                                                                          hintText: deliveryAsyncValue.franchises!.first.location!=null?"${deliveryAsyncValue.franchises!.first.location?.area.toString()} (${deliveryAsyncValue.franchises!.first.location?.pinCode})":
                                                                          'Select A Location',
                                                                          border: OutlineInputBorder(),
                                                                        ),
                                                                        items: locationList!.map((LocationModel option) {
                                                                          return DropdownMenuItem<LocationModel>(
                                                                            value: option,
                                                                            child: Text(
                                                                                "${option.area.toString()} (${option.pinCode})"),
                                                                          );
                                                                        }).toList(),
                                                                        onChanged: (LocationModel? newValue) {
                                                                          selectedOption = newValue; // Update the selected option
                                                                        },
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  const SizedBox(
                                                                    height: 15,
                                                                  ),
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

                                                                  const SizedBox(
                                                                    height: 12,
                                                                  ),
                                                                  ResponsiveRowColumnItem(
                                                                    child: ElevatedButton(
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
                                                                            // aadharFileName.value = uploadedAadhar;
                                                                            Future.delayed(Duration(milliseconds: 100)).then((value) => {
                                                                            ref
                                                                                .read(loginStateProvider.notifier)
                                                                                .uploadDeliveryAadharCard(deliveryAsyncValue.franchises![index].sId.toString(),
                                                                            uploadedAadharFile, context, ref)
                                                                            },);
                                                                            ref
                                                                                .read(loginStateProvider.notifier)
                                                                                .uploadDeliveryAadharCard(deliveryAsyncValue.franchises![index].sId.toString(),
                                                                                uploadedAadharFile, context, ref);
                                                                          } else {
                                                                            print('User canceled the picker');
                                                                            // aadharFileName.value = null;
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
                                                                    Fluttertoast.showToast(
                                                                        msg: "Please enter all the details");
                                                                  } else {
                                                                    ref.read(deliveryStateProvider.notifier).updateDeliveryBoy(
                                                                      deliveryAsyncValue.franchises![index].sId ?? "N/A",
                                                                      firstNameController.text,
                                                                      lastNameController.text,
                                                                      // emailController.text,
                                                                      phoneNumberController.text,
                                                                      addressController.text,
                                                                      selectedOption!.id.toString(),
                                                                      context,
                                                                      ref,
                                                                    );
                                                                    Navigator.of(context).pop();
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
                                                  padding:
                                                  const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                                                  decoration: BoxDecoration(
                                                      color: KConstantColors.primaryColor,
                                                      border: Border.all(
                                                        width: 1.5,
                                                        color: KConstantColors.primaryColor,
                                                      ),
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
                                          "${deliveryAsyncValue.franchises![index].dId}",
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 22,
                                          ),
                                        ),
                                        Text(
                                          "${deliveryAsyncValue.franchises![index].firstName ?? "N/A"} ${deliveryAsyncValue.franchises?[index].lastName ?? "N/A"}",
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 22,
                                          ),
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          "${deliveryAsyncValue.franchises![index].location?.area ?? "N/A"} - ${deliveryAsyncValue.franchises?[index].location?.pinCode ?? "N/A"}",
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500),
                                        ),
                                        const SizedBox(height: 5),

                                        Text(
                                          deliveryAsyncValue
                                                  .franchises?[index].address ??
                                              "N/A",
                                          style: const TextStyle(fontSize: 16),
                                        ),
                                        const SizedBox(height: 5),

                                        Text(
                                          deliveryAsyncValue
                                                  .franchises![index].mobNo ??
                                              "N/A",
                                          style: const TextStyle(fontSize: 16),
                                        ),
                                        const SizedBox(height: 5),

                                        Text(
                                          deliveryAsyncValue
                                                  .franchises?[index].email ??
                                              "N/A",
                                          style: const TextStyle(fontSize: 16),
                                        ),
                                        const SizedBox(height: 5),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              children: [
                                                if(deliveryAsyncValue.franchises![index].adharCard != null)
                                                InkWell(
                                                  onTap: () {
                                                    showDialog(context: context, builder: (BuildContext context) {
                                                      return AlertDialog(content: Container(
                                                        child: Image.network(ApiConfig.adharCustomerUrl+deliveryAsyncValue.franchises![index].adharCard.toString(),width: 300,height: 300,),
                                                      ));
                                                    });
                                                  },
                                                  child: Image.asset(CustomAsset.aadharImg,width: 50,height: 50,),
                                                ),
                                                if(deliveryAsyncValue.franchises![index].adharCard == null)
                                                  SizedBox(
                                                      width: 70,
                                                      child: Text(
                                                        "Not Uploaded",textAlign: TextAlign.center,
                                                      )
                                                  ),
                                              ],
                                            ),
                                            InkWell(
                                                onTap: (){
                                                  showDialog(context: context, builder: (BuildContext context) {
                                                    return AlertDialog(
                                                      content: SizedBox(
                                                          width: 300,
                                                          child: DeliveryMoreDetail(deliveryId: deliveryAsyncValue.franchises![index].sId.toString())
                                                      ),
                                                    );
                                                  },);
                                                },
                                                child: Text(
                                                  "More\nDetails",style: TextStyle(color: KConstantColors.primaryColor),
                                                )
                                            ),
                                            SizedBox(
                                              width: 100,
                                              child: InkWell(
                                                onTap: () async {
                                                  deliveryAsyncValue
                                                          .franchises![index]
                                                          .status =
                                                      deliveryAsyncValue
                                                                  .franchises![
                                                                      index]
                                                                  .status ==
                                                              1
                                                          ? 0
                                                          : 1;

                                                  await ref
                                                      .read(
                                                          deliveryStateProvider
                                                              .notifier)
                                                      .toggleDelivery(
                                                          context,
                                                          deliveryAsyncValue
                                                              .franchises![
                                                                  index]
                                                              .sId!,
                                                          deliveryAsyncValue
                                                              .franchises![
                                                                  index]
                                                              .status!);
                                                },
                                                child: Container(
                                                    alignment: Alignment.center,
                                                    padding: const EdgeInsets
                                                        .symmetric(vertical: 5),
                                                    decoration: BoxDecoration(
                                                        border: Border.all(
                                                          width: 1.5,
                                                          color: deliveryAsyncValue
                                                                      .franchises![
                                                                          index]
                                                                      .status ==
                                                                  1
                                                              ? KConstantColors
                                                                  .greenColor
                                                              : KConstantColors
                                                                  .darkRedColor,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8)),
                                                    child: Text(
                                                      deliveryAsyncValue
                                                                  .franchises![
                                                                      index]
                                                                  .status ==
                                                              1
                                                          ? "Active"
                                                          : "Inactive",
                                                      style: KCustomTextStyle
                                                          .kSemiBold(
                                                              context,
                                                              FontSize
                                                                  .kReguler),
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

  Widget _deliveryBoyList(
    BuildContext context,
    List<FranchiseModel> franchiseModel,
    WidgetRef ref,
  ) {
    return ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        if (ResponsiveBreakpoints.of(context).isDesktop)
          ResponsiveRowColumnItem(
            child: adminNavDrawer(
              index: 5,
            ),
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
                          ResponsiveRowColumnItem(
                            child: Padding(
                              padding: EdgeInsets.only(top: 20.0, left: 20.0),
                              child: Text(
                                "Delivery Boy List",
                                style: TextStyle(
                                    fontSize: 24, fontWeight: FontWeight.bold),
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
                              ref
                                  .read(deliveryStateProvider.notifier)
                                  .searchDeliveryBoy(
                                      context, _searchController.text);
                            },
                            onChanged: (val) {
                              ref
                                  .read(deliveryStateProvider.notifier)
                                  .searchDeliveryBoy(
                                      context, _searchController.text);
                            },
                            style: KCustomTextStyle.kMedium(
                                context, FontSize.kXLarge),
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.search),
                              hintText: "Search ",
                            ),
                          ),
                        ),
                      ),
                    ),
                    const ResponsiveRowColumnItem(child: SizedBox(height: 15)),
                    ..._buildDeliveryBoyTableHeader(context),
                    ResponsiveRowColumnItem(
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.78,
                        height: MediaQuery.of(context).size.height * 0.63,
                        child: ListView.builder(
                          itemCount: franchiseModel.length,
                          itemBuilder: (BuildContext context, int index) {
                            final franchise = franchiseModel[index];
                            return _buildDeliveryBoyRow(
                                context, franchise, ref);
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

  List<ResponsiveRowColumnItem> _buildDeliveryBoyTableHeader(
      BuildContext context) {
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
                SizedBox(
                  width: ResponsiveBreakpoints.of(context).isDesktop ? 30 : 50,
                ),
                const Text(
                  'ID',
                  style: TextStyle(
                      color: KConstantColors.blackColor,
                      fontWeight: FontWeight.bold),
                  textAlign: TextAlign.start,
                ),
                SizedBox(width: 55,),
                const Text(
                  'Name',
                  style: TextStyle(
                      color: KConstantColors.blackColor,
                      fontWeight: FontWeight.bold),
                  textAlign: TextAlign.start,
                ),
                SizedBox(
                  width: ResponsiveBreakpoints.of(context).isDesktop
                      ? 20
                      : MediaQuery.of(context).size.width * 0.20,
                ),
                const SizedBox(
                  width: 190,
                  child: Text(
                    "Location",
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  width: 100,
                  child: Text(
                    "Address",
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 30,
                ),
                const SizedBox(
                  width: 140,
                  child: Text(
                    "Mobile No.",
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  width: 120,
                  child: Text(
                    "Email",
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 25,
                ),
                const SizedBox(
                  width: 100,
                  child: Text(
                    "Status",
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  width: 45,
                ),
                const SizedBox(
                  width: 100,
                  child: Text(
                    "Aadhaar Card",
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  width: 25,
                ),
                // const Text(
                //   "Aadhar Card",
                //   style: TextStyle(
                //       color: KConstantColors.blackColor,
                //       fontWeight: FontWeight.bold),
                //   textAlign: TextAlign.start,
                // ),
                // SizedBox(
                //   width: MediaQuery.of(context).size.width * 0.065,
                // ),
                // const Text(
                //   "Edit",
                //   style: TextStyle(
                //       color: KConstantColors.blackColor,
                //       fontWeight: FontWeight.bold),
                //   textAlign: TextAlign.start,
                // ),
              ],
            ),
          ),
        ),
      ),
    ];
  }

  Widget _buildDeliveryBoyRow(
      BuildContext context, FranchiseModel franchise, WidgetRef ref) {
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
            // const SizedBox(
            //   width: 10,
            // ),
            SizedBox(
              width: 80,
              child: Text(
                  "${franchise.dId}",
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center),
            ),
            SizedBox(
              width: 80,
              child: Text(
                  "${franchise.firstName} ${franchise.lastName}",
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center),
            ),
            SizedBox(
              width: 15,
            ),
            SizedBox(
              width: 130,
              child: Text(
                  "${franchise.location?.area}\n${franchise.location?.pinCode}",
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center),
            ),
            const SizedBox(
              width: 10,
            ),
            SizedBox(
              width: 140,
              child: Text(franchise.address ?? "N/A",
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center),
            ),
            const SizedBox(
              width: 30,
            ),
            SizedBox(
              width: 100,
              child: Text(franchise.mobNo ?? "N/A",
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center),
            ),
            const SizedBox(
              width: 20,
            ),
            SizedBox(
              width: 130,
              child: Text(franchise.email ?? "N/A",
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center),
            ),
            const SizedBox(
              width: 30,
            ),
            SizedBox(
              width: 80,
              child: InkWell(
                onTap: () async {
                  franchise.status = franchise.status == 1 ? 0 : 1;

                  await ref.read(deliveryStateProvider.notifier).toggleDelivery(
                      context, franchise.sId!, franchise.status!);
                },
                child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    decoration: BoxDecoration(
                        border: Border.all(
                          width: 1.5,
                          color: franchise.status == 1
                              ? KConstantColors.greenColor
                              : KConstantColors.darkRedColor,
                        ),
                        borderRadius: BorderRadius.circular(8)),
                    child: Text(
                      franchise.status == 1 ? "Active" : "Inactive",
                      style: KCustomTextStyle.kSemiBold(
                          context, FontSize.kReguler),
                    )),
              ),
            ),
            const SizedBox(
              width: 70,
            ),
            // Spacer(),
            if(franchise.adharCard != null)
              SizedBox(
                width: 70,
                child: InkWell(
                  onTap: () {
                    showDialog(context: context, builder: (BuildContext context) {
                      return AlertDialog(content: Container(
                        child: Image.network(ApiConfig.adharCustomerUrl+franchise.adharCard.toString(),width: 300,height: 300,),
                      ));
                    });
                  },
                  child: Image.asset(CustomAsset.aadharImg,width: 50,height: 50,),
                ),
              ),
            if(franchise.adharCard == null)
              SizedBox(
                  width: 70,
                  child: Text(
                    "Not Uploaded",textAlign: TextAlign.center,
                  )
              ),
            SizedBox(
              width: 30,
            ),
            InkWell(
                onTap: (){
                  showDialog(context: context, builder: (BuildContext context) {
                    return AlertDialog(
                      content: SizedBox(
                          width: 350,
                          child: DeliveryMoreDetail(deliveryId: franchise.sId.toString(),)
                      ),
                    );
                  },);
                },
                child: Text(
                  "More\nDetails",style: TextStyle(color: KConstantColors.primaryColor),
                )
            ),
            SizedBox(
              width: 40,
            ),
            InkWell(
              onTap: () {
                _showUpdateDeliveryBoyDialog(context, franchise, ref);
              },
              child: Container(
                  alignment: Alignment.center,
                  padding:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                  decoration: BoxDecoration(
                      color: KConstantColors.primaryColor,
                      border: Border.all(
                        width: 1.5,
                        color: KConstantColors.primaryColor,
                      ),
                      borderRadius: BorderRadius.circular(100)),
                  child: const Icon(
                    Icons.edit,
                    color: KConstantColors.whiteColor,
                    size: 20,
                  )),
            ),
            const SizedBox(
              width: 20,
            ),
          ],
        ),
      ),
    );
  }

  void _showUpdateDeliveryBoyDialog(BuildContext context, FranchiseModel delivery, WidgetRef ref) {
    final TextEditingController firstNameController =
    TextEditingController(text: delivery.firstName);
    final TextEditingController lastNameController =
    TextEditingController(text: delivery.lastName);
    final TextEditingController emailController =
    TextEditingController(text: delivery.email);
    final TextEditingController phoneNumberController =
    TextEditingController(text: delivery.mobNo);
    final TextEditingController addressController =
    TextEditingController(text: delivery.address);

    LocationModel? selectedOption;
    List<LocationModel>? locationList = ref.watch(locationStateProvider).locationList;
    if(locationList!=null && delivery.location?.area!=null) {
      locationList.forEach((item){
        print("----------------------->" + item.id.toString());
        print(delivery.location!.id);
        if(item.id==delivery.location!.id){
          selectedOption=item;
        }
      });
    }

    // if(deliveryList!=null && orders.assignedDeliveryBoy!=null) {
    //   deliveryList.forEach((item){
    //     if(item.sId==orders.assignedDeliveryBoy!.sId){
    //       selectedOption=item;
    //     }
    //   });
    // }

    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Center(
            child: FractionallySizedBox(
              widthFactor: MediaQuery.of(context).size.width * 0.5,
              child: AlertDialog(
                title: const Text('Update Delivery Boy Details'),
                content: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 12,
                      ),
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
                      const SizedBox(
                        height: 12,
                      ),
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
                      const SizedBox(
                        height: 12,
                      ),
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
                      const SizedBox(
                        height: 12,
                      ),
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
                      const SizedBox(
                        height: 12,
                      ),
                      IgnorePointer(
                        ignoring:true,
                        child: SizedBox(
                          width: 350,
                          child: DropdownButtonFormField<LocationModel>(
                            value: selectedOption,
                            decoration: InputDecoration(
                              hintText: delivery.location!=null?"${delivery.location?.area.toString()} (${delivery.location?.pinCode})":
                              'Select A Location',
                              border: OutlineInputBorder(),
                            ),
                            items: locationList!.map((LocationModel option) {
                              return DropdownMenuItem<LocationModel>(
                                value: option,
                                child: Text(
                                    "${option.area.toString()} (${option.pinCode})"),
                              );
                            }).toList(),
                            onChanged: (LocationModel? newValue) {
                              selectedOption = newValue; // Update the selected option
                            },
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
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
                      const SizedBox(
                        height: 12,
                      ),
                      ResponsiveRowColumnItem(
                        child: ElevatedButton(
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
                                // aadharFileName.value = uploadedAadhar;

                                Future.delayed(Duration(milliseconds: 100)).then((value) => {
                                ref
                                    .read(loginStateProvider.notifier)
                                    .uploadDeliveryAadharCard(delivery.sId.toString(),
                                    uploadedAadharFile, context, ref)
                                },);
                              } else {
                                print('User canceled the picker');
                                // aadharFileName.value = null;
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
                        Fluttertoast.showToast(
                            msg: "Please enter all the details");
                      } else {
                        try{
                        ref.read(deliveryStateProvider.notifier).updateDeliveryBoy(
                          delivery.sId ?? "N/A",
                          firstNameController.text,
                          lastNameController.text,
                          // emailController.text,
                          phoneNumberController.text,
                          addressController.text,
                          selectedOption!.id.toString(),
                          context,
                          ref,
                        );
                        Fluttertoast.showToast(msg: "Details Updated Successfully");
                        Navigator.of(context).pop();
                       } catch (e) {
                          // CHANGE: Show error message if update fails
                          Fluttertoast.showToast(
                              msg: "Failed to update details: $e");
                          log("Update Error: $e");
                        }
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
}