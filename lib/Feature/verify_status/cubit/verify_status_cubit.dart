import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:my_verify_status/Feature/verify_status/model/verify_status_response.dart';
import 'package:my_verify_status/Feature/verify_status/repo/verify_status_repo.dart';
import 'package:origin_scanner/scanner_controller.dart';

part 'verify_status_state.dart';

class VerifyStatusCubit extends Cubit<VerifyStatusState> {
  VerifyStatusCubit() : super(VerifyStatusInitial());
  final scannerController = ScannerController();
  List<ProductDetails> summaryList = [];
  final repo = VerifyStatusRepoImpl();


  Future<void> scanItem(String item) async {
    emit(VerifyStatusLoading());
    final result = await repo.verifyStatus(item);
    result.fold(
        (error) => emit(VerifyStatusError(message: "Something wrong happened")),
        (data) async{
          summaryList = data.data?.first.productDetails ?? [];
          emit(VerifyStatusLoaded<VerifyStatusResponse>(response: data));
        },
    );
  }
}
