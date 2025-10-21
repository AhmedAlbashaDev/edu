

import 'package:edu_app/modules/questions/views/groups_view.dart';
import '../../../core/custom_navigator.dart';
import '../../auth/widgets/root_header_widget.dart';
import '../view_models/find_mobile_categories_vm.dart';
import '../models/category_model.dart';

import '../../export_ui_imports.dart';

class VerbalView extends ConsumerStatefulWidget {
  const VerbalView({super.key});

  @override
  ConsumerState createState() => _VerbalViewState();
}

class _VerbalViewState extends ConsumerState<VerbalView> {

  final String sectionId = '28414309-5e02-462f-9bbb-939418389190';

  List<CategoryModel> fakeData = [
    CategoryModel(id: '1', name: 'Category 1'),
    CategoryModel(id: '1', name: 'Category 1'),
    CategoryModel(id: '1', name: 'Category 1'),
    CategoryModel(id: '1', name: 'Category 1'),
    CategoryModel(id: '1', name: 'Category 1'),
    CategoryModel(id: '1', name: 'Category 1'),
  ];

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
                  padding: const EdgeInsets.symmetric(horizontal: 20,),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(30))
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      VerticalSpace(space: 20),
                      SizedBox(
                        width: 356.w,
                        height: 198.h,
                        child: SvgPicture.asset(
                          "assets/images/offer.svg",
                        ),
                      ),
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
                          return Expanded(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20.w),
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  final crossAxisCount = constraints.maxWidth > 600 ? 3 : 2;
                                  return RefreshIndicator(
                                    onRefresh: () async {
                                      load();
                                    },
                                    child: Expanded(
                                      child: GridView.builder(
                                        itemCount: categories.length,
                                        physics: BouncingScrollPhysics(),
                                        shrinkWrap: true,
                                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: crossAxisCount,
                                          crossAxisSpacing: 5,
                                          mainAxisSpacing: 5,
                                        ),
                                        itemBuilder: (context, index) {

                                          final category = categories[index];
                                          return CategoryCard(category: category);
                                        },
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        },
                        loading: () {
                          return Expanded(
                            child: Center(
                              child: CircularProgressIndicator(color: AppColors.primary,),
                            ),
                          );
                        },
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
            ],
          ),
        ],
      ),
    );
  }
}


class CategoryCard extends ConsumerWidget {
  const CategoryCard({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InkWell(
      onTap: (){
        CustomNavigator.push(context, GroupsView(categoryModel: category,));
      },
      child: SizedBox(
        height: 189.h,
        width: 173.w,
        child: Card(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10), // Rounded corners
          ),
          clipBehavior: Clip.antiAlias,
          elevation: .2,
          child: Column(
            children: [
              Image.asset(
                "assets/images/1.png",
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              SizedBox(
                height: 10,
              ),
              AutoSizeText(
                category.name ?? '',
                style: AppTextStyle.bold.copyWith(fontSize: 14),
              ),
              SizedBox(
                height: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}