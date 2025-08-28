import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/user_model.dart';
import 'package:paint_lib/core/data/repositories/user_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/user_repository.dart';
import 'package:paint_lib/provider/token_provider.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final authRepositoryProvider = Provider<UserRepositoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return UserRepositoryImpl(dio);
});

final authEmailProvider = ChangeNotifierProvider<AuthProvider>((ref) {
  return AuthProvider();
});


final userStateProvider = StateNotifierProvider<UserNotifier, UserState>(
      (ref) => UserNotifier(ref.watch(authRepositoryProvider)), // Initialize with the repository
);

class UserState {
  final bool isLoading;
  final UserModel? user;
  final String? error;

  UserState({required this.isLoading, this.user, this.error});

  UserState copyWith({bool? isLoading, UserModel? user, String? error}) {
    return UserState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      user: user ?? this.user,
    );
  }
}

class AuthProvider extends ChangeNotifier {
  String _email = '';
  String _id = '';

  String get email => _email;
  String get id => _id;

  set mobile(String value) {
    _email = value;
    notifyListeners();
  }
  set id(String value) {
    _id = value;
    notifyListeners();
  }

}

class UserNotifier extends StateNotifier<UserState> {
  final UserRepository _userRepository;

  UserNotifier(this._userRepository) : super(UserState(isLoading: true));

  Future<void> getProfile(BuildContext context) async {
    // state = state.copyWith(isLoading: true);
    String id = (await TokenProvider().getUserId()).toString();
    // try {
    // WidgetsBinding.instance.addPostFrameCallback((_) async {
    //   final user = await _userRepository.getProfile(id, context);
    //   state = state.copyWith(isLoading: false, user: user);
    // });
    // } catch (e) {
    //   state = state.copyWith(isLoading: false, error: e.toString());
    // }
  }
}