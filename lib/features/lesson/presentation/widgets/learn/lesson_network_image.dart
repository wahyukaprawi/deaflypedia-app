import 'package:deaflypedia_v2/core/widgets/shimmer/app_shimmer.dart';
import 'package:material_ui/material_ui.dart';

class LessonNetworkImage extends StatelessWidget {
  const LessonNetworkImage({required this.url, super.key});

  final String url;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: BoxFit.cover,
      width: double.infinity,
      loadingBuilder: (context, child, progress) => progress == null
          ? child
          : const AppShimmer(
              child: ShimmerBox(
                width: double.infinity,
                height: double.infinity,
                radius: 0,
              ),
            ),
      errorBuilder: (context, error, stackTrace) =>
          const Center(child: Text('Gagal memuat GIF')),
    );
  }
}
