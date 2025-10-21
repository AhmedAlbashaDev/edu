import '../../../core/providers/core_providers.dart';
import '../../export_ui_imports.dart';
import '../../home/views/root_view.dart';

class RootHeaderWidget extends ConsumerWidget {
  const RootHeaderWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: EdgeInsets.only(top: 50.h,bottom: 10.h),
      width: double.infinity,
      child: ListTile(
        leading: CircleAvatar(
          radius: 30,
          child: Image.asset("assets/images/visitor2.png"),
        ),
        title: AutoSizeText(
          "مرحباً، ${ref.read(userProvider)?.name}",
          style: AppTextStyle.bold.copyWith(color: AppColors.white),
        ),
        subtitle: AutoSizeText(
          "مرحباً بكم في SAD",
          style: AppTextStyle.regular.copyWith(color: AppColors.white,fontSize: 11),
        ),
        trailing: GestureDetector(
          onTap: () {
            ref.read(rootScaffoldKeyProvider).currentState?.openDrawer();
          },
          child: Container(
            alignment: Alignment.center,
            width: 44.w,
            height: 44.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              border: Border.all(width: 1, color: Colors.white),
            ),
            child: SvgPicture.asset(
              "assets/images/sidebar.svg",
            ),
          ),
        ),
      ),
    );
  }
}
