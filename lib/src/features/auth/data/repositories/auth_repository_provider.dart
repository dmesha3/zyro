import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zyro/src/core/network/api_client.dart';
import 'package:zyro/src/core/storage/secure_storage_service.dart';
import 'package:zyro/src/features/auth/data/repositories/api_auth_repository.dart';
import 'package:zyro/src/features/auth/domain/repositories/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return ApiAuthRepository(
    ref.watch(apiClientProvider),
    ref.watch(secureStorageProvider),
  );
});
