import 'dart:async';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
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
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:flutter/foundation.dart';

class ActivityUpdateProducts extends HookConsumerWidget {
  final ProductsModel product;

  const ActivityUpdateProducts({Key? key, required this.product})
      : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(categoryStateProvider.notifier).fetchCategory(context);
        ref.read(franchiseStateProvider.notifier).fetchFranchise(context);
        ref.read(paintingStateProvider.notifier).fetchPaintings(context, product.id.toString());
      });
      return null;
    }, []);
    final totalQuantity = useState(1);
    final rows = useState<List<Widget>>([]);
    return Scaffold(
      endDrawer: ResponsiveBreakpoints.of(context).isDesktop
          ? null
          : adminNavDrawer(index: 7),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: CustomAppBar(7),
      ),
      body: ResponsiveBreakpoints.of(context).isDesktop ? _buildBody(context, totalQuantity, rows, ref) : Center(child: Text("Update product is on Web"),),
    );
  }

  Widget _buildBody(
      BuildContext context,
      ValueNotifier<int> totalQuantity,
      ValueNotifier<List<Widget>> rows,
      WidgetRef ref,
      ) {

    final refreshProvider = StateProvider<bool>((ref) => false);
    final paintingNotifier = ref.read(paintingStateProvider.notifier);

    final franchiseState = ref.watch(franchiseStateProvider);
    final categoryState = ref.watch(categoryStateProvider);
    final categories = categoryState.category ?? [];
    final franchises = franchiseState.franchises;
    final selectedCategory = useState<String?>(product.category['_id']);
    final selectedFranchiseOwner = useState<String?>(null);
    final selectedCountry = useState<String?>(product.sourceCountry);
    final selectedDamageStatus = useState<String?>(null);
    final selectedPaintingStatus = useState<int?>(null);
    List<String> statusList=[
      'Not in Use','Active','Lost'
    ];

    final paintingNameController = useTextEditingController(text: product.title);
    final paintingTypeController = useTextEditingController(text: product.paintingType);
    final canvasTypeController = useTextEditingController(text: product.canvaType);
    final paintingSizeController = useTextEditingController(text: product.size);
    final frameTypeController = useTextEditingController(text: product.frameType);
    final supplierController = useTextEditingController(text: product.supplier);
    final originalCostController = useTextEditingController(text: product.originalPrice.toString());
    final discountedCostController = useTextEditingController(text: product.discount.toString());
    final totalCostController = useTextEditingController(text: product.totalPrice.toString());
    final procurementDateController = useTextEditingController(text: product.purchaseDate.toString().substring(0,10));
    final sourceCodeController = useTextEditingController(text: product.sourceCode);
    final artistNameController = useTextEditingController(text: product.artist);
    final remarkController = useTextEditingController(text: product.remark);
    final paintingSetController = useTextEditingController(text:product.paintingSet);
    final setController = useTextEditingController();
    final paintingCodeController = useTextEditingController();

    DateTime selectedDate = DateTime.now();

    final selectedImages = useState<List<MultipartFile>>([]);

    ValueNotifier<List<MultipartFile>> images =
    useState<List<MultipartFile>>([]);
    ValueNotifier<Uint8List?> barcodeCachedImage = useState<Uint8List?>(null);
    ValueNotifier<List<PaintingModel>> _paintings =
    useState<List<PaintingModel>>([]);

    final imagesPickProvider = ref.watch(imagePickerProvider);
    List<ImageData> imagesProvider = imagesPickProvider['regular'];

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
        // allowedExtensions: ['jpg', 'png', 'jpeg'],
      );

      if (result != null) {
        // List<MultipartFile> files = result.files
        //     .map((file) => MultipartFile.fromBytes(
        //           file.bytes as List<int>,
        //           filename: file.name,
        //         ))
        //     .toList();
        List<PlatformFile> item = result.files;
        for (int i = 0; i < item.length; i++) {
          final cachedImageData = await _loadImageBytes(item[i].readStream!);

          // Add each selected image to the list
          ref.read(imagePickerProvider.notifier).addRegularImage(item[i], cachedImageData);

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
        print(images.value.length);
        print(imagesProvider.length);
      }
    }

    void _selectDate(BuildContext context) async {
      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(2000), // You can set this to any date
        lastDate: DateTime(2101),
      );
      if (picked != null && picked != selectedDate) {
        selectedDate = picked; // Update the selected date
        // You can also update a useTextEditingController or a state variable to show the selected date in the UI
        procurementDateController.text =
            DateFormat('yyyy-MM-dd').format(selectedDate);
      }
    }

    final List<Widget> formWidgets = [
      TextFormField(
        onEditingComplete: (){
          product.title = paintingNameController.text;
        },
        controller: paintingNameController,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white54.withAlpha(100),
          labelText: "Enter Painting Name",
        ),
      ),
      DropdownButtonFormField<String>(
        isExpanded: true,
        hint:  Align(
          alignment: Alignment.centerLeft,
          child: Text(
            product.category!=null?product.category['category_name']: 'Select Category',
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
          // print("${category.sId} --------<<<< CATEGORY S-ID");
          return DropdownMenuItem<String>(
            value: category.sId,
            child: Text(category.categoryName ?? ''),
          );
        }).toList(),
        onChanged: (String? value) {
          selectedCategory.value = value;
          print("${value} --------<<<< CATEGORY S-ID");
        },
      ),
      TextFormField(
        controller: paintingSizeController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            // prefixIcon: Icon(Icons.),
            labelText: "Enter Painting Size"),
      ),
      TextFormField(
        controller: paintingTypeController,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white54.withAlpha(100),
          // prefixIcon: Icon(Icons.),
          labelText: "Enter Painting Type",
        ),
      ),
      TextFormField(
        controller: canvasTypeController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            // prefixIcon: Icon(Icons.),
            labelText: "Enter Canvas Type"),
      ),
      TextFormField(
        controller: frameTypeController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            // prefixIcon: Icon(Icons.),
            labelText: "Enter Frame Type"),
      ),
      TextFormField(
        keyboardType: TextInputType.number,
        controller: originalCostController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            // prefixIcon: Icon(Icons.),
            labelText: "Enter Original Cost Of Painting"),
      ),
      TextFormField(
        keyboardType: TextInputType.number,
        controller: discountedCostController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            // prefixIcon: Icon(Icons.),
            labelText: "Enter Discounted (Purchase) Price"),
      ),
      TextFormField(
        keyboardType: TextInputType.number,
        controller: totalCostController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            // prefixIcon: Icon(Icons.),
            labelText: "Enter Total Cost(Incl FR)"),
      ),
      TextFormField(
        controller: supplierController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            // prefixIcon: Icon(Icons.),
            labelText: "Enter Supplier Name"),
      ),
      TextFormField(
        readOnly: true,
        onTap: () => _selectDate(context),
        controller: procurementDateController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            // prefixIcon: Icon(Icons.),
            labelText: "Enter Procurement Date"),
      ),
      TextFormField(
        controller: artistNameController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            // prefixIcon: Icon(Icons.),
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
          // labelText: 'Select Source Country',
          // labelText: 'Select Category',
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
          print("${value} --------------------------> Country");
        },
      ),
      TextFormField(
        controller: sourceCodeController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            // prefixIcon: Icon(Icons.),
            labelText: "Enter Source Painting Code"),
      ),
      TextFormField(
        controller: remarkController,
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white54.withAlpha(100),
            // prefixIcon: Icon(Icons.),
            labelText: "Enter Remark"),
      ),
    ];
    final paintingsAsysnc = ref.watch(paintingStateProvider);
    final productDataSource = ProductDetailsDataSource(paintings: paintingsAsysnc.paintings ?? [],buildContext: context, ref: ref, productId:product.id.toString());

    if (ResponsiveBreakpoints.of(context).isDesktop) {
      return ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        ResponsiveRowColumnItem(
          child: adminNavDrawer(index: 7),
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
                          const SizedBox(
                            height: 16,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12.0),
                            child: Column(
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Update Product",
                                  style: TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                // SizedBox(
                                //   // color: Colors.yellowAccent,
                                //   width: MediaQuery.of(context).size.width * 0.3,
                                //   height: 200,
                                //   child: Center(
                                //     child: ListView.builder(
                                //       scrollDirection: Axis.horizontal,
                                //       itemCount: product.images!.length,
                                //       itemBuilder: (context, index) {
                                //         return Padding(
                                //           padding: const EdgeInsets.all(8.0),
                                //           child: Container(
                                //               height: 800,
                                //               width: 300,
                                //               child: Image.network(
                                //                   ApiConfig.imageUrl+product.images![index])
                                //             // color: Colors.pinkAccent,
                                //           ),
                                //         );
                                //       },
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          SizedBox(
                            width: double.maxFinite,
                            height:
                            MediaQuery.of(context).size.height * 0.30,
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
                                  }),
                            ),
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  pickImages();
                                },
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
                                            ]),
                                        borderRadius:
                                        BorderRadius.circular(8),
                                        border: Border.all(
                                            color: KConstantColors
                                                .blackColor)
                                    ),
                                    child:  Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          "Upload Painting Image",
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        Icon(Icons.upload),
                                        SizedBox(
                                          width: 5,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                height: 80,
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  scrollDirection: Axis.horizontal,
                                  itemCount: product.images!.length,
                                  itemBuilder: (context, index) {
                                    return Stack(
                                      children: [
                                            Padding(
                                          padding:
                                          const EdgeInsets
                                              .symmetric(
                                              horizontal:
                                              4.0),
                                          child: Image.network(
                                            ApiConfig.imageUrl+product.images![index],
                                            width: 80,
                                            height: 80,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                            // Center(
                                            // child:
                                            // CircularProgressIndicator()),
                                        Positioned(
                                          top: 0,
                                          right: 0,
                                          child: IconButton(
                                            icon: Icon(Icons.cancel, color: Colors.red),
                                            onPressed: () {
                                              showDialog(
                                                context: context,
                                                builder: (BuildContext context) {
                                                  return AlertDialog(
                                                    title: Text('Confirm Deletion'),
                                                    content: Text('Are you sure you want to delete this product?'),
                                                    actions: [
                                                      TextButton(
                                                        child: Text('Cancel'),
                                                        onPressed: () {
                                                          Navigator.of(context).pop(); // Close the dialog
                                                        },
                                                      ),
                                                      TextButton(
                                                        child: Text('Delete'),
                                                        onPressed: () {
                                                          // Call the API to delete the product
                                                          ref.read(productStateProvider.notifier).deletePaintings(context,product,index);

                                                          product.images!.removeAt(index);

                                                          Navigator.of(context).pop(); // Close the dialog
                                                        },
                                                      ),
                                                    ],
                                                  );
                                                },
                                              );
                                            },
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                              imagesProvider.isNotEmpty
                                  ? Container(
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
                                              // Remove the image from the list
                                              ref.read(imagePickerProvider.notifier).removeRegularImage(index);
                                            },
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              )
                                  : Container()
                            ],
                          ),
                          SizedBox(height: 10,),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                ElevatedButton(
                                    onPressed: (){
                                      ProductsModel model = ProductsModel(
                                          title: paintingNameController.text,
                                          category: selectedCategory.value,
                                          paintingType: paintingTypeController.text,
                                          canvaType: canvasTypeController.text,
                                          size: paintingSizeController.text,
                                          frameType: frameTypeController.text,
                                          supplier: supplierController.text,
                                          originalPrice: double.tryParse(originalCostController.text),
                                          discount: double.tryParse(discountedCostController.text),
                                          totalPrice: double.tryParse(totalCostController.text),
                                          description: null,
                                          purchaseDate: selectedDate,
                                          sourceCountry: selectedCountry.value,
                                          sourceCode: sourceCodeController.text,
                                          artist: artistNameController.text,
                                          remark: remarkController.text,
                                          paintingSet: paintingSetController.text,
                                          quantity: product.quantity,
                                          isDeleted: false);

                                      ref.read(productStateProvider.notifier).updateProduct(
                                          product.id.toString(),
                                          model,
                                          context
                                      );
                                      FormData data=FormData();
                                      print("--------images count---------------");
                                      print(images.value.length);
                                      for (var image in imagesProvider) {
                                        // Ensure each image has its own unique MultipartFile
                                        final multipartFile = MultipartFile(
                                          Stream.fromIterable([image.imageData!]),  // Wrap bytes in a stream,
                                          image.file.size,
                                          filename: image.file.name,
                                          contentType: DioMediaType('image', image.file.extension ?? 'jpg'), // Specify the content type based on file extension
                                        );
                                        data.files.add(MapEntry('images', multipartFile));
                                      }
                                      // print("--------images count---------------");
                                      // print(data.files);
                                      // print(data.files.first.value.filename);
                                      // print(data.files.first.value.contentType);
                                      // print(data.files.length);
                                      // print(data);
                                      // print(data.files);
                                      ref.read(productStateProvider.notifier).updateProductImage(context,product.productId.toString(),data);

                                      ref.read(refreshProvider.notifier).state = !ref.read(refreshProvider.notifier).state;

                                      Fluttertoast.showToast(msg: "Updated Successfully");
                                    },
                                    child: const Text("Submit")
                                ),
                                SizedBox(width: 350,),
                                ElevatedButton(
                                    onPressed: (){
                                      showDialog(context: context, builder: (BuildContext context) {
                                        return AlertDialog(
                                          content: Column(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                            children: [
                                              SizedBox(
                                                width:
                                                150,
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
                                                width:140,
                                                height: 40,
                                                // child:
                                                //     Text(productState.productId ?? "")
                                                child: TextFormField(
                                                  controller: setController,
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
                                                  width:150,
                                                  height: 40,
                                                  child:
                                                  DropdownButtonFormField<String>(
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
                                                            child: Text(franchise
                                                                .location !=
                                                                null
                                                                ? '${franchise.firstName} ${franchise.lastName} \n${franchise.location!.area} (${franchise.location!.pinCode})'
                                                                : '${franchise.firstName} ${franchise.lastName}'),
                                                          );
                                                        }).toList(),
                                                    onChanged: (String? value) {
                                                      selectedFranchiseOwner.value =
                                                          value;
                                                      print(value);
                                                    },
                                                  ),
                                                ),
                                              SizedBox(
                                                width:
                                                150,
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
                                                    // labelText: 'Select Damage Status',
                                                    // alignLabelWithHint: true,
                                                    // labelText: 'Select Category',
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
                                                    print(value);
                                                    selectedDamageStatus.value = value;
                                                    // damageValue = value!;
                                                  },
                                                ),
                                              ),
                                              SizedBox(
                                                width:
                                                150,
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
                                                    // labelText: 'Select Painting Status',
                                                    // alignLabelWithHint: true,
                                                    // labelText: 'Select Category',
                                                    border: const OutlineInputBorder(),
                                                  ),
                                                  items: statusList.map((String category) {
                                                    return DropdownMenuItem<String>(
                                                      value: category,
                                                      child: Text(category),
                                                    );
                                                  }).toList(),
                                                  onChanged: (String? value) {
                                                    // paintingStatus = 1;
                                                    selectedPaintingStatus.value = statusList.indexOf(value!);
                                                  },
                                                ),
                                              ),
                                              // IconButton.filled(onPressed: (){
                                              //   pickBarcodeImages();
                                              // }, icon: const Icon(Icons.qr_code,size: 16,)),
                                              // if(barcodeCachedImage.value!=null)
                                              // Image.memory(barcodeCachedImage.value!,width: 50,height: 50,),
                                              Container(
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: Colors.yellow.shade700,
                                                    width: 2.5,
                                                  ),
                                                  borderRadius:
                                                  BorderRadius.circular(8),
                                                ),
                                                width:
                                                MediaQuery.of(context).size.width *
                                                    0.08,
                                                child: TextButton(
                                                  onPressed: () async {
                                                    // Check if all fields are filled
                                                    if (paintingCodeController.text.isEmpty) {
                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                        const SnackBar(content: Text("Painting Code cannot be empty")),
                                                      );
                                                      return;
                                                    }
                                                    if (setController.text.isEmpty) {
                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                        const SnackBar(content: Text("Painting Set cannot be empty")),
                                                      );
                                                      return;
                                                    }
                                                    if (selectedFranchiseOwner.value == null) {
                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                        const SnackBar(content: Text("Franchise Owner must be selected")),
                                                      );
                                                      return;
                                                    }
                                                    if (selectedDamageStatus.value == null) {
                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                        const SnackBar(content: Text("Damage Status must be selected")),
                                                      );
                                                      return;
                                                    }
                                                    if (selectedPaintingStatus.value == null) {
                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                        const SnackBar(content: Text("Painting Status must be selected")),
                                                      );
                                                      return;
                                                    }
                                                    if (product.id == null) {
                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                        const SnackBar(content: Text("Product ID cannot be empty")),
                                                      );
                                                      return;
                                                    }
                                                    // If all validations pass, proceed
                                                    FormData data = FormData.fromMap({
                                                      'paintingId': paintingCodeController.text,
                                                      'productId': product.id,
                                                      'damageStatus': selectedDamageStatus.value,
                                                      'franchiseOwner': selectedFranchiseOwner.value,
                                                      'paintingSet': setController.text,
                                                      'status': selectedPaintingStatus.value,
                                                    });

                                                    data.fields.remove('barcodeImage');
                                                    print("--------images count---------------");
                                                    print(images.value.length);

                                                    PaintingModel? _item = await paintingNotifier.addPaintings(data, context);

                                                    if (_item != null) {
                                                      _paintings.value.add(_item);
                                                      paintingCodeController.clear();
                                                      selectedFranchiseOwner.value = null;
                                                      setController.clear();
                                                      barcodeCachedImage.value = null;
                                                    }
                                                    ref.read(paintingStateProvider.notifier).fetchPaintings(context, product.id.toString());
                                                    Navigator.pop(context);
                                                  },
                                                  child: const Text(
                                                    "Add",
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        );
                                      },);
                                    },
                                    child: Text("Add Painting")
                                ),
                                SizedBox(width: 20,)
                              ],
                            ),
                          const SizedBox(
                            height: 8,
                          ),
                          const Divider(),
                          SingleChildScrollView(
                            scrollDirection: ResponsiveBreakpoints.of(context).isDesktop? Axis.vertical: Axis.horizontal,
                            child: Container(
                              width: MediaQuery.of(context).size.width * 0.9,
                              child: SfDataGrid(
                                  gridLinesVisibility:
                                  GridLinesVisibility.vertical, headerGridLinesVisibility:
                              GridLinesVisibility.both,
                                  rowHeight: 70,
                                  headerRowHeight: 60,
                                  defaultColumnWidth:
                                  ResponsiveBreakpoints.of(context).isDesktop
                                      ? MediaQuery.of(context).size.width * 0.1295
                                      : MediaQuery.of(context).size.width * 0.3,
                                  highlightRowOnHover: true,
                                  source: productDataSource,
                                  columns: [
                                    GridColumn(
                                      columnName: 'paintingCode',
                                      label: const Center(
                                        child: Text(
                                          "Painting Code",
                                          style: TextStyle(
                                              fontWeight:
                                              FontWeight
                                                  .bold),
                                        ),
                                      ),
                                    ),
                                    GridColumn(
                                      columnName: 'paintingset',
                                      label: const Center(
                                        child: Text(
                                          "Painting Set",
                                          style: TextStyle(fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ),
                                    GridColumn(
                                      columnName:
                                      'franchiseOwner',
                                      label: const Center(
                                        child: Text(
                                          "Franchise Owner",
                                          style: TextStyle(
                                              fontWeight:
                                              FontWeight
                                                  .bold),
                                        ),
                                      ),
                                    ),
                                    GridColumn(
                                      columnName: 'barCode',
                                      label: const Center(
                                          child: Text(
                                            "Bar Code",
                                            style: TextStyle(
                                                fontWeight:
                                                FontWeight.bold),
                                          )),
                                    ),
                                    GridColumn(
                                      columnName: 'status',
                                      label: const Center(
                                          child: Text(
                                            "Status",
                                            style: TextStyle(
                                                fontWeight:
                                                FontWeight.bold),
                                          )),
                                    ),
                                    GridColumn(
                                      columnName: 'damageStatus',
                                      label: const Center(
                                        child: Text(
                                          "Damage Status",
                                          style: TextStyle(
                                              fontWeight:
                                              FontWeight
                                                  .bold),
                                        ),
                                      ),
                                    ),
                                    GridColumn(
                                      columnName: 'edit',
                                      label: const Center(
                                        child: Text(
                                          "Update",
                                          style: TextStyle(
                                              fontWeight:
                                              FontWeight
                                                  .bold),
                                        ),
                                      ),
                                    ),
                                  ]
                              ),
                            ),
                          ),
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
    );
    } else {
      return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            // color: Colors.yellow,
            height: MediaQuery.of(context).size.height * 1,
            width: MediaQuery.of(context).size.width,
            child: ListView.builder(
                itemCount: formWidgets.length,
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 8),
                    child: formWidgets[index],
                  );
                }),
          ),
          Row(
            children: [
              InkWell(
                onTap: () {
                  pickImages();
                },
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
                            ]),
                        borderRadius:
                        BorderRadius.circular(8),
                        border: Border.all(
                            color: KConstantColors
                                .blackColor)),
                    child:  Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          "Upload Painting Image",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Icon(Icons.upload),
                        SizedBox(
                          width: 5,
                        )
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
                              print("---------->"+index.toString());
                              // Remove the image from the list
                              ref.read(imagePickerProvider.notifier).removeRegularImage(index);
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),
              )
                  : Container()
            ],
          ),
          ElevatedButton(
            onPressed: () {},
            child: const Text("Submit"),
          ),
          const SizedBox(
            height: 20,
          ),
        ],
      ),
    );
    }
  }
}

