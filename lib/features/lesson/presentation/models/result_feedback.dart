import 'package:deaflypedia_v2/core/constants/app_assets.dart';

class ResultFeedback {
  const ResultFeedback({
    required this.title,
    required this.subtitle,
    required this.imageAsset,
  });

  factory ResultFeedback.of({required bool passed}) => passed
      ? const ResultFeedback(
          title: 'Yeay, keren banget!',
          subtitle: 'Kamu berhasil menyelesaikan pelajaran.',
          imageAsset: AppAssets.illustration3,
        )
      : const ResultFeedback(
          title: 'Ayo semangat!',
          subtitle:
              'Yuk ulangi dan capai skor 80% untuk ke\npelajaran selanjutnya.',
          imageAsset: AppAssets.illustration4,
        );

  final String title;
  final String subtitle;
  final String imageAsset;
}
