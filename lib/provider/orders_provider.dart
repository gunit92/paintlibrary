import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/orders_model.dart';
import 'package:paint_lib/core/data/models/wrapper/orders_details_model.dart';
import 'package:paint_lib/core/data/repositories/orders_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/orders_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final ordersProvider = Provider<OrdersRepositoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return OrdersRepositoryImpl(dio);
}); // Create a new instance of your repository

final ordersStateProvider =
StateNotifierProvider<OrdersNotifier, OrdersState>(
      (ref) => OrdersNotifier(
      ref.watch(ordersProvider)), // Initialize with the repository
);

class OrdersState {
  final bool isLoading;
  final List<OrdersModel>? orderss;
  final List<OrdersDetailsModel>? ordersDetails;
  final String? error;

  OrdersState({required this.isLoading, this.orderss, this.ordersDetails, this.error});

  OrdersState copyWith(
      {bool? isLoading, List<OrdersModel>? orderss,List<OrdersDetailsModel>? ordersDetails, String? error}) {
    return OrdersState(
        isLoading: isLoading ?? this.isLoading,
        orderss: orderss ?? this.orderss,
        ordersDetails: ordersDetails ?? this.ordersDetails,
        error: error ?? this.error);
  }
}

class OrdersNotifier extends StateNotifier<OrdersState> {
  final OrdersRepository _ordersRepository;

  OrdersNotifier(this._ordersRepository)
      : super(OrdersState(isLoading: true));

  Future<void> fetchOrders(BuildContext context) async {
    // state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final orders = await _ordersRepository.fetchOrders(context);
        state = state.copyWith(isLoading: false, orderss: orders);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
  Future<void> myOrders(BuildContext context,WidgetRef ref)  async {
    // state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final orders = await _ordersRepository.myOrders(context,ref);
        state = state.copyWith(isLoading: false, orderss: orders);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchReturnedOrders(BuildContext context) async {
    // state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final orders = await _ordersRepository.fetchReturnedOrders(context);
        state = state.copyWith(isLoading: false, orderss: orders);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> submitDeliveryBoy(
      BuildContext context,
      String franchiseId,
      String delivery_id,
      String orderId,
      String pickup_location,
      ) async {
    // state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final orders = await _ordersRepository.submitDeliveryBoy(context,franchiseId,delivery_id,orderId,pickup_location);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchFranchiseOrders(BuildContext context,WidgetRef ref) async {
    // state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final orders = await _ordersRepository.fetchFranchiseOrders(context,ref);
        state = state.copyWith(isLoading: false, orderss: orders);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchFranchiseReturnedOrders(BuildContext context,WidgetRef ref) async {
    // state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final orders = await _ordersRepository.fetchFranchiseReturnedOrders(context,ref);
        state = state.copyWith(isLoading: false, orderss: orders);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchDeliveryReturnedOrders(BuildContext context,WidgetRef ref) async {
    // state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final orders = await _ordersRepository.fetchDeliveryReturnedOrders(context,ref);
        state = state.copyWith(isLoading: false, orderss: orders);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchDeliveryDeliveredOrders(BuildContext context,WidgetRef ref) async {
    // state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final orders = await _ordersRepository.fetchDeliveryDeliveredOrders(context,ref);
        state = state.copyWith(isLoading: false, orderss: orders);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchDeliveryOrders(BuildContext context,WidgetRef ref) async {
    // state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final orders = await _ordersRepository.fetchDeliveryOrders(context,ref);
        state = state.copyWith(isLoading: false, orderss: orders);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }


  Future<void> toggleOrders(
      BuildContext context, String id, bool status) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final toggledOrders =
        _ordersRepository.toggleOrders(context, id, status);
        state = state.copyWith(isLoading: false);
      });
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> getSingleOrderDetails(BuildContext context,String id,String productId,String quantity,String rentalPeriod,String bookingDate) async {
    // state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final orders = await _ordersRepository.getSingleOrderDetails(context,id,productId,quantity,rentalPeriod,bookingDate);
        print(orders);
        List<OrdersDetailsModel> orderList=[];
        if(orders!=null)
        orderList.add(orders);
        state = state.copyWith(isLoading: false, ordersDetails: orderList);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> placeSingleOrder(BuildContext context,String id,String productId,String quantity,String rentalPeriod,String bookingDate) async {
    // state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final orders = await _ordersRepository.placeSingleOrder(context,id,productId,quantity,rentalPeriod,bookingDate);
        state = state.copyWith(isLoading: false);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> postRating(BuildContext context,String productId,int rating,String review,WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final orders = await _ordersRepository.postRating(context,productId,rating,review,ref);
        state = state.copyWith(isLoading: false);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

}
