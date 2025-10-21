import '../../export_ui_imports.dart';

class CustomOptionButton extends ConsumerWidget {
  const CustomOptionButton({super.key,required this.value,required this.label,this.trailing,required this.onTap,required this.onChanged,this.subLabel,this.height,this.optionId,});

  final dynamic value;
  final dynamic optionId;
  final String label;
  final double? height;
  final String? subLabel;
  final Widget? trailing;
  final ValueChanged<String?> onChanged;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            border: Border.all(color: value == label ? AppColors.primary : AppColors.border,width: 1),
            borderRadius: BorderRadius.circular(10)
        ),
        height: height,
        padding: EdgeInsets.symmetric(horizontal: 5,vertical: 10),
        margin: EdgeInsets.all(5.h),
        child: Row(
          children: [
            SizedBox(width: 5,),
            SizedBox(
              height: 25,
              child: Radio<String>(
                onChanged: onChanged,
                value: label,
                groupValue: value,
                activeColor: AppColors.primary,
                side: BorderSide(
                    color: value == label ? AppColors.primary : AppColors.border,
                    width: 2
                ),
              ),
            ),
            subLabel == null
                ? AutoSizeText(
              label,
              style: AppTextStyle.bold.copyWith(fontSize: 14),
            )
                : Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 5,),
                  AutoSizeText(
                    label,
                    style: AppTextStyle.regular.copyWith(fontSize: 14),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: AutoSizeText(
                      subLabel!,
                      style: AppTextStyle.regular.copyWith(fontSize: 13,color: AppColors.border2),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 5,),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 5),
                child: trailing ?? Container(),
              ),
            )
          ],
        ),
      ),
    );
  }
}
