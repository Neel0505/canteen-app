import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_provider.g.dart';

@riverpod
Stream<User?> authState(AuthStateRef ref) async* {
  final client = Supabase.instance.client;

  // Emit current user FIRST
  yield client.auth.currentUser;

  // Then listen to changes
  await for (final event in client.auth.onAuthStateChange) {
    yield event.session?.user;
  }
}

@riverpod
User? currentUser(CurrentUserRef ref) {
  return Supabase.instance.client.auth.currentUser;
}

@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  AsyncValue<User?> build() {
    return AsyncData(Supabase.instance.client.auth.currentUser);
  }

  Future<void> signInWithEmail(String email, String password) async {
    state = const AsyncLoading();
    try {
      final response = await Supabase.instance.client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      state = AsyncData(response.user);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> signUpWithEmail({
    required String email,
    required String password,
    required String fullName,
    required String rollNumber,
  }) async {
    state = const AsyncLoading();
    try {
      final response = await Supabase.instance.client.auth.signUp(
        email: email,
        password: password,
        data: {
          'full_name': fullName,
          'roll_number': rollNumber,
        },
      );

      if (response.user != null) {
        // Insert profile into profiles table
        await Supabase.instance.client.from('profiles').upsert({
          'id': response.user!.id,
          'full_name': fullName,
          'roll_number': rollNumber,
          'email': email,
        });
      }

      state = AsyncData(response.user);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> signOut() async {
    await Supabase.instance.client.auth.signOut();
    state = const AsyncData(null);
  }

  Future<void> signInWithGoogle() async {
    state = const AsyncLoading();
    try {
      await Supabase.instance.client.auth.signInWithOAuth(OAuthProvider.google);
      state = AsyncData(Supabase.instance.client.auth.currentUser);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}
