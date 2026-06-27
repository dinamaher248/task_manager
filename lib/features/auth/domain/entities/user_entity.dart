import 'package:equatable/equatable.dart';

/// The authenticated SOL user. `role`/`country`/`phone` are only populated
/// for users who came through the Register flow.
class UserEntity extends Equatable {
  final String id;
  final String fullName;
  final String email;
  final String token;

  const UserEntity({
    required this.id,
    required this.fullName,
    required this.email,
    required this.token,
  });

  @override
  List<Object?> get props => [id, fullName, email, token];
}
