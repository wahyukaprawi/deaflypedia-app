import 'package:deaflypedia_v2/features/auth/domain/usecases/get_avatars_usecase.dart';
import 'package:deaflypedia_v2/features/profile/domain/usecases/delete_account_usecase.dart';
import 'package:deaflypedia_v2/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:deaflypedia_v2/features/profile/domain/usecases/update_avatar_usecase.dart';
import 'package:deaflypedia_v2/features/profile/domain/usecases/update_profile_usecase.dart';
import 'package:mocktail/mocktail.dart';

class MockGetProfile extends Mock implements GetProfileUseCase {}

class MockUpdateProfile extends Mock implements UpdateProfileUseCase {}

class MockUpdateAvatar extends Mock implements UpdateAvatarUseCase {}

class MockDeleteAccount extends Mock implements DeleteAccountUseCase {}

class MockGetAvatars extends Mock implements GetAvatarsUseCase {}
