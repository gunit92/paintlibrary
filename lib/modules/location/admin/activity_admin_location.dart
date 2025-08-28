import 'dart:developer';

import 'package:csc_picker/csc_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/location_model.dart';
import 'package:paint_lib/modules/location/admin/activity_add_location.dart';
import 'package:paint_lib/provider/location_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityAdminLocation extends HookConsumerWidget {
  TextEditingController locationController = TextEditingController();
  TextEditingController mainLocationController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();

  String countryValue = "";
  String stateValue = "";
  String cityValue = "";

  String activation = "Activate"; // State for activation button

  List<String> table_headers = [
    'Country',
    'State',
    'City',
    'Location',
    'Main Location',
    'Pin Code',
    '',
    ''
  ];
  List<String> table_child = [
    'Country',
    'State',
    'City',
    'Location',
    'Main Location',
    'Pin Code'
  ];
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationAsyncValue = ref.watch(locationStateProvider);
    useEffect(() {
      ref.read(locationStateProvider.notifier).getAllLocation(context);
      return null;
    }, []);

    return ResponsiveBreakpoints.of(context).isDesktop
        ? Scaffold(
            appBar: PreferredSize(
                preferredSize: const Size.fromHeight(60),
                child: CustomAppBar(2)),
            drawerEnableOpenDragGesture: true,
            drawer: adminNavDrawer(index: 2),
            body: locationAsyncValue.locationList == null
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : _buildLocationList(
                    context,
                    locationAsyncValue.locationList ?? [],
                    locationController,
                    mainLocationController,
                    pinCodeController,
                    ref,
                  ),
          )
        : Scaffold(
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                context.pushNamed(AppRouteAdmin.addLocation.name);
              },
              child: const Icon(
                Icons.add_location_alt_outlined,
                color: Colors.white,
              ),
            ),
            appBar: PreferredSize(
                preferredSize: const Size.fromHeight(60),
                child: CustomAppBar(2)),
            drawerEnableOpenDragGesture: true,
            endDrawer: adminNavDrawer(index: 2),
            body: Column(
              children: [
                 Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        top: 25.0,
                        left: 16,
                      ),
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          "All Locations",
                          style: TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    // Spacer(),
                  ],
                ),
                const SizedBox(
                  height: 12,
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
                        controller: locationController,
                        onEditingComplete: () {
                          ref
                              .read(locationStateProvider.notifier)
                              .searchLocation(locationController.text, context);
                        },
                        onChanged: (val) {
                          ref
                              .read(locationStateProvider.notifier)
                              .searchLocation(locationController.text, context);
                        },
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
                if (locationAsyncValue.locationList != null)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView.builder(
                        itemCount: locationAsyncValue.locationList!.length,
                        itemBuilder: (BuildContext context, int index) {
                          // final loc = _getList[index];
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
                                    Align(
                                      alignment: Alignment.topRight,
                                      child: InkWell(
                                        onTap: () {
                                          LocationModel locationModel =
                                              LocationModel(
                                                  locationAsyncValue
                                                      .locationList![index]
                                                      .country,
                                                  locationAsyncValue
                                                      .locationList![index]
                                                      .state,
                                                  locationAsyncValue
                                                      .locationList![index]
                                                      .city,
                                                  locationAsyncValue
                                                      .locationList![index]
                                                      .area,
                                                  locationAsyncValue
                                                      .locationList![index]
                                                      .streetLocation,
                                                  locationAsyncValue
                                                      .locationList![index]
                                                      .pinCode,
                                                  1);
                                          _showUpdateLocationDialog(context,
                                              locationModel, ref, index);
                                        },
                                        child: Container(
                                            width: 35,
                                            height: 35,
                                            alignment: Alignment.center,
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 5),
                                            decoration: BoxDecoration(
                                                // color: Colors.transparent,
                                                color: KConstantColors
                                                    .primaryColor,
                                                border: Border.all(
                                                  width: 1.5,
                                                  color: KConstantColors
                                                      .primaryColor,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(100)),
                                            child: const Icon(
                                              Icons.edit,
                                              color: KConstantColors.blackColor,
                                              size: 20,
                                            )),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                      "${locationAsyncValue.locationList![index].country}",
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 22),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      "${locationAsyncValue.locationList![index].state}",
                                      style: const TextStyle(
                                          // fontWeight: FontWeight.bold,
                                          fontSize: 16),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      "${locationAsyncValue.locationList![index].city}",
                                      style: const TextStyle(
                                          // fontWeight: FontWeight.bold,
                                          fontSize: 16),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      "${locationAsyncValue.locationList![index].area}",
                                      style: const TextStyle(
                                          // fontWeight: FontWeight.bold,
                                          fontSize: 16),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      "${locationAsyncValue.locationList![index].streetLocation}",
                                      style: const TextStyle(
                                          // fontWeight: FontWeight.bold,
                                          fontSize: 16),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      "${locationAsyncValue.locationList![index].pinCode}",
                                      style: const TextStyle(
                                          // fontWeight: FontWeight.bold,
                                          fontSize: 16),
                                    ),
                                    const SizedBox(height: 5),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        SizedBox(
                                          width: 100,
                                          child: InkWell(
                                            onTap: () {
                                              locationAsyncValue.locationList![index].status = locationAsyncValue.locationList![index].status == 1 ? 0 : 1;
                                              ref.read(locationStateProvider.notifier).toggleLocationStatus(
                                                  locationAsyncValue.locationList![index].id ?? "N/A", locationAsyncValue.locationList![index].status != 1, context);
                                            },
                                            child: Container(
                                                alignment: Alignment.center,
                                                padding: const EdgeInsets.symmetric(vertical: 5),
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                      width: 1.5,
                                                      color: locationAsyncValue.locationList![index].status == 1
                                                          ? KConstantColors.greenColor
                                                          : KConstantColors.darkRedColor,
                                                    ),
                                                    borderRadius: BorderRadius.circular(8)),
                                                child: Text(locationAsyncValue.locationList![index].status == 1 ? "Active" : "Inactive")
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 5),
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

  bool validateForm() {
    if (countryValue.isEmpty ||
        stateValue.isEmpty ||
        cityValue.isEmpty ||
        locationController.text.isEmpty ||
        mainLocationController.text.isEmpty ||
        pinCodeController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: "Please enter all the details", timeInSecForIosWeb: 3);
      return false;
    }
    return true;
  }

  Widget _buildLocationList(
    BuildContext context,
    List<LocationModel> locationModel,
    TextEditingController locationController,
    TextEditingController mainLocationController,
    TextEditingController pinCodeController,
    WidgetRef ref,
  ) {
    return ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        if (ResponsiveBreakpoints.of(context).isDesktop)
          ResponsiveRowColumnItem(
            child: adminNavDrawer(index: 2),
          ),
        ResponsiveRowColumnItem(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              elevation: 10,
              color: Colors.white,
              child: Row(
                children: [
                  ResponsiveRowColumnItem(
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
                                  padding:
                                      EdgeInsets.only(top: 20.0, left: 20.0),
                                  child: Text(
                                    "All Locations",
                                    style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                              ResponsiveRowColumnItem(
                                  child: SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          0.47)),
                              ResponsiveRowColumnItem(
                                child: Align(
                                  alignment: Alignment.topRight,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: 20.0, right: 20.0),
                                    child: SizedBox(
                                      height: 35,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          if (ResponsiveBreakpoints.of(context)
                                              .isDesktop) {
                                            showDialog(
                                                context: context,
                                                builder:
                                                    (BuildContext context) {
                                                  return AlertDialog(
                                                    insetPadding:
                                                        EdgeInsets.zero,
                                                    alignment:
                                                        Alignment.centerRight,
                                                    content: SizedBox(
                                                      width: 400,
                                                      child:
                                                          ActivityAddLocation(),
                                                    ),
                                                  );
                                                });
                                          } else {
                                            context.pushNamed(
                                                AppRouteAdmin.addLocation.name);
                                          }
                                        },
                                        child: Text(
                                          "Add Location",
                                          style: KCustomTextStyle.kLight(
                                              context,
                                              FontSize.kXLarge,
                                              KConstantColors.blackColor),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const ResponsiveRowColumnItem(
                            child: SizedBox(height: 15)),
                        ResponsiveRowColumnItem(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 25),
                            child: SizedBox(
                              height: 40,
                              width: MediaQuery.of(context).size.width * 0.25,
                              child: TextFormField(
                                controller: locationController,
                                onEditingComplete: () {
                                  log("------------>........ ${locationController.text}");
                                  ref
                                      .read(locationStateProvider.notifier)
                                      .searchLocation(
                                          locationController.text, context);
                                },
                                onChanged: (val) {
                                  log("------------>........ ${locationController.text}");
                                  ref
                                      .read(locationStateProvider.notifier)
                                      .searchLocation(
                                          locationController.text, context);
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
                        const ResponsiveRowColumnItem(
                            child: SizedBox(height: 15)),

                        // const ResponsiveRowColumnItem(
                        //   child: SizedBox(
                        //     height: 50,
                        //   ),
                        // ),
                        ..._buildLocationTableHeader(context),
                        ResponsiveRowColumnItem(
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width * 0.78,
                            height: MediaQuery.of(context).size.height * 0.63,
                            child: ListView.builder(
                              itemCount: locationModel.length,
                              itemBuilder: (BuildContext context, int index) {
                                final location = locationModel[index];
                                return _buildLocationRow(
                                    context, location, index, ref);
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const ResponsiveRowColumnItem(
          child: SizedBox(
            height: 50,
          ),
        ),
      ],
    );
  }

  List<ResponsiveRowColumnItem> _buildLocationTableHeader(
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
            child:  Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                SizedBox(
                  width: 70,
                  child: Text(
                    'Country',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: Text(
                    'State',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 120,
                  child: Text(
                    'City',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: Text(
                    'Main Location',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: Text(
                    'Street Location',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: Text(
                    'Pin Code',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 100,
                  child: Text(
                    'Status',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 50,
                )
              ],
            ),
          ),
        ),
      ),
    ];
  }

  Widget _buildLocationRow(
      BuildContext context, LocationModel location, int index, WidgetRef ref) {

    return Card(
      elevation: 5,
      shadowColor: Colors.yellow.shade100,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            SizedBox(
              width: 70,
              child:
                  Text(location.country ?? "N/A", textAlign: TextAlign.center),
            ),
            SizedBox(
              width: 150,
              child: Text(
                location.state ?? "N/A",
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(
              width: 120,
              child: Text(
                location.city ?? "N/A",
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(
              width: 150,
              child: Text(
                location.area ?? "N/A",
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(
              width: 150,
              child: Text(
                location.streetLocation ?? "N/A",
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(
              width: 150,
              child: Text(
                location.pinCode ?? "N/A",
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(
              width: 100,
              child: InkWell(
                onTap: () {
                  // locations.value=locationAsyncValue.locationList??[];
                  //
                  location.status = location.status == 1 ? 0 : 1;
                  ref.read(locationStateProvider.notifier).toggleLocationStatus(
                      location.id ?? "N/A", location.status != 1, context);
                  // Toggle the status between "Active" and "Inactive"
                  // if (loc['status'] == 'Active') {
                  //   loc['status'] = 'Inactive';
                  // } else {
                  //   loc['status'] = 'Active';
                  // }
                  // // Refresh the UI to reflect changes
                  // (context as Element).markNeedsBuild();
                },
                child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    decoration: BoxDecoration(
                        border: Border.all(
                          width: 1.5,
                          color: location.status == 1
                              ? KConstantColors.greenColor
                              : KConstantColors.darkRedColor,
                        ),
                        borderRadius: BorderRadius.circular(8)),
                    child: Text(location.status == 1 ? "Active" : "Inactive")
                ),
              ),
            ),
            const SizedBox(
              width: 30,
            ),
            InkWell(
              onTap: () {
                _showUpdateLocationDialog(context, location, ref, index);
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
              width: 10,
            ),
          ],
        ),
      ),
    );
  }

  void _showUpdateLocationDialog(
      BuildContext context, LocationModel location, WidgetRef ref, int? index) {
    final TextEditingController areaLocationController =
        TextEditingController(text: location.streetLocation);
    final TextEditingController mainLocationController =
        TextEditingController(text: location.area);
    final TextEditingController pinCodeController =
        TextEditingController(text: location.pinCode);

    String countryValue = location.country ?? "N/A";
    String stateValue = location.state ?? "N/A";
    String cityValue = location.city ?? "N/A";

    final locationAsyncValue = ref.watch(locationStateProvider);
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Center(
          child: FractionallySizedBox(
            widthFactor: MediaQuery.of(context).size.width *
                0.5, // Dialog takes half the screen width
            child: AlertDialog(
              title: const Text('Update Location Details'),
              content: SingleChildScrollView(
                child: Column(
                  children: [
                    // CSCPicker for Country, State, and City selection
                    CSCPicker(
                      countryFilter: const [CscCountry.India],
                      layout: Layout.vertical,
                      flagState: CountryFlag.ENABLE,
                      onCountryChanged: (country) {
                        countryValue = country;
                      },
                      onStateChanged: (state) {
                        stateValue = state ?? '';
                      },
                      onCityChanged: (city) {
                        cityValue = city ?? '';
                      },
                      // countryDropdownLabel: "Select Country",
                      // stateDropdownLabel: "Select State",
                      // cityDropdownLabel: "Select City",
                      currentCountry: countryValue, // Initial value
                      currentState: stateValue, // Initial value
                      currentCity: cityValue, // Initial value
                      dropdownDecoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey),
                      ),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    SizedBox(
                      width: 350,
                      child: TextFormField(
                        controller: mainLocationController,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.pin_drop_rounded),
                          hintText: "Enter Main Location",
                        ),
                        validator: (value) {
                          value = areaLocationController.text;
                          if (value.isEmpty || value == null) {
                            return 'Please Enter a Location';
                          } else {
                            null;
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(
                      height: 12,
                    ),

                    // Main Location TextFormField
                    SizedBox(
                      width: 350,
                      child: TextFormField(
                        controller: areaLocationController,
                        decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.pin_drop_rounded),
                            hintText: "Enter Street Location"),
                      ),
                    ),
                    const SizedBox(
                      height: 12,
                    ),

                    // Location TextFormField
                    SizedBox(
                      width: 350,
                      child: TextFormField(
                        controller: pinCodeController,
                        decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.location_on_rounded),
                            hintText: "Enter Pincode"),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  child: const Text('Cancel'),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
                ElevatedButton(
                  child: const Text('Update'),
                  onPressed: () {
                    // Create updated LocationModel
                    LocationModel updatedLocation = LocationModel(
                        countryValue,
                        stateValue,
                        cityValue,
                        mainLocationController.text,
                        areaLocationController.text,
                        pinCodeController.text,
                        1);
                    if (countryValue.isEmpty) {
                      Fluttertoast.showToast(msg: 'Please Enter Country');
                    } else if (stateValue.isEmpty) {
                      Fluttertoast.showToast(msg: 'Please Enter State');
                    } else if (cityValue.isEmpty) {
                      Fluttertoast.showToast(msg: 'Please Enter City');
                    } else if (mainLocationController.text.isEmpty) {
                      Fluttertoast.showToast(msg: 'Please Enter Main Location');
                    } else if (areaLocationController.text.isEmpty) {
                      Fluttertoast.showToast(
                          msg: 'Please Enter Street Location');
                    } else if (pinCodeController.text.isEmpty) {
                      Fluttertoast.showToast(msg: 'Please Enter Pincode');
                    } else {
                      ref.read(locationStateProvider.notifier).updateLocation(
                          locationAsyncValue.locationList![index!].id ?? "N/A",
                          updatedLocation,
                          context);

                      Navigator.of(context).pop();
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
