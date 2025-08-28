import 'package:fluttertoast/fluttertoast.dart';
import 'package:razorpay_web/razorpay_web.dart';

class RazorpayService {
  Razorpay razorpay = Razorpay();

  RazorpayService() {
    razorpay = Razorpay();
  }

  void openPayment(Map<String, dynamic> options) {
    razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentErrorResponse);
    razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccessResponse);
    razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWalletSelected);
    razorpay.open(options);
  }

  void on(String event, Function handler) {
    razorpay.on(event, handler);
  }

  void clear() {
    razorpay.clear();
  }

  void _handlePaymentErrorResponse(PaymentFailureResponse response) {
    Fluttertoast.showToast(msg: "Payment Failed: ${response.message}", timeInSecForIosWeb: 3);
  }

  void _handlePaymentSuccessResponse(PaymentSuccessResponse response) {
    Fluttertoast.showToast(msg: "Payment Success: ${response.paymentId}", timeInSecForIosWeb: 3);
  }

  void _handleExternalWalletSelected(ExternalWalletResponse response) {
    Fluttertoast.showToast(msg: "Wallet Selected: ${response.walletName}", timeInSecForIosWeb: 3);
  }
}
