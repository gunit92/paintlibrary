import 'dart:async';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/add_painting_model.dart';
import 'package:paint_lib/core/data/models/category_model.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/provider/category_provider.dart';
import 'package:paint_lib/provider/franchise_provider.dart';
import 'package:paint_lib/provider/painting_provider.dart';
import 'package:paint_lib/provider/product_provider.dart';
import 'package:paint_lib/provider/stateNotifierImages.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

class ActivityAdminAddProduct extends HookConsumerWidget {
  const ActivityAdminAddProduct({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(categoryStateProvider.notifier).fetchActiveCategory(context);
        ref.read(franchiseStateProvider.notifier).fetchActiveFranchise(context);
      });
      return null;
    }, []);
    final totalQuantity = useState(1);
    final rows = useState<List<Widget>>([]);
    final isSubmitting = useState(false);
    final lastSubmissionTime = useState<DateTime?>(null); // Track last submission

    return Scaffold(
      endDrawer: ResponsiveBreakpoints.of(context).isDesktop
          ? null
          : adminNavDrawer(index: 6),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: CustomAppBar(6),
      ),
      body: _buildBody(context, totalQuantity, rows, ref, isSubmitting, lastSubmissionTime),
    );
  }

  Widget _buildBody(
      BuildContext context,
      ValueNotifier<int> totalQuantity,
      ValueNotifier<List<Widget>> rows,
      WidgetRef ref,
      ValueNotifier<bool> isSubmitting,
      ValueNotifier<DateTime?> lastSubmissionTime, // Added debounce tracking
      ) {
    final productState = ref.watch(productStateProvider);
    final productNotifier = ref.read(productStateProvider.notifier);
    final paintingNotifier = ref.read(paintingStateProvider.notifier);
    final franchiseState = ref.watch(franchiseStateProvider);
    final categoryState = ref.watch(categoryStateProvider);
    final categories = categoryState.category ?? [];
    final franchises = franchiseState.franchises;
    final selectedCategory = useState<String?>(null);
    final selectedFranchiseOwner = useState<String?>(null);
    final selectedCountry = useState<String?>(null);
    final selectedDamageStatus = useState<String?>(null);
    final selectedPaintingStatus = useState<int?>(null);
    List<String> statusList = ['Not in Use', 'Active', 'Lost'];

    final paintingNameController = useTextEditingController();
    final paintingSizeController = useTextEditingController();
    final paintingTypeController = useTextEditingController();
    final canvasTypeController = useTextEditingController();
    final frameTypeController = useTextEditingController();
    final originalCostController = useTextEditingController();
    final discountedCostController = useTextEditingController();
    final totalCostController = useTextEditingController();
    final supplierController = useTextEditingController();
    final procurementDateController = useTextEditingController();
    final artistNameController = useTextEditingController();
    final sourcePaintController = useTextEditingController();
    final remarkController = useTextEditingController();
    final paintingSetController = useTextEditingController();
    final paintingCodeController = useTextEditingController();

    DateTime selectedDate = DateTime.now();

    final selectedImages = useState<List<MultipartFile>>([]);
    final submitSuccess = useState<String?>(null);

    ValueNotifier<List<MultipartFile>> images =
    useState<List<MultipartFile>>([]);
    ValueNotifier<Uint8List?> barcodeCachedImage = useState<Uint8List?>(null);
    ValueNotifier<List<PaintingModel>> _paintings =
    useState<List<PaintingModel>>([]);

    final imagesPickProvider = ref.watch(imagePickerProvider);
    List<ImageData> imagesProvider = imagesPickProvider['regular'] ?? [];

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

    void pickImages() async {
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.image,
        withReadStream: true,
      );

      if (result != null) {
        List<PlatformFile> item = result.files;
        for (int i = 0; i < item.length; i++) {
          final cachedImageData = await _loadImageBytes(item[i].readStream!);

          ref
              .read(imagePickerProvider.notifier)
              .addRegularImage(item[i], cachedImageData);

          final fileReadStream = item[i].readStream;
          if (fileReadStream == null) {
            throw Exception('Cannot read file from null stream');
          }
          final stream = http.ByteStream(fileReadStream);
          MultipartFile multipartFile = MultipartFile(
            stream,
            item[i].size,
            filename: item[i].name,
            contentType: DioMediaType.parse('image/${item[i].extension}'),
          );
          selectedImages.value.add(multipartFile);
        }
        images.value = selectedImages.value;
      }
    }

    void showErrorSnackBar(String message) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: KConstantColors.darkRedColor,
          content: Text(message),
        ),
      );
    }

    void _selectDate(BuildContext context) async {
      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(2000),
        lastDate: DateTime(2101),
      );
      if (picked != null && picked != selectedDate) {
        selectedDate = picked;
        procurementDateController.text =
            DateFormat('yyyy-MM-dd').format(selectedDate);
      }
    }

    void onSubmit() async {
      final now = DateTime.now();

      // ✅ Prevent rapid double clicks
      if (isSubmitting.value ||
          (lastSubmissionTime.value != null &&
              now.difference(lastSubmissionTime.value!).inMilliseconds < 1000)) {
        return;
      }

      isSubmitting.value = true;
      lastSubmissionTime.value = now;

      try {
        // ✅ Validate inputs
        if (paintingNameController.text.isEmpty) {
          showErrorSnackBar("Please enter painting name");
          return;
        } else if (selectedCategory.value == null) {
          showErrorSnackBar("Please select category");
          return;
        } else if (paintingSizeController.text.isEmpty) {
          showErrorSnackBar("Please enter painting size");
          return;
        } else if (paintingTypeController.text.isEmpty) {
          showErrorSnackBar("Please enter painting type");
          return;
        } else if (canvasTypeController.text.isEmpty) {
          showErrorSnackBar("Please enter canvas type");
          return;
        } else if (frameTypeController.text.isEmpty) {
          showErrorSnackBar("Please enter frame type");
          return;
        } else if (originalCostController.text.isEmpty) {
          showErrorSnackBar("Please enter original cost");
          return;
        } else if (discountedCostController.text.isEmpty) {
          showErrorSnackBar("Please enter discounted price");
          return;
        } else if (totalCostController.text.isEmpty) {
          showErrorSnackBar("Please enter total cost");
          return;
        } else if (supplierController.text.isEmpty) {
          showErrorSnackBar("Please enter supplier name");
          return;
        } else if (procurementDateController.text.isEmpty) {
          showErrorSnackBar("Please select procurement date");
          return;
        } else if (artistNameController.text.isEmpty) {
          showErrorSnackBar("Please enter artist name");
          return;
        } else if (imagesProvider.isEmpty) {
          showErrorSnackBar("Please select images");
          return;
        }

        // ✅ Prepare product data
        DateTime purchaseDate =
            DateTime.tryParse(procurementDateController.text) ?? DateTime.now();

        final product = ProductsModel(
          title: paintingNameController.text,
          category: selectedCategory.value.toString(),
          paintingType: paintingTypeController.text,
          canvaType: canvasTypeController.text,
          size: paintingSizeController.text,
          frameType: frameTypeController.text,
          supplier: supplierController.text,
          originalPrice: double.tryParse(originalCostController.text) ?? 0,
          discount: double.tryParse(discountedCostController.text) ?? 0,
          totalPrice: double.tryParse(totalCostController.text) ?? 0,
          description: remarkController.text,
          purchaseDate: purchaseDate,
          sourceCountry: selectedCountry.value.toString(),
          sourceCode: sourcePaintController.text,
          artist: artistNameController.text,
          remark: remarkController.text,
          paintingSet: paintingSetController.text,
          quantity: 1,
          status: false,
          isDeleted: false,
        );

        FormData data = FormData.fromMap(product.toJson());
        data.fields.remove('images');
        for (var image in imagesProvider) {
          final multipartFile = MultipartFile(
            Stream.fromIterable([image.imageData!]),
            image.file.size,
            filename: image.file.name,
            contentType: DioMediaType('image', image.file.extension ?? 'jpg'),
          );
          data.files.add(MapEntry('images', multipartFile));
        }

        // ✅ Submit to backend
        await productNotifier.addProducts(data, context);

        // ✅ Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Product added successfully!"),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );

        // ✅ Navigate to product list (check that route name exists)
        // context.goNamed('admin-product-list');

        // ✅ Clear form
        paintingNameController.clear();
        selectedCategory.value = null;
        paintingSizeController.clear();
        paintingTypeController.clear();
        canvasTypeController.clear();
        frameTypeController.clear();
        originalCostController.clear();
        discountedCostController.clear();
        totalCostController.clear();
        supplierController.clear();
        procurementDateController.clear();
        artistNameController.clear();
        sourcePaintController.clear();
        remarkController.clear();
        paintingSetController.clear();
        ref.read(imagePickerProvider.notifier).clearRegularImages();
      } catch (e) {
        submitSuccess.value = null;
        showErrorSnackBar("Error during product submission: $e");
        print("Error during product submission: $e");
      } finally {
        isSubmitting.value = false;
      }
    }


    final List<Widget> formWidgets = [
      TextFormField(
        controller: paintingNameController,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white54.withAlpha(100),
          labelText: "Enter Painting Name",
        ),
      ),
      DropdownButtonFormField<String>(
        isExpanded: true,
        hint: const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Select Category',
            style: TextStyle(
              color: Colors.black87,
              fontSize: 14,
            ),
          ),
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white54.withAlpha(100),
          border: const OutlineInputBorder(),
        ),
        items: categories.map((CategoryModel category) {
          return DropdownMenuItem<String>(
            value: category.sId,
            child: Text(category.categoryName ?? ''),
          );
        }).toList(),
        onChanged: (String? value) {
          selectedCategory.value = value;
        },
      ),
      TextFormField(
        controller: paintingSizeController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            labelText: "Enter Painting Size"),
      ),
      TextFormField(
        controller: paintingTypeController,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white54.withAlpha(100),
          labelText: "Enter Painting Type",
        ),
      ),
      TextFormField(
        controller: canvasTypeController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            labelText: "Enter Canvas Type"),
      ),
      TextFormField(
        controller: frameTypeController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            labelText: "Enter Frame Type"),
      ),
      TextFormField(
        keyboardType: TextInputType.number,
        controller: originalCostController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            labelText: "Enter Original Cost Of Painting"),
      ),
      TextFormField(
        keyboardType: TextInputType.number,
        controller: discountedCostController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            labelText: "Enter Discounted (Purchase) Price"),
      ),
      TextFormField(
        keyboardType: TextInputType.number,
        controller: totalCostController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            labelText: "Enter Total Cost(Incl FR)"),
      ),
      TextFormField(
        controller: supplierController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            labelText: "Enter Supplier Name"),
      ),
      TextFormField(
        readOnly: true,
        onTap: () => _selectDate(context),
        controller: procurementDateController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            labelText: "Select Procurement Date"),
      ),
      TextFormField(
        controller: artistNameController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            labelText: "Enter Artist Name"),
      ),
      DropdownButtonFormField<String>(
        isExpanded: true,
        hint: const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Select Source Country',
            style: TextStyle(
              color: Colors.black87,
              fontSize: 14,
            ),
          ),
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white54.withAlpha(100),
          border: const OutlineInputBorder(),
        ),
        items: ['India', 'Japan', 'USA', 'China', 'Sri Lanka']
            .map((String country) {
          return DropdownMenuItem<String>(
            value: country,
            child: Text(country),
          );
        }).toList(),
        onChanged: (String? value) {
          selectedCountry.value = value;
        },
      ),
      TextFormField(
        controller: sourcePaintController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            labelText: "Enter Source Painting Code"),
      ),
      TextFormField(
        controller: remarkController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            labelText: "Enter Remark"),
      ),
    ];

    return ResponsiveBreakpoints.of(context).isDesktop
        ? ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        ResponsiveRowColumnItem(
          child: adminNavDrawer(index: 6),
        ),
        ResponsiveRowColumnItem(
          child: ResponsiveRowColumn(
            layout: ResponsiveRowColumnType.COLUMN,
            columnMainAxisSize: MainAxisSize.max,
            children: [
              ResponsiveRowColumnItem(
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.9,
                  width: MediaQuery.of(context).size.width * 0.8,
                  child: Card(
                    color: Colors.white,
                    elevation: 10,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const SizedBox(height: 16),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12.0),
                            child: Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Add Product",
                                  style: TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.maxFinite,
                            height:
                            MediaQuery.of(context).size.height * 0.34,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  left: 12, right: 12),
                              child: GridView.builder(
                                itemCount: formWidgets.length,
                                gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 16,
                                  childAspectRatio: 12,
                                ),
                                itemBuilder:
                                    (BuildContext context, int index) {
                                  return formWidgets[index];
                                },
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              InkWell(
                                onTap: pickImages,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16),
                                  child: Container(
                                    width: 200,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Colors.yellow.shade100,
                                          Colors.yellow.shade200,
                                        ],
                                      ),
                                      borderRadius:
                                      BorderRadius.circular(8),
                                      border: Border.all(
                                          color:
                                          KConstantColors.blackColor),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                      children: [
                                        SizedBox(width: 5),
                                        Text(
                                          "Upload Painting Image",
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        Icon(Icons.upload),
                                        SizedBox(width: 5),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              imagesProvider.isNotEmpty
                                  ? Container(
                                width: MediaQuery.of(context)
                                    .size
                                    .width *
                                    0.6,
                                height: 80,
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  scrollDirection: Axis.horizontal,
                                  itemCount: imagesProvider.length,
                                  itemBuilder: (context, index) {
                                    final file =
                                    imagesProvider[index];
                                    return Stack(
                                      children: [
                                        file.imageData != null
                                            ? Padding(
                                          padding:
                                          const EdgeInsets
                                              .symmetric(
                                              horizontal:
                                              4.0),
                                          child: Image.memory(
                                            file.imageData!,
                                            width: 80,
                                            height: 80,
                                            fit: BoxFit.cover,
                                          ),
                                        )
                                            : Center(
                                            child:
                                            CircularProgressIndicator()),
                                        Positioned(
                                          top: 0,
                                          right: 0,
                                          child: IconButton(
                                            icon: Icon(Icons.cancel,
                                                color: Colors.red),
                                            onPressed: () {
                                              ref
                                                  .read(
                                                  imagePickerProvider
                                                      .notifier)
                                                  .removeRegularImage(
                                                  index);
                                            },
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              )
                                  : Container(),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: isSubmitting.value ? null : onSubmit,
                            child: isSubmitting.value
                                ? CircularProgressIndicator()
                                : const Text("Submit"),
                          ),
                          Visibility(
                            visible: productState.productId != null,
                            child: const Divider(),
                          ),
                          Visibility(
                            visible: productState.productId != null,
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.end,
                                  children: [
                                    Text(
                                      "Total Quantity: ${totalQuantity.value}",
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Visibility(
                            visible: productState.productId != null,
                            child: Column(
                              children: rows.value,
                            ),
                          ),
                          Visibility(
                            visible: productState.productId != null,
                            child: Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceEvenly,
                              children: [
                                SizedBox(
                                  width: 150,
                                  height: 40,
                                  child: TextFormField(
                                    controller: paintingCodeController,
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor:
                                      Colors.white54.withAlpha(100),
                                      labelText: 'Enter Painting Code',
                                      labelStyle: TextStyle(
                                        color: Colors.black87,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 140,
                                  height: 40,
                                  child: TextFormField(
                                    controller: paintingSetController,
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor:
                                      Colors.white54.withAlpha(100),
                                      labelText: 'Enter Painting Set',
                                      labelStyle: TextStyle(
                                        color: Colors.black87,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                                if (franchises != null)
                                  SizedBox(
                                    width: 150,
                                    height: 40,
                                    child: DropdownButtonFormField<String>(
                                      isExpanded: true,
                                      hint: const Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          'Franchise Owner',
                                          style: TextStyle(
                                            color: Colors.black87,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                      decoration: InputDecoration(
                                        filled: true,
                                        fillColor:
                                        Colors.white54.withAlpha(100),
                                        border:
                                        const OutlineInputBorder(),
                                      ),
                                      items: franchises.map(
                                              (FranchiseModel franchise) {
                                            return DropdownMenuItem<String>(
                                              value: franchise.sId,
                                              child: Text(franchise.location !=
                                                  null
                                                  ? '${franchise.firstName} ${franchise.lastName} \n${franchise.location!.area} (${franchise.location!.pinCode})'
                                                  : '${franchise.firstName} ${franchise.lastName}'),
                                            );
                                          }).toList(),
                                      onChanged: (String? value) {
                                        selectedFranchiseOwner.value =
                                            value;
                                      },
                                    ),
                                  ),
                                SizedBox(
                                  width: 150,
                                  height: 40,
                                  child: DropdownButtonFormField<String>(
                                    isExpanded: true,
                                    hint: const Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        'Damage Status',
                                        style: TextStyle(
                                          color: Colors.black87,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor:
                                      Colors.white54.withAlpha(100),
                                      border: const OutlineInputBorder(),
                                    ),
                                    items: ['Nil', 'L1', 'L2', 'L3']
                                        .map((String category) {
                                      return DropdownMenuItem<String>(
                                        value: category,
                                        child: Text(category),
                                      );
                                    }).toList(),
                                    onChanged: (String? value) {
                                      selectedDamageStatus.value = value;
                                    },
                                  ),
                                ),
                                SizedBox(
                                  width: 150,
                                  height: 40,
                                  child: DropdownButtonFormField<String>(
                                    isExpanded: true,
                                    hint: const Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        'Painting Status',
                                        style: TextStyle(
                                          color: Colors.black87,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor:
                                      Colors.white54.withAlpha(100),
                                      border: const OutlineInputBorder(),
                                    ),
                                    items: statusList
                                        .map((String category) {
                                      return DropdownMenuItem<String>(
                                        value: category,
                                        child: Text(category),
                                      );
                                    }).toList(),
                                    onChanged: (String? value) {
                                      selectedPaintingStatus.value =
                                          statusList.indexOf(value!);
                                    },
                                  ),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.yellow.shade700,
                                      width: 2.5,
                                    ),
                                    borderRadius:
                                    BorderRadius.circular(8),
                                  ),
                                  width: MediaQuery.of(context).size.width *
                                      0.08,
                                  child: TextButton(
                                    onPressed: () async {
                                      if (paintingCodeController
                                          .text.isEmpty) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                              content: Text(
                                                  "Painting Code cannot be empty")),
                                        );
                                        return;
                                      }
                                      if (paintingSetController
                                          .text.isEmpty) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                              content: Text(
                                                  "Painting Set cannot be empty")),
                                        );
                                        return;
                                      }
                                      if (selectedFranchiseOwner.value ==
                                          null) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                              content: Text(
                                                  "Franchise Owner must be selected")),
                                        );
                                        return;
                                      }
                                      if (selectedDamageStatus.value ==
                                          null) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                              content: Text(
                                                  "Damage Status must be selected")),
                                        );
                                        return;
                                      }
                                      if (selectedPaintingStatus.value ==
                                          null) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                              content: Text(
                                                  "Painting Status must be selected")),
                                        );
                                        return;
                                      }
                                      if (productState.productId ==
                                          null) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                              content: Text(
                                                  "Product ID cannot be empty")),
                                        );
                                        return;
                                      }
                                      FormData data = FormData.fromMap({
                                        'paintingId':
                                        paintingCodeController.text,
                                        'productId':
                                        productState.productId,
                                        'damageStatus':
                                        selectedDamageStatus.value,
                                        'franchiseOwner':
                                        selectedFranchiseOwner.value,
                                        'paintingSet':
                                        paintingSetController.text,
                                        'status':
                                        selectedPaintingStatus.value,
                                      });

                                      data.fields.remove('barcodeImage');

                                      PaintingModel? _item =
                                      await paintingNotifier
                                          .addPaintings(
                                          data, context);

                                      if (_item != null) {
                                        _paintings.value.add(_item);
                                        paintingCodeController.clear();
                                        selectedFranchiseOwner.value =
                                        null;
                                        paintingSetController.clear();
                                        barcodeCachedImage.value = null;
                                      }
                                    },
                                    child: const Text(
                                      "Add",
                                      style: TextStyle(
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 15),
                          if (_paintings.value.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0),
                              child: Table(
                                children: [
                                  TableRow(
                                    decoration: BoxDecoration(
                                        color: KConstantColors
                                            .primaryColor
                                            .withOpacity(0.4)),
                                    children: [
                                      Container(
                                        width: 165,
                                        height: 30,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                color: KConstantColors
                                                    .blackColor)),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 18),
                                        child: Text(
                                          "Painting code",
                                          style: TextStyle(
                                              fontWeight:
                                              FontWeight.bold),
                                        ),
                                      ),
                                      Container(
                                        width: 165,
                                        height: 30,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                color: KConstantColors
                                                    .blackColor)),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 18),
                                        child: Text(
                                          " Set code",
                                          style: TextStyle(
                                              fontWeight:
                                              FontWeight.bold),
                                        ),
                                      ),
                                      Container(
                                        width: 165,
                                        height: 30,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                color: KConstantColors
                                                    .blackColor)),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 18),
                                        child: Text(
                                          "Franchise name",
                                          style: TextStyle(
                                              fontWeight:
                                              FontWeight.bold),
                                        ),
                                      ),
                                      Container(
                                        width: 165,
                                        height: 30,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                color: KConstantColors
                                                    .blackColor)),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 18),
                                        child: Text(
                                          "Damage status",
                                          style: TextStyle(
                                              fontWeight:
                                              FontWeight.bold),
                                        ),
                                      ),
                                      Container(
                                        width: 165,
                                        height: 30,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                color: KConstantColors
                                                    .blackColor)),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 18),
                                        child: Text(
                                          "Painting status",
                                          style: TextStyle(
                                              fontWeight:
                                              FontWeight.bold),
                                        ),
                                      ),
                                      Container(
                                        width: 165,
                                        height: 30,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                color: KConstantColors
                                                    .blackColor)),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 18),
                                        child: Text(
                                          "Image",
                                          style: TextStyle(
                                              fontWeight:
                                              FontWeight.bold),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8.0),
                            child: Table(
                              border: TableBorder.all(),
                              children: List.generate(
                                  _paintings.value.length, (index) {
                                PaintingModel _item =
                                _paintings.value[index];
                                return TableRow(
                                  children: [
                                    SizedBox(
                                      width: 165,
                                      height: 40,
                                      child: Padding(
                                        padding:
                                        const EdgeInsets.symmetric(
                                            horizontal: 18.0),
                                        child: Center(
                                          child: Text(
                                            _item.paintingId.toString(),
                                            style: const TextStyle(
                                                color: KConstantColors
                                                    .blackColor),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 165,
                                      height: 40,
                                      child: Padding(
                                        padding:
                                        const EdgeInsets.symmetric(
                                            horizontal: 18.0),
                                        child: Center(
                                          child: Text(
                                            _item.paintingSet.toString(),
                                            style: const TextStyle(
                                                color: KConstantColors
                                                    .blackColor),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 165,
                                      height: 40,
                                      child: Padding(
                                        padding:
                                        const EdgeInsets.symmetric(
                                            horizontal: 18.0),
                                        child: Center(
                                          child: Text(
                                            "${_item.franchiseOwner?.firstName} ${_item.franchiseOwner?.lastName} ",
                                            style: const TextStyle(
                                                color: KConstantColors
                                                    .blackColor),
                                          ),
                                        ),
                                      ),
                                    ),

                                    SizedBox(
                                      width: 165,
                                      height: 40,
                                      child: Padding(
                                        padding:
                                        const EdgeInsets.symmetric(
                                            horizontal: 18.0),
                                        child: Center(
                                          child: Text(
                                            _item.damageStatus
                                                .toString(),
                                            style: const TextStyle(
                                                color: KConstantColors
                                                    .blackColor),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 165,
                                      height: 40,
                                      child: Padding(
                                        padding:
                                        const EdgeInsets.symmetric(
                                            horizontal: 18.0),
                                        child: Center(
                                          child: Text(
                                            statusList[int.parse(
                                                _item.status.toString())],
                                            style: const TextStyle(
                                                color: KConstantColors
                                                    .blackColor),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 165,
                                      height: 40,
                                      child: Padding(
                                        padding:
                                        const EdgeInsets.symmetric(
                                            horizontal: 18.0),
                                        child: Image.network(
                                          ApiConfig.qrCodeUrl +
                                              _item.qrCode.toString(),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              }),
                            ),
                          ),
                          const SizedBox(height: 14),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    )
        : Center(child: Text("Add Product Functionality is on Web"));
  }
}