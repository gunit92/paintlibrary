import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:paint_lib/core/data/models/location_model.dart';
import 'package:paint_lib/core/data/models/subscription_model.dart';
import 'package:paint_lib/provider/location_provider.dart';
import 'package:paint_lib/provider/subscription_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityAdminSubscriptionList extends HookConsumerWidget {
  ActivityAdminSubscriptionList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    TextEditingController nameController = TextEditingController();
    TextEditingController durationController = TextEditingController();
    List<String>? selectedOption=[];
    TextEditingController depositController = TextEditingController();
    TextEditingController registrationController = TextEditingController();
    TextEditingController planAmountController = TextEditingController();
    TextEditingController countController = TextEditingController();
    TextEditingController descriptionController = TextEditingController();

    final subscriptionAsyncValue = ref.watch(subscriptionStateProvider);
    final locationP = ref.watch(locationStateProvider);
    final locationList = locationP.locationList;

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(subscriptionStateProvider.notifier).fetchSubscription(context);
        ref.read(locationStateProvider.notifier).getActiveLocation(context);
      });
      return null;
    }, []);

    return ResponsiveBreakpoints.of(context).isDesktop
        ? Scaffold(
        appBar: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: CustomAppBar(12)),
        drawerEnableOpenDragGesture: true,
        drawer: adminNavDrawer(index: 12),
        backgroundColor: KConstantColors.backgroundColor,
        body: subscriptionAsyncValue.subscriptions == null
            ? const Center(
          child: const CircularProgressIndicator(),
        )
            : _buildSubscriptionList(
            context,
            subscriptionAsyncValue.subscriptions ?? [],
            nameController,
            selectedOption,
            durationController,
            depositController,
            registrationController,
            planAmountController,
            countController,
            descriptionController,
            locationList,
            ref))

    // MOBILE------------>
        : Scaffold(
        appBar: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: CustomAppBar(12)),
        drawerEnableOpenDragGesture: true,
        endDrawer: adminNavDrawer(index: 12),
        backgroundColor: KConstantColors.backgroundColor,
        body: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 25.0, left: 15),
              child: Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "All Subscription Plan List",
                  style:
                  TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            SizedBox(height: 25,),
            ResponsiveRowColumnItem(
              rowFlex: 1,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Container(
                  height: 40,
                  // width: ResponsiveBreakpoints.of(context).isDesktop
                  //     ? MediaQuery.of(context).size.width * 0.756
                  //     : MediaQuery.of(context).size.width * 0.97,
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.yellow.shade700),
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      const SizedBox(width: 5,),
                      // const SizedBox(
                      //   width: 20,
                      //   child: Text(
                      //     'ID',
                      //     style: TextStyle(
                      //       color: KConstantColors.blackColor,
                      //       fontWeight: FontWeight.bold,
                      //     ),
                      //     textAlign: TextAlign.center,
                      //   ),
                      // ),
                      const SizedBox(
                        width: 100,
                        child: Text(
                          'Plan Name',
                          style: TextStyle(
                              color: KConstantColors.blackColor,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(
                        width: 120,
                        child: Text(
                          'Plan Duration',
                          style: TextStyle(
                              color: KConstantColors.blackColor,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(
                        width: 100,
                        child: Text(
                          'Rent Amount',
                          style: TextStyle(
                              color: KConstantColors.blackColor,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(
                        width: 120,
                        child: Text(
                          'Deposit Amount',
                          style: TextStyle(
                              color: KConstantColors.blackColor,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(
                        width: 150,
                        child: Text(
                          'Registration Amount',
                          style: TextStyle(
                              color: KConstantColors.blackColor,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(
                        width: 30,
                      ),
                      const SizedBox(
                        width: 90,
                        child: Text(
                          'Painting Count',
                          style: TextStyle(
                              color: KConstantColors.blackColor,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(width: 30,),
                      const SizedBox(
                        width: 150,
                        child: Text(
                          'Location',
                          style: TextStyle(
                              color: KConstantColors.blackColor,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(width: 40,),
                      const SizedBox(
                        width: 80,
                        child: Text(
                          'Description',
                          style: TextStyle(
                              color: KConstantColors.blackColor,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(width: 40,),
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
                      const SizedBox(width: 30,),
                      const SizedBox(
                        width: 80,
                        child: Text(
                          '',
                          style: TextStyle(
                              color: KConstantColors.blackColor,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            ResponsiveRowColumnItem(
              child: SizedBox(
                // width: MediaQuery.of(context).size.width < 600 ? MediaQuery.of(context).size.width * 2.55:
                // MediaQuery.of(context).size.width > 1200 ? MediaQuery.of(context).size.width * 1.1:
                // MediaQuery.of(context).size.width > 900 ? MediaQuery.of(context).size.width * 1.4:
                // MediaQuery.of(context).size.width > 700 ? MediaQuery.of(context).size.width * 1.7:
                // MediaQuery.of(context).size.width > 600 ? MediaQuery.of(context).size.width * 1.95:
                // MediaQuery.of(context).size.width * 1.1,
                height: MediaQuery.of(context).size.height * 0.67,
                width: MediaQuery.of(context).size.width * 3.3,
                child: ListView.builder(
                  itemCount: subscriptionAsyncValue.subscriptions?.length,
                  itemBuilder: (BuildContext context, int index) {
                    // final subscription = subscriptionModel[index];
                    if(subscriptionAsyncValue.subscriptions != null)
                    return Card(
                      elevation: 5,
                      shadowColor: Colors.yellow.shade100,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      // margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          SizedBox(width: 25,),
                          SizedBox(
                            width: 100,
                            child: Text(
                              subscriptionAsyncValue.subscriptions![index].planName != null
                                  ? "${subscriptionAsyncValue.subscriptions![index].planName}"
                                  : "N/A",
                              style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                              textAlign: TextAlign.start,
                            ),
                          ),
                          SizedBox(width: 30,),
                          SizedBox(
                            width: 80,
                            child: Text(
                              "${subscriptionAsyncValue.subscriptions![index].planDuration}",
                              // "6 months",
                              style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                              textAlign: TextAlign.start,
                            ),
                          ),
                          SizedBox(width: 30,),
                          SizedBox(
                            width: 50,
                            child: Text(
                            "${subscriptionAsyncValue.subscriptions![index].rentAmount}",
                              // "1000000",
                              style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                              textAlign: TextAlign.start,
                            ),
                          ),
                          SizedBox(width: 60,),
                          SizedBox(
                            width: 50,
                            child: Text(
                              "${subscriptionAsyncValue.subscriptions![index].depositAmount}",
                              // subscriptionAsyncValue.email ?? "N/A",
                              // "10000",
                              style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                              textAlign: TextAlign.start,
                            ),
                          ),
                          SizedBox(width: 80,),
                          SizedBox(
                            width: 50,
                            child: Text(
                              "${subscriptionAsyncValue.subscriptions![index].registrationAmount}",
                              // subscriptionAsyncValue.email ?? "N/A",
                              // "1000",
                              style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                              textAlign: TextAlign.start,
                            ),
                          ),
                          SizedBox(width: 100,),
                          SizedBox(
                            width: 50,
                            child: Text(
                              "${subscriptionAsyncValue.subscriptions![index].paintingCount}",
                              style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                              textAlign: TextAlign.start,
                            ),
                          ),
                          SizedBox(width: 100,),
                          SizedBox(
                              width: 40,
                              child: Stack(
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return Dialog(
                                            insetPadding: EdgeInsets.zero, // Remove default padding
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(10.0),
                                            ),
                                            child: Container(
                                              width: 250,
                                              height: 300,
                                              padding: EdgeInsets.all(16.0),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "Available Locations",
                                                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                                  ),
                                                  SizedBox(height: 10),
                                                  Expanded(
                                                    child: ListView.builder(
                                                      scrollDirection: Axis.vertical,
                                                      itemCount: subscriptionAsyncValue.subscriptions![index].location?.length ?? 0,
                                                      itemBuilder: (BuildContext context, int locIndex) {
                                                        final location = subscriptionAsyncValue.subscriptions![index].location![locIndex];
                                                        final area = location.area ?? "N/A";
                                                        final pinCode = location.pinCode ?? "N/A";

                                                        return Text(
                                                          "${locIndex + 1}. $area - $pinCode\n",
                                                          style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                                                          textAlign: TextAlign.start,
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                  SizedBox(height: 20),
                                                  Align(
                                                    alignment: Alignment.bottomRight,
                                                    child: TextButton(
                                                      onPressed: () {
                                                        Navigator.of(context).pop(); // Close the dialog
                                                      },
                                                      child: Text('Close'),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    icon: Icon(Icons.pin_drop),
                                  ),
                                ],
                              )
                          ),
                          SizedBox(width: 110,),
                          SizedBox(
                            width: 100,
                            child: Stack(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return Dialog(
                                          insetPadding: EdgeInsets.zero, // Removes default padding
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10.0),
                                          ),
                                          child: Container(
                                            height: 200,
                                            width: 250,
                                            padding: EdgeInsets.all(16.0),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "Description",
                                                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                                ),
                                                SizedBox(height: 10),
                                                Text(
                                                  subscriptionAsyncValue.subscriptions![index].subscriptionDescription?.toString() ?? "N/A",
                                                  style: TextStyle(fontSize: 16),
                                                ),
                                                SizedBox(height: 20),
                                                Align(
                                                  alignment: Alignment.bottomRight,
                                                  child: TextButton(
                                                    onPressed: () {
                                                      Navigator.of(context).pop(); // Close the dialog
                                                    },
                                                    child: Text('Close'),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                  icon: Icon(Icons.visibility),
                                ),
                              ],
                            )
                          ),
                          SizedBox(width: 10,),
                          SizedBox(
                            width: 100,
                            child: InkWell(
                              onTap: () async {
                                subscriptionAsyncValue.subscriptions![index].status =
                                subscriptionAsyncValue.subscriptions![index].status == true ? false : true;

                                await ref
                                    .read(subscriptionStateProvider.notifier)
                                    .toggleSubscription(
                                  context,
                                  subscriptionAsyncValue.subscriptions![index].id!,
                                  subscriptionAsyncValue.subscriptions![index].status!,
                                );
                              },
                              child: Container(
                                alignment: Alignment.center,
                                padding: const EdgeInsets.symmetric(vertical: 5),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    width: 1.5,
                                    color: subscriptionAsyncValue.subscriptions![index].status == true
                                        ? KConstantColors.greenColor
                                        : KConstantColors.darkRedColor,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  subscriptionAsyncValue.subscriptions![index].status == true
                                      ? "Active"
                                      : "Inactive",
                                  style: KCustomTextStyle.kSemiBold(
                                    context,
                                    FontSize.kReguler,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // SizedBox(width: 30,),
                          // SizedBox(
                          //   width: 50,
                          //   child: InkWell(
                          //     onTap: () {
                          //      locationList!.forEach((location){
                          //         subscriptionAsyncValue.subscriptions![index].location!.forEach((subscriptionlocation){
                          //           print(location.id);
                          //           print(subscriptionlocation.id);
                          //           print(location.id==subscriptionlocation.id);
                          //           if(location.id==subscriptionlocation.id){
                          //             location.selected=true;
                          //             int index=locationList.indexOf(location);
                          //             locationList[index]=location;
                          //             selectedOption!.add(location.id.toString());
                          //           }
                          //         });
                          //       });
                          //       TextEditingController planNameController =
                          //       TextEditingController(text: subscriptionAsyncValue.subscriptions![index].planName);
                          //       TextEditingController planDurationController =
                          //       TextEditingController(text: subscriptionAsyncValue.subscriptions![index].planDuration.toString());
                          //       TextEditingController rentController =
                          //       TextEditingController(text: subscriptionAsyncValue.subscriptions![index].rentAmount.toString());
                          //       TextEditingController depositController =
                          //       TextEditingController(text: subscriptionAsyncValue.subscriptions![index].depositAmount.toString());
                          //       TextEditingController registrationController =
                          //       TextEditingController(text: subscriptionAsyncValue.subscriptions![index].registrationAmount.toString());
                          //       TextEditingController countController =
                          //       TextEditingController(text: subscriptionAsyncValue.subscriptions![index].paintingCount.toString());
                          //       TextEditingController descriptionController =
                          //       TextEditingController(text: subscriptionAsyncValue.subscriptions![index].subscriptionDescription);
                          //
                          //       showDialog(
                          //         context: context,
                          //         builder: (BuildContext context) {
                          //           return Center(
                          //             child: AlertDialog(
                          //               title: Center(
                          //                 child: Text(
                          //                   'Update Subscription Plan',
                          //                   style: TextStyle(fontSize: 20),
                          //                 ),
                          //               ),
                          //               content: SingleChildScrollView(
                          //                 child: Column(
                          //                   crossAxisAlignment: CrossAxisAlignment.start, // Align labels to the left
                          //                   children: [
                          //
                          //
                          //                     // Select Locations
                          //                     Text("Select Locations", style: TextStyle(fontSize: 15)),
                          //                     const SizedBox(height: 5),
                          //                     SizedBox(
                          //                       width: 350,
                          //                       child: MultiDropdown<String>(
                          //                         fieldDecoration: FieldDecoration(
                          //                           hintText: (subscriptionAsyncValue.subscriptions![index].location != null &&
                          //                               subscriptionAsyncValue.subscriptions![index].location!.isNotEmpty)
                          //                               ? subscriptionAsyncValue.subscriptions![index].location!
                          //                               .map((loc) => "${loc.area} (${loc.pinCode})")
                          //                               .join(", ")
                          //                               : "Select Locations",
                          //                           hintStyle: const TextStyle(color: Colors.black87),
                          //                           showClearIcon: false,
                          //                           border: OutlineInputBorder(
                          //                             borderRadius: BorderRadius.circular(12),
                          //                             borderSide: const BorderSide(color: Colors.grey),
                          //                           ),
                          //                           focusedBorder: OutlineInputBorder(
                          //                             borderRadius: BorderRadius.circular(12),
                          //                             borderSide: const BorderSide(color: Colors.black87),
                          //                           ),
                          //                         ),
                          //                         items: locationList.map((LocationModel location) {
                          //                           return DropdownItem<String>(
                          //                             selected: location.selected==true,
                          //                             value: location.id.toString(),
                          //                             label: "${location.area} (${location.pinCode})",
                          //                           );
                          //                         }).toList(),
                          //                         onSelectionChange: (selected) {
                          //                           selectedOption = selected;
                          //                         },
                          //                       ),
                          //                     ),
                          //                     const SizedBox(height: 20),
                          //                     // Plan Name
                          //                     Text("Enter Plan Name", style: TextStyle(fontSize: 15)),
                          //                     const SizedBox(height: 5),
                          //                     SizedBox(
                          //                       width: 350,
                          //                       child: TextFormField(
                          //                         controller: planNameController,
                          //                         decoration: const InputDecoration(
                          //                           hintText: "Enter Plan Name",
                          //                         ),
                          //                       ),
                          //                     ),
                          //
                          //                     const SizedBox(height: 20),
                          //
                          //                     // Plan Duration
                          //                     Text("Enter Plan Duration", style: TextStyle(fontSize: 15)),
                          //                     const SizedBox(height: 5),
                          //                     SizedBox(
                          //                       width: 350,
                          //                       child: TextFormField(
                          //                         controller: planDurationController,
                          //                         decoration: const InputDecoration(
                          //                           hintText: "Enter Plan Duration",
                          //                         ),
                          //                       ),
                          //                     ),
                          //
                          //                     const SizedBox(height: 20),
                          //
                          //                     // Deposit Amount
                          //                     Text("Enter Deposit Amount", style: TextStyle(fontSize: 15)),
                          //                     const SizedBox(height: 5),
                          //                     SizedBox(
                          //                       width: 350,
                          //                       child: TextFormField(
                          //                         controller: depositController,
                          //                         decoration: const InputDecoration(
                          //                           hintText: "Enter Deposit Amount",
                          //                         ),
                          //                       ),
                          //                     ),
                          //
                          //                     const SizedBox(height: 20),
                          //
                          //                     // Registration Amount
                          //                     Text("Enter Registration Amount", style: TextStyle(fontSize: 15)),
                          //                     const SizedBox(height: 5),
                          //                     SizedBox(
                          //                       width: 350,
                          //                       child: TextFormField(
                          //                         controller: registrationController,
                          //                         decoration: const InputDecoration(
                          //                           hintText: "Enter Registration Amount",
                          //                         ),
                          //                       ),
                          //                     ),
                          //
                          //                     const SizedBox(height: 20),
                          //
                          //                     // Rent Amount
                          //                     Text("Enter Rent Amount", style: TextStyle(fontSize: 15)),
                          //                     const SizedBox(height: 5),
                          //                     SizedBox(
                          //                       width: 350,
                          //                       child: TextFormField(
                          //                         controller: rentController,
                          //                         decoration: const InputDecoration(
                          //                           hintText: "Enter Rent Amount",
                          //                         ),
                          //                       ),
                          //                     ),
                          //
                          //                     const SizedBox(height: 20),
                          //
                          //                     // Painting Count
                          //                     Text("Enter Painting Count", style: TextStyle(fontSize: 15)),
                          //                     const SizedBox(height: 5),
                          //                     SizedBox(
                          //                       width: 350,
                          //                       child: TextFormField(
                          //                         controller: countController,
                          //                         decoration: const InputDecoration(
                          //                           hintText: "Enter Painting Count",
                          //                         ),
                          //                       ),
                          //                     ),
                          //
                          //                     const SizedBox(height: 20),
                          //
                          //                     // Description
                          //                     Text("Enter Description", style: TextStyle(fontSize: 15)),
                          //                     const SizedBox(height: 5),
                          //                     SizedBox(
                          //                       width: 350,
                          //                       child: TextFormField(
                          //                         maxLines: null,
                          //                         keyboardType: TextInputType.multiline,
                          //                         controller: descriptionController,
                          //                         decoration: const InputDecoration(
                          //                           hintText: "Enter Description",
                          //                         ),
                          //                         inputFormatters: [
                          //                           LengthLimitingTextInputFormatter(500),
                          //                         ],
                          //                       ),
                          //                     ),
                          //
                          //                     const SizedBox(height: 20),
                          //
                          //                     // Submit and Cancel Buttons
                          //                     Row(
                          //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //                       children: [
                          //                         ElevatedButton(
                          //                           onPressed: () {
                          //                             if (planNameController.text.isEmpty) {
                          //                               Fluttertoast.showToast(
                          //                                   msg: "Please enter a plan name",
                          //                                   backgroundColor: Colors.red);
                          //                               return;
                          //                             }
                          //                             if (selectedOption!.isEmpty) {
                          //                               Fluttertoast.showToast(
                          //                                   msg: "Please select at least one option",
                          //                                   backgroundColor: Colors.red);
                          //                               return;
                          //                             }
                          //                             if (planDurationController.text.isEmpty) {
                          //                               Fluttertoast.showToast(
                          //                                   msg: "Please enter a plan duration",
                          //                                   backgroundColor: Colors.red);
                          //                               return;
                          //                             }
                          //                             if (rentController.text.isEmpty) {
                          //                               Fluttertoast.showToast(
                          //                                   msg: "Please enter rent amount",
                          //                                   backgroundColor: Colors.red);
                          //                               return;
                          //                             }
                          //                             if (depositController.text.isEmpty) {
                          //                               Fluttertoast.showToast(
                          //                                   msg: "Please enter deposit amount",
                          //                                   backgroundColor: Colors.red);
                          //                               return;
                          //                             }
                          //                             if (registrationController.text.isEmpty) {
                          //                               Fluttertoast.showToast(
                          //                                   msg: "Please enter registration amount",
                          //                                   backgroundColor: Colors.red);
                          //                               return;
                          //                             }
                          //                             if (countController.text.isEmpty) {
                          //                               Fluttertoast.showToast(
                          //                                   msg: "Please enter the count",
                          //                                   backgroundColor: Colors.red);
                          //                               return;
                          //                             }
                          //                             if (descriptionController.text.isEmpty) {
                          //                               Fluttertoast.showToast(
                          //                                   msg: "Please enter a description",
                          //                                   backgroundColor: Colors.red);
                          //                               return;
                          //                             }
                          //                             ref.read(subscriptionStateProvider.notifier).updateSubscription(
                          //                                 context,
                          //                                 subscriptionAsyncValue.subscriptions![index].id.toString(),
                          //                                 planNameController.text,
                          //                                 selectedOption!,
                          //                                 int.parse(planDurationController.text),
                          //                                 int.parse(depositController.text),
                          //                                 int.parse(registrationController.text),
                          //                                 int.parse(rentController.text),
                          //                                 int.parse(countController.text),
                          //                                 descriptionController.text);
                          //
                          //                             Future.delayed(Duration(seconds: 1)).then((value) => {
                          //                               ref.read(subscriptionStateProvider.notifier)
                          //                                   .fetchSubscription(context)
                          //                             });
                          //
                          //                             Fluttertoast.showToast(msg: "Updated Successfully");
                          //
                          //                             Navigator.pop(context);
                          //                           },
                          //                           child: Text("Submit"),
                          //                         ),
                          //                         const SizedBox(height: 20),
                          //                         ElevatedButton(
                          //                           onPressed: () {
                          //                             Navigator.pop(context);
                          //                           },
                          //                           child: Text("Cancel"),
                          //                         ),
                          //                       ],
                          //                     ),
                          //                   ],
                          //                 ),
                          //               ),
                          //             ),
                          //           );
                          //         },
                          //       );
                          //     },
                          //     child: Container(
                          //         alignment: Alignment.center,
                          //         padding:
                          //         const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                          //         decoration: BoxDecoration(
                          //             color: KConstantColors.primaryColor,
                          //             border: Border.all(
                          //               width: 1.5,
                          //               color: KConstantColors.primaryColor,
                          //             ),
                          //             borderRadius: BorderRadius.circular(100)),
                          //         child: const Icon(
                          //           Icons.edit,
                          //           color: KConstantColors.whiteColor,
                          //           size: 20,
                          //         )),
                          //   ),
                          // ),
                        ],
                      ),
                    );
                    return null;
                  },
                ),
              ),
            )
          ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15), // Add rounded corners if needed
                  ),
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.90, // Increase height
                    width: MediaQuery.of(context).size.width * 0.90,  // Increase width
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              const SizedBox(height: 15),
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                ),
                              ),
                              Text(
                                "Add Subscription Plan",
                                style: KCustomTextStyle.kBold(
                                  context,
                                  FontSize.header,
                                  KConstantColors.blackColor,
                                ),
                              ),
                              const SizedBox(height: 25),
                              TextFormField(
                                controller: nameController,
                                decoration: InputDecoration(hintText: "Plan Name (64 characters at max)"),
                                inputFormatters: [LengthLimitingTextInputFormatter(64)],
                              ),
                              SizedBox(height: 25),
                              MultiDropdown<String>(
                                fieldDecoration: FieldDecoration(
                                  hintText: 'Select Locations',
                                  hintStyle: const TextStyle(color: Colors.black87),
                                  showClearIcon: false,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(color: Colors.grey),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                                items: locationList!.map((LocationModel location) {
                                  return DropdownItem<String>(
                                    value: location.id.toString(),
                                    label: "${location.area} (${location.pinCode})",
                                  );
                                }).toList(),
                                onSelectionChange: (selected) {
                                  selectedOption = selected;
                                },
                              ),
                              SizedBox(height: 25),
                              TextFormField(
                                controller: durationController,
                                decoration: InputDecoration(hintText: "Plan Duration (64 characters at max)"),
                                inputFormatters: [LengthLimitingTextInputFormatter(64)],
                              ),
                              SizedBox(height: 25),
                              TextFormField(
                                controller: depositController,
                                decoration: InputDecoration(hintText: "Deposit Amount"),
                                keyboardType: TextInputType.number,
                                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                              ),
                              SizedBox(height: 25),
                              TextFormField(
                                controller: registrationController,
                                decoration: InputDecoration(hintText: "Registration Amount"),
                                keyboardType: TextInputType.number,
                                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                              ),
                              SizedBox(height: 25),
                              TextFormField(
                                controller: planAmountController,
                                decoration: InputDecoration(hintText: "Rent Amount"),
                                keyboardType: TextInputType.number,
                                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                              ),
                              SizedBox(height: 25),
                              TextFormField(
                                controller: countController,
                                decoration: InputDecoration(hintText: "Painting Count"),
                                keyboardType: TextInputType.number,
                                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                              ),
                              SizedBox(height: 25),
                              TextFormField(
                                controller: descriptionController,
                                decoration: InputDecoration(hintText: "Description (500 Characters at max)"),
                                inputFormatters: [LengthLimitingTextInputFormatter(500)],
                              ),
                              SizedBox(height: 25),
                              ElevatedButton(
                                onPressed: () {
                                  if (nameController.text.isEmpty) {
                                    Fluttertoast.showToast(msg: "Name field cannot be empty!", webShowClose: true);
                                    return;
                                  }
                                  if (selectedOption == null) {
                                    Fluttertoast.showToast(msg: "Please select a location!", webShowClose: true);
                                    return;
                                  }
                                  if (durationController.text.isEmpty) {
                                    Fluttertoast.showToast(msg: "Duration field cannot be empty!", webShowClose: true);
                                    return;
                                  }
                                  if (depositController.text.isEmpty) {
                                    Fluttertoast.showToast(msg: "Deposit amount cannot be empty!", webShowClose: true);
                                    return;
                                  }
                                  if (registrationController.text.isEmpty) {
                                    Fluttertoast.showToast(msg: "Registration amount cannot be empty!", webShowClose: true);
                                    return;
                                  }
                                  if (planAmountController.text.isEmpty) {
                                    Fluttertoast.showToast(msg: "Rent amount cannot be empty!", webShowClose: true);
                                    return;
                                  }
                                  if (countController.text.isEmpty) {
                                    Fluttertoast.showToast(msg: "Painting count cannot be empty!", webShowClose: true);
                                    return;
                                  }
                                  if (descriptionController.text.isEmpty) {
                                    Fluttertoast.showToast(msg: "Description cannot be empty!", webShowClose: true);
                                    return;
                                  }
                                  ref.read(subscriptionStateProvider.notifier).addSubscription(
                                    context,
                                    nameController.text,
                                    selectedOption!,
                                    int.parse(durationController.text.toString()),
                                    int.parse(depositController.text.toString()),
                                    int.parse(registrationController.text.toString()),
                                    int.parse(planAmountController.text.toString()),
                                    int.parse(countController.text.toString()),
                                    descriptionController.text,
                                  );
                                  Future.delayed(Duration(milliseconds: 1)).then(
                                        (value) => {
                                      ref.read(subscriptionStateProvider.notifier).fetchSubscription(context)
                                    },
                                  );
                                  Fluttertoast.showToast(msg: "Updated Successfully");
                                  Navigator.pop(context);
                                },
                                child: Text("Submit"),
                              ),
                              const SizedBox(height: 10),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        child: const Icon(Icons.add),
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
      address += "," + (location.area ?? '');
    }
    if (location.city != null) {
      address += "," + (location.streetLocation ?? '');
    }
    if (location.state != null) {
      address += "," + (location.state ?? '');
    }

    print(address);

    return address;
  }

  List<ResponsiveRowColumnItem> _buildSubscriptionTableHeader(
      BuildContext context) {
    return [
      ResponsiveRowColumnItem(
        rowFlex: 1,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            height: 40,
            width: ResponsiveBreakpoints.of(context).isDesktop
                ? MediaQuery.of(context).size.width * 0.79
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
                // const SizedBox(
                //   width: 50,
                //   child: Text(
                //     'ID',
                //     style: TextStyle(
                //       color: KConstantColors.blackColor,
                //       fontWeight: FontWeight.bold,
                //     ),
                //     textAlign: TextAlign.center,
                //   ),
                // ),
                const SizedBox(
                  width: 100,
                  child: Text(
                    'Plan Name',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  width: 120,
                  child: Text(
                    'Plan Duration',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  width: 100,
                  child: Text(
                    'Rent Amount',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  width: 120,
                  child: Text(
                    'Deposit Amount',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  width: 150,
                  child: Text(
                    'Registration Amount',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 10,),
                const SizedBox(
                  width: 90,
                  child: Text(
                    'Painting Count',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 20,),
                const SizedBox(
                  width: 100,
                  child: Text(
                    'Location',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 40,),
                const SizedBox(
                  width: 80,
                  child: Text(
                    'Description',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 60,),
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
                const SizedBox(width: 55,),
                const SizedBox(
                  width: 50,
                  child: Text(
                    '',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                // const SizedBox(
                //   width: 100,
                //   child: Text(
                //     'Delete',
                //     style: TextStyle(
                //         color: KConstantColors.blackColor,
                //         fontWeight: FontWeight.bold),
                //     textAlign: TextAlign.center,
                //   ),
                // )
              ],
            ),
          ),
        ),
      ),
    ];
  }

  Widget _buildSubscriptionList(
      BuildContext context,
      List<SubscriptionModel> subscriptionModel,
      TextEditingController nameController,
      List<String> ? selectedOption,
      TextEditingController durationController,
      TextEditingController depositController,
      TextEditingController registrationController,
      TextEditingController planAmountController,
      TextEditingController countController,
      TextEditingController descriptionController,
      List<LocationModel>? locationList,
      WidgetRef ref,
      ) {

    MultiSelectController<String> _controller=MultiSelectController();
    _controller.selectAtIndex(3);
    _controller.selectAll();
    print(_controller.selectedItems);
    _controller.selectWhere((id){
      print(id);
      return id.selected;
    });
    print(_controller.selectedItems);

    // TextEditingController _searchController = TextEditingController();
    return ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        if (ResponsiveBreakpoints.of(context).isDesktop)
          ResponsiveRowColumnItem(
            child: adminNavDrawer(
              index: 12,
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
                                "All Subscription List",
                                style: TextStyle(
                                    fontSize: 24, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          SizedBox(width: 750,),
                          Padding(
                            padding: const EdgeInsets.only(top: 20.0,right: 50),
                            child: ResponsiveRowColumnItem(
                              child: ElevatedButton(
                                  onPressed: (){
                                    showDialog(
                                        context: context,
                                        builder:
                                            (BuildContext context) {
                                          return AlertDialog(
                                            title: Padding(
                                              padding: const EdgeInsets.only(top: 20.0),
                                              child: Center(
                                                  child: Text(
                                                    "Add Subscription Plan",style: TextStyle(fontSize: 30),
                                                  )
                                              ),
                                            ),
                                            insetPadding: EdgeInsets.zero,
                                            alignment: Alignment.centerRight,
                                            content: SizedBox(
                                              width: 400,
                                              child:SingleChildScrollView(
                                                child: Column(
                                                  children: [
                                                    SizedBox(height: 20,),
                                                    TextFormField(
                                                      controller: nameController,
                                                      decoration: InputDecoration(hintText: "Plan Name (64 characters at max)"),
                                                      inputFormatters: [
                                                        LengthLimitingTextInputFormatter(64),
                                                      ],
                                                    ),
                                                    SizedBox(height: 25,),
                                                    // DropdownButtonFormField<LocationModel>(
                                                    //   value: selectedOption,
                                                    //   decoration: const InputDecoration(
                                                    //     hintText: 'Select An Locations',
                                                    //     border: OutlineInputBorder(),
                                                    //   ),
                                                    //   items: locationList!.map((LocationModel option) {
                                                    //     return DropdownMenuItem<LocationModel>(
                                                    //       value: option,
                                                    //       child: Text(
                                                    //           "${option.area.toString()} (${option.pinCode})"),
                                                    //     );
                                                    //   }).toList(),
                                                    //   onChanged: (LocationModel? newValue) {
                                                    //     selectedOption = newValue; // Update the selected option
                                                    //   },
                                                    // ),
                                                    MultiDropdown<String>(
                                                      controller: _controller,
                                                      fieldDecoration: FieldDecoration(
                                                        hintText: 'Select Locations',
                                                        hintStyle: const TextStyle(color: Colors.black87),
                                                        showClearIcon: false,
                                                        border: OutlineInputBorder(
                                                          borderRadius: BorderRadius.circular(12),
                                                          borderSide: const BorderSide(color: Colors.grey),
                                                        ),
                                                        focusedBorder: OutlineInputBorder(
                                                          borderRadius: BorderRadius.circular(12),
                                                          borderSide: const BorderSide(
                                                            color: Colors.black87,
                                                          ),
                                                        ),
                                                      ),
                                                      items: locationList!.map((LocationModel location) {
                                                        return DropdownItem<String>(
                                                          value: location.id.toString(),
                                                          label: "${location.area} (${location.pinCode})",
                                                        );
                                                      }).toList(),
                                                      // selectedItems: selectedLocations,
                                                      onSelectionChange: (selected) {
                                                        selectedOption = selected;
                                                      },
                                                      // isMultiSelection: true,  // Enable multi-selection
                                                    ),
                                                    SizedBox(height: 20),
                                                    // Display selected locations
                                                    // Text(
                                                    //   'Selected Locations: ' +
                                                    //       selectedLocations
                                                    //           .map((e) => "${e.area} (${e.pinCode})")
                                                    //           .join(', '),
                                                    //   style: TextStyle(fontSize: 16),
                                                    // ),
                                                    SizedBox(height: 25,),
                                                    TextFormField(
                                                      controller: durationController,
                                                      decoration: InputDecoration(hintText: "Plan Duration (64 characters at max)"),
                                                      inputFormatters: [
                                                        LengthLimitingTextInputFormatter(64),
                                                      ],
                                                    ),
                                                    SizedBox(height: 25,),
                                                    TextFormField(
                                                      controller: depositController,
                                                      decoration: InputDecoration(hintText: "Deposit Amount"),
                                                      keyboardType: TextInputType.number, // Sets the keyboard to number-only
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter.digitsOnly, // Restricts input to digits only
                                                      ],
                                                    ),
                                                    SizedBox(height: 25,),
                                                    TextFormField(
                                                      controller: registrationController,
                                                      decoration: InputDecoration(hintText: "Registration Amount"),
                                                      keyboardType: TextInputType.number, // Sets the keyboard to number-only
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter.digitsOnly, // Restricts input to digits only
                                                      ],
                                                    ),
                                                    SizedBox(height: 25,),
                                                    TextFormField(
                                                      controller: planAmountController,
                                                      decoration: InputDecoration(hintText: "Rent Amount"),
                                                      keyboardType: TextInputType.number, // Sets the keyboard to number-only
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter.digitsOnly, // Restricts input to digits only
                                                      ],
                                                    ),
                                                    SizedBox(height: 25,),
                                                    TextFormField(
                                                      controller: countController,
                                                      decoration: InputDecoration(hintText: "Painting Count"),
                                                      keyboardType: TextInputType.number, // Sets the keyboard to number-only
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter.digitsOnly, // Restricts input to digits only
                                                      ],
                                                    ),
                                                    SizedBox(height: 25,),
                                                    TextFormField(
                                                      controller: descriptionController,
                                                      decoration: InputDecoration(hintText: "Description (500 Characters at max)"),
                                                      inputFormatters: [
                                                        LengthLimitingTextInputFormatter(500),
                                                      ],
                                                    ),
                                                    SizedBox(height: 25,),
                                                    ElevatedButton(onPressed: (){
                                                      if (nameController.text.isEmpty) {
                                                        Fluttertoast.showToast(msg: "Name field cannot be empty!",webShowClose: true);
                                                        return;
                                                      }
                                                      if (selectedOption == null) {
                                                        Fluttertoast.showToast(msg: "Please select a location!",webShowClose: true);
                                                        return;
                                                      }
                                                      if (durationController.text.isEmpty) {
                                                        Fluttertoast.showToast(msg: "Duration field cannot be empty!",webShowClose: true);
                                                        return;
                                                      }
                                                      if (depositController.text.isEmpty) {
                                                        Fluttertoast.showToast(msg: "Deposit amount cannot be empty!",webShowClose: true);
                                                        return;
                                                      }
                                                      if (registrationController.text.isEmpty) {
                                                        Fluttertoast.showToast(msg: "Registration amount cannot be empty!",webShowClose: true);
                                                        return;
                                                      }
                                                      if (planAmountController.text.isEmpty) {
                                                        Fluttertoast.showToast(msg: "Rent amount cannot be empty!",webShowClose: true);
                                                        return;
                                                      }
                                                      if (countController.text.isEmpty) {
                                                        Fluttertoast.showToast(msg: "Painting count cannot be empty!",webShowClose: true);
                                                        return;
                                                      }
                                                      if (descriptionController.text.isEmpty) {
                                                        Fluttertoast.showToast(msg: "Description cannot be empty!",webShowClose: true);
                                                        return;
                                                      }
                                                      ref.read(subscriptionStateProvider.notifier).addSubscription(
                                                          context,
                                                          nameController.text,
                                                          selectedOption!,
                                                          int.parse(durationController.text.toString()),
                                                          int.parse(depositController.text.toString()),
                                                          int.parse(registrationController.text.toString()),
                                                          int.parse(planAmountController.text.toString()),
                                                          int.parse(countController.text.toString()),
                                                          descriptionController.text,
                                                      );
                                                      Future.delayed(Duration(milliseconds: 1)).then((value) => {
                                                        ref.read(subscriptionStateProvider.notifier).fetchSubscription(context)
                                                      },);
                                                      Navigator.pop(context);
                                                    },
                                                        child: Text("Submit"))
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                        });
                                  },
                                  child: Text("Add Subscription Plan")),
                            ),
                          )
                        ],
                      ),
                    ),
                    const ResponsiveRowColumnItem(child: SizedBox(height: 15)),
                    const ResponsiveRowColumnItem(child: SizedBox(height: 15)),

                    // const ResponsiveRowColumnItem(child: SizedBox(height: 50)),
                    ..._buildSubscriptionTableHeader(context),
                    ResponsiveRowColumnItem(
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.81,
                        height: MediaQuery.of(context).size.height * 0.67,
                        child: ListView.builder(
                          itemCount: subscriptionModel.length,
                          itemBuilder: (BuildContext context, int index) {
                            final subscription = subscriptionModel[index];
                            return _buildSubscriptionRow(context, subscription, ref,[],locationList);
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

  Widget _buildSubscriptionRow(
      BuildContext context,
      SubscriptionModel subscription,
      WidgetRef ref,
      List<String> selectedOption,
      List<LocationModel>? locationList
      ) {

    MultiSelectController _controller=MultiSelectController();
    _controller.selectAtIndex(3);

    return Card(
      elevation: 5,
      shadowColor: Colors.yellow.shade100,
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
              width: 20,
            ),
            SizedBox(
              width: 80,
              child: Text(
                subscription.planName ?? "N/A",
                // "6 months",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(width: 50,),
            SizedBox(
              width: 80,
              child: Text(
                subscription.planDuration?.toString() ?? "N/A",
                // "6 months",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(width: 25,),
            SizedBox(
              width: 50,
              child: Text(
                subscription.rentAmount?.toString() ?? "N/A",
                // "1000000",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(width: 60,),
            SizedBox(
              width: 50,
              child: Text(
                subscription.depositAmount?.toString() ?? "N/A",
                // "10000",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(width: 80,),
            SizedBox(
              width: 50,
              child: Text(
                subscription.registrationAmount?.toString() ?? "N/A",
                // "1000",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(width: 100,),
            SizedBox(
              width: 50,
              child: Text(
                subscription.paintingCount?.toString() ?? "N/A",
                // "10",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(width: 45,),
            SizedBox(
                width: 40,
                child: Stack(
                  children: [
                    IconButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return Dialog(
                              insetPadding: EdgeInsets.zero, // Remove default padding
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Container(
                                width: 250,
                                height: 300,
                                padding: EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Available Locations",
                                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(height: 10),
                                    Expanded(
                                      child: ListView.builder(
                                        scrollDirection: Axis.vertical,
                                        itemCount: subscription.location!.length,
                                        itemBuilder: (BuildContext context, int index) {
                                          return Text(
                                            "${index + 1}. ${subscription.location![index].area} - ${subscription.location![index].pinCode}\n",
                                            // "Royal",
                                            style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                                            textAlign: TextAlign.start,
                                          );
                                        },
                                      ),
                                    ),
                                    SizedBox(height: 20),
                                    Align(
                                      alignment: Alignment.bottomRight,
                                      child: TextButton(
                                        onPressed: () {
                                          Navigator.of(context).pop(); // Close the dialog
                                        },
                                        child: Text('Close'),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                      icon: Icon(Icons.pin_drop),
                    ),
                  ],
                )
            ),
            SizedBox(width: 90,),
            SizedBox(
              width: 40,
              child: Stack(
                children: [
                  IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return Dialog(
                            insetPadding: EdgeInsets.zero, // Remove default padding
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            child: Container(
                              width: 250,
                              padding: EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "Description",
                                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    subscription.subscriptionDescription?.toString() ?? "N/A",
                                    style: TextStyle(fontSize: 16),
                                  ),
                                  SizedBox(height: 20),
                                  Align(
                                    alignment: Alignment.bottomRight,
                                    child: TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop(); // Close the dialog
                                      },
                                      child: Text('Close'),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                    icon: Icon(Icons.visibility),
                  ),
                ],
              )

            ),
            SizedBox(width: 75,),
            SizedBox(
              width: 120,
              child: InkWell(
                onTap: () async {
                  subscription.status = subscription.status == true ? false : true;
                  await ref
                      .read(subscriptionStateProvider.notifier)
                      .toggleSubscription(context, subscription.id!, subscription.status!);
                },
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  decoration: BoxDecoration(
                    border: Border.all(
                      width: 1.5,
                      color: subscription.status == true
                          ? KConstantColors.greenColor
                          : KConstantColors.darkRedColor,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    subscription.status == true ? "Active" : "Inactive",
                    style: KCustomTextStyle.kSemiBold(
                      context,
                      FontSize.kReguler,
                    ),
                  ),
                ),
              ),
            ),
            // SizedBox(width: 40,),
            // SizedBox(
            //   width: 50,
            //   child: InkWell(
            //     onTap: () {
            //       locationList!.forEach((location){
            //         subscription.location!.forEach((subscriptionlocation){
            //           print(location.id);
            //           print(subscriptionlocation.id);
            //           print(location.id==subscriptionlocation.id);
            //           if(location.id==subscriptionlocation.id){
            //             location.selected=true;
            //             int index=locationList.indexOf(location);
            //             locationList[index]=location;
            //             selectedOption.add(location.id.toString());
            //           }
            //         });
            //       });
            //       // _showUpdateLocationDialog(context, location, ref, index);
            //       TextEditingController planNameController =
            //       TextEditingController(text: subscription.planName);
            //       TextEditingController planDurationController =
            //       TextEditingController(text: subscription.planDuration.toString());
            //       TextEditingController rentController =
            //       TextEditingController(text: subscription.rentAmount.toString());
            //       TextEditingController depositController =
            //       TextEditingController(text: subscription.depositAmount.toString());
            //       TextEditingController registrationController =
            //       TextEditingController(text: subscription.registrationAmount.toString());
            //       TextEditingController countController =
            //       TextEditingController(text: subscription.paintingCount.toString());
            //       TextEditingController descriptionController =
            //       TextEditingController(text: subscription.subscriptionDescription);
            //
            //       showDialog(
            //           context: context,
            //           builder: (BuildContext context){
            //             return Center(
            //               child: AlertDialog(
            //                 title: Center(child: const Text('Update Subscription Plan',style: TextStyle(fontSize: 20),)),
            //                 content: SingleChildScrollView(
            //                   child: Column(
            //                     crossAxisAlignment: CrossAxisAlignment.start,
            //                     children: [
            //                       const SizedBox(
            //                         height: 10,
            //                       ),
            //                       SizedBox(
            //                           child: Text("Select Locations",style: TextStyle(fontSize: 15),)
            //                       ),
            //                       SizedBox(height: 10,),
            //                       SizedBox(
            //                         width: 350,
            //                         child: MultiDropdown<String>(
            //                           fieldDecoration: FieldDecoration(
            //                             hintText: (subscription.location != null && subscription.location!.isNotEmpty)
            //                                 ? subscription.location!.map((loc) => "${loc.area} (${loc.pinCode})").join(", ")
            //                                 : "Select Locations",
            //                             hintStyle: const TextStyle(color: Colors.black87),
            //                             showClearIcon: false,
            //                             border: OutlineInputBorder(
            //                               borderRadius: BorderRadius.circular(12),
            //                               borderSide: const BorderSide(color: Colors.grey),
            //                             ),
            //                             focusedBorder: OutlineInputBorder(
            //                               borderRadius: BorderRadius.circular(12),
            //                               borderSide: const BorderSide(
            //                                 color: Colors.black87,
            //                               ),
            //                             ),
            //                           ),
            //                           items: locationList.map((LocationModel location) {
            //                             return DropdownItem<String>(
            //                               selected: location.selected==true,
            //                               value: location.id.toString(),
            //                               label: "${location.area} (${location.pinCode})",
            //                             );
            //                           }).toList(),
            //                           // selectedItems: selectedLocations,
            //                           onSelectionChange: (selected) {
            //                             selectedOption = selected;
            //                           },
            //                           // isMultiSelection: true,  // Enable multi-selection
            //                         ),
            //                       ),
            //                       SizedBox(
            //                           child: Text("Enter Plan Name",style: TextStyle(fontSize: 15),)
            //                       ),
            //                       SizedBox(height: 10,),
            //                       SizedBox(
            //                         width: 350,
            //                         child: TextFormField(
            //                           controller: planNameController,
            //                           decoration: const InputDecoration(
            //                             // prefixIcon: Icon(Icons.abc),
            //                             hintText: "Enter Plan Name",
            //                           ),
            //                         ),
            //                       ),
            //                       const SizedBox(
            //                         height: 20,
            //                       ),
            //
            //                       const SizedBox(
            //                         height: 20,
            //                       ),
            //                       SizedBox(
            //                           child: Text("Enter Plan Duration",style: TextStyle(fontSize: 15),)
            //                       ),
            //                       SizedBox(height: 10,),
            //                       SizedBox(
            //                         width: 350,
            //                         child: TextFormField(
            //                           controller: planDurationController,
            //                           decoration: const InputDecoration(
            //                             // prefixIcon: Icon(Icons.abc),
            //                             hintText: "Enter Plan Duration",
            //                           ),
            //                         ),
            //                       ),
            //                       const SizedBox(
            //                         height: 20,
            //                       ),
            //                       SizedBox(
            //                           child: Text("Enter Deposit Amount",style: TextStyle(fontSize: 15),)
            //                       ),
            //                       SizedBox(height: 10,),
            //                       SizedBox(
            //                         width: 350,
            //                         child: TextFormField(
            //                           controller: depositController,
            //                           decoration: const InputDecoration(
            //                             // prefixIcon: Icon(Icons.abc),
            //                             hintText: "Enter Deposit Amount",
            //                           ),
            //                         ),
            //                       ),
            //                       const SizedBox(
            //                         height: 20,
            //                       ),
            //                       SizedBox(
            //                           child: Text("Enter Registration Amount",style: TextStyle(fontSize: 15),)
            //                       ),
            //                       SizedBox(height: 10,),
            //                       SizedBox(
            //                         width: 350,
            //                         child: TextFormField(
            //                           controller: registrationController,
            //                           decoration: const InputDecoration(
            //                             // prefixIcon: Icon(Icons.abc),
            //                             hintText: "Enter Registration Amount",
            //                           ),
            //                         ),
            //                       ),
            //                       const SizedBox(
            //                         height: 20,
            //                       ),
            //                       SizedBox(
            //                           child: Text("Enter Rent Amount",style: TextStyle(fontSize: 15),)
            //                       ),
            //                       SizedBox(height: 10,),
            //                       SizedBox(
            //                         width: 350,
            //                         child: TextFormField(
            //                           controller: rentController,
            //                           decoration: const InputDecoration(
            //                             hintText: "Enter Rent Amount",
            //                           ),
            //                         ),
            //                       ),
            //                       const SizedBox(
            //                         height: 20,
            //                       ),
            //                       SizedBox(
            //                           child: Text("Enter Painting Count",style: TextStyle(fontSize: 15),)
            //                       ),
            //                       SizedBox(height: 10,),
            //                       SizedBox(
            //                         width: 350,
            //                         child: TextFormField(
            //                           controller: countController,
            //                           decoration: const InputDecoration(
            //                             hintText: "Enter Painting Count",
            //                           ),
            //                         ),
            //                       ),
            //                       const SizedBox(
            //                         height: 20,
            //                       ),
            //                       SizedBox(
            //                           child: Text("Enter Description",style: TextStyle(fontSize: 15),)
            //                       ),
            //                       SizedBox(height: 10,),
            //                       SizedBox(
            //                         width: 350,
            //                         child: TextFormField(
            //                           maxLines: null,
            //                           keyboardType: TextInputType.multiline, // Allows multi-line input
            //                           controller: descriptionController,
            //                           decoration: const InputDecoration(
            //                             // prefixIcon: Icon(Icons.abc),
            //                             hintText: "Enter Description",
            //                           ),
            //                           inputFormatters: [
            //                             LengthLimitingTextInputFormatter(500),
            //                           ],
            //                         ),
            //                       ),
            //                       const SizedBox(
            //                         height: 20,
            //                       ),
            //                       Row(
            //                         mainAxisAlignment: MainAxisAlignment.end,
            //                         children: [
            //                           TextButton(
            //                               onPressed: (){
            //                                 Navigator.pop(context);
            //                               },
            //                               child: Text("Cancel")
            //                           ),
            //                           const SizedBox(
            //                             height: 20,
            //                           ),
            //                           TextButton(
            //                             onPressed: () {
            //                               if (planNameController.text.isEmpty) {
            //                                 Fluttertoast.showToast(msg: "Please enter a plan name", backgroundColor: Colors.red);
            //                                 return;
            //                               }
            //                               if (selectedOption.isEmpty) {
            //                                 Fluttertoast.showToast(msg: "Please select at least one option", backgroundColor: Colors.red);
            //                                 return;
            //                               }
            //                               if (planDurationController.text.isEmpty) {
            //                                 Fluttertoast.showToast(msg: "Please enter a plan duration", backgroundColor: Colors.red);
            //                                 return;
            //                               }
            //                               if (rentController.text.isEmpty) {
            //                                 Fluttertoast.showToast(msg: "Please enter rent amount", backgroundColor: Colors.red);
            //                                 return;
            //                               }
            //                               if (depositController.text.isEmpty) {
            //                                 Fluttertoast.showToast(msg: "Please enter deposit amount", backgroundColor: Colors.red);
            //                                 return;
            //                               }
            //                               if (registrationController.text.isEmpty) {
            //                                 Fluttertoast.showToast(msg: "Please enter registration amount", backgroundColor: Colors.red);
            //                                 return;
            //                               }
            //                               if (countController.text.isEmpty) {
            //                                 Fluttertoast.showToast(msg: "Please enter the count", backgroundColor: Colors.red);
            //                                 return;
            //                               }
            //                               if (descriptionController.text.isEmpty) {
            //                                 Fluttertoast.showToast(msg: "Please enter a description", backgroundColor: Colors.red);
            //                                 return;
            //                               }
            //
            //                               // If all fields are filled, proceed with submission
            //                               ref.read(subscriptionStateProvider.notifier).updateSubscription(
            //                                 context,
            //                                 subscription.id.toString(),
            //                                 planNameController.text,
            //                                 selectedOption.map((e) => e.toString()).toList(),
            //                                 int.parse(planDurationController.text),
            //                                 int.parse(depositController.text),
            //                                 int.parse(registrationController.text),
            //                                 int.parse(rentController.text),
            //                                 int.parse(countController.text),
            //                                 descriptionController.text,
            //                               );
            //
            //                               // Fetch updated subscription after a short delay
            //                               Future.delayed(Duration(seconds: 1)).then((value) {
            //                                 ref.read(subscriptionStateProvider.notifier).fetchSubscription(context);
            //                               });
            //                               Fluttertoast.showToast(msg: "Updated Successfully");
            //
            //                               Navigator.pop(context);
            //                             },
            //                             child: Text("Submit"),
            //                           ),
            //                         ],
            //                       ),
            //
            //                     ],
            //                   ),
            //                 )
            //               ),
            //             );
            //           }
            //       );
            //     },
            //     child: Container(
            //         alignment: Alignment.center,
            //         padding:
            //         const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
            //         decoration: BoxDecoration(
            //             color: KConstantColors.primaryColor,
            //             border: Border.all(
            //               width: 1.5,
            //               color: KConstantColors.primaryColor,
            //             ),
            //             borderRadius: BorderRadius.circular(100)),
            //         child: const Icon(
            //           Icons.edit,
            //           color: KConstantColors.whiteColor,
            //           size: 20,
            //         )),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
