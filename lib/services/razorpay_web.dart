import 'package:flutter_razorpay_web/flutter_razorpay_web.dart';
import 'package:fluttertoast/fluttertoast.dart';

class RazorpayService {
  RazorpayWeb razorpayWeb = RazorpayWeb();

  RazorpayService() {
    razorpayWeb = RazorpayWeb(
      onSuccess: _onSuccess,
      onCancel: _onCancel,
      onFailed: _onFailed,
    );
  }

  void openPayment(Map<String, dynamic> options) {
    razorpayWeb.open(options);
  }

  void _onSuccess(RpaySuccessResponse response) {
    Fluttertoast.showToast(msg: "Payment Success: ${response.paymentId}", timeInSecForIosWeb: 3);
  }

  void _onCancel(RpayCancelResponse response) {
    Fluttertoast.showToast(msg: "Payment Cancelled: ${response.desc}", timeInSecForIosWeb: 3);
  }

  void _onFailed(RpayFailedResponse response) {
    Fluttertoast.showToast(msg: "Payment Failed: ${response.desc}", timeInSecForIosWeb: 3);
  }

  void clear() {
    razorpayWeb.clear();
  }
}
