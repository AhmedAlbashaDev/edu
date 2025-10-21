import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import '../../../core/providers/graphql_network_provider.dart';
import '../../../models/response_state.dart';
import '../queries/find_mobile_questions_query.dart';
import '../models/question_model.dart';
import '../utils/question_scheduler.dart';
import '../../../core/custom_exception.dart';

final findMobileQuestionsVMProvider =
    StateNotifierProvider<FindMobileQuestionsViewModel, ResponseState>((ref) {
  return FindMobileQuestionsViewModel(ref);
});

class FindMobileQuestionsViewModel extends StateNotifier<ResponseState> {
  final Ref ref;

  FindMobileQuestionsViewModel(this.ref) : super(const ResponseState.idle());

  Future<void> find({required Map<String, dynamic> args}) async {
    state = const ResponseState.loading();

    try {
      final client = ref.read(graphQLClientNetworkProvider);

      final result = await client.query(
        QueryOptions(
          document: gql(findMobileQuestionsQuery),
          variables: {
            'args': args,
          },
          fetchPolicy: FetchPolicy.networkOnly,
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

      final data = result.data?['findMobileQuestions'];
      final rows = (data?['rows'] as List<dynamic>? ?? []);
      final questions = rows
          .whereType<Map<String, dynamic>>()
          .map((e) => QuestionModel.fromJson(e))
          .toList();
      
      // Schedule questions into groups and days
      final scheduledQuestions = QuestionScheduler.scheduleQuestions(questions);
      state = ResponseState.success(scheduledQuestions);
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
