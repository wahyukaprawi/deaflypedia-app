import 'package:deaflypedia_v2/features/home/domain/entities/category.dart';

class CategoryModel {
  const CategoryModel({
    required this.id,
    required this.iconLockUrl,
    required this.iconUnlockUrl,
  });

  factory CategoryModel.fromFirestore(String id, Map<String, dynamic> json) =>
      CategoryModel(
        id: id,
        iconLockUrl: json['iconLockUrl'] as String? ?? '',
        iconUnlockUrl: json['iconUnlockUrl'] as String? ?? '',
      );

  final String id;
  final String iconLockUrl;
  final String iconUnlockUrl;

  Category toEntity() =>
      Category(id: id, iconLockUrl: iconLockUrl, iconUnlockUrl: iconUnlockUrl);
}
