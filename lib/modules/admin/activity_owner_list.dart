import 'dart:developer';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/location_model.dart';
import 'package:paint_lib/modules/admin/franchise_more_detail.dart';
import 'package:paint_lib/provider/admin/login_provider.dart';
import 'package:paint_lib/provider/franchise_provider.dart';
import 'package:paint_lib/provider/location_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityAdminOwnerList extends HookConsumerWidget {
  ActivityAdminOwnerList({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  PlatformFile? aadharFile;

  TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    TextEditingController _nameController = TextEditingController();
    TextEditingController _addressController = TextEditingController();
    TextEditingController _locationController = TextEditingController();
    TextEditingController _mobileController = TextEditingController();
    TextEditingController _emailController = TextEditingController();

    final franchiseAsyncValue = ref.watch(franchiseStateProvider);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(franchiseStateProvider.notifier).fetchFranchise(context);
        ref.read(locationStateProvider.notifier).getActiveLocation(context);
      });
      return null;
    }, []);

    return ResponsiveBreakpoints.of(context).isDesktop
        ? Scaffold(
            appBar: PreferredSize(
                preferredSize: const Size.fromHeight(60),
                child: CustomAppBar(3)),
            drawerEnableOpenDragGesture: true,
            drawer: adminNavDrawer(index: 3),
            backgroundColor: KConstantColors.backgroundColor,
            body: franchiseAsyncValue.franchises == null
                ? const Center(
                    child: const CircularProgressIndicator(),
                  )
                : _buildFranchiseList(
                    context,
                    franchiseAsyncValue.franchises ?? [],
                    _nameController,
                    _locationController,
                    _addressController,
                    _mobileController,
                    _emailController,
                    ref))

        // MOBILE------------>
        : Scaffold(
          resizeToAvoidBottomInset: false,
            appBar: PreferredSize(
                preferredSize: const Size.fromHeight(60),
                child: CustomAppBar(3)),
            drawerEnableOpenDragGesture: true,
            endDrawer: adminNavDrawer(index: 3),
            backgroundColor: KConstantColors.backgroundColor,
            body: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 25.0, left: 15),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "All Franchise Owners",
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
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
                          // if(_searchController.text.trim().isEmpty){
                            ref.read(franchiseStateProvider.notifier).fetchFranchise(context);
                          // }else{
                          //   ref.read(franchiseStateProvider.notifier).searchFranchise(_searchController.text, context);
                          // }
                        },
                        onChanged: (val) {
                          ref.read(franchiseStateProvider.notifier).searchFranchise(_searchController.text, context);
                        },
                        // onFieldSubmitted: (val){
                        //   if(_searchController.text.trim().isEmpty){
                        //     ref.read(franchiseStateProvider.notifier).fetchFranchise(context);
                        //   }else{
                        //     ref.read(franchiseStateProvider.notifier).searchFranchise(_searchController.text, context);
                        //   }
                        // },
                        decoration: const InputDecoration(
                            prefixIcon: Icon(
                              Icons.search,
                              color: KConstantColors.greyButton,
                            ),
                            hintStyle:
                                TextStyle(color: KConstantColors.greyButton),
                            hintText: "Search"),
                      ),
                    ),
                  ],
                ),
                if (franchiseAsyncValue.franchises != null)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView.builder(
                        itemCount: franchiseAsyncValue.franchises!.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Card(
                              elevation: 2,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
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
                                            TextEditingController(text: franchiseAsyncValue.franchises![index].firstName);
                                            final TextEditingController lastNameController =
                                            TextEditingController(text: franchiseAsyncValue.franchises![index].lastName);
                                            final TextEditingController emailController =
                                            TextEditingController(text: franchiseAsyncValue.franchises![index].email);
                                            final TextEditingController phoneNumberController =
                                            TextEditingController(text: franchiseAsyncValue.franchises![index].mobNo);
                                            final TextEditingController addressController =
                                            TextEditingController(text: franchiseAsyncValue.franchises![index].address ?? "N/A");

                                            LocationModel? selectedOption;
                                            List<LocationModel>? locationList = ref.watch(locationStateProvider).locationList;

                                            if(locationList!=null && franchiseAsyncValue.franchises![index].location!=null) {
                                              locationList.forEach((item){
                                                if(item.id==franchiseAsyncValue.franchises![index].location!.id){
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
                                                        title: const Text('Update Franchise Owner Details'),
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
                                                                      hintText: franchiseAsyncValue.franchises![index].location!=null?"${franchiseAsyncValue.franchises![index].location?.area.toString()} (${franchiseAsyncValue.franchises![index].location?.pinCode})":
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
                                                                height: 12,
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
                                                                              .uploadFranchiseAadharCard(franchiseAsyncValue.franchises![index].sId.toString(),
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
                                                                ref.read(franchiseStateProvider.notifier).updateFranchise(
                                                                  franchiseAsyncValue.franchises![index].sId ?? "N/A",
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
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text:
                                                "${franchiseAsyncValue.franchises![index].fId}",
                                            style: const TextStyle(
                                                fontSize: 22,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                    ),
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text:
                                                "${franchiseAsyncValue.franchises![index].firstName ?? "N/A"} ${franchiseAsyncValue.franchises?[index].lastName ?? "N/A"}",
                                            style: const TextStyle(
                                                fontSize: 22,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      "${franchiseAsyncValue.franchises![index].location?.area ?? "N/A"} ${franchiseAsyncValue.franchises?[index].location?.pinCode ?? "N/A"}",
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.black,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 5),
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text:
                                                "${franchiseAsyncValue.franchises?[index].address ?? "N/A"}",
                                            style: const TextStyle(
                                              fontSize: 16,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text:
                                                "${franchiseAsyncValue.franchises![index].mobNo ?? "N/A"}",
                                            style: const TextStyle(
                                              fontSize: 16,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text:
                                                "${franchiseAsyncValue.franchises![index].email ?? "N/A"}",
                                            style: const TextStyle(
                                              fontSize: 16,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          // mainAxisAlignment:
                                          //     // MainAxisAlignment.spaceBetween,
                                          children: [
                                            if(franchiseAsyncValue.franchises![index].adharCard != null)
                                            InkWell(
                                              onTap: () {
                                                showDialog(context: context, builder: (BuildContext context) {
                                                  return AlertDialog(
                                                      content: Container(
                                                    child: Image.network(
                                                      ApiConfig.adharCustomerUrl+franchiseAsyncValue.franchises![index].adharCard.toString(),
                                                      width: 300,
                                                      height: 300,
                                                    ),
                                                  ));
                                                });
                                              },
                                              child: Image.asset(CustomAsset.aadharImg,width: 50,height: 50,),
                                            ),
                                          ],
                                        ),
                                        if(franchiseAsyncValue.franchises![index].adharCard == null)
                                          SizedBox(
                                              width: 70,
                                              child: Text(
                                                "Not Uploaded",textAlign: TextAlign.center,
                                              )
                                          ),
                                        InkWell(
                                            onTap: (){
                                              showDialog(context: context, builder: (BuildContext context) {
                                                return AlertDialog(
                                                  content: SizedBox(
                                                      width: 300,
                                                      child: FranchiseMoreDetail(franchiseId: franchiseAsyncValue.franchises![index].sId.toString())
                                                  ),
                                                );
                                              },);
                                            },
                                            child: Text(
                                              "More\nDetails",style: TextStyle(color: KConstantColors.primaryColor),
                                            )
                                        ),
                                        SizedBox(
                                          width: 80,
                                          child: InkWell(
                                            onTap: () async {
                                              franchiseAsyncValue.franchises![index].status =
                                              franchiseAsyncValue.franchises![index].status == 1 ? 2 : 1;

                                              await ref
                                                  .read(franchiseStateProvider
                                                      .notifier)
                                                  .toggleFranchise(
                                                      context,
                                                      franchiseAsyncValue
                                                          .franchises![index]
                                                          .sId!,
                                                      franchiseAsyncValue
                                                          .franchises![index]
                                                          .status!);
                                            },
                                            child: Container(
                                                alignment: Alignment.center,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 5),
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                      width: 1.5,
                                                      color: franchiseAsyncValue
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
                                                        BorderRadius.circular(
                                                            8)),
                                                child: Text(
                                                  franchiseAsyncValue
                                                              .franchises![
                                                                  index]
                                                              .status ==
                                                          1
                                                      ? "Active"
                                                      : "Inactive",
                                                  style: KCustomTextStyle
                                                      .kSemiBold(context,
                                                          FontSize.kReguler),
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

  String getLocation(LocationModel location) {
    String address = '';
    print(address);

    if (location.streetLocation != null) {
      address += location.streetLocation ?? '';
    }
    if (location.area != null) {
      address += ",${location.area ?? ''}";
    }
    if (location.city != null) {
      address += ",${location.streetLocation ?? ''}";
    }
    if (location.state != null) {
      address += ",${location.state ?? ''}";
    }

    print(address);

    return address;
  }

  List<ResponsiveRowColumnItem> _buildFranchiseTableHeader(
      BuildContext context) {
    return [
      ResponsiveRowColumnItem(
        rowFlex: 1,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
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
                  width: ResponsiveBreakpoints.of(context).isDesktop ? 0 : 50,
                ),
                const SizedBox(
                  width: 50,
                  child: Text(
                    'ID',
                    style: TextStyle(
                      color: KConstantColors.blackColor,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  width: 100,
                  child: Text(
                    'Name',
                    style: TextStyle(
                      color: KConstantColors.blackColor,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                const SizedBox(
                  width: 130,
                  child: Text(
                    'Location',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 20,
                ),
                const SizedBox(
                  width: 140,
                  child: Text(
                    'Address',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                const SizedBox(
                  width: 110,
                  child: Text(
                    'Mobile No.',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 50,
                ),
                const SizedBox(
                  width: 120,
                  child: Text(
                    'Email',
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
                  width: 100,
                  child: Text(
                    'Status',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  width: 20,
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
                // Text(
                //   'View',
                //   style: TextStyle(
                //       color: KConstantColors.blackColor,
                //       fontWeight: FontWeight.bold),
                //   textAlign: TextAlign.center,
                // ),
                // Text(
                //   'Edit',
                //   style: TextStyle(
                //       color: KConstantColors.blackColor,
                //       fontWeight: FontWeight.bold),
                //   textAlign: TextAlign.center,
                // )
              ],
            ),
          ),
        ),
      ),
    ];
  }

  Widget _buildFranchiseList(
    BuildContext context,
    List<FranchiseModel> franchiseModel,
    TextEditingController nameController,
    TextEditingController locationController,
    TextEditingController addressController,
    TextEditingController mobileController,
    TextEditingController emailController,
    WidgetRef ref,
  ) {
    return ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        if (ResponsiveBreakpoints.of(context).isDesktop)
          ResponsiveRowColumnItem(
            child: adminNavDrawer(
              index: 3,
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
                                "All Franchise Owners",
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
                          child: TextField(
                            controller: _searchController,
                            onEditingComplete: () {
                              ref.read(franchiseStateProvider.notifier).fetchFranchise(context);
                            },
                            onChanged: (val) {
                              ref.read(franchiseStateProvider.notifier).searchFranchise(_searchController.text, context);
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
                    // const ResponsiveRowColumnItem(child: SizedBox(height: 50)),
                    ..._buildFranchiseTableHeader(context),
                    ResponsiveRowColumnItem(
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.78,
                        height: MediaQuery.of(context).size.height * 0.64,
                        child: ListView.builder(
                          itemCount: franchiseModel.length,
                          itemBuilder: (BuildContext context, int index) {
                            final franchise = franchiseModel[index];
                            return _buildFranchiseRow(context, franchise, ref);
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

  Widget _buildFranchiseRow(
      BuildContext context, FranchiseModel franchise, WidgetRef ref) {

    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5),
      ),
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            const SizedBox(
              width: 10,
            ),
            SizedBox(
              width: 50,
              child: Text(
                "${franchise.fId}",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            SizedBox(
              width: 100,
              child: Text(
                "${franchise.firstName} ${franchise.lastName}",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            SizedBox(
              width: 110,
              child: Text(
                "${franchise.location?.area}\n${franchise.location?.pinCode}",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            SizedBox(
              width: 180,
              child: Text(
                franchise.address ?? "N/A",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            SizedBox(
              width: 100,
              child: Text(
                franchise.mobNo ?? "N/A",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            SizedBox(
              width: 180,
              child: Text(
                franchise.email ?? "N/A",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(
              width: 5,
            ),
            SizedBox(
              width: 70,
              child: InkWell(
                onTap: () async {
                  franchise.status = franchise.status == 1 ? 2 : 1;

                  await ref
                      .read(franchiseStateProvider.notifier)
                      .toggleFranchise(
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
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    franchise.status == 1 ? "Active" : "Inactive",
                    style:
                        KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 50,
            ),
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
              width: 50,
            ),
            InkWell(
              onTap: (){
                showDialog(context: context, builder: (BuildContext context) {
                  return AlertDialog(
                    content: SizedBox(
                      width: 300,
                        child: FranchiseMoreDetail(franchiseId: franchise.sId.toString(),)
                    ),
                  );
                },);
              },
                child: Text(
                  "More\nDetails",style: TextStyle(color: KConstantColors.primaryColor),
                )
            ),
            SizedBox(
              width: 30,
            ),
            InkWell(
              onTap: () {
                _showUpdateOwnerDialog(
                    context,
                    franchise,
                    // _updateFirstNameController,
                    // _updateFirstNameController,
                    // _updateLocationController,
                    // _updateAddressController,
                    // _updateMobileController,
                    // _updateEmailController,
                    ref);
              },
              child: Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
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
                ),
              ),
            ),
            const SizedBox(
              width: 10,
            ),
          ],
        ),
      ),
    );
  }

  void _showUpdateOwnerDialog(BuildContext context, FranchiseModel franchise, WidgetRef ref) {
    final TextEditingController firstNameController =
    TextEditingController(text: franchise.firstName);
    final TextEditingController lastNameController =
    TextEditingController(text: franchise.lastName);
    final TextEditingController emailController =
    TextEditingController(text: franchise.email);
    final TextEditingController phoneNumberController =
    TextEditingController(text: franchise.mobNo);
    final TextEditingController addressController =
    TextEditingController(text: franchise.address ?? "N/A");

    LocationModel? selectedOption;
    List<LocationModel>? locationList = ref.watch(locationStateProvider).locationList;

    if(locationList!=null && franchise.location!=null) {
      locationList.forEach((item){
        if(item.id==franchise.location!.id){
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
                title: const Text('Update Franchise Owner Details'),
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
                              hintText: franchise.location!=null?"${franchise.location?.area.toString()} (${franchise.location?.pinCode})":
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
                        height: 12,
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
                                ref.read(loginStateProvider.notifier).uploadFranchiseAadharCard(franchise.sId.toString(), uploadedAadharFile, context, ref)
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
                        ref.read(franchiseStateProvider.notifier).updateFranchise(
                          franchise.sId ?? "N/A",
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
                        Fluttertoast.showToast(
                            msg: "Details Updated Successfully");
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