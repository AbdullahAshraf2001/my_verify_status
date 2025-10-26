import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_verify_status/Feature/verify_status/cubit/verify_status_cubit.dart';
import 'package:my_verify_status/Feature/verify_status/model/verify_status_response.dart';
import 'package:origin_scanner/origin_scanner.dart';

class VerifyStatusScreen extends StatelessWidget {
  final VerifyStatusData? item;
  static const routeName = "verifyStatusScreen";

  const VerifyStatusScreen({super.key, this.item});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VerifyStatusCubit(),
      child: BlocConsumer<VerifyStatusCubit, VerifyStatusState>(
        listener: (context, state) {
          if (state is VerifyStatusError) {
            Text("Something wrong happened please try again later...");
            context.read<VerifyStatusCubit>().scannerController.resumeScanner();
          }
          if (state is VerifyStatusLoaded) {
            context.read<VerifyStatusCubit>().scannerController.resumeScanner();
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(title: Text("Verify Status")),
            body: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  ScannerView(
                    cameraScan: true,
                    isLoading: state is VerifyStatusLoading,
                    onScanSuccess: (success) {
                      handleScannedData(context, success);
                    },
                    controller: context
                        .read<VerifyStatusCubit>()
                        .scannerController,
                    scanDisplayWidget: Image.asset(
                      'assets/images/scan4.png',
                      width: 60,
                      height: 60,
                    ),
                    viewHeight: 150,
                  ),
                  if(state is VerifyStatusLoaded<VerifyStatusResponse>)
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Text("UserName: "),
                          Text("${state.response?.data?.first.username}"),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  handleScannedData(BuildContext context, String code) {
    context.read<VerifyStatusCubit>().scannerController.pauseScanner();
    context.read<VerifyStatusCubit>().scanItem(code);
  }
}
