import 'package:equatable/equatable.dart';

class Category extends Equatable {
  const Category({
    required this.id,
    required this.iconLockUrl,
    required this.iconUnlockUrl,
  });

  final String id;
  final String iconLockUrl;
  final String iconUnlockUrl;

  @override
  List<Object?> get props => [id, iconLockUrl, iconUnlockUrl];
}
