import 'package:deaflypedia_v2/features/home/domain/entities/category.dart';
import 'package:deaflypedia_v2/features/home/domain/entities/category_progress.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const a = Category(id: 'a', iconLockUrl: '', iconUnlockUrl: '');
  const b = Category(id: 'b', iconLockUrl: '', iconUnlockUrl: '');
  const c = Category(id: 'c', iconLockUrl: '', iconUnlockUrl: '');

  test('kategori pertama selalu terbuka, berikutnya terkunci jika sebelumnya belum selesai', () {
    final result = CategoryProgress.build(
      [a, b, c],
      {
        'a': [true, true, true],
        'b': [true, false, false],
        'c': [false, false, false],
      },
    );

    expect(result.map((r) => r.isLocked), [false, false, true]);
    expect(result[1].progress, closeTo(1 / 3, 1e-9));
    expect(result[0].hasProgress, isTrue);
    expect(result[2].hasProgress, isFalse);
  });

  test(
    'kategori sebelumnya tanpa data progress → tidak mengunci (sama dengan V1)',
    () {
      final result = CategoryProgress.build([a, b], const {});

      expect(result.map((r) => r.isLocked), [false, false]);
      expect(result.first.progress, 0);
    },
  );
}
