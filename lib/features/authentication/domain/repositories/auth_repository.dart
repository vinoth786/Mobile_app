import 'package:travluv/features/authentication/domain/entities/app_user.dart';

abstract interface class AuthRepository {
  Future<AppUser> signIn({required String email, required String password});

  Future<AppUser> register({
    required String name,
    required String email,
    required String password,
  });

  /// The user of the stored session, without a network call.
  Future<AppUser?> restore();

  Future<AppUser> refreshUser();

  Future<AppUser> updateProfile({String? name, String? avatarUploadId});

  /// Adds the host role. The backend returns tokens with the new claim.
  Future<AppUser> becomeHost();

  /// Always ends the local session, even when the server is unreachable.
  Future<void> signOut();

  Future<void> clearLocalSession();
}
