import 'package:deaflypedia_v2/config/routes/app_routes.dart';
import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/core/di/injection.dart';
import 'package:deaflypedia_v2/core/util/text_format.dart';
import 'package:deaflypedia_v2/features/lesson/domain/entities/lesson.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson_list/lesson_list_cubit.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/models/lesson_args.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/list/lesson_card.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/list/lesson_list_skeleton.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/list/lesson_path.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/widgets/list/lesson_text_styles.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class LessonListPage extends StatelessWidget {
  const LessonListPage({required this.categoryId, super.key});

  final String categoryId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<LessonListCubit>()..start(categoryId),
      child: LessonListView(categoryId: categoryId),
    );
  }
}

class LessonListView extends StatelessWidget {
  const LessonListView({required this.categoryId, super.key});

  final String categoryId;

  void _open(BuildContext context, Lesson lesson) {
    if (lesson.isLocked) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Pelajaran masih terkunci')));
      return;
    }
    context.push(
      AppRoutes.lesson,
      extra: LessonArgs(
        categoryId: categoryId,
        lessonId: lesson.id,
        lessonTitle: lesson.title,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: BlocBuilder<LessonListCubit, LessonListState>(
        builder: (context, state) {
          if (state.errorMessage case final message?) {
            return Center(child: Text(message));
          }
          final lessons = state.lessons;
          return SingleChildScrollView(
            child: Stack(
              children: [
                Container(
                  height: MediaQuery.sizeOf(context).height * 0.45,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppAssets.bgLesson),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Column(
                  children: [
                    const SizedBox(height: 50),
                    Padding(
                      padding: const EdgeInsets.only(left: 15),
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: InkWell(
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () => context.pop(),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 26,
                            color: AppColors.white,
                            semanticLabel: 'Kembali',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Kosakata\n ${capitalizeWords(categoryId)}',
                      style: LessonListTextStyles.header,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 120),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.only(
                        left: 25,
                        right: 25,
                        bottom: 25,
                        top: 12.5,
                      ),
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(35),
                          topRight: Radius.circular(35),
                        ),
                      ),
                      child: lessons == null
                          ? const LessonListSkeleton()
                          : LessonPath(
                              itemCount: lessons.length,
                              isCompleted: (i) => lessons[i].isCompleted,
                              itemBuilder: (i) => LessonCard(
                                lesson: lessons[i],
                                onTap: () => _open(context, lessons[i]),
                              ),
                            ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
