

import 'package:edu_app/modules/home/views/root_view.dart';

import '../../../core/providers/core_providers.dart';
import '../../auth/widgets/root_header_widget.dart';
import '../../export_ui_imports.dart';
import '../../widgets/side_menu_widget.dart';
import '../models/category_model.dart';
import '../view_models/find_mobile_categories_vm.dart';

class ExperimentalView extends ConsumerStatefulWidget {
  const ExperimentalView({super.key});

  @override
  ConsumerState createState() => _ExperimentalViewState();
}

class _ExperimentalViewState extends ConsumerState<ExperimentalView> {

  final String sectionId = '1dc519ad-5d17-4a32-8bae-929bfa562e16';

  @override
  void initState() {
    super.initState();
    // Fetch categories on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      load();
    });
  }

  void load(){
    ref.read(findMobileCategoriesVMProvider(sectionId).notifier).find();
  }

  @override
  Widget build(BuildContext context) {
    final vmState = ref.watch(findMobileCategoriesVMProvider(sectionId));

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
              RootHeaderWidget(),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: RefreshIndicator(
                    onRefresh: () async {
                      load();
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        VerticalSpace(space: 10),
                        SizedBox(
                          width: 356.w,
                          height: 198.h,
                          child: SvgPicture.asset(
                            "assets/images/offer.svg",
                          ),
                        ),
                        VerticalSpace(space: 2),
                        // Categories Grid View
                        ?vmState.whenOrNull(
                          success: (data) {
                            final categories = data as List<CategoryModel>;
                            if(categories.isEmpty){
                              return Expanded(
                                child: Center(
                                    child: AutoSizeText(
                                      'لم يتم العثور علي اي بيانات',
                                      style: AppTextStyle.medium,
                                    )
                                ),
                              );
                            }
                            return Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20.w),
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  final crossAxisCount = constraints.maxWidth > 600 ? 3 : 2;
                                  return GridView.builder(
                                    itemCount: categories.length,
                                    shrinkWrap: true,
                                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: crossAxisCount,

                                      crossAxisSpacing: 5,
                                      mainAxisSpacing: 5,
                                    ),
                                    itemBuilder: (context, index) {

                                      final category = categories[index];
                                      return SizedBox(
                                        height: 189.h,
                                        width: 173.w,
                                        child: Card(
                                          color: Colors.white,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10), // Rounded corners
                                          ),
                                          elevation: .2,
                                          child: Column(
                                            children: [
                                              Image.asset(
                                                "assets/images/1.png",
                                                height: 120,
                                                width: 162,
                                                fit: BoxFit.contain,
                                              ),
                                              SizedBox(
                                                height: 10,
                                              ),
                                              AutoSizeText(
                                                category.name ?? '',
                                                style: AppTextStyle.bold.copyWith(fontSize: 14),
                                              ),
                                              SizedBox(
                                                height: 10,
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                            );
                          },
                          loading: () => Expanded(
                            child: Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          error: (error) => Center(
                            child: AutoSizeText(
                              'Error loading categories',
                              style: AppTextStyle.regular.copyWith(
                                color: AppColors.error,
                              ),
                            ),
                          ),
                        ),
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
}
