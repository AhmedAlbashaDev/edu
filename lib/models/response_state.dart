import 'package:freezed_annotation/freezed_annotation.dart';

import '../core/custom_exception.dart';

part 'response_state.freezed.dart';

extension ResponseX<T> on ResponseState<T> {
  bool get isLoading => maybeWhen(loading: () => true, orElse: () => false);
  T? get value => whenOrNull(data: (d,message) => d);
  dynamic get success => whenOrNull(success: (d) => d);
  CustomException? get failure => whenOrNull(error: (e) => e);
}

@freezed
class ResponseState<T> with _$ResponseState<T> {
  const factory ResponseState.idle() = _Idle<T>;
  const factory ResponseState.loading() = _Loading<T>;
  const factory ResponseState.data(T data, {String? message}) = _Data<T>;
  const factory ResponseState.success(dynamic data) = _Success<T>;
  const factory ResponseState.error(CustomException error) = _Error<T>;
}