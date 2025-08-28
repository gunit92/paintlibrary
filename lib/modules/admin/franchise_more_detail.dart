import 'package:csc_picker/csc_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:paint_lib/core/data/models/more_details_model.dart';
import 'package:paint_lib/provider/franchise_provider.dart';

class FranchiseMoreDetail extends HookConsumerWidget {
  final String franchiseId;

  FranchiseMoreDetail({required this.franchiseId, super.key});

  // Controllers for text fields
  final TextEditingController franchiseOwnerIdController = TextEditingController();
  final TextEditingController franchiseeNameController = TextEditingController();
  final TextEditingController firmNameController = TextEditingController();
  final TextEditingController contactNoController = TextEditingController();
  final TextEditingController alternateContactNoController = TextEditingController();
  final TextEditingController emailIdController = TextEditingController();
  final TextEditingController DobController = TextEditingController();
  final TextEditingController territoryCodeController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();
  final TextEditingController panNoController = TextEditingController();
  final TextEditingController aadharNoController = TextEditingController();
  final TextEditingController gstNoController = TextEditingController();
  final TextEditingController bankDetailsController = TextEditingController();

  // Concern codes
  final TextEditingController concernClusterCodeController = TextEditingController();
  final TextEditingController concernAreaCodeController = TextEditingController();
  final TextEditingController concernRegionCodeController = TextEditingController();
  final TextEditingController concernStateCodeController = TextEditingController();
  final TextEditingController concernZoneCodeController = TextEditingController();
  final TextEditingController concernCountryCodeController = TextEditingController();

  // Dropdown values
  String? selectedType;
  String? selectedCountry;
  String? selectedState;
  String? selectedCity;
  String? franchiseeType;
  DateTime? selectedDob;
  String countryValue = "";
  String stateValue = "";
  String cityValue = "";

