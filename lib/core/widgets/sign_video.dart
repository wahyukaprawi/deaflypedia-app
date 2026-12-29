import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/widgets/shimmer/app_shimmer.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

class SignVideo extends StatefulWidget {
  const SignVideo({
    required this.url,
    this.height = 275,
    this.iconSize = 32,
    super.key,
  });

  final String url;
  final double height;
  final double iconSize;

  @override
  State<SignVideo> createState() => _SignVideoState();
}

class _SignVideoState extends State<SignVideo> {
  late VideoPlayerController _controller;
  bool _muted = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  @override
  void didUpdateWidget(covariant SignVideo oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.url != widget.url) {
      _controller.dispose();
      _muted = true;
      _failed = false;
      _init();
    }
  }

  void _init() {
    final controller = VideoPlayerController.networkUrl(Uri.parse(widget.url));
    _controller = controller;
    controller.initialize().then(
      (_) {
        if (!mounted || _controller != controller) return;
        controller
          ..setLooping(true)
          ..setVolume(0)
          ..play();
        setState(() {});
      },
      onError: (Object _) {
        if (mounted && _controller == controller) {
          setState(() => _failed = true);
        }
      },
    );
  }

  void _toggleMute() {
    setState(() => _muted = !_muted);
    _controller.setVolume(_muted ? 0 : 1);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_failed || _controller.value.hasError) {
      return const Center(child: Text('Gagal memuat GIF'));
    }
    if (!_controller.value.isInitialized) {
      return AppShimmer(
        child: ShimmerBox(
          width: double.infinity,
          height: widget.height,
          radius: 0,
        ),
      );
    }
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        SizedBox(
          width: double.infinity,
          height: widget.height,
          child: FittedBox(
            fit: BoxFit.cover,
            clipBehavior: Clip.hardEdge,
            child: SizedBox(
              width: _controller.value.size.width,
              height: _controller.value.size.height,
              child: VideoPlayer(_controller),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(10),
          child: IconButton(
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            tooltip: _muted ? 'Nyalakan suara' : 'Matikan suara',
            icon: Icon(
              _muted ? Icons.volume_off : Icons.volume_up,
              color: AppColors.white,
              size: widget.iconSize,
            ),
            onPressed: _toggleMute,
          ),
        ),
      ],
    );
  }
}
