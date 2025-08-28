
//conditional import

import 'package:fluttertoast/fluttertoast.dart';
import 'package:paint_lib/router/customer_routes.dart';
import 'package:universal_html/html.dart'as html;

import '../../core/data/models/subscription_model.dart';
import '../../utils/UiFake.dart' if (dart.library.html) 'dart:ui' as ui;
import 'package:flutter/material.dart';

class RazorPayWeb extends StatelessWidget {
  int? price;
  String? name;
  String? email;
  String? mob;
  SubscriptionModel? subscription;
  final Function(int,String) callback;

   RazorPayWeb({this.price,this.name,this.mob,this.email,this.subscription,required this.callback});
  BuildContext? _context;
  @override
  Widget build(BuildContext context) {
    _context=context;
    //register view factory
    ui.platformViewRegistry.registerViewFactory("rzp-html",(int viewId) {
      html.IFrameElement element=html.IFrameElement();
//Event Listener
//       window.onMessage.forEach((element) {
//         print('Event Received in callback: ${element.data}');
//         var json1=element.data;
//         print(json.decode(json1));
//         print(json1['message']);
//         print("${json1['paymentId']} id");
//         if(element.data=='MODAL_CLOSED'){
//           callback(1,element.data);
//           // Navigator.pop(context);
//         }else if(json1['message']=='success'){
//           print('PAYMENT SUCCESSFULL!!!!!!!');
//           print(element.data['paymentId']);
//           callback(0,element.data['paymentId']);
//
//           // Navigator.of(context).pop();
//
//         }else if(element.data=='Failed'){
//           print('PAYMENT Failed!!!!!!!');
//           print(element.data);
//           callback(1,element.data);
//           // Navigator.of(context).pop();
//
//         }else if(element.data=='id'){
//           print('PAYMENT ID!!!!!!!');
//           print(element.data);
//           callback(0,element.data);
//
//         }
//       });
      html.window.onMessage.listen((event) {
        html.MessageEvent msgEvent=event;
        var temp=msgEvent.data;
        // print(event);
        // print(msgEvent);
        // print(temp["message"]);
        // print(temp["paymentId"]);
        if (temp["message"] == "success") {
          Fluttertoast.showToast(msg: "Payment Success ${temp["paymentId"]}", timeInSecForIosWeb: 3);

              subscription=temp["paymentId"];
              _subscribePlan(subscription!);
          // callback(0,temp["paymentId"]);
          // Navigator.of(context).pop(temp);
          // Navigator.pop(context,temp["paymentId"]);

        }

      });
      //   window.onMessage.forEach((element) {
      //   print('Event Received in callback: ${element.data}');
      //   if(element.data=='MODAL_CLOSED'){
      //     Navigator.pop(context);
      //   }else if(element.data=='SUCCESS'){
      //     print('PAYMENT SUCCESSFULL!!!!!!!');
      //     print(element.data);
      //
      //   }else {
      //     print('PAYMENT ID!!!!!!!');
      //     print(element.data);
      //
      //   }
      // });

      // element.requestFullscreen();
      element.src='assets/html/payment.html?price=$price&name=$name&email=$email&mob=$mob';
      element.style.border = 'none';

      return element;
    });
    return Scaffold(
        body: Builder(builder: (BuildContext context) {
          return Container(
            child: HtmlElementView(viewType: 'rzp-html'),
          );
        }));
  }
  void _subscribePlan(SubscriptionModel _subscription) async {
    try {

      // Response<ResponseSubscription>? response = await _core.createSubscription(_subscription,_core.getCurrentId()!);
      //
      // if (response.body!.code== 200) {
      //   _core.setPayment(true);
      //   Fluttertoast.showToast(
      //       msg: "Payment Success", timeInSecForIosWeb: 3);
      //
      //   gotoDash();
      //
      //   // setState(() {
      //   //   // _core.setCurrentUser(response.body!.payload!);
      //   //   // user=response.body!.payload!;
      //   //   // staff=response.body!.payload!.staffcount!;
      //   //   // customer=response.body!.payload!.customercount!;
      //   //   // customertext.text=customer.toString();
      //   //   // stafftext.text=staff.toString();
      //   //   // totalAmount=        getTotalAmount(!isAnnual);
      //   // });
      //   // Fluttertoast.showToast(
      //   //     msg: response.body!.payload.toString(), timeInSecForIosWeb: 3);
      // }
      // else {
      //   Fluttertoast.showToast(
      //       msg: response..toString(), timeInSecForIosWeb: 3);
      // }
    }
    catch (e) {
      Fluttertoast.showToast(msg: e.toString(), timeInSecForIosWeb: 3);
    }
  }
  void gotoDash(){
    Navigator.of(_context!).pop();
    Navigator.of(_context!).pop();
    Navigator.of(_context!).pop();
    // Navigator.pushAndRemoveUntil(
    //     _context!,
    //     MaterialPageRoute(builder: (context) => AdminDashboard()),(route)=>false);
    // Navigator.pushNamed(_context!, AppRouteCustomer.ADMIN_DASHBOARD);

  }
  // void gotoStaff(){
  //   Navigator.of(_context!).pop();
  //   Navigator.of(_context!).pop();
  //   Navigator.of(_context!).pop();
  //   // Navigator.pushReplacement(
  //   //     _context!,
  //   //     MaterialPageRoute(builder: (context) => AdminStaff("admin")));
  //   Navigator.pushNamed(_context!, RoutesName.ADMIN_STAFF);
  //
  // }

 void gotoCustomer(){
    Navigator.of(_context!).pop();
    Navigator.of(_context!).pop();
    Navigator.of(_context!).pop();
    // Navigator.pushAndRemoveUntil(
    //     _context!,
    //     MaterialPageRoute(builder: (context) => AdminCustomer("admin")),(route)=>false);
    // Navigator.pushNamed(_context!, RoutesName.ADMIN_CUSTOMER);
  }



}
