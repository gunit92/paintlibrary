import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_razorpay_web/flutter_razorpay_web.dart';
import 'package:razorpay_web/razorpay_web.dart';  // For kIsWeb

// Import web Razorpay SDK
// Import mobile Razorpay SDK

class RazorpayService {
  late Razorpay razorpay; // For mobile
  late RazorpayWeb razorpayWeb; // For web

  Function? onSuccessCallback;

  RazorpayService({this.onSuccessCallback}) {
    if (kIsWeb) {
      razorpayWeb = RazorpayWeb(
        onSuccess: (response) {
          print('Payment Success on Web: ${response.paymentId}');
          if (onSuccessCallback != null) {
            onSuccessCallback!(response); // Call the provided success callback
          }
        },
        onCancel: (response) {
          print('Payment Cancelled on Web: ${response.desc}');
        },
        onFailed: (response) {
          print('Payment Failed on Web: ${response.desc}');
        },
      );
    } else if (Platform.isAndroid || Platform.isIOS) {
      razorpay = Razorpay();
      razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccessResponse);
      razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentErrorResponse);
    } else {
      throw UnsupportedError('Razorpay is not supported on this platform.');
    }
  }

  void openPayment(Map<String, dynamic> options) {
    if (kIsWeb) {
      // Call Razorpay for Web
      razorpayWeb.open(options);
    } else if (Platform.isAndroid || Platform.isIOS) {
      // Call Razorpay for Mobile
      razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentErrorResponse);
      razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccessResponse);
      // razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWalletSelected);
      razorpay.open(options);
    } else {
      throw UnsupportedError('Razorpay is not supported on this platform.');
    }
  }

  void on(String event, Function handler) {
    if (kIsWeb) {
      razorpayWeb.onSuccess;
    } else if (Platform.isAndroid || Platform.isIOS) {
      razorpay.on(event, handler);
    }
  }

  void clear() {
    if (kIsWeb) {
      razorpayWeb.clear();
    } else if (Platform.isAndroid || Platform.isIOS) {
      razorpay.clear();
    }
  }

  // Mobile Payment Success Handler
  void _handlePaymentSuccessResponse(PaymentSuccessResponse response) {
    print("Payment Success: ${response.paymentId}");
  }

  // Mobile Payment Error Handler
  void _handlePaymentErrorResponse(PaymentFailureResponse response) {
    print("Payment Error: ${response.message}");
  }
}


// Mobile External Wal
