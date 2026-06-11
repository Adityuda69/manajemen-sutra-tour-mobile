import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../auth/data/models/user_model.dart';
import '../../../auth/data/repositories/auth_repository.dart';

part 'auth_provider.g.dart';

// ---------------------------------------------------------------------------
// SharedPreferences provider
// ---------------------------------------------------------------------------
@riverpod
Future<SharedPreferences> sharedPreferences(Ref ref) async {
  return SharedPreferences.getInstance();
}

// ---------------------------------------------------------------------------
// AuthRepository provider
// ---------------------------------------------------------------------------
@riverpod
Future<AuthRepository> authRepository(Ref ref) async {
  final prefs = await ref.watch(sharedPreferencesProvider.future);
  return AuthRepository(prefs);
}

// ---------------------------------------------------------------------------
// Auth state — null = belum login
// ---------------------------------------------------------------------------
@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  AsyncValue<UserModel?> build() {
    // Cek user tersimpan saat app mulai
    _restoreSession();
    return const AsyncValue.data(null);
  }

  Future<void> _restoreSession() async {
    final repo = await ref.read(authRepositoryProvider.future);
    final user = repo.getLoggedUser();
    if (user != null) {
      state = AsyncValue.data(user);
    }
  }

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = await ref.read(authRepositoryProvider.future);
      return repo.login(email, password);
    });
  }

  Future<void> logout() async {
    final repo = await ref.read(authRepositoryProvider.future);
    await repo.logout();
    state = const AsyncValue.data(null);
  }

  bool get isLoggedIn => state.value != null;
}