class ProductDetailsDataSource extends DataGridSource {
  BuildContext? buildContext;
  WidgetRef ref;
  String productId;
  ProductDetailsDataSource({required List<PaintingModel> paintings,this.buildContext,required this.ref, required this.productId})
  {
    const List<String> status=[
      'Not in Use','Active','Lost'
    ];
    _productData = List.generate(paintings.length, (index) {
      return DataGridRow(
          cells: [
            DataGridCell<String>(
                columnName: 'paintingcode',
                value: paintings[index].paintingId
            ),
            DataGridCell<String>(
                columnName: 'paintingset',
                value: paintings[index].paintingSet
            ),
            DataGridCell<String>(
                columnName: 'franchiseOwner',
                value: paintings[index].franchiseOwner != null
                    ? paintings[index].franchiseOwner!.firstName! +
                    paintings[index].franchiseOwner!.lastName!
                    : 'N/A'
            ),
            DataGridCell<String>(
                columnName: 'barCode',
                value: paintings[index].qrCode
            ),
            DataGridCell<String>(
              columnName: 'paintingStatus',
              value: status[int.parse(paintings[index].status.toString())],
            ),
            DataGridCell<String>(
                columnName: 'status',
                value: paintings[index].damageStatus
            ),
            DataGridCell<PaintingModel>(
              columnName: 'edit',
              value: paintings[index],
            ),

          ]);
    });
  }

