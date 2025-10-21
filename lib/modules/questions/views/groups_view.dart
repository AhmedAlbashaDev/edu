import 'dart:async';


import 'package:edu_app/modules/home/models/category_model.dart';

import '../../../core/custom_navigator.dart';
import '../../export_ui_imports.dart';
import '../models/question_model.dart';
import '../utils/question_progress_manager.dart';
import '../view_models/find_mobile_questions_vm.dart';
import 'daily_questions_view.dart';

class GroupsView extends ConsumerStatefulWidget {
  const GroupsView({super.key,required this.categoryModel});

  final CategoryModel categoryModel;

  @override
  ConsumerState createState() => _GroupsViewState(categoryModel);
}

class _GroupsViewState extends ConsumerState<GroupsView> {
  _GroupsViewState(this.categoryModel);

  final CategoryModel categoryModel;


  @override
  void initState() {
    super.initState();
    // Fetch questions when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      load();
    });
  }

  load(){
    ref.read(findMobileQuestionsVMProvider.notifier).find(
      args: {
        'limit': 100, // Get enough questions for all groups
        'offset': 0,
        'where' : {
          'categoryId': categoryModel.id,
          if (categoryModel.section != null) 'sectionId': categoryModel.section?.id,
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    final vmState = ref.watch(findMobileQuestionsVMProvider);

    return Scaffold(
      body: Stack(
        children: <Widget>[
          Image.asset(
            "assets/images/background.png",
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Column(
            children: [
              VerticalSpace(space: 55),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(onPressed: (){
                    Navigator.pop(context);
                  } , icon: Icon(Icons.arrow_back_rounded,color: AppColors.white,size: 30,)),
                  AutoSizeText(
                    categoryModel.section?.name ?? '',
                    style: AppTextStyle.bold.copyWith(color: AppColors.white,fontSize: 20),
                  ),
                  Container(
                    width: 50.w,
                  )
                ],
              ),
              VerticalSpace(space: 15),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        VerticalSpace(space: 10),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.lightBlue,
                            borderRadius: BorderRadius.circular(10)
                          ),
                          padding: EdgeInsets.all(16),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              AutoSizeText(
                                  categoryModel.name ?? "",
                                  style: AppTextStyle.regular.copyWith(fontSize: 18,color: AppColors.primary),
                              ),
                              const SizedBox(height: 6),
                              AutoSizeText(
                                "اختر اليوم لبدء الأسئلة الخاصة بك.",
                                textAlign: TextAlign.center,
                                style: AppTextStyle.regular.copyWith(fontSize: 14,color: AppColors.grey),
                              ),
                            ],
                          ),
                        ),
                        VerticalSpace(space: 10),
                        ?vmState.whenOrNull(
                          loading: () => Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primary,
                            ),
                          ),
                          success: (scheduledData) {
                            final schedule = scheduledData as Map<String, List<QuestionModel>>;
                            // Flatten all questions from the schedule
                            final allQuestions = schedule.values.expand((questions) => questions).toList();

                            return _buildGroupsContent(context, allQuestions);
                          },
                          error: (error) => Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.error_outline,
                                  size: 64,
                                  color: AppColors.error,
                                ),
                                SizedBox(height: 16.h),
                                Text(
                                  'Error loading questions',
                                  style: AppTextStyle.medium.copyWith(
                                    color: AppColors.error,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                Text(
                                  error.errorMessage ?? 'Unknown error',
                                  style: AppTextStyle.regular.copyWith(
                                    color: AppColors.grey,
                                    fontSize: 14,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 16.h),
                                ElevatedButton(
                                  onPressed: () {
                                    load();
                                  },
                                  child: Text('Retry'),
                                ),
                              ],
                            ),
                          ),
                        ),
                        VerticalSpace(space: 2),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGroupsContent(BuildContext context, List<QuestionModel> questions) {
    final groups = QuestionProgressManager.getAllGroupsProgress(questions);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Groups
        ...groups.map((group) => _buildGroupCard(context, group)),
      ],
    );
  }

  Widget _buildGroupCard(BuildContext context, GroupProgress group) {
    final isGroupUnlocked = group.status == GroupStatus.unlocked;
    final isGroupCompleted = group.status == GroupStatus.completed;

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isGroupUnlocked ? AppColors.primary : AppColors.grey.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Group Header
          Row(
            children: [
              Text(
                'المجموعة ${group.groupNumber}',
                style: AppTextStyle.bold.copyWith(
                  color: isGroupUnlocked ? AppColors.primary : AppColors.grey,
                  fontSize: 16,
                ),
              ),
              Spacer(),
              if (group.hasTrophy)
                Icon(
                  Icons.emoji_events,
                  color: Colors.amber,
                  size: 24,
                )
              else
                Icon(
                  Icons.emoji_events,
                  color: AppColors.grey,
                  size: 24,
                ),
            ],
          ),

          VerticalSpace(space: 20),
          // Days Grid
          GridView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 1.5,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: group.days.length,
            itemBuilder: (context, index) {
              final day = group.days[index];
              return _buildDayButton(context, group.groupNumber, day);
            },
          ),
          VerticalSpace(space: 10),
        ],
      ),
    );
  }

  Widget _buildDayButton(BuildContext context, int groupNumber, DayProgress day) {
    final isDayUnlocked = day.status == DayStatus.unlocked;
    final isDayCompleted = day.status == DayStatus.completed;
    final isDayLocked = day.status == DayStatus.locked;

    Color backgroundColor;
    Color textColor;

    if (isDayCompleted) {
      backgroundColor = AppColors.primary;
      textColor = AppColors.white;
    } else if (isDayUnlocked) {
      backgroundColor = AppColors.primary.withOpacity(0.1);
      textColor = AppColors.primary;
    } else {
      backgroundColor = AppColors.grey.withOpacity(0.1);
      textColor = AppColors.grey;
    }

    return GestureDetector(
      onTap: isDayLocked ? null : () {
        _onDayTap(context, groupNumber, day.dayNumber, day.questions);
      },
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isDayUnlocked ? AppColors.primary : AppColors.grey.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            'اليوم ${_getDayName(day.dayNumber)}',
            style: AppTextStyle.medium.copyWith(
              color: textColor,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  String _getDayName(int dayNumber) {
    switch (dayNumber) {
      case 1: return 'الأول';
      case 2: return 'الثاني';
      case 3: return 'الثالث';
      case 4: return 'الرابع';
      case 5: return 'الخامس';
      case 6: return 'السادس';
      case 7: return 'السابع';
      default: return '$dayNumber';
    }
  }

  void _onDayTap(BuildContext context, int groupNumber, int dayNumber, List<QuestionModel> questions) {
    if (questions.isEmpty) return;

    // Navigate to questions screen
    CustomNavigator.push(context, DailyQuestionsView(
      title: 'اليوم ${_getDayName(dayNumber)}',
      groupNumber: groupNumber,
      dayNumber: dayNumber,
      questions: questions,
    ));

    // For now, show a dialog
    // showDialog(
    //   context: context,
    //   builder: (context) => AlertDialog(
    //     title: Text('Group $groupNumber - Day $dayNumber'),
    //     content: Text('${questions.length} questions available'),
    //     actions: [
    //       TextButton(
    //         onPressed: () => Navigator.pop(context),
    //         child: Text('Close'),
    //       ),
    //       TextButton(
    //         onPressed: () {
    //           Navigator.pop(context);
    //           // Mark day as completed for demo
    //           QuestionProgressManager.markDayCompleted(groupNumber, dayNumber);
    //         },
    //         child: Text('Complete Day'),
    //       ),
    //     ],
    //   ),
    // );
  }
}
