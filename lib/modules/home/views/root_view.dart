import 'dart:developer';
import 'dart:ui' as ui;
import 'package:dot_curved_bottom_nav/dot_curved_bottom_nav.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:edu_app/modules/home/views/experimental_view.dart';
import 'package:edu_app/modules/home/views/quantitative_view.dart';
import 'package:edu_app/modules/home/views/verbal_view.dart';

import '../../export_ui_imports.dart';
import '../../widgets/side_menu_widget.dart';
import '../../../core/toast_messages.dart';

final pressBackCounter = StateProvider<int>((ref) {
  return 0;
});

final bottomNavigationCurrentIndexStateProvider = StateProvider<int>((ref) => 0);

final rootScaffoldKeyProvider = StateProvider<GlobalKey<ScaffoldState>>((ref) => GlobalKey<ScaffoldState>());

class RootView extends ConsumerStatefulWidget {
  const RootView({super.key, this.initialIndex});

  final int? initialIndex;

  @override
  ConsumerState<RootView> createState() => _RootViewState();
}

class _RootViewState extends ConsumerState<RootView>
    with TickerProviderStateMixin, WidgetsBindingObserver {

  final ScrollController _scrollController = ScrollController();
  
  // List<Widget> pages = [
  //   VerbalView(),
  //   QuantativeView(),
  //   ExperimentalView(),
  //   Container(),
  // ];

  List<Widget> pages = [
    Container(),
    ExperimentalView(),
    QuantativeView(),
    VerbalView(),
  ];

  @override
  void initState() {
    super.initState();
    Future.microtask((){
      ref.read(bottomNavigationCurrentIndexStateProvider.notifier).state = 3;
    });
    getInitialData();
  }

  void getInitialData() {}

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final currentIndex = ref.watch(bottomNavigationCurrentIndexStateProvider);

    return WillPopScope(
      onWillPop: () async {
        if (ref.watch(bottomNavigationCurrentIndexStateProvider) != 0) {
          ref.read(bottomNavigationCurrentIndexStateProvider.notifier).state = 0;
        } else {
          if (ref.watch(pressBackCounter) == 0) {
            ref.read(pressBackCounter.notifier).state++;
            ToastUtil.show(context, 'Press back again to exit'.tr(context: context), type: ToastType.warning);
            return false;
          }
          return true;
        }
        return false;
      },
      child: Scaffold(
        key: ref.read(rootScaffoldKeyProvider),
        backgroundColor: Colors.white,
        extendBody: true,
        drawer: CustomDrawer(),
        body: pages.elementAt(currentIndex),
        bottomNavigationBar: Directionality(
          textDirection: ui.TextDirection.ltr,
          child: DotCurvedBottomNav(
            // margin: EdgeInsets.symmetric(horizontal: 6,vertical: 5),
            scrollController: _scrollController,
            hideOnScroll: false,
            margin: EdgeInsets.zero,
            indicatorColor: Colors.yellow,
            backgroundColor: Theme.of(context).primaryColor,
            animationDuration: const Duration(milliseconds: 300),
            animationCurve: Curves.ease,
            selectedIndex: currentIndex, // Ensure this is set
            indicatorSize: 7,
            borderRadius: 25,
            height: 75,
            onTap: (index) {
              log("index page: $index");
              ref.read(bottomNavigationCurrentIndexStateProvider.notifier).state = index;
            },
            items: [

              bottomNavigationItem(
                currentIndex: currentIndex,
                itemIndex: 0,
                activeIcon: "assets/images/i-status-selectd.svg",
                notActiveIcon: "assets/images/i-Stats.svg",
                label: 'الحالة',
              ),

              bottomNavigationItem(
                currentIndex: currentIndex,
                itemIndex: 1,
                activeIcon: "assets/images/i-Mock-selected.svg",
                notActiveIcon: "assets/images/i-Mock.svg",
                label: 'التجريبي',
              ),

              bottomNavigationItem(
                currentIndex: currentIndex,
                itemIndex: 2,
                activeIcon: "assets/images/i-Quant-selected.svg",
                notActiveIcon: "assets/images/i-Quant.svg",
                label: 'الكمي',
              ),

              bottomNavigationItem(
                currentIndex: currentIndex,
                itemIndex: 3,
                activeIcon: "assets/images/i-Verbal-selected.svg",
                notActiveIcon: "assets/images/i-Verbal.svg",
                label: 'اللفظي',
              ),

            ],
          ),
        ),
      ),
    );
  }

  Widget bottomNavigationItem(
  {
    required int currentIndex,
    required int itemIndex,
    required String activeIcon,
    required String notActiveIcon,
    required String label,
}
      ){
    return Column(
      children: [
        SvgPicture.asset(
          currentIndex == itemIndex
              ? activeIcon
              : notActiveIcon,
          color: Colors.white,
          height: 19.h,
          width: 19.w,
        ),
        AutoSizeText(
            label,
            style: currentIndex == itemIndex
                ? AppTextStyle.bold.copyWith(fontSize: 14,color: AppColors.white)
                : AppTextStyle.regular.copyWith(fontSize: 10,color: AppColors.white)
        ),
        VerticalSpace(space: 3),
      ],
    );
  }
}
