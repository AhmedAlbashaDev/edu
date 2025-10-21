import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import '../../../core/providers/graphql_network_provider.dart';
import '../../../models/response_state.dart';
import '../queries/find_mobile_categories_query.dart';
import '../../../core/custom_exception.dart';
import '../models/category_model.dart';

final findMobileCategoriesVMProvider =
    StateNotifierProvider.family<FindMobileCategoriesViewModel, ResponseState,String>((ref,sectionId) {
  return FindMobileCategoriesViewModel(ref,sectionId: sectionId);
});

class FindMobileCategoriesViewModel extends StateNotifier<ResponseState> {
  final Ref ref;
  final String sectionId;

  FindMobileCategoriesViewModel(this.ref,{required this.sectionId}) : super(const ResponseState.idle());

  Future<void> find() async {
    state = const ResponseState.loading();

    await Future.delayed(Duration(seconds: 2));

    try {
      final client = ref.read(graphQLClientNetworkProvider);

      final result = await client.query(
        QueryOptions(
          document: gql(findMobileCategoriesQuery),
          variables: {
            "args": {
              "where": {
                "sectionId": sectionId,
              }
            }
          },
        ),
      );

      if (result.hasException) {
        final message = handleExceptionMessage(result.exception);
        state = ResponseState.error(
          CustomException(
            errorStatusCode: 400,
            errorMessage: message,
            errorType: 'error',
          ),
        );
        return;
      }

      final data = result.data?['findMobileCategories'];
      final rows = (data?['rows'] as List<dynamic>? ?? []);
      final items = rows
          .whereType<Map<String, dynamic>>()
          .map((e) => CategoryModel.fromJson(e))
          .toList();
      state = ResponseState.success(items);
    } catch (e) {
      state = ResponseState.error(
        CustomException(
          errorStatusCode: 500,
          errorMessage: e.toString(),
          errorType: 'error',
        ),
      );
    }
  }
}