  List<String> type = ['Propritorship'];
  List<String> franchiseType = [
    "Unit",
    "Cluster",
    "Area",
    "Regional",
    "State",
    "National"
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(franchiseStateProvider.notifier).fetchFranchiseMoreDetails(context, franchiseId);
      });
      return null;
    }, []);

    final moreDetailsAsyncValue = ref.watch(franchiseStateProvider);

    // Populate fields with data if available
    if (moreDetailsAsyncValue.moreDetails != null) {
      try {
        franchiseOwnerIdController.text = moreDetailsAsyncValue.moreDetails!.franchiseOwnerId.toString();
        franchiseeNameController.text = moreDetailsAsyncValue.moreDetails!.franchiseeName ?? "";
        firmNameController.text = moreDetailsAsyncValue.moreDetails!.firmName ?? "";
        contactNoController.text = moreDetailsAsyncValue.moreDetails!.contactNo.toString();
        alternateContactNoController.text = moreDetailsAsyncValue.moreDetails!.alternateContactNo.toString();
        emailIdController.text = moreDetailsAsyncValue.moreDetails!.email ?? "";

        if (moreDetailsAsyncValue.moreDetails!.dob != null && moreDetailsAsyncValue.moreDetails!.dob!.isNotEmpty) {
          try {
            selectedDob = DateTime.tryParse(moreDetailsAsyncValue.moreDetails!.dob!);
            DobController.text = selectedDob != null
                ? DateFormat('yyyy-MM-dd').format(selectedDob!)
                : moreDetailsAsyncValue.moreDetails!.dob!.substring(0, 10);
          } catch (e) {
            print('Error parsing DOB: $e');
            DobController.text = "";
            selectedDob = null;
          }
        } else {
          DobController.text = "";
          selectedDob = null;
        }

        territoryCodeController.text = moreDetailsAsyncValue.moreDetails!.territoryCode ?? "";
        addressController.text = moreDetailsAsyncValue.moreDetails!.address ?? "";
        pinCodeController.text = moreDetailsAsyncValue.moreDetails!.pinCode.toString();
        panNoController.text = moreDetailsAsyncValue.moreDetails!.panNo ?? "";
        aadharNoController.text = moreDetailsAsyncValue.moreDetails!.aadharNo ?? "";
        gstNoController.text = moreDetailsAsyncValue.moreDetails!.gstNo ?? "";
        bankDetailsController.text = moreDetailsAsyncValue.moreDetails!.bankDetails ?? "";

        concernClusterCodeController.text = moreDetailsAsyncValue.moreDetails!.concernClusterCode.toString();
        concernAreaCodeController.text = moreDetailsAsyncValue.moreDetails!.concernAreaCode.toString();
        concernRegionCodeController.text = moreDetailsAsyncValue.moreDetails!.concernRegionCode.toString();
        concernStateCodeController.text = moreDetailsAsyncValue.moreDetails!.concernStateCode.toString();
        concernZoneCodeController.text = moreDetailsAsyncValue.moreDetails!.concernZoneCode.toString();
        concernCountryCodeController.text = moreDetailsAsyncValue.moreDetails!.concernCountryCode.toString();

        countryValue = moreDetailsAsyncValue.moreDetails!.country ?? "";
        stateValue = moreDetailsAsyncValue.moreDetails!.state ?? "";
        cityValue = moreDetailsAsyncValue.moreDetails!.city ?? "";

        selectedType = moreDetailsAsyncValue.moreDetails!.type ?? type[0];
        selectedCountry = moreDetailsAsyncValue.moreDetails!.country;
        selectedState = moreDetailsAsyncValue.moreDetails!.state;
        selectedCity = moreDetailsAsyncValue.moreDetails!.city;
        franchiseeType = moreDetailsAsyncValue.moreDetails!.franchiseeType ?? franchiseType[0];
      } catch (e) {
        print('Error populating fields: $e');
        Fluttertoast.showToast(msg: "Error loading franchise details");
      }
    } else {
      _clearFields();
    }

    return Scaffold(
      body: Form(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(right: 25.0),
            child: SizedBox(
              width: 400,
              child: Column(
                children: [
                  Text("Add More Details", style: TextStyle(fontSize: 20)),
                  SizedBox(height: 10),
                  Divider(height: 5),
                  SizedBox(height: 10),
                  _buildTextFormField(firmNameController, "Firm's Name", "Enter Firm's Name", 64, isRequired: true),
                  _buildTextFormField(alternateContactNoController, "Alternate Contact No", "Enter Alternate Contact No", null, isNumber: true),
                  SizedBox(height: 10),
                  TextFormField(
                    readOnly: true,
                    onTap: () => _selectDate(context),
                    controller: DobController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white54.withAlpha(100),
                      labelText: "Select Date of Birth",
                    ),
                  ),
                  SizedBox(height: 10),
                  _buildDropdown(type, "Type", (value) => selectedType = value, selectedType ?? type[0], isRequired: true),
                  SizedBox(height: 10),
                  _buildTextFormField(territoryCodeController, "Franchisee Territory Code / Library Code", "Enter Territory Code", 64, isRequired: true),
                  CSCPicker(
                    layout: Layout.vertical,
                    flagState: CountryFlag.ENABLE,
                    onCountryChanged: (country) {
                      countryValue = country;
                      selectedCountry = country;
                    },
                    onStateChanged: (state) {
                      stateValue = state ?? '';
                      selectedState = state;
                    },
                    onCityChanged: (city) {
                      cityValue = city ?? '';
                      selectedCity = city;
                    },
                    countryFilter: const [CscCountry.India],
                    countryDropdownLabel: selectedCountry ?? "Select Country",
                    stateDropdownLabel: selectedState ?? "Select State",
                    cityDropdownLabel: selectedCity ?? "Select City",
                    dropdownDecoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey),
                    ),
                    disabledDropdownDecoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey),
                    ),
                  ),
                  SizedBox(height: 10),
                  _buildTextFormField(pinCodeController, "PIN Code", "Enter PIN Code", null, isNumber: true, isRequired: true),
                  SizedBox(height: 10),
                  _buildTextFormField(panNoController, "PAN NO", "Upload PAN NO", null),
                  SizedBox(height: 10),
                  _buildTextFormField(aadharNoController, "Aadhar No", "Upload Aadhar No", null),
                  SizedBox(height: 10),
                  _buildTextFormField(gstNoController, "GST NO", "Enter GST NO", 64),
                  SizedBox(height: 10),
                  _buildDropdown(franchiseType, "Franchisee Type", (value) => franchiseeType = value, franchiseeType ?? franchiseType[0], isRequired: true),
                  SizedBox(height: 10),
                  _buildTextFormField(concernClusterCodeController, "Concern Cluster Code", "Enter Cluster Code", null, isNumber: true),
                  SizedBox(height: 10),
                  _buildTextFormField(concernAreaCodeController, "Concern Area Code", "Enter Area Code", null, isNumber: true),
                  SizedBox(height: 10),
                  _buildTextFormField(concernRegionCodeController, "Concern Region Code", "Enter Region Code", null, isNumber: true),
                  SizedBox(height: 10),
                  _buildTextFormField(concernStateCodeController, "Concern State Code", "Enter State Code", null, isNumber: true),
                  SizedBox(height: 10),
                  _buildTextFormField(concernZoneCodeController, "Concern ZONE Code", "Enter Zone Code", null, isNumber: true),
                  SizedBox(height: 10),
                  _buildTextFormField(concernCountryCodeController, "Concern Country Code", "Enter Country Code", null, isNumber: true),
                  SizedBox(height: 10),
                  _buildTextFormField(bankDetailsController, "Franchisee Bank Details", "Enter Bank Details", null),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () async {
                      try {
                        // Check required fields
                        if (_areAllRequiredFieldsEmpty()) {
                          Fluttertoast.showToast(msg: "Please fill the details");
                          return;
                        }

                        // Check individual required fields
                        String? missingField = _checkRequiredFields();
                        if (missingField != null) {
                          Fluttertoast.showToast(msg: "Please fill $missingField");
                          return;
                        }

                        // If all required fields are filled, proceed with submission
                        MoreDetailsModel moreDetailsModel = MoreDetailsModel(
                          franchiseOwnerId: franchiseOwnerIdController.text,
                          franchiseeName: franchiseeNameController.text.isNotEmpty ? franchiseeNameController.text : 'name',
                          firmName: firmNameController.text,
                          contactNo: contactNoController.text.isNotEmpty ? int.parse(contactNoController.text) : 0,
                          alternateContactNo: int.tryParse(alternateContactNoController.text) ?? 0,
                          email: emailIdController.text.isNotEmpty ? emailIdController.text : 'email',
                          dob: DobController.text,
                          type: selectedType ?? type[0],
                          territoryCode: territoryCodeController.text,
                          address: addressController.text.isNotEmpty ? addressController.text : 'address',
                          territoryLocation: territoryCodeController.text,
                          city: cityValue,
                          state: stateValue,
                          country: countryValue,
                          pinCode: pinCodeController.text.trim().isNotEmpty ? int.parse(pinCodeController.text) : 0,
                          panNo: panNoController.text,
                          aadharNo: aadharNoController.text,
                          gstNo: gstNoController.text,
                          franchiseeType: franchiseeType ?? franchiseType[0],
                          concernClusterCode: concernClusterCodeController.text.isNotEmpty ? int.parse(concernClusterCodeController.text) : 0,
                          concernAreaCode: concernAreaCodeController.text.isNotEmpty ? int.parse(concernAreaCodeController.text) : 0,
                          concernRegionCode: concernRegionCodeController.text.isNotEmpty ? int.parse(concernRegionCodeController.text) : 0,
                          concernStateCode: concernStateCodeController.text.isNotEmpty ? int.parse(concernStateCodeController.text) : 0,
                          concernZoneCode: concernZoneCodeController.text.isNotEmpty ? int.parse(concernZoneCodeController.text) : 0,
                          concernCountryCode: concernCountryCodeController.text.isNotEmpty ? int.parse(concernCountryCodeController.text) : 0,
                          bankDetails: bankDetailsController.text,
                        );

                        await ref.read(franchiseStateProvider.notifier).addFranchiseMoreDetails(
                          context,
                          franchiseId,
                          moreDetailsModel,
                        );
                        Fluttertoast.showToast(msg: "Submitted form successfully");
                        Navigator.of(context).pop();
                      } catch (e) {
                        Fluttertoast.showToast(msg: "Error submitting details: $e");
                      }
                    },
                    child: Text("Submit"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextFormField(TextEditingController controller, String label, String hint, int? maxLength,
      {bool isNumber = false, bool isEmail = false, bool isRequired = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        maxLength: maxLength,
        keyboardType: isNumber ? TextInputType.number : (isEmail ? TextInputType.emailAddress : TextInputType.text),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(),
          labelStyle: TextStyle(color: isRequired && controller.text.isEmpty ? Colors.red : null),
        ),
        validator: (value) {
          if (isEmail && value != null && value.isNotEmpty && !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
            return 'Please enter a valid email';
          }
          return null;
        },
        buildCounter: null,
      ),
    );
  }

  void _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDob ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      try {
        selectedDob = picked;
        DobController.text = DateFormat('yyyy-MM-dd').format(picked);
      } catch (e) {
        Fluttertoast.showToast(msg: "Error formatting date: $e");
        DobController.text = '';
      }
    }
  }

  Widget _buildDropdown(List<String> items, String label, ValueChanged<String?> onChanged, String value, {bool isRequired = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
          labelStyle: TextStyle(color: isRequired && (value.isEmpty || !items.contains(value)) ? Colors.red : null),
        ),
        value: items.contains(value) ? value : null,
        items: items.map((String item) => DropdownMenuItem<String>(value: item, child: Text(item))).toList(),
        onChanged: onChanged,
        validator: (value) => value == null ? 'Please select $label' : null,
        hint: Text(value.isNotEmpty ? value : 'Select $label', style: TextStyle(color: Colors.black)),
      ),
    );
  }

  void _clearFields() {
    franchiseOwnerIdController.text = franchiseId;
    firmNameController.clear();
    franchiseeNameController.clear();
    contactNoController.clear();
    alternateContactNoController.clear();
    emailIdController.clear();
    DobController.clear();
    territoryCodeController.clear();
    addressController.clear();
    pinCodeController.clear();
    panNoController.clear();
    aadharNoController.clear();
    gstNoController.clear();
    bankDetailsController.clear();
    concernClusterCodeController.clear();
    concernAreaCodeController.clear();
    concernRegionCodeController.clear();
    concernStateCodeController.clear();
    concernZoneCodeController.clear();
    concernCountryCodeController.clear();
    selectedType = null;
    selectedCountry = null;
    selectedState = null;
    selectedCity = null;
    franchiseeType = null;
    selectedDob = null;
    countryValue = "";
    stateValue = "";
    cityValue = "";
  }

  // Check if all required fields are empty
  bool _areAllRequiredFieldsEmpty() {
    return firmNameController.text.isEmpty &&
        territoryCodeController.text.isEmpty &&
        pinCodeController.text.isEmpty &&
        (selectedType == null || selectedType!.isEmpty) &&
        (franchiseeType == null || franchiseeType!.isEmpty);
  }

  // Check for any missing required field and return its name
  String? _checkRequiredFields() {
    if (firmNameController.text.isEmpty) return "Firm's Name";
    if (territoryCodeController.text.isEmpty) return "Franchisee Territory Code";
    if (pinCodeController.text.isEmpty) return "PIN Code";
    if (selectedType == null || selectedType!.isEmpty) return "Type";
    if (franchiseeType == null || franchiseeType!.isEmpty) return "Franchisee Type";
    return null;
  }
}