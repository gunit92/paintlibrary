import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/category_model.dart';
import 'package:paint_lib/provider/category_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityAdminCategory extends HookConsumerWidget {
  const ActivityAdminCategory({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    TextEditingController _categoryController = TextEditingController();
    TextEditingController searchController = useTextEditingController();

    final categoryAsyncValue = ref.watch(categoryStateProvider);
    useEffect(() {
      ref.read(categoryStateProvider.notifier).fetchCategory(context);
      return null;
    }, []);

    // ValueNotifier<List<CategoryModel>> categories=useState<List<CategoryModel>>(categoryAsyncValue.category!);
    return ResponsiveBreakpoints.of(context).isDesktop
        ? Scaffold(
            appBar: PreferredSize(
                child: CustomAppBar(1),
                preferredSize: const Size.fromHeight(60)),
            drawerEnableOpenDragGesture: true,
            drawer: adminNavDrawer(
              index: 1,
            ),
            backgroundColor: KConstantColors.backgroundColor,
            body: categoryAsyncValue.category == null
                ? const Center(child: CircularProgressIndicator())
                : _buildCategoryList(context, categoryAsyncValue.category ?? [],
                    _categoryController, searchController, ref))
        : Scaffold(
            appBar: PreferredSize(
              child: CustomAppBar(1),
              preferredSize: const Size.fromHeight(60),
            ),
            endDrawerEnableOpenDragGesture: true,
            endDrawer: adminNavDrawer(
              index: 1,
            ),
            body: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: SizedBox(
                  child: categoryAsyncValue.category == null
                      ? const Center(
                          child: CircularProgressIndicator(),
                        )
                      : ResponsiveRowColumn(
                          layout: ResponsiveRowColumnType.COLUMN,
                          children: [
                            const ResponsiveRowColumnItem(
                                child: SizedBox(height: 20)),
                            ResponsiveRowColumnItem(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 16),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      "All Categories",
                                      style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(right: 16),
                                      child: SizedBox(
                                        height: 35,
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.5,
                                        child: TextFormField(
                                          controller: searchController,
                                          onChanged: (val){
                                            ref
                                                .read(categoryStateProvider.notifier)
                                                .searchCategories(
                                                searchController.text, context);
                                          },
                                          onEditingComplete: () {
                                            ref
                                                .read(categoryStateProvider
                                                    .notifier)
                                                .searchCategories(
                                                    searchController.text,
                                                    context);
                                          },
                                          decoration: const InputDecoration(
                                              hintText: "Search",
                                              prefixIcon: Icon(
                                                Icons.search,
                                              )),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const ResponsiveRowColumnItem(
                                child: SizedBox(height: 20)),
                            ..._buildCategoryTableHeader(context),
                            const ResponsiveRowColumnItem(
                                child: SizedBox(height: 10)),
                            ResponsiveRowColumnItem(
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width * 0.99,
                                height:
                                    MediaQuery.of(context).size.height * 0.84,
                                child: ListView.builder(
                                  itemCount:
                                      categoryAsyncValue.category!.length,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    final category =
                                        categoryAsyncValue.category![index];
                                    return _buildCategoryRow(
                                        categoryAsyncValue.category!,
                                        context,
                                        category,
                                        ref);
                                  },
                                ),
                              ),
                            )
                          ],
                        )),
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        backgroundColor: Colors.transparent,
                        content: SizedBox(
                          height: 450,
                          width: MediaQuery.of(context).size.width * 0.99,
                          child: Card(
                            margin: const EdgeInsets.all(16),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  const SizedBox(
                                    height: 30,
                                  ),
                                  Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                          // gradient:
                                          //     const RadialGradient(colors: [
                                          //   KConstantColors.whiteColor,
                                          //   KConstantColors.primaryColor,
                                          // ]),
                                          borderRadius:
                                              BorderRadius.circular(100)),
                                      child: Image.asset(
                                        CustomAsset.staticCategoryIcon,
                                        // color: KConstantColors.secondoryColor,
                                        width: 80,
                                        height: 80,
                                      )),
                                  const SizedBox(height: 20),
                                  Text(
                                    "Add Category",
                                    style: KCustomTextStyle.kBold(
                                      context,
                                      FontSize.header,
                                      KConstantColors.blackColor,
                                    ),
                                  ),
                                  const SizedBox(height: 30),
                                  TextFormField(
                                    controller: _categoryController,
                                    decoration: InputDecoration(
                                      hintText: "Enter category name",
                                      hintStyle: TextStyle(
                                        color: Colors.grey.shade400,
                                      ),
                                      prefixIcon: Icon(
                                        Icons.category,
                                        color: Colors.grey.shade400,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 30,
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      if (_categoryController.text.isNotEmpty) {
                                        ref
                                            .read(
                                                categoryStateProvider.notifier)
                                            .addCategory(
                                                _categoryController.text,
                                                context);
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(const SnackBar(
                                          content: Text(
                                              "Please Enter Category Name"),
                                        ));
                                      }
                                    },
                                    child: const Text("Submit"),
                                  ),
                                  // if(categoryAsyncValue.isLoading) CircularProgressIndicator(),
                                  // if(categoryAsyncValue.category != null) ...[
                                  //   for(var category in categoryAsyncValue.category) Text(category.name),
                                  // ],
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  // ElevatedButton(
                                  //   onPressed: () {
                                  //     Navigator.pop(context);
                                  //   },
                                  //   child: const Text("Cancel"),
                                  // ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    });
              },
              child: const Icon(Icons.add),
            ),
          );
  }

  // Helper method to build the UI when the data is successfully fetched
  Widget _buildCategoryList(
    BuildContext context,
    List<CategoryModel> categoryModel,
    TextEditingController categoryController,
    TextEditingController searchController,
    WidgetRef ref,
  ) {
    return ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        if (ResponsiveBreakpoints.of(context).isDesktop)
          ResponsiveRowColumnItem(
            child: adminNavDrawer(
              index: 1,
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
                          const ResponsiveRowColumnItem(
                            child: Padding(
                              padding: EdgeInsets.only(top: 20.0, left: 20.0),
                              child: Text(
                                "All Categories",
                                style: TextStyle(
                                    fontSize: 24, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          ResponsiveRowColumnItem(
                              child: SizedBox(
                            width: MediaQuery.of(context).size.width * 0.47,
                          )),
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
                                      _showAddCategoryDialog(categoryModel,
                                          context, categoryController, ref);
                                    },
                                    child: Text(
                                      "Add Category",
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
                    const ResponsiveRowColumnItem(child: SizedBox(height: 15)),
                    ResponsiveRowColumnItem(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: SizedBox(
                          height: 40,
                          width: MediaQuery.of(context).size.width * 0.25,
                          child: TextFormField(
                            controller: searchController,
                            style: KCustomTextStyle.kMedium(
                                context, FontSize.kXLarge),
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.search),
                              hintText: "Search ",
                            ),
                            onChanged: (val){
                              ref
                                  .read(categoryStateProvider.notifier)
                                  .searchCategories(
                                  searchController.text, context);
                            },
                            onEditingComplete: () {
                              ref
                                  .read(categoryStateProvider.notifier)
                                  .searchCategories(
                                      searchController.text, context);
                            },
                          ),
                        ),
                      ),
                    ),
                    const ResponsiveRowColumnItem(child: SizedBox(height: 15)),
                    // const ResponsiveRowColumnItem(child: SizedBox(height: 50)),
                    ..._buildCategoryTableHeader(context),
                    const ResponsiveRowColumnItem(child: SizedBox(height: 10)),
                    ResponsiveRowColumnItem(
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.78,
                        height: MediaQuery.of(context).size.height * 0.63,
                        child: ListView.builder(
                          itemCount: categoryModel.length,
                          itemBuilder: (BuildContext context, int index) {
                            final category = categoryModel[index];
                            return _buildCategoryRow(
                                categoryModel, context, category, ref);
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

  // Table header
  List<ResponsiveRowColumnItem> _buildCategoryTableHeader(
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
                  width: ResponsiveBreakpoints.of(context).isDesktop ? 60 : 20,
                ),
                const Text(
                  'Category Name',
                  style: TextStyle(
                      color: KConstantColors.blackColor,
                      fontWeight: FontWeight.bold),
                  textAlign: TextAlign.start,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.2,
                ),
                SizedBox(
                    width:
                        ResponsiveBreakpoints.of(context).isDesktop ? 80 : null
                    // : MediaQuery.of(context).size.width * 0.20,
                    ),
                const SizedBox(
                  width: 120,
                  child: Text(
                    'Status',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.start,
                  ),
                ),
                SizedBox(
                  width: ResponsiveBreakpoints.of(context).isDesktop
                      ? 150
                      : MediaQuery.of(context).size.width * 0.1,
                ),
              ],
            ),
          ),
        ),
      ),
    ];
  }

  // Single category row
  Widget _buildCategoryRow(List<CategoryModel> categories, BuildContext context,
      CategoryModel category, WidgetRef ref) {
    TextEditingController _updateCategoryController =
        TextEditingController(text: category.categoryName);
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
            const SizedBox(
              width: 30,
            ),
            SizedBox(
              width: ResponsiveBreakpoints.of(context).isDesktop
                  ? 150
                  : MediaQuery.of(context).size.width * 0.20,
              child: Text(category.categoryName ?? "N/A",
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center),
            ),
            SizedBox(
              width: ResponsiveBreakpoints.of(context).isDesktop
                  ? MediaQuery.of(context).size.width * 0.2
                  : MediaQuery.of(context).size.width * 0.15,
            ),
            SizedBox(
              width: ResponsiveBreakpoints.of(context).isDesktop ? 130 : 80,
              child: InkWell(
                onTap: () async {
                  category.status = category.status == true ? false : true;

                  await ref
                      .read(categoryStateProvider.notifier)
                      .toggleCategoryStatus(
                          category.sId!, category.status!, context, ref);
                },
                child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    decoration: BoxDecoration(
                        border: Border.all(
                          width: 1.5,
                          color: category.status == true
                              ? KConstantColors.greenColor
                              : KConstantColors.darkRedColor,
                        ),
                        borderRadius: BorderRadius.circular(8)),
                    child: Text(
                      category.status == true ? "Active" : "Inactive",
                      style: KCustomTextStyle.kSemiBold(
                          context, FontSize.kReguler),
                    )),
              ),
            ),
            SizedBox(
              width: ResponsiveBreakpoints.of(context).isDesktop
                  ? MediaQuery.of(context).size.width * 0.25
                  : MediaQuery.of(context).size.width * 0.10,
            ),
            InkWell(
              onTap: () {
                _showUpdateCategoryDialog(categories, context, category,
                    _updateCategoryController, ref);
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
              width: 30,
            ),
          ],
        ),
      ),
    );
  }

  // Method to show the Add Category Dialog
  void _showAddCategoryDialog(
    List<CategoryModel> categories,
    BuildContext context,
    TextEditingController categoryController,
    WidgetRef ref,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: EdgeInsets.zero,
          alignment: Alignment.centerRight,
          content: SizedBox(
            width: 400,
            child: Column(
              children: [
                const SizedBox(height: 130),
                Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        // gradient: const RadialGradient(colors: [
                        //   KConstantColors.primaryColor,
                        //   KConstantColors.whiteColor,
                        // ]),
                        borderRadius: BorderRadius.circular(100)),
                    child: Image.asset(
                      CustomAsset.staticCategoryIcon,
                      // color: KConstantColors.secondoryColor,
                      width: 80,
                      height: 80,
                    )),
                const SizedBox(height: 20),
                Text(
                  "Add Category",
                  style: KCustomTextStyle.kBold(
                    context,
                    FontSize.kXXLarge,
                    KConstantColors.blackColor,
                  ),
                ),
                const SizedBox(height: 50),
                TextFormField(
                  controller: categoryController,
                  style: KCustomTextStyle.kMedium(context, FontSize.kXLarge),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.category),
                    hintText: "Enter Category Name",
                  ),
                ),
                const SizedBox(height: 50),
                ElevatedButton(
                  onPressed: () {
                    final categoryName = categoryController.text.trim();
                    if (categoryName.isNotEmpty) {
                      if (categories.any((category) =>
                          category.categoryName?.toLowerCase() ==
                          categoryName.toLowerCase())) {
                        Fluttertoast.showToast(
                            msg: "$categoryName is already present!",
                            timeInSecForIosWeb: 3);
                      } else {
                        ref
                            .read(categoryStateProvider.notifier)
                            .addCategory(categoryName, context);
                      }
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text("Please enter category name")));
                    }
                  },
                  child: const Text("Submit"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showUpdateCategoryDialog(
    List<CategoryModel> categories,
    BuildContext context,
    CategoryModel category,
    updateCategoryController,
    WidgetRef ref,
  ) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            insetPadding: EdgeInsets.zero,
            alignment: ResponsiveBreakpoints.of(context).isDesktop
                ? Alignment.centerRight
                : Alignment.center,
            content: SizedBox(
              width: ResponsiveBreakpoints.of(context).isDesktop ? 400 : 300,
              child: Column(
                mainAxisSize: ResponsiveBreakpoints.of(context).isDesktop
                    ? MainAxisSize.max
                    : MainAxisSize.min,
                children: [
                  SizedBox(
                    height:
                        ResponsiveBreakpoints.of(context).isDesktop ? 100 : 30,
                  ),
                  Container(
                      padding: const EdgeInsets.all(10),
                      // decoration: BoxDecoration(
                      //     gradient: const RadialGradient(colors: [
                      //       KConstantColors.whiteColor,
                      //       KConstantColors.primaryColor,
                      //     ]),
                      //     borderRadius: BorderRadius.circular(100)),
                      child: Image.asset(
                        CustomAsset.staticCategoryIcon,
                        // color: KConstantColors.secondoryColor,
                        width: 80,
                        height: 80,
                      )),
                  const SizedBox(
                    height: 30,
                  ),
                  Text(
                    "Update Category",
                    style: KCustomTextStyle.kBold(
                      context,
                      ResponsiveBreakpoints.of(context).isDesktop
                          ? FontSize.kXXLarge
                          : FontSize.header,
                      KConstantColors.blackColor,
                    ),
                  ),
                  const SizedBox(
                    height: 50,
                  ),
                  TextFormField(
                    controller: updateCategoryController,
                    style: KCustomTextStyle.kMedium(context, FontSize.kXLarge),
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.category),
                      hintText: "Enter New Category Name",
                    ),
                  ),
                  const SizedBox(
                    height: 50,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      final categoryName = updateCategoryController.text.trim();
                      if (updateCategoryController.text.isNotEmpty) {
                        ref.read(categoryStateProvider.notifier).updateCategory(
                              category.sId!,
                              updateCategoryController.text,
                              context,
                            );
                        Navigator.of(context).pop();
                      } else if (categoryName.isNotEmpty) {
                        if (categories.any((cat) =>
                            cat.categoryName?.toLowerCase() ==
                            categoryName.toLowerCase())) {
                          Fluttertoast.showToast(
                              msg: "$categoryName is already present!");
                        }
                      } else {
                        Fluttertoast.showToast(
                            msg: "Enter Category Name", timeInSecForIosWeb: 3);
                      }
                    },
                    child: const Text('Update'),
                  )
                ],
              ),
            ),
          );
        });
  }
}
