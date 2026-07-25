import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/di/providers.dart';
import '../../data/user_profile_dao.dart';
import '../../data/profile_dao.dart';
import '../../domain/cycle_entities.dart';

/// UserProfileDao provider
final userProfileDaoProvider = Provider<UserProfileDao>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return UserProfileDao(db);
});

final userProfileStreamProvider = StreamProvider<UserProfile>((ref) {
  final dao = ref.watch(userProfileDaoProvider);
  return dao.watchProfile();
});

/// ProfileDao provider for the extended sub-profiles
final profileDaoProvider = Provider<ProfileDao>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return ProfileDao(db);
});
