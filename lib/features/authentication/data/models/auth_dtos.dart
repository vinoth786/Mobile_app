import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travluv/core/security/auth_tokens.dart';
import 'package:travluv/features/authentication/domain/entities/app_user.dart';

part 'auth_dtos.freezed.dart';
part 'auth_dtos.g.dart';

@freezed
abstract class UserDto with _$UserDto {
  const factory UserDto({
    required String id,
    required String name,
    required String email,
    @Default(<String>[]) List<String> roles,
    String? avatarUrl,
  }) = _UserDto;
  const UserDto._();

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);

  factory UserDto.fromEntity(AppUser user) => UserDto(
    id: user.id,
    name: user.name,
    email: user.email,
    roles: [for (final role in user.roles) role.name],
    avatarUrl: user.avatarUrl,
  );

  /// Roles this app version does not know are ignored.
  AppUser toEntity() => AppUser(
    id: id,
    name: name,
    email: email,
    avatarUrl: avatarUrl,
    roles: {for (final role in roles) ?UserRole.values.asNameMap()[role]},
  );
}

@freezed
abstract class SessionDto with _$SessionDto {
  const factory SessionDto({
    required UserDto user,
    required AuthTokens tokens,
  }) = _SessionDto;

  factory SessionDto.fromJson(Map<String, dynamic> json) =>
      _$SessionDtoFromJson(json);
}
