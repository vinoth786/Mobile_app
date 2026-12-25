import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_user.freezed.dart';

enum UserRole { traveller, host }

@freezed
abstract class AppUser with _$AppUser {
  const factory AppUser({
    required String id,
    required String name,
    required String email,
    required Set<UserRole> roles,
    String? avatarUrl,
  }) = _AppUser;
  const AppUser._();

  bool get isHost => roles.contains(UserRole.host);
}
