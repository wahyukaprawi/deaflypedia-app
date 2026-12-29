import 'package:deaflypedia_v2/features/home/domain/entities/category.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/category_progress.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/user_stats.dart';

const tStats = UserStats(
  username: 'budi santoso',
  xp: 120,
  streak: 3,
  isyarat: 9,
);

const tCategoryA = Category(
  id: 'orang & keluarga',
  iconLockUrl: '',
  iconUnlockUrl: '',
);
const tCategoryB = Category(id: 'warna', iconLockUrl: '', iconUnlockUrl: '');

const tProgress = [
  CategoryProgress(
    category: tCategoryA,
    completed: 1,
    total: 3,
    isLocked: false,
  ),
  CategoryProgress(
    category: tCategoryB,
    completed: 0,
    total: 3,
    isLocked: true,
  ),
];
