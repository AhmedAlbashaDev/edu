import 'package:easy_localization/easy_localization.dart';
import 'package:edu_app/modules/questions/widgets/option_widget.dart';
import 'package:edu_app/modules/questions/widgets/questions_progress_bar.dart';

import '../../export_ui_imports.dart';
import '../models/question_model.dart';

enum QuestionDifficulty { EASY, MEDIUM, HARD }

final currentQuestionDifficultyProvider = StateProvider<QuestionDifficulty>((
  ref,
) {
  return QuestionDifficulty.MEDIUM;
});

final currentQuestionProvider = StateProvider<QuestionModel?>((ref) {
  return null;
});

final selectedQuestionOptionProvider =
    StateProvider.family<OptionModel?, dynamic>((ref, questionId) {
      return null;
    });

class DailyQuestionsView extends ConsumerStatefulWidget {
  const DailyQuestionsView({
    super.key,
    required this.groupNumber,
    required this.dayNumber,
    required this.questions,
    required this.title,
  });

  final dynamic title;
  final dynamic groupNumber;
  final dynamic dayNumber;
  final List<QuestionModel> questions;

  @override
  ConsumerState createState() => _DailyQuestionsViewState(
    groupNumber: groupNumber,
    dayNumber: dayNumber,
    questions: questions,
    title: title,
  );
}

class _DailyQuestionsViewState extends ConsumerState<DailyQuestionsView> {
  final dynamic title;
  final dynamic groupNumber;
  final dynamic dayNumber;
  final List<QuestionModel> questions;
  _DailyQuestionsViewState({
    required this.groupNumber,
    required this.dayNumber,
    required this.questions,
    required this.title,
  });

  @override
  void initState() {
    Future.microtask(() {
      ref.read(currentQuestionProvider.notifier).state = questions[0];
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    QuestionModel? currentQuestion = ref.watch(currentQuestionProvider);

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
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(
                      Icons.arrow_back_rounded,
                      color: AppColors.white,
                      size: 30,
                    ),
                  ),
                  AutoSizeText(
                    title ?? '',
                    style: AppTextStyle.bold.copyWith(
                      color: AppColors.white,
                      fontSize: 20,
                    ),
                  ),
                  Container(width: 50.w),
                ],
              ),
              VerticalSpace(space: 15),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      VerticalSpace(space: 10),
                      QuestionsProgressBar(
                        totalSteps: questions.length,
                        currentIndex: -1,
                        submitted: [],
                        correctAnswers: [],
                        selectedOptions: [],
                        selectedQuestions: [],
                      ),
                      VerticalSpace(space: 10),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: AppColors.lightBlue,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                padding: EdgeInsets.symmetric(horizontal: 20.w),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    VerticalSpace(space: 10),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: AutoSizeText(
                                            "نص السؤال",
                                            style: AppTextStyle.bold.copyWith(
                                              fontSize: 18,
                                              color: AppColors.primary,
                                            ),
                                          ),
                                        ),

                                        CustomButton(
                                          onPressed: () {},
                                          textColor: AppColors.border,
                                          bgColor: AppColors.lightBlue,
                                          icon: SvgPicture.asset(
                                            Assets.images.notebook.path,
                                          ),
                                          width: 36.w,
                                          height: 36.h,
                                        ),
                                        CustomButton(
                                          onPressed: () {},
                                          textColor: AppColors.border,
                                          bgColor: AppColors.lightBlue,
                                          icon: SvgPicture.asset(
                                            Assets.images.hint.path,
                                          ),
                                          width: 36.w,
                                          height: 36.h,
                                        ),
                                        Tooltip(
                                          triggerMode: TooltipTriggerMode.tap,
                                          message: currentQuestion?.hint ?? '',
                                          margin: EdgeInsets.symmetric(
                                            horizontal: 16,
                                          ),
                                          showDuration: Duration(seconds: 3),
                                          child: CustomButton(
                                            onPressed: null,
                                            isTooltip: true,
                                            textColor: AppColors.border,
                                            bgColor: AppColors.lightBlue,
                                            icon: SvgPicture.asset(
                                              Assets.images.hint.path,
                                            ),
                                            width: 36.w,
                                            height: 36.h,
                                          ),
                                        ),
                                      ],
                                    ),
                                    VerticalSpace(space: 10),
                                    AutoSizeText(
                                      currentQuestion?.text ?? '',
                                      style: AppTextStyle.regular.copyWith(
                                        fontSize: 14,
                                        color: AppColors.grey,
                                      ),
                                    ),
                                    VerticalSpace(space: 15),
                                  ],
                                ),
                              ),
                              VerticalSpace(space: 15),
                              ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                padding: EdgeInsets.zero,
                                itemCount: currentQuestion?.options?.length,
                                itemBuilder: (context, index) {
                                  final option =
                                  currentQuestion?.options?[index];

                                  return CustomOptionButton(
                                    value: ref
                                        .watch(
                                      selectedQuestionOptionProvider(
                                        currentQuestion?.id,
                                      ),
                                    )
                                        ?.text,
                                    label: option?.text ?? '',
                                    subLabel: option?.explanation,
                                    onTap: () {
                                      ref.read(selectedQuestionOptionProvider(currentQuestion?.id).notifier).state = option;
                                      // ref.read(currentQuestionProvider.notifier).state = currentQuestion;
                                    },
                                    onChanged: (value) {
                                      ref.read(selectedQuestionOptionProvider(currentQuestion?.id).notifier).state = option;
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      VerticalSpace(space: 10),
                      Row(
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.border)
                            ),
                            child: IconButton(
                              onPressed: () {
                                // CustomNavigator.pushReplacement(context, LoginView());
                              },
                              icon: RotatedBox(
                                quarterTurns:  context.locale.languageCode == 'ar' ? 0 : 2,
                                child: Icon(
                                  Icons.keyboard_backspace_rounded,
                                  color: AppColors.grey2,
                                  size: 30,
                                ),
                              ),
                            ),
                          ),
                          HorizontalSpace(space: 5),
                          Expanded(
                            child: CustomButton(onPressed: (){},text: 'ارسال', textColor: AppColors.white, bgColor: AppColors.primary),
                          ),
                          HorizontalSpace(space: 5),
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.primary)
                            ),
                            child: IconButton(
                              onPressed: () {
                                // CustomNavigator.pushReplacement(context, LoginView());
                              },
                              icon: RotatedBox(
                                quarterTurns:  context.locale.languageCode == 'ar' ? 2 : 0,
                                child: Icon(
                                  Icons.keyboard_backspace_rounded,
                                  color: AppColors.primary,
                                  size: 30,
                                ),
                              ),
                            ),
                          ),
                        ]
                      ),
                      VerticalSpace(space: 10),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
