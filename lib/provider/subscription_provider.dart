import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/subscription_model.dart';
import 'package:paint_lib/core/data/repositories/subscription_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/subscription_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final subscriptionProvider = Provider<SubscriptionRepositoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return SubscriptionRepositoryImpl(dio);
}); // Create a new instance of your repository

final subscriptionStateProvider =
StateNotifierProvider<SubscriptionNotifier, SubscriptionState>(
      (ref) => SubscriptionNotifier(
      ref.watch(subscriptionProvider)), // Initialize with the repository
);

class SubscriptionState {
  final bool isLoading;
  final List<SubscriptionModel>? subscriptions;
  final SubscriptionModel? myPlans;
  final String? error;

  SubscriptionState({required this.isLoading, this.subscriptions,this.myPlans,  this.error});

  SubscriptionState copyWith(
      {bool? isLoading, List<SubscriptionModel>? subscriptions, SubscriptionModel? myPlans, String? error}) {
    return SubscriptionState(
        isLoading: isLoading ?? this.isLoading,
        subscriptions: subscriptions ?? this.subscriptions,
        myPlans: myPlans ?? this.myPlans,
        error: error ?? this.error);
  }
}

class SubscriptionNotifier extends StateNotifier<SubscriptionState> {
  final SubscriptionRepository _subscriptionRepository;

  SubscriptionNotifier(this._subscriptionRepository)
      : super(SubscriptionState(isLoading: true));

  Future<void> fetchSubscription(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final subscription = await _subscriptionRepository.fetchSubscription(context);
        state = state.copyWith(isLoading: false, subscriptions: subscription);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchSubscriptionHistory(BuildContext context,WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final subscription = await _subscriptionRepository.fetchSubscriptionHistory(context,ref);
        state = state.copyWith(isLoading: false, subscriptions: subscription);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchMyPlan(BuildContext context,WidgetRef ref) async {
    // state = state.copyWith(isLoading: true);
        print("-------------->this is fetchmyplan provider");
    // try {
        final myPlan = await _subscriptionRepository.fetchMyPlan(context,ref);
        state = state.copyWith(isLoading: false, myPlans: myPlan);
    // } catch (e) {
    //   state = state.copyWith(isLoading: false, error: e.toString());
    // }
  }

  Future<void> fetchActiveSubscription(BuildContext context) async {
    // state = state.copyWith(isLoading: true);
    try {
      // WidgetsBinding.instance.addPostFrameCallback((_) async {
        final subscription = await _subscriptionRepository.fetchActiveSubscription(context);
        state = state.copyWith(isLoading: false, subscriptions: subscription);
      // });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchActiveByLocationSubscription(BuildContext context,WidgetRef ref) async {
    // state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
      final subscription = await _subscriptionRepository.fetchActiveByLocationSubscription(context,ref);
      state = state.copyWith(isLoading: false, subscriptions: subscription);
      print("This is active location provider");
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchSubscribedUsers(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final subscription = await _subscriptionRepository.fetchSubscribedUsers(context);
        state = state.copyWith(isLoading: false, subscriptions: subscription);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> immediateSubscription(
      BuildContext context,
      WidgetRef ref,
      String customerId
      ) async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await _subscriptionRepository.immediateSubscription(context,ref,customerId);
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final subscription = await _subscriptionRepository.fetchSubscriptionHistory(context,ref);
        state = state.copyWith(isLoading: false, subscriptions: subscription);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> toggleSubscription(
      BuildContext context, String id, bool status) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final toggledSubscription =
        _subscriptionRepository.toggleSubscription(context, id, status);
        state = state.copyWith(isLoading: false);
      });
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> addSubscription(
      BuildContext context,
      String name,
      List<String> location,
      int duration,
      int deposit,
      int registrationAmount,
      int planAmount,
      int paintingCount,
      String description
      ) async {
    state = state.copyWith(isLoading: true);
    try {
        final response = await _subscriptionRepository.addSubscription(context,name,location,duration,deposit,registrationAmount,planAmount,paintingCount,description);
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final subscription = await _subscriptionRepository.fetchSubscription(context);
        state = state.copyWith(isLoading: false, subscriptions: subscription);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> updateSubscription(
      BuildContext context,
      String id,
      String name,
      List<String> location,
      int duration,
      int deposit,
      int registrationAmount,
      int planAmount,
      int paintingCount,
      String description,
      ) async {
    state = state.copyWith(isLoading: false);
    try {
      await _subscriptionRepository.updateSubscription(context, id, name,location,duration,deposit,registrationAmount,planAmount,paintingCount,description);
      // final subscriptions_list = await _subscriptionRepository.fetchSubscription(context);
      // state = state.copyWith(isLoading: false, subscriptions: subscriptions_list);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
