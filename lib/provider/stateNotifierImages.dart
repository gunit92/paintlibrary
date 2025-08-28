import 'dart:typed_data';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';

// Image Picker Notifier
class ImagePickerNotifier extends StateNotifier<Map<String, dynamic>> {
  ImagePickerNotifier()
      : super({
    'regular': <ImageData>[], // List to store regular images
    'barcode': null, // Variable for storing the barcode image (single image)
  });

  // Add regular image to the list
  void addRegularImage(PlatformFile file, Uint8List? imageData) {
    final regularImages = List<ImageData>.from(state['regular'] ?? []);
    regularImages.add(ImageData(file, imageData)); // Add the new image to the list

    state = {
      'regular': regularImages, // Update the state with the new list of regular images
      'barcode': state['barcode'], // Keep barcode image unchanged
    };
  }

  // Set the barcode image (since there's only one barcode image)
  void setBarcodeImage(PlatformFile file, Uint8List? imageData) {
    state = {
      'barcode': ImageData(file, imageData), // Set the barcode image
      'regular': state['regular'], // Keep regular images unchanged
    };
  }

  // Remove a regular image from the list
  void removeRegularImage(int index) {
    final regularImages = List<ImageData>.from(state['regular'] ?? []);
    regularImages.removeAt(index); // Remove the image at the given index

    state = {
      'regular': regularImages, // Update the state with the new list of regular images
      'barcode': state['barcode'], // Keep barcode image unchanged
    };
  }

  // Remove the barcode image (set it to null)
  void removeBarcodeImage() {
    state = {
      'barcode': null, // Set barcode image to null
      'regular': state['regular'], // Keep regular images unchanged
    };
  }

  void clearRegularImages() {}
}

// Data class to hold the image and its byte data
class ImageData {
  final PlatformFile file;
  final Uint8List? imageData;

  ImageData(this.file, this.imageData);
}

// Provider with AutoDispose to clear state when no longer used
final imagePickerProvider = StateNotifierProvider.autoDispose<ImagePickerNotifier, Map<String, dynamic>>(
      (ref) => ImagePickerNotifier(),
);
