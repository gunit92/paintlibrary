import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/refund_model.dart';
import 'package:paint_lib/core/data/repositories/refund_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/refund_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final refundProvider = Provider<RefundRepositoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return RefundRepositoryImpl(dio);
}); // Create a new instance of your repository

final refundStateProvider =
StateNotifierProvider.autoDispose<RefundNotifier, RefundState>(
      (ref) => RefundNotifier(
      ref.watch(refundProvider)), // Initialize with the repository
);

class RefundState {
  final bool isLoading;
  final List<RefundModel>? refunds;
  final String? error;

  RefundState({required this.isLoading, this.refunds, this.error});

  RefundState copyWith(
      {bool? isLoading, List<RefundModel>? refunds, String? error}) {
    return RefundState(
        isLoading: isLoading ?? this.isLoading,
        refunds: refunds ?? this.refunds,
        error: error ?? this.error);
  }
}

class RefundNotifier extends StateNotifier<RefundState> {
  final RefundRepository _refundRepository;

  RefundNotifier(this._refundRepository)
      : super(RefundState(isLoading: true));

  Future<void> fetchRefund(BuildContext context,WidgetRef ref,String id) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final refund = await _refundRepository.fetchRefunds(context,ref,id);
        state = state.copyWith(isLoading: false, refunds: refund);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> refundDeposits(BuildContext context,WidgetRef ref, String customerId, String type, String amount, String reason) async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await _refundRepository.refundDeposits(context,ref,customerId,type,amount,reason);
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final refund = await _refundRepository.fetchRefunds(context,ref,customerId);
        state = state.copyWith(isLoading: false, refunds: refund);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
