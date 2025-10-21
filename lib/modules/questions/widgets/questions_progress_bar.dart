import 'package:edu_app/modules/export_ui_imports.dart';
import 'package:edu_app/modules/questions/models/question_model.dart';
import 'package:flutter/material.dart';


class QuestionsProgressBar extends StatefulWidget {
  final int totalSteps;
  final int currentIndex;
  final List<bool> submitted;
  final List<bool> correctAnswers;
  final List<int?> selectedOptions;
  final List<QuestionModel> selectedQuestions;

  const QuestionsProgressBar({
    super.key,
    required this.totalSteps,
    required this.currentIndex,
    required this.submitted,
    required this.correctAnswers,
    required this.selectedOptions,
    required this.selectedQuestions,
  });

  @override
  State<QuestionsProgressBar> createState() => _QuestionsProgressBarState();
}

class _QuestionsProgressBarState extends State<QuestionsProgressBar> {
  final ScrollController _scrollController = ScrollController();

  static  double circleSize = 40.h;
  static const double lineLength = 20;

  @override
  void didUpdateWidget(covariant QuestionsProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      _scrollToCurrentStep();
    }
  }

  void _scrollToCurrentStep() {
    final double itemExtent = circleSize + lineLength;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double targetOffset =
        (widget.currentIndex * itemExtent) - (screenWidth / 2 - circleSize / 2);

    _scrollController.animateTo(
      targetOffset.clamp(
        0.0,
        _scrollController.position.maxScrollExtent,
      ),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: circleSize,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        itemCount: widget.totalSteps,
        itemBuilder: (context, index) {
          final isCurrent = index == widget.currentIndex;
          final isBefore = index < widget.currentIndex;
          final isAfter = index == widget.currentIndex + 1;

          // Default styles
          Color circleColor = Colors.transparent;
          Color borderColor = AppColors.border;
          Color textColor = AppColors.grey;

          if (isBefore && index < widget.selectedOptions.length) {
            final wasCorrect = widget.selectedOptions[index] != null &&
                index < widget.selectedQuestions.length && (widget.selectedQuestions[index].options?[widget.selectedOptions[index] ?? 0].isCorrect ?? false);

            circleColor = wasCorrect ? Colors.green : Colors.red;
            borderColor = circleColor;
            textColor = Colors.white;
          }
          else if (isCurrent && index < widget.selectedQuestions.length) {
            final bool isSubmitted = index < widget.submitted.length
                ? widget.submitted[index]
                : false;
            final bool isCorrect = index < widget.correctAnswers.length
                ? widget.correctAnswers[index]
                : false;

            circleColor = isSubmitted
                ? (isCorrect ? Colors.green : Colors.red)
                : AppColors.primary;
            borderColor = circleColor;
            textColor = Colors.white;
          } else if (isAfter) {
            borderColor = AppColors.primary;
            textColor = AppColors.primary;
          }

          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: circleSize,
                height: circleSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: circleColor,
                  border: Border.all(
                    color: index == widget.totalSteps - 1
                        ? AppColors.amber
                        : borderColor,
                    width: 2,
                  ),
                ),
                child: Center(
                  child: index == widget.totalSteps - 1
                      ? SvgPicture.asset(Assets.images.cupSvg.path)
                      : AutoSizeText(
                          '${index + 1}',
                          style: AppTextStyle.regular.copyWith(
                            color: textColor,
                            fontSize: 16,
                          ),
                        ),
                ),
              ),
              if (index < widget.totalSteps - 1)
                Container(
                  width: lineLength,
                  height: 2,
                  color: borderColor,
                ),
            ],
          );
        },
      ),
    );
  }
}
