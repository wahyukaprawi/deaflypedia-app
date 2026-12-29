import 'package:material_ui/material_ui.dart';

class CategoryGrid extends StatelessWidget {
  const CategoryGrid({
    required this.itemCount,
    required this.itemBuilder,
    super.key,
  });

  final int itemCount;
  final Widget Function(int index) itemBuilder;

  @override
  Widget build(BuildContext context) {
    if (itemCount == 0) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [itemBuilder(0)],
        ),
        for (var start = 1; start < itemCount; start += 2)
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Row(
              children: [
                for (var i = start; i < start + 2; i++)
                  Expanded(
                    child: i < itemCount
                        ? itemBuilder(i)
                        : const SizedBox(width: 90),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
