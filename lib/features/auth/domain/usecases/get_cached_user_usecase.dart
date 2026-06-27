import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

/// Powers the "auto-navigate to home if already logged in" requirement.
class GetCachedUserUseCase {
  final AuthRepository repository;
  GetCachedUserUseCase(this.repository);

  Future<UserEntity?> call() => repository.getCachedUser();
}
