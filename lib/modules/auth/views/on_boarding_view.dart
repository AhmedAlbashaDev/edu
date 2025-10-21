import 'package:easy_localization/easy_localization.dart';
import 'package:edu_app/core/custom_navigator.dart';
import 'package:edu_app/core/custom_spaces.dart';
import 'package:edu_app/services/local_storage.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '../../export_ui_imports.dart';
import '../../mock_test/views/start_mock_test_view.dart';

class OnBoardingView extends ConsumerStatefulWidget {
  const OnBoardingView({super.key});

  @override
  ConsumerState createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends ConsumerState<OnBoardingView> {

  final introKey = GlobalKey<IntroductionScreenState>();

  @override
  void initState() {
    Future.microtask((){
      ref.read(localStorageProvider).set('is_onboarding_viewed', 'true');
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        actions: [
          TextButton(
              onPressed: (){
                CustomNavigator.pushAndRemoveUntil(context, StartMockTestView());
              },
              child: AutoSizeText(
              'تخطي',
                style: AppTextStyle.regular.copyWith(color: AppColors.grey),
            )
          )
        ],
      ),
      body: IntroductionScreen(
        key: introKey,
        globalBackgroundColor: AppColors.white,
        allowImplicitScrolling: false,
        pages: [
          pageViewModel(title: "طريقك نحو", subTitle: "النجاح في القدرات!", description: "أتقن اللفظ والرياضيات مع دروس مُنظّمة أو تمارين مُتكاملة. ابدأ الآن وتابع تقدمك!", image: Assets.images.splash3.path),
          pageViewModel(title: "التعلم الذكي،", subTitle: " نتائج أفضل!", description: "شاهد مقاطع فيديو قصيرة، واقرأ تفسيرات سهلة، وحل أسئلة مستهدفة - أو تعامل مع أكثر من 25000 سؤال تدريبي!", image: Assets.images.splash2.path),
          pageViewModel(title: "اجتز امتحان", subTitle: "القدرات بنجاح!", description: "أجرِ اختبارًا تشخيصيًا سريعًا واحصل على خطة دراسية مُخصصة. ابنِ أساسياتك أو تدرب على أسئلة امتحان حقيقية!", image: Assets.images.splash1.path),
        ],
        onDone: (){
          CustomNavigator.pushAndRemoveUntil(context, StartMockTestView());
        },
        onSkip: (){}, // You can override onSkip callback
        showSkipButton: true,
        skipOrBackFlex: 0,
        nextFlex: 0,
        showBackButton: true,
        back: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
                border: Border.all(width: 1,color: AppColors.border),
                borderRadius: BorderRadius.circular(26)),
            child: Icon(Icons.arrow_back,color: AppColors.black,)),
        skip: SizedBox(),
        next: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                border:
                Border.all(width: 1, color: Theme.of(context).primaryColor),
                borderRadius: BorderRadius.circular(26)),
            child: const Icon(Icons.arrow_forward, color: Colors.white)),
        done: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                border:
                Border.all(width: 1, color: Theme.of(context).primaryColor),
                borderRadius: BorderRadius.circular(26)),
            child: const Icon(
              Icons.arrow_forward,
              color: Colors.white,
            )),
        curve: Curves.fastLinearToSlowEaseIn,
        // controlsMargin: const EdgeInsets.all(16),
        // controlsPadding: kIsWeb
        //     ? const EdgeInsets.all(12.0)
        //     : const EdgeInsets.fromLTRB(8.0, 4.0, 8.0, 4.0),
        dotsFlex: 3,
        dotsDecorator: DotsDecorator(
          size: Size(22.w, 4.h),
          color: Color(0xFFBDBDBD),
          activeSize: Size(42.w, 4.48.h),
          colors: [AppColors.border,AppColors.border,AppColors.border,],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(2.0)),
          ),
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(2.0)),
          ),
        ),
        // dotsContainerDecorator: ShapeDecoration(
        // color: Color(0xFFFFFFFF),
        // shape: RoundedRectangleBorder(
        //   borderRadius: BorderRadius.all(Radius.circular(8.0)

        // ),
        // ),
      ),
    );
  }

  PageViewModel pageViewModel({required String title,required String subTitle,required String description,required String image}) {
    return PageViewModel(
      titleWidget: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        width: double.infinity,
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AutoSizeText(
              title,
              style: AppTextStyle.regular.copyWith(color: AppColors.primary,fontSize: 32),
            ),
            AutoSizeText(
              subTitle,
              style: AppTextStyle.bold.copyWith(color: AppColors.primary,fontSize: 32),
            ),
            VerticalSpace(space: 15),
            AutoSizeText(
              description,
              style: AppTextStyle.regular.copyWith(color: AppColors.grey2),
            )
          ],
        ),
      ),
      body: '',
      image: SvgPicture.asset(image,width: 356.5.w,height: 300.h,),
      decoration: PageDecoration(
        pageMargin: EdgeInsets.only(top: 90.h),
        titleTextStyle: TextStyle(fontSize: 28.0, fontWeight: FontWeight.w700),
        bodyPadding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
        pageColor: AppColors.white,
        imagePadding: EdgeInsets.zero,
      ),
    );
  }
}
