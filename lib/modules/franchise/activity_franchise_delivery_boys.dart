import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/provider/franchise_delivery_boy_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/OtherCustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/franchiseNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityFranchiseDeliveryBoyList extends HookConsumerWidget {
  ActivityFranchiseDeliveryBoyList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    TextEditingController _searchController = TextEditingController();
    final franchiseAsyncValue = ref.watch(franchiseDeliveryBoyStateProvider);
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(franchiseDeliveryBoyStateProvider.notifier).fetchFranchiseDeliveryBoy(context,ref);
      });
      return null;
    }, []);

    return ResponsiveBreakpoints.of(context).isDesktop
        ? Scaffold(
        appBar: PreferredSize(
            child: OtherCustomAppBar(2),
            preferredSize: const Size.fromHeight(50)),
        drawerEnableOpenDragGesture: true,
        drawer: franchiseNavDrawer(index: 2),
        backgroundColor: KConstantColors.backgroundColor,
        body: franchiseAsyncValue.franchises == null
            ? const Center(child: Text("Data not Found"))
            : _buildFranchiseList(context,(franchiseAsyncValue.franchises ?? []), ref)
    )
        : Scaffold(
            appBar: PreferredSize(child: OtherCustomAppBar(2), preferredSize: Size.fromHeight(50)),
            drawerEnableOpenDragGesture: true,
            endDrawer: franchiseNavDrawer(index: 2),
            backgroundColor: KConstantColors.backgroundColor,
            body : franchiseAsyncValue.franchises == null
                ? const Center(child: Text("Data not Found")) : Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 25.0,left: 20),
                    child: Text(
                      "All Delivery Boy",
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                Container(
                  height: 30,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(
                      width: 15,
                    ),
                    Container(
                      height: 45,
                      width: MediaQuery.of(context).size.width * 0.85,
                      color: Colors.transparent,
                      child: TextFormField(
                        controller: _searchController,
                        onEditingComplete: () {
                          ref
                              .read(franchiseDeliveryBoyStateProvider.notifier)
                              .searchDeliveryBoy(_searchController.text, context,ref);
                        },
                        decoration: InputDecoration(
                            prefixIcon: Icon(
                              Icons.search,
                              color: KConstantColors.greyButton,
                            ),
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                _searchController.clear();
                                ref.read(franchiseDeliveryBoyStateProvider.notifier).searchDeliveryBoy('', context, ref); // Optional: Trigger a search with an empty string
                              },
                            ),
                            hintStyle:
                            TextStyle(color: KConstantColors.greyButton),
                            hintText: "Search"),
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    // IconButton(
                    //   onPressed: () {},
                    //   icon: const Icon(
                    //     Icons.filter_alt_outlined,
                    //   ),
                    // ),
                  ],
                ),
                if(franchiseAsyncValue.franchises!=null)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView.builder(
                        itemCount: franchiseAsyncValue.franchises!.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Card(
                              color: Colors.white,
                              elevation: 2,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 5),
                                    Text(
                                      "${franchiseAsyncValue.franchises?[index].dId ?? "N/A"}",
                                      style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      "${franchiseAsyncValue.franchises![index].firstName ?? "N/A"} ${franchiseAsyncValue.franchises?[index].lastName ?? "N/A"}",
                                      style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      "${franchiseAsyncValue.franchises![index].email ?? "N/A"}",
                                      style: TextStyle(fontSize: 16),
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      "${franchiseAsyncValue.franchises![index].mobNo ?? "N/A"}",
                                      style: TextStyle(fontSize: 16),
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      "${franchiseAsyncValue.franchises![index].location!=null?franchiseAsyncValue.franchises![index].location!.streetLocation ?? "N/A":'N/A'}",
                                      style: TextStyle(fontSize: 16),
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      "${franchiseAsyncValue.franchises?[index].address ?? "N/A"}",
                                      style: TextStyle(fontSize: 16),
                                    ),
                                    SizedBox(height: 5),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        if(franchiseAsyncValue.franchises![index].adharCard != null)
                                        InkWell(
                                          onTap: () {
                                            showDialog(context: context, builder: (BuildContext context) {
                                              return AlertDialog(
                                                  content: Container(
                                                  child: Image.network(
                                                  ApiConfig.adharFOUrl+franchiseAsyncValue.franchises![index].adharCard.toString(),
                                                  width: 300,
                                                  height: 300,
                                                  ),
                                              )
                                              );
                                            });
                                          },
                                          child: Image.asset(CustomAsset.aadharImg,width: 50,height: 50,),
                                        ),
                                        if(franchiseAsyncValue.franchises![index].adharCard == null)
                                          SizedBox(
                                              width: 70,
                                              child: Text(
                                                "Not Uploaded",textAlign: TextAlign.center,
                                              )
                                          ),
                                        Align(
                                          alignment: Alignment.topRight,
                                          child: SizedBox(
                                            width: 100,
                                            child: InkWell(
                                              onTap: () async {
                                                franchiseAsyncValue.franchises![index].status =
                                                franchiseAsyncValue.franchises![index].status == 1 ? 0 : 1;

                                                await ref.read(franchiseDeliveryBoyStateProvider.notifier)
                                                    .toggleDeliveryBoy(context, franchiseAsyncValue.franchises![index].sId!,
                                                    franchiseAsyncValue.franchises![index].status!);
                                              },
                                              child: Container(
                                                  alignment: Alignment.center,
                                                  padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 5),
                                                  decoration: BoxDecoration(
                                                      border: Border.all(
                                                        width: 1.5,
                                                        color: franchiseAsyncValue.franchises![index].status == 1 ? KConstantColors.greenColor : KConstantColors.darkRedColor,
                                                      ),
                                                      borderRadius:
                                                      BorderRadius.circular(
                                                          8)),
                                                  child: Text(franchiseAsyncValue.franchises![index].status == 1 ? "Active" : "Inactive",
                                                    style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                                                  )),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    //   ],
                                    // ),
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
              // borderRadius: BorderRadius.circular(9),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                SizedBox(
                  width: ResponsiveBreakpoints.of(context).isDesktop ? 30 : 50,
                ),
                const SizedBox(
                  width: 100,
                  child: Text(
                    'ID',
                    style: TextStyle(
                      color: KConstantColors.blackColor,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.left,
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
                    textAlign: TextAlign.left,
                  ),
                ),
                const SizedBox(
                  width: 100,
                  child: Text(
                    'Email',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 50,),
                const SizedBox(
                  width: 100,
                  child: Text(
                    'Phone Number',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 50,),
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
                const SizedBox(width: 50,),
                const SizedBox(
                  width: 100,
                  child: Text(
                    'Address',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 50,),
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
                const SizedBox(width: 70,),
                const SizedBox(
                  width: 100,
                  child: Text(
                    'Aadhaar Card',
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
    ];
  }

  Widget _buildFranchiseList(
      BuildContext context,
      List<FranchiseModel> franchiseModel,
      WidgetRef ref) {

    TextEditingController _searchController = TextEditingController();
    return ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        if (ResponsiveBreakpoints.of(context).isDesktop)
          ResponsiveRowColumnItem(
            child: franchiseNavDrawer(
              index: 2,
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
                              padding: EdgeInsets.only(top: 25.0, left: 20.0),
                              child: Text(
                                "All Delivery Boy",
                                style: TextStyle(
                                    fontSize: 24, fontWeight: FontWeight.bold),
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
                            controller: _searchController,
                            onEditingComplete: () {
                              ref
                                  .read(franchiseDeliveryBoyStateProvider.notifier)
                                  .searchDeliveryBoy(_searchController.text, context, ref);
                            },
                            style: KCustomTextStyle.kMedium(context, FontSize.kXLarge),
                            decoration: InputDecoration(
                              prefixIcon: const Icon(Icons.search),
                              hintText: "Search ",
                              suffixIcon: IconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () {
                                  _searchController.clear();
                                  ref.read(franchiseDeliveryBoyStateProvider.notifier).searchDeliveryBoy('', context, ref); // Optional: Trigger a search with an empty string
                                },
                              ),
                            ),
                          ),

                        ),
                      ),
                    ),
                    const ResponsiveRowColumnItem(child: SizedBox(height: 40)),
                    ..._buildFranchiseTableHeader(context),
                    ResponsiveRowColumnItem(
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.78,
                        height: MediaQuery.of(context).size.height * 0.50,
                        child: ListView.builder(
                          itemCount: franchiseModel.length,
                          itemBuilder: (BuildContext context, int index) {
                            final fCust = franchiseModel[index];
                            return _buildFranchiseRow(context, fCust,ref);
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
      BuildContext context,FranchiseModel franchiseModel, WidgetRef ref) {

    return Card(
      color: Colors.white,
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
            SizedBox(
              width: 30,
            ),
            SizedBox(
              width: 100,
              child: Text(
                franchiseModel.dId??"N?A",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(
              width: 100,
              child: Text(
                "${franchiseModel.firstName}\n${franchiseModel.lastName}",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            // SizedBox(
            //   width: 80,
            // ),
            SizedBox(
              width: 100,
              child: Text(
                franchiseModel.email??"N?A",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(
              width: 60,
            ),
            SizedBox(
              width: 100,
              child: Text(
                franchiseModel.mobNo??"N/A",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.justify,
              ),
            ),
            SizedBox(
              width: 55,
            ),
            SizedBox(
              width: 100,
              child: Text(
                franchiseModel.location?.area??"N?A",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(
              width: 30,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              width: 100,
              child: Text(
                franchiseModel.address??"N?A",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.left,
              ),
            ),
            SizedBox(width: 10,),
            SizedBox(
              width: 120,
              child: InkWell(
                onTap: () async {
                  franchiseModel.status = franchiseModel.status == 1 ? 0 : 1;
                  await ref
                      .read(franchiseDeliveryBoyStateProvider.notifier)
                      .toggleDeliveryBoy(
                      context, franchiseModel.sId!, franchiseModel.status!);
                },
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  decoration: BoxDecoration(
                    border: Border.all(
                      width: 1.5,
                      color: franchiseModel.status == 1
                          ? KConstantColors.greenColor
                          : KConstantColors.darkRedColor,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    franchiseModel.status == 1 ? "Active" : "Inactive",
                    style:
                    KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  ),
                ),
              ),
            ),
            SizedBox(width: 80,),
            if(franchiseModel.adharCard != null)
            InkWell(
              onTap: () {
                showDialog(context: context, builder: (BuildContext context) {
                  return AlertDialog(content: Container(
                    child: Image.network(ApiConfig.adharCustomerUrl+franchiseModel.adharCard.toString(),width: 300,height: 300,),
                  ));
                });
              },
              child: Image.asset(CustomAsset.aadharImg,width: 50,height: 50,),
            ),
            if(franchiseModel.adharCard == null)
              SizedBox(
                  width: 70,
                  child: Text(
                    "Not Uploaded",textAlign: TextAlign.center,
                  )
              ),
          ],
        ),
      ),
    );
  }
}