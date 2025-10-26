part of 'verify_status_cubit.dart';

@immutable
sealed class VerifyStatusState extends Equatable{
  @override
  List<Object> get props => [];
}

final class VerifyStatusInitial extends VerifyStatusState {}

class VerifyStatusLoading<T> extends VerifyStatusState{
  final T? data;

  VerifyStatusLoading({this.data});
}

class VerifyStatusLoaded<T> extends VerifyStatusState{
  final T? response;

  VerifyStatusLoaded({this.response});
}

class VerifyStatusError extends VerifyStatusState{
  final String? message;

  VerifyStatusError({this.message});
}
