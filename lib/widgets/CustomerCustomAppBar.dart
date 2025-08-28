import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/location_model.dart';
import 'package:paint_lib/provider/location_provider.dart';
import 'package:paint_lib/provider/profile_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:responsive_framework/responsive_framework.dart';

class CustomerCustomAppBar extends HookConsumerWidget {
  CustomerCustomAppBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final franchiseAsyncValue = ref.watch(profileStateProvider);
    useEffect((){
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(profileStateProvider.notifier).fetchCustomerProfile(context,ref);
        ref.read(locationStateProvider.notifier).getActiveLocation(context);
      });
      return null;
    },[]);

    return PreferredSize(
      preferredSize: const Size.fromHeight(50),
      child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2.0, vertical: 2),
          child: ResponsiveBreakpoints.of(context).isDesktop? AppBar(
            backgroundColor: KConstantColors.primaryColor.withOpacity(0.4),
            toolbarHeight: 50,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            leading: Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 0, bottom: 0),
              child: Image.asset(CustomAsset.logo),
            ),
            title: Text(
              "PaintLib",
              style: KCustomTextStyle.kBold(
                  context, FontSize.kNormal18, KConstantColors.blackColor),
            ),
            centerTitle: false,
            actions: [
              Padding(
                  padding: const EdgeInsets.only(right: 20.0),
                  child:
                  // ResponsiveBreakpoints.of(context).isDesktop?
                  InkWell(
                    onTap: () => _showProfilePopup(context,(franchiseAsyncValue.franchises!),ref),
                    child: CircleAvatar(
                      radius: 18,
                      backgroundImage: AssetImage(CustomAsset.customer),
                    ),
                  )
              ),
            ],
          ) : AppBar(
            backgroundColor: KConstantColors.primaryColor.withOpacity(0.4),
            toolbarHeight: 50,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            leading: Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 0, bottom: 0),
              child: Image.asset(CustomAsset.logo),
            ),
            title: Text(
              "PaintLib",
              style: KCustomTextStyle.kBold(
                  context, FontSize.kNormal18, KConstantColors.blackColor),
            ),
            centerTitle: false,
          )
      ),
    );
  }

  void _showProfilePopup(BuildContext context,FranchiseModel franchiseModel,WidgetRef ref) {
    final locationP = ref.watch(locationStateProvider);
    final locationList =locationP.locationList;
    LocationModel? selectedOption;

    // if(locationList!=null && franchiseModel.location!=null) {
    //   locationList.forEach((item){
    //     if(item.id==franchiseModel.location!.id){
    //       selectedOption=item;
    //     }
    //   });
    // }

    final TextEditingController firstNameController =
    TextEditingController(text: franchiseModel.firstName);
    final TextEditingController lastNameController =
    TextEditingController(text: franchiseModel.lastName);
    // final TextEditingController locationController =
    // TextEditingController(text: franchiseModel.location?.area);
    final TextEditingController addressController =
    TextEditingController(text: franchiseModel.location?.streetLocation);
    final TextEditingController mobNoController =
    TextEditingController(text: franchiseModel.mobNo);

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          insetPadding: const EdgeInsets.only(top: 55, right: 20),
          backgroundColor: Colors.transparent,
          child: Align(
            alignment: Alignment.topRight,
            child: Material(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 5,
              child: Container(
                  width: 400,
                  height: 450,
                  padding: const EdgeInsets.all(16),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundImage:
                                  AssetImage(CustomAsset.customerGif),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              "${franchiseModel.firstName ?? "N/A"} ${franchiseModel.lastName ?? "N/A"}",
                              style: TextStyle(
                                  fontSize: 25, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            InkWell(
                              onTap: (){
                                showDialog(context: context, builder: (BuildContext context){
                                  return AlertDialog(
                                    title: Text("Edit info"),
                                    content: SizedBox(
                                      height: 500,
                                      width: 100,
                                      child: Column(
                                        children: [
                                          TextFormField(
                                            controller: firstNameController,
                                            decoration: InputDecoration(hintText: "Enter New First Name",hintStyle: TextStyle(fontSize: 16),),),
                                          SizedBox(height: 25,),
                                          TextFormField(
                                            controller: lastNameController,
                                            decoration: InputDecoration(hintText: "Enter New Last Name",hintStyle: TextStyle(fontSize: 16),),),
                                          SizedBox(height: 25,),
                                          TextFormField(
                                            enabled: false,
                                            decoration: InputDecoration(hintText: franchiseModel.email??"N/A",hintStyle: TextStyle(fontSize: 16),),
                                          ),
                                          SizedBox(height: 25,),
                                          TextFormField(
                                            controller: mobNoController,
                                            decoration: InputDecoration(hintText: franchiseModel.mobNo??"N/A",hintStyle: TextStyle(fontSize: 16),),
                                          ),
                                          SizedBox(height: 25,),
                                          Text( "${franchiseModel.location!.area ?? "N/A"} - ${franchiseModel.location!.pinCode ?? "N/A"}",style: TextStyle(fontSize: 16)),
                                          // IgnorePointer(
                                          //   ignoring: true,
                                          //   child: DropdownButtonFormField<LocationModel>(
                                          //     value: selectedOption,
                                          //     decoration: InputDecoration(
                                          //       hintText: "${franchiseModel.location!.area ?? "N/A"} - ${franchiseModel.location!.pinCode ?? "N/A"}",hintStyle: TextStyle(fontSize: 16),
                                          //       border: OutlineInputBorder(),
                                          //     ),
                                          //     items: locationList!.map((LocationModel option) {
                                          //       return DropdownMenuItem<LocationModel>(
                                          //         value: option,
                                          //         child: Text(option.area.toString()),
                                          //       );
                                          //     }).toList(),
                                          //     onChanged: (LocationModel? newValue) {
                                          //       selectedOption = newValue;
                                          //     },
                                          //   ),
                                          // ),
                                          // TextFormField(
                                          //   controller: locationController,
                                          //   decoration: InputDecoration(hintText: "Select Location"),),
                                          SizedBox(height: 25,),
                                          TextFormField(
                                            controller: addressController,
                                            decoration: InputDecoration(
                                              hintText: "Enter New Address",
                                              hintStyle: TextStyle(
                                                fontSize: 16.0,
                                              ),
                                            ),
                                          ),

                                          SizedBox(height: 25,),
                                          // ElevatedButton(
                                          //     onPressed: (){
                                          //
                                          //     },
                                          //     child: Text("Submit")
                                          // ),
                                          ElevatedButton(
                                              onPressed: () async {
                                                await ref
                                                    .read(profileStateProvider.notifier)
                                                    .updateCustomer(
                                                  fName: firstNameController.text,
                                                  lName: lastNameController.text,
                                                  address: addressController.text,
                                                  location: selectedOption!.id.toString(),
                                                  mobNo: mobNoController.text,
                                                  context: context,
                                                  ref: ref,
                                                );
                                                Navigator.of(context).pop(); // Close dialog
                                              },
                                              child: Text("Submit")),
                                        ],
                                      ),
                                    ),

                                  );
                                });
                              },
                                child: Icon(Icons.edit)
                            )
                          ],
                        ),
                        Divider(
                          height: 20,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(Icons.email,size: 30,color: KConstantColors.primaryColor),
                            SizedBox(width: 10,),
                            Text(
                              franchiseModel.email??"N/A",
                              style: TextStyle(fontSize: 18),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(Icons.phone,size: 30,color: KConstantColors.primaryColor),
                            SizedBox(width: 10,),
                            Text(
                              franchiseModel.mobNo??"N/A",
                              style: TextStyle(fontSize: 18),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 15.0),
                              child: Image.asset(CustomAsset.placeHolder,width: 35,height: 35,),
                            ),
                            SizedBox(width: 10,),
                            Text(
                              "${franchiseModel.location!.streetLocation ?? "N/A"}, ${franchiseModel.location!.area ?? "N/A"},\n${franchiseModel.location!.pinCode ?? "N/A"}",
                              style: TextStyle(fontSize: 18),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            SizedBox(width: 40,),
                            Text(
                              "${franchiseModel.location!.city ?? "N/A"}, ${franchiseModel.location!.state ?? "N/A"}, \n"
                              "${franchiseModel.location!.country ?? "N/A"}",
                              style: TextStyle(fontSize: 18),
                            )
                          ],
                        ),
                        Divider(
                          height: 20,
                        ),
                      ],
                    ),
                  )
              ),
            ),
          ),
        );
      },
    );
  }
}
