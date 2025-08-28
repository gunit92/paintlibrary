class ApiConfig {
  // static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String baseUrl = 'https://api.paintlib.in/api'; //live environment
  static const String imageUrl = baseUrl+'/product/getProductImage/';
  static const String qrCodeUrl = baseUrl+'/painting/getpaintingqrcodeimage/';
  static const String adharDBUrl = baseUrl+'/auth/deliveryboy/getaadharImage/';
  static const String adharCustomerUrl = baseUrl+'/auth/customer/getaadharImage/';
  static const String adharFOUrl = baseUrl+'/auth/franchiseowner/getaadharImage/';
  static const String moreDetailsAdharCustomerUrl = baseUrl+'/auth/customer/getdetailsimage/';
  static const String moreDetailsPanCardDeliveryUrl = baseUrl+'/auth/deliveryboy/getdetailsimage/';
  // static const String baseUrl = 'http://localhost:4000/api';

  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json; charset=UTF-8',
    'Authorization': '',
  };

  //admin auth base
  static const String admin = '$baseUrl/auth/admin';

  //franchise auth base
  static const String franchise = '$baseUrl/auth/franchiseowner';

  //customer auth base
  static const String customer = '$baseUrl/auth/customer';

  //delivery boy auth base
  static const String deliveryBoy = '$baseUrl/auth/deliveryboy';

  //category
  static const String category = '$baseUrl/category';

  //location
  static const String location = '$baseUrl/location';
  static const String cart = '$baseUrl/cart';
  static const String wishlist = '$baseUrl/wishlist';
  static const String order = '$baseUrl/order';

  static const String login = '$admin/login';
  static const String createCategory = '$category/create';
  static const String getAllCategory = '$category/getall';
  static const String getAllActiveCategory = '$category/getallactivated';
  static const String updateCategory = '$category/update';
  static const String statusCategory = '$category/toggle';

  //franchise owner
  static const String franchiseSignup = '$franchise/signup';
  static const String franchiseOTP = '$franchise/verifyotp';
  static const String franchiseCompleteProfile = '$franchise/completeprofile/';
  static const String getAllFranchiseList = '$franchise/getall';
  static const String getActiveFranchiseList = '$franchise/getall/activated';
  static const String getCustomer = '$baseUrl/auth/franchiseowner/getall/customer/';
  static const String franchiseProfile = '$baseUrl/auth/franchiseowner/get/';
  static const String toggleFranchise = '$baseUrl/auth/franchiseowner/toggle/';

  //customer
  static const String customerSignup = '$customer/signup';
  static const String customerOTP = '$customer/verifyOtp';
  static const String customerCompleteProfile = '$customer/completeProfile/';
  static const String updateCustomerDetails = '$baseUrl/auth/customer/update/details/';
  static const String searchCustomer = '$baseUrl/auth/franchiseowner/getall/customer/search/';
  static const String updateCustomerProfile ='$baseUrl/auth/customer/update/details/request/' ;
  static const String customerProfile = '$baseUrl/auth/customer/get/';
  static const String getAdminCustomer = '$baseUrl/auth/customer/getall';
  static const String getPendingRequests = '$baseUrl/update/requests/getall';
  static const String approvePendingRequest = '$baseUrl/update/requests/approve/';
  static const String rejectPendingRequest = '$baseUrl/update/requests/reject/';
  static const String toggleCustomer = '$baseUrl/auth/customer/toggle/';
  static const String subscriptionCreate = '$baseUrl/auth/customer/subscribe/';
  static const String verifyPayment = '$baseUrl/auth/customer/verify/payment/';

  //delivery boy
  static const String deliverySignup = '$deliveryBoy/signup';
  static const String deliveryOTP = '$deliveryBoy/verifyotp';
  static const String deliveryProfile = '$deliveryBoy/get/';
  static const String getDeliveryBoy = '$baseUrl/auth/franchiseowner/getall/deliveryboy/';
  static const String getAdminDeliveryBoy = '$baseUrl/auth/deliveryboy/getall/';
  static const String searchFranchiseDeliveryBoy = '$baseUrl/auth/franchiseowner/getall/deliveryboy/search/';
  static const String toggleDeliveryBoy = '$baseUrl/auth/deliveryboy/toggle/';
  static const String updateDeliveryBoy = '$baseUrl/auth/deliveryboy/update/details/';
  static const String scanQrCodeFunctionality = '$baseUrl/order/qrcodebyscan';
  static const String scanQrCodeOtpVerify = '$baseUrl/order/verifyotpfororder/';



  //location
  static const String addLocation = '$location/create';
  static const String getLocation = '$location/getall';
  static const String getActiveLocation = '$location/getallactive';
  static const String getAllLocation = '$location/getall';
  static const String updateLocation = '$location/update';
  static const String deliveryCompleteProfile = '$deliveryBoy/completeprofile/';
  static const String statusLocation = '$location/toggle';

  //user auth
  static const String user = '$baseUrl/user';
  static const String generateUserOTP = '$user/generate-otp';
  static const String verifyUserOTP = '$user/verify/otp';
  static const String createUserNew = '$user/createnew/acc';
  static const String getProfile = '$user/user/';

  static const String postCustomerAadharCard =
      '$baseUrl/auth/customer/upload/adhar/';
  static const String postFranchiseAadharCard =
      '$baseUrl/auth/franchiseowner/upload/adhar/';
  static const String postDeliveryAadharCard =
      '$baseUrl/auth/deliveryboy/upload/adhar/';

  static const String searchCategories = '$baseUrl/category/getall/search';
  static const String fetchFranchise = '$baseUrl/auth/franchiseowner/getall';
  static const String updateFranchiseOwner = '$baseUrl/auth/franchiseowner/update/details/';


  //More Details APIs
  static const String fetchFranchiseMoreDetail = '$baseUrl/auth/franchiseowner/getadditional/details/';
  static const String addFranchiseMoreDetail = '$baseUrl/auth/franchiseowner/createorupdate/details/';
  static const String fetchCustomerMoreDetail = '$baseUrl/auth/customer/getadditionaldetails/';
  static const String addCustomerMoreDetail = '$baseUrl/auth/customer/createorupdate/details/';
  static const String fetchDeliveryMoreDetail = '$baseUrl/auth/deliveryboy/getadditionaldetails/';
  static const String addDeliveryMoreDetail = '$baseUrl/auth/deliveryboy/createorupdate/details';


  // SEARCH LOCATION
  static const String searchLocation = "$baseUrl/location/getall/search";

  // SEARCH FRANCHISE OWNER
  static const String searchFranchise = "$baseUrl/auth/franchiseowner/getall/search";

  // SEARCH CUSTOMERS
  static const String searchCustomers = "$baseUrl/auth/customer/getall/search";

  // SEARCH DELIVERY BOY
  static const searchDeliveryBoy = "$baseUrl/auth/deliveryboy/getall/search";

  // PRODUCT RELATED APIs
  static const String getAllProducts = "$baseUrl/product/getall";
  static const String getProductsForReplacement = "$baseUrl/order/getavailableproductsforreplacement/";
  static const String getPaintingsForReplacement = "$baseUrl/order/getavailablepaintingsforreplacement/";
  static const String getActiveProducts = "$baseUrl/product/getallactive";
  static const String fetchNewArrivals = "$baseUrl/product/getnewarrivals";
  static const String getAllPaintings = "$baseUrl/painting/getall/byproduct/";
  static const String getFranchisePaintings = "$baseUrl/painting/getall/byproductandfranchise/";
  static const String getProductByCategory = "$baseUrl/product/getproductbycategory/";
  static const String getProductByLocation = "$baseUrl/product/getproductsbylocation/";
  static const String fetchProductsById = "$baseUrl/product/getbyid/";
  static const String postProduct = "$baseUrl/product/add";
  static const String notifyMeEndPoint = "$baseUrl/notify/create";
  static const String statusProduct = "$baseUrl/product/toggle/";
  static const String addPainting = "$baseUrl/painting/create";
  static const String updatePainting = "$baseUrl/painting/update/";
  static const String updateProduct = "$baseUrl/product/updatedata/";
  static const String deleteProduct = "$baseUrl/product/delete/";
  static const String toggleProduct = "$baseUrl/product/toggle/";
  static const String deletePaintings = "$baseUrl/product/deleteimagesbyid/";
  static const String getFranchiseProducts = "$baseUrl/product/getproductbyfranchiseowner/";
  static const String getTrendingReports = "$baseUrl/rating/gettrendingproduct";
  static const String getFranchiseTrendingReports = "$baseUrl/rating/getfranchisetrendingproduct/";
  static const String updateProductImages = "$baseUrl/product/addimages/";
  static const String replaceFullProduct = "$baseUrl/order/updateorderproduct/";
  static const String replaceOnlyPainting = "$baseUrl/order/updateorder/";
  static const String getReviews = "$baseUrl/rating/get/";

  // FeedBack APIs
  static const String getFeedBack = "$baseUrl/feedback/getallfeedbacks";
  static const String getFranchiseFeedBack = "$baseUrl/feedback/franchiseowner/";
  static const String getDeliveryFeedBack = "$baseUrl/feedback/deliveryboy";
  static const String getCustomerFeedBack = "$baseUrl/feedback/customer";


  // Support Request APIs
  static const String getSupportRequest = "$baseUrl/support/all";
  static const String addSupportRequest = "$baseUrl/support/submit";


  //SUBSCRIPTION APIs
  static const String getSubscriptionList = "$baseUrl/subscription/getall";
  static const String getSubscriptionHistory = "$baseUrl/subscriptionslist/customer/history/";
  static const String getMyPlan = "$baseUrl/subscriptionslist/customer/";
  static const String getActiveSubscriptionList = "$baseUrl/subscription/getallactive";
  static const String getActiveByLocationSubscriptionList = "$baseUrl/subscription/getactivebylocation/";
  static const String getSubscribedUserList = "$baseUrl/subscriptionslist/getAll";
  static const String createSubscription = "$baseUrl/subscription/create";
  static const String updateSubscription = "$baseUrl/subscription/update/";
  static const String toggleSubscriptionList = "$baseUrl/subscription/toggle/";
  static const String startNewSubscription = "$baseUrl/auth/customer/startnextsubscriptionimmediately";

  //
  static const String getOrdersList = "$baseUrl/order/getallorders";
  static const String getReturnedOrdersList = "$baseUrl/order/getreceivedorderslistforadmin/";
  static const String getFranchiseOrdersList = "$baseUrl/order/getbyfranchiseowner/";
  static const String getFranchiseReturnedOrdersList = "$baseUrl/order/getreceivedorderslist/";
  static const String getDeliveryOrdersList = "$baseUrl/order/getorderofdeliveryboy/";
  static const String getDeliveryReturnedOrdersList = "$baseUrl/order/getreceivedorderslistfordeliveryboy/";
  static const String getDeliveryDeliveredOrdersList = "$baseUrl/order/getdeliveredorderslistfordeliveryboy/";
  static const String submitDeliveryBoy = "$baseUrl/order/assignordertodeliveryboy/";



  //Add to cart
  static const String addToCart = "$cart/add";
  static const String getCart = "$cart/getcartfororder/";
  static const String removeCart = "$cart/remove/";
  static const String cartOrderDetails = "$order/getorderdetails/";
  static const String placeOrderCart = "$order/create/";


  //Add to cart
  static const String addWishlist = "$wishlist/add";
  static const String getWishlist = "$wishlist/get/";
  static const String removeWishlist = "$wishlist/remove/";

  static const String getsingleorderdetails = "$order/getsingleorderdetails/";
  static const String placeSingleOrder = "$order/placesingleorder/";
  static const String myOrders = "$order/getbyuser/";

  static const String addRating = "$baseUrl/rating/add";


  //Notification related APIs
  static const String getNotification = "$baseUrl/notification/getall/";


  //Dashboard related APIs
  static const String getAdminDashboard = "$baseUrl/order/admindashboard/";
  static const String getFranchiseDashboard = "$baseUrl/order/franchisedashboard/";
  static const String getDeliveryDashboard = "$baseUrl/order/deliverydashboard/";

  //Refund related APIs
  static const String getDeposits = "$baseUrl/auth/customer/getdeposits/";
  static const String refundDeposits = "$baseUrl/auth/customer/refunddeposit";


}
