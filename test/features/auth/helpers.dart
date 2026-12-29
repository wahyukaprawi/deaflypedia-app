import 'package:deaflypedia_v2/features/auth/domain/entities/avatar.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/hearing_level.dart';
import 'package:deaflypedia_v2/features/auth/domain/entities/onboarding_data.dart';

const tAvatar = Avatar(id: 'a1', url: 'https://img/a1.png');
const tAvatar2 = Avatar(id: 'a2', url: 'https://img/a2.png');

const tOnboardingData = OnboardingData(
  username: 'Budi',
  age: 12,
  hearingLevel: HearingLevel.severe,
  avatarUrl: 'https://img/a1.png',
);
