import 'package:csc_picker/csc_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/location_model.dart';
import 'package:paint_lib/provider/location_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityAddLocation extends HookConsumerWidget {
  TextEditingController locationController = TextEditingController();
  TextEditingController mainLocationController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();

  String countryValue = "";
  String stateValue = "";
  String cityValue = "";

  String activation = "Activate"; // State for activation button

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      ref.read(locationStateProvider.notifier).getActiveLocation(context);
      return null;
    }, []);
    return Scaffold(
      backgroundColor: KConstantColors.backgroundColor,
      body: SizedBox(
        width: double.infinity,
        child: ResponsiveRowColumn(
          rowMainAxisAlignment: MainAxisAlignment.center,
          columnCrossAxisAlignment: CrossAxisAlignment.center,
          columnMainAxisAlignment: MainAxisAlignment.center,
          rowMainAxisSize: MainAxisSize.max,
          columnMainAxisSize: MainAxisSize.max,
          layout: ResponsiveRowColumnType.COLUMN,
          children: [
            ResponsiveRowColumnItem(
              child: SizedBox(
                height: 80,
                width: 80,
                child: Image.asset(
                  CustomAsset.addLocationLogo,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const ResponsiveRowColumnItem(
                child: SizedBox(
              height: 20.0,
            )),
            ResponsiveRowColumnItem(
              rowFlex: 1,
              child: Text(
                "Add Location",
                style: KCustomTextStyle.kBold(context, FontSize.kLarge30,
                    KConstantColors.blackColor, false, FontWeight.w600, 0.9),
                textAlign: TextAlign.center,
              ),
            ),
            const ResponsiveRowColumnItem(
                rowFlex: 1, child: SizedBox(height: 15)),

            ResponsiveRowColumnItem(
              child: Container(
                width: 350,
                height: 165,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 8.0), // Add vertical spacing
                  child: Stack(
                    children: [
                      CSCPicker(
                        layout: Layout.vertical,
                        flagState: CountryFlag.ENABLE,
                        onCountryChanged: (country) {
                          countryValue = country;
                          // Trigger a rebuild to apply dropdown styles
                          (context as Element).markNeedsBuild();
                        },
                        onStateChanged: (state) {
                          stateValue = state ?? '';
                        },
                        onCityChanged: (city) {
                          cityValue = city ?? '';
                        },
                        countryFilter: const [CscCountry.India],
                        countryDropdownLabel: "Select Country",
                        stateDropdownLabel: "Select State",
                        cityDropdownLabel: "Select City",
                        dropdownDecoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey),
                        ),
                        disabledDropdownDecoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey),
                        ),
                      ),
                      if (countryValue
                          .isEmpty) // Add transparent overlay for state and city dropdowns
                        Positioned.fill(
                          child: IgnorePointer(
                            child: Container(
                              color: Colors.transparent, // Set transparency
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),

            //   ResponsiveRowColumnItem(rowFlex: 1, child: SizedBox(height: 5)),

            // Location TextFormField
            ResponsiveRowColumnItem(
              rowFlex: 1,
              child: SizedBox(
                width: 350,
                child: TextFormField(
                  controller: locationController,
                  // maxLength: 64,
                  style: KCustomTextStyle.kMedium(context, FontSize.kXLarge),
                  decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.location_on_rounded),
                      hintText: "Enter Main Location"),
                ),
              ),
            ),

            // Main Location TextFormField
            ResponsiveRowColumnItem(
              rowFlex: 1,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: 350,
                  child: TextFormField(
                    controller: mainLocationController,
                    // maxLength: 64,
                    style: KCustomTextStyle.kMedium(context, FontSize.kXLarge),
                    decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.pin_drop_rounded),
                        hintText: "Enter Street Location"),
                  ),
                ),
              ),
            ),

            // Pin Code TextFormField
            ResponsiveRowColumnItem(
              rowFlex: 1,
              child: SizedBox(
                width: 350,
                child: TextFormField(
                  controller: pinCodeController,
                  style: KCustomTextStyle.kMedium(context, FontSize.kXLarge),
                  decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.pin), hintText: "Enter Pin-code"),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                ),
              ),
            ),

            const ResponsiveRowColumnItem(
              rowFlex: 1,
              child: SizedBox(height: 10),
            ),

            // Submit Button
            ResponsiveRowColumnItem(
              rowFlex: 1,
              child: SizedBox(
                height: 35,
                child: ElevatedButton(
                  onPressed: () {
                    // print("Country: $countryValue, State: $stateValue, City: $cityValue");
                    // if (locationController.text.isNotEmpty &&
                    //     pinCodeController.text.isNotEmpty &&
                    //     countryValue != null &&
                    //     stateValue != null &&
                    //     cityValue != null) {
                    //   ref.read(locationStateProvider.notifier).addLocation(
                    //       locationAsyncValue.location ??
                    //           LocationModel(
                    //               "N/A", "N/A", "N/A", "N/A", "N/A", "N/A"),
                    //       context);
                    // }
                    if (validateForm()) {
                      LocationModel locationModel = LocationModel(
                          countryValue,
                          stateValue,
                          cityValue,
                          locationController.text,
                          mainLocationController.text,
                          pinCodeController.text,
                          1);
                      ref
                          .read(locationStateProvider.notifier)
                          .addLocation(locationModel, context);
                      context.pushReplacementNamed(
                          AppRouteAdmin.adminLocation.name);
                    }
                    // Add your submit logic here
                    // context.goNamed(AppRouteAdmin.adminOtp.name);
                    Fluttertoast.showToast(msg: "Location Added Successfully");
                  },
                  child: Text(
                    "Submit",
                    style: KCustomTextStyle.kLight(
                        context, FontSize.kXLarge, KConstantColors.whiteColor),
                  ),
                ),
              ),
            ),

            const ResponsiveRowColumnItem(
              child: SizedBox(
                height: 15.0,
              ),
            ),

            const ResponsiveRowColumnItem(
                child: SizedBox(
              height: 5.0,
            )),
          ],
        ),
      ),
    );
  }

  bool validateForm() {
    if (countryValue.isEmpty) {
      Fluttertoast.showToast(
          msg: "Please select country", timeInSecForIosWeb: 3);
      return false;
    } else if (stateValue.isEmpty) {
      Fluttertoast.showToast(msg: "Please select state", timeInSecForIosWeb: 3);
      return false;
    } else if (cityValue.isEmpty) {
      Fluttertoast.showToast(msg: "Please select city", timeInSecForIosWeb: 3);
      return false;
    } else if (locationController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: "Please enter main location", timeInSecForIosWeb: 3);
      return false;
    } else if (mainLocationController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: "Please enter street location", timeInSecForIosWeb: 3);
      return false;
    } else if (pinCodeController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: "Please enter pincode", timeInSecForIosWeb: 3);
      return false;
    }
    return true;
  }
}