  List<DataGridRow> _productData = [];

  @override
  List<DataGridRow> get rows => _productData;

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    return DataGridRowAdapter(
      cells: row.getCells().map<Widget>((e) {
        if (e.columnName == 'barCode') {
          return Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.all(8.0),
            child: e.value!=null?Image.network(ApiConfig.qrCodeUrl+e.value):Text("N/A"),
          );
        } else if(e.columnName == 'edit'){
          return InkWell(
              onTap: (){
                ref.read(franchiseStateProvider.notifier).fetchFranchise(buildContext!);
                PaintingModel painting = e.value as PaintingModel;
                print(painting.paintingId);
                print(painting.paintingSet);
                final paintingSetController = TextEditingController(text: painting.paintingSet);
                final paintingCodeController = TextEditingController(text: painting.paintingId);
                final franchiseState = ref.watch(franchiseStateProvider);
                final franchises = franchiseState.franchises;
                var selectedFranchiseOwner=painting.franchiseOwner!.sId;
                var selectedDamageStatus=painting.damageStatus;
                List<String> statusList=[
                  'Not in Use','Active','Lost'
                ];
                var selectedPaintingStatus=painting.status;
                showDialog(
                  context: buildContext!,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text('Update Paintings'),
                      content: SizedBox(
                        width: 300, // Set the desired width
                        height: 450, // Set the desired height
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              SizedBox(height: 25),
                              SizedBox(
                                width: 150,
                                height: 50,
                                child: TextFormField(
                                  controller: paintingCodeController,
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.white54.withAlpha(100),
                                    labelText: 'Enter Painting Code',
                                    labelStyle: TextStyle(
                                      color: Colors.black87,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20),
                              SizedBox(
                                width: 150,
                                height: 50,
                                child: TextFormField(
                                  controller: paintingSetController,
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.white54.withAlpha(100),
                                    labelText: 'Enter Painting Set',
                                    labelStyle: TextStyle(
                                      color: Colors.black87,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20),
                              if (franchises != null)
                                IgnorePointer(
                                  ignoring: true,
                                  child: SizedBox(
                                    width: 150,
                                    height: 50,
                                    child: DropdownButtonFormField<String>(
                                      isExpanded: true,
                                      hint: Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          painting.franchiseOwner != null
                                              ? '${painting.franchiseOwner!.firstName} ${painting.franchiseOwner!.lastName} \n${painting.franchiseOwner!.location!.area} (${painting.franchiseOwner!.location!.pinCode})'
                                              : 'Franchise Owner',
                                          style: TextStyle(
                                            color: Colors.black87,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                      decoration: InputDecoration(
                                        filled: true,
                                        fillColor: Colors.white54.withAlpha(100),
                                        border: const OutlineInputBorder(),
                                      ),
                                      items: franchises
                                          .map(
                                            (FranchiseModel franchise) => DropdownMenuItem<String>(
                                          value: franchise.sId,
                                          child: Text(franchise.location != null
                                              ? '${franchise.firstName} ${franchise.lastName} \n${franchise.location!.area} (${franchise.location!.pinCode})'
                                              : '${franchise.firstName} ${franchise.lastName}'),
                                        ),
                                      )
                                          .toList(),
                                      onChanged: (String? value) {
                                        selectedFranchiseOwner = value;
                                        print(value);
                                      },
                                    ),
                                  ),
                                ),
                              SizedBox(height: 20),
                              SizedBox(
                                width: 150,
                                height: 50,
                                child: DropdownButtonFormField<String>(
                                  isExpanded: true,
                                  hint: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      painting.damageStatus != null ? '${painting.damageStatus}' : 'Damage Status',
                                      style: TextStyle(
                                        color: Colors.black87,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.white54.withAlpha(100),
                                    border: const OutlineInputBorder(),
                                  ),
                                  items: ['Nil', 'L1', 'L2', 'L3']
                                      .map((String category) => DropdownMenuItem<String>(
                                    value: category,
                                    child: Text(category),
                                  ))
                                      .toList(),
                                  onChanged: (String? value) {
                                    print(value);
                                    selectedDamageStatus = value;
                                  },
                                ),
                              ),
                              SizedBox(height: 20),
                              SizedBox(
                                width: 150,
                                height: 50,
                                child: DropdownButtonFormField<String>(
                                  isExpanded: true,
                                  hint: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      painting.status != null ? statusList[painting.status ?? 0] : 'Painting Status',
                                      style: TextStyle(
                                        color: Colors.black87,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.white54.withAlpha(100),
                                    border: const OutlineInputBorder(),
                                  ),
                                  items: statusList
                                      .map((String category) => DropdownMenuItem<String>(
                                    value: category,
                                    child: Text(category),
                                  ))
                                      .toList(),
                                  onChanged: (String? value) {
                                    selectedPaintingStatus = statusList.indexOf(value!);
                                  },
                                ),
                              ),
                              SizedBox(height: 20),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.yellow.shade700,
                                    width: 2.5,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                width: MediaQuery.of(context).size.width * 0.08,
                                child: TextButton(
                                  onPressed: () async {
                                    // Validation for empty fields
                                    if (paintingCodeController.text.isEmpty) {
                                      Fluttertoast.showToast(msg: "Painting Code cannot be empty");
                                      return;
                                    }
                                    if (paintingSetController.text.isEmpty) {
                                      Fluttertoast.showToast(msg: "Painting Set cannot be empty");
                                      return;
                                    }
                                    if (selectedFranchiseOwner == null || selectedFranchiseOwner!.isEmpty) {
                                      Fluttertoast.showToast(msg: "Franchise Owner cannot be empty");
                                      return;
                                    }
                                    if (selectedDamageStatus == null || selectedDamageStatus!.isEmpty) {
                                      Fluttertoast.showToast(msg: "Damage Status cannot be empty");
                                      return;
                                    }
                                    if (selectedPaintingStatus == null) {
                                      Fluttertoast.showToast(msg: "Painting Status cannot be empty");
                                      return;
                                    }

                                    // If all fields are valid, proceed with update
                                    print(paintingCodeController.text);
                                    print(productId);
                                    print(selectedFranchiseOwner);
                                    print(selectedDamageStatus);
                                    print(paintingSetController.text);
                                    print(selectedPaintingStatus);
                                    print(painting.id.toString());

                                    ref.read(paintingStateProvider.notifier).updatePaintings(
                                        context,
                                        ref,
                                        paintingCodeController.text,
                                        productId,
                                        selectedDamageStatus!,
                                        selectedFranchiseOwner!,
                                        paintingSetController.text,
                                        selectedPaintingStatus!,
                                        painting.id.toString()
                                    );
                                    Future.delayed(Duration(seconds: 1)).then((val) {
                                      ref.read(paintingStateProvider.notifier).fetchPaintings(context, productId);
                                    });
                                    Navigator.pop(context);
                                  },
                                  child: const Text(
                                    "Update",
                                    style: TextStyle(
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
              child: Icon(Icons.edit)
          );
        }
        return Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.all(8.0),
          child: Text(e.value!=null?e.value.toString():"N/A"),
        );
      }).toList(),
    );
  }
}
