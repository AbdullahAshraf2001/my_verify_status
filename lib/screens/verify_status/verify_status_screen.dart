import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:origin_scanner/origin_scanner.dart';
import 'package:origin_scanner/scanner_controller.dart';

class VerifyStatusScreen extends StatefulWidget {
  static const routeName = "verifyStatusScreen";

  const VerifyStatusScreen({super.key});

  @override
  State<VerifyStatusScreen> createState() => _VerifyStatusScreenState();
}

class _VerifyStatusScreenState extends State<VerifyStatusScreen> {
  final scannerController = ScannerController();
  Map<String, dynamic>? item;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Verify Status")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            ScannerView(
              loadingWidget: CircularProgressIndicator(),
              isLoading: isLoading ,
              cameraScan: true,
              onScanSuccess: (success) {
                get(success);
              },
              controller: scannerController,
              scanDisplayWidget: Image.asset(
                'assets/images/scan4.png',
                width: 60,
                height: 60,
              ),
              viewHeight: 150,
            ),
            if (item != null)
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Text("Product id: ${item?["data"][0]["itemCode"]}"),
                    Text("UserName: ${item?["data"][0]["username"]}"),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  void get(String itemCode) async {
    setState(() {
      isLoading = true;
      scannerController.pauseScanner();
    });
    final dio = Dio();
    final response = await dio.get(
      'https://ims-api.dev.originsysglobal.com/api/verify-status/$itemCode',
      options: Options(
        headers: {
          "Authorization" : "Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJQZXJtaXNzaW9ucyI6WyJJbmJvdW5kVmlldyIsIkluYm91bmRDcmVhdGVPcmRlciIsIkluYm91bmRVcGRhdGVPcmRlciIsIkluYm91bmRBY2NlcHQiLCJJbmJvdW5kQXV0b0FjY2VwdCIsIkluYm91bmRSZWxlYXNlVG9RdWFsaXR5IiwiT3V0Ym91bmRTaGlwT3V0IiwiU2hpcG91dEV4cGlyeURhdGUiLCJPdXRib3VuZEFkaG9jX1ZpZXciLCJPdXRib3VuZEFkaG9jX1NoaXBPdXQiLCJVc2VyTWFuYWdlbWVudCIsIlN1cGVyQWRtaW4iLCJWZXJpZnlTdGF0dXMiLCJQYXJ0bmVyVmlldyIsIlBhcnRuZXJDcmVhdGUiLCJQYXJ0bmVySW1wb3J0IiwiUGFydG5lckVkaXQiLCJQYXJ0bmVyTGlzdCIsIlByb2R1Y3RWaWV3IiwiUHJvZHVjdENyZWF0ZSIsIlByb2R1Y3RJbXBvcnQiLCJQcm9kdWN0RWRpdCIsIlByb2R1Y3RMaXN0IiwiTU9fVmlldyIsIk1PX0FkZCIsIk1PX0VkaXQiLCJNT19EZWxldGUiLCJNT19TY2FuVG9QaWNrIiwiTU9fU2NhblRvRGVsaXZlciIsIk1PX1N1Ym1pdFBpY2siLCJNT19TdWJtaXREZWxpdmVyIiwiTU9fU2NhblRvUGlja05vblNlcmlhbGl6ZWQiLCJNT19TY2FuVG9SZW1vdmVOb25TZXJpYWxpemVkIiwiTU9fU2NhblRvRGVsaXZlck5vblNlcmlhbGl6ZWQiLCJNT19EZWxpdmVyTm9uU2VyaWFsaXplZCIsIkN5Y2xlQ291bnRfVmlldyIsIkN5Y2xlQ291bnRfQ3JlYXRlIiwiQ3ljbGVDb3VudF9VcGRhdGUiLCJDeWNsZUNvdW50X1N0YXJ0IiwiQ3ljbGVDb3VudF9DYW5jZWwiLCJDeWNsZUNvdW50X1JlbW92ZSIsIkN5Y2xlQ291bnRfQ29tcGxldGUiLCJOb25TZXJpYWxpemVkT3BlcmF0aW9ucyIsIkluYm91bmRPcmRlck5vblNlcmlhbGl6ZWQiLCJJbmJvdW5kQWRob2NOb25TZXJpYWxpemVkIiwiT3V0Ym91bmRPcmRlck5vblNlcmlhbGl6ZWQiLCJPdXRib3VuZEFkaG9jTm9uU2VyaWFsaXplZCIsIlJlcG9ydFZpZXciLCJBdWRpdFRyYWlsIiwiT3V0Ym91bmRPcmRlcl9TaGlwcGluZ0RldGFpbHMiLCJPdXRib3VuZE9yZGVyX09yZGVyRGV0YWlscyIsIkxvYWRUaW1lUmVwb3J0IiwiRGlzYWdncmVnYXRpb24iLCJQYWNrVmlldyIsIlBhY2tCeUFnZ3JlZ2F0ZSIsIlJlcHJpbnRfUGFja2VkX0l0ZW1zIiwiRGVjb21pc3Npb24iLCJJbmJvdW5kUmVqZWN0IiwiUHJvZHVjdENhdGVnb3J5X0NhdGVnb3J5Q3JlYXRlIiwiUHJvZHVjdENhdGVnb3J5X0NhdGVnb3J5RWRpdCIsIlByb2R1Y3RDYXRlZ29yeV9DYXRlZ29yeUxpc3QiLCJEZXN0cnVjdGlvbl9WaWV3IiwiRGVzdHJ1Y3Rpb25fUmVzdG9yZSIsIkRlc3RydWN0aW9uX1NjYW4iLCJEZXN0cnVjdGlvbl9TY2FuX0FwcCIsIkRlc3RydWN0aW9uX1N1Ym1pdF9BcHAiLCJEZXN0cnVjdGlvbl9TdWJtaXQiLCJCb3Jyb3dpbmdfVmlldyIsIkJvcnJvd2luZ19DcmVhdGUiLCJCb3Jyb3dpbmdfUmVzdG9yZSIsIkJvcnJvd2luZ19TY2FuIiwiQm9ycm93aW5nX1N1Ym1pdCIsIlF1YW50aXR5Q2hlY2tfVmlldyIsIlF1YW50aXR5Q2hlY2tfU3VibWl0IiwiUXVhbnRpdHlDaGVja19EZWxldGUiLCJRdWFudGl0eUNoZWNrX0FkZCIsIlF1YW50aXR5Q2hlY2tfVXBkYXRlIiwiQ2FwYWNpdHlfVmlldyIsIkNhcGFjaXR5X1VwbG9hZEZpbGUiLCJDYXBhY2l0eV9Db25maXJtIiwiQ2FwYWNpdHlfU2NhbiIsIkNhcGFjaXR5X1N1Ym1pdF9BbGxvY2F0aW9uIiwiQ2FwYWNpdHlfVmlld19BbGxvY2F0aW9uIiwiQ2FwYWNpdHlfUHJpbnRfU2hlbGYiLCJDYXBhY2l0eV9BcmVhX0RlbGV0ZSIsIkNhcGFjaXR5X0FyZWFfVXBkYXRlIiwiQ2FwYWNpdHlfQXJlYV9WaWV3IiwiQ2FwYWNpdHlfQXJlYV9DcmVhdGUiLCJDYXBhY2l0eV9ab25lX0RlbGV0ZSIsIkNhcGFjaXR5X1pvbmVfVXBkYXRlIiwiQ2FwYWNpdHlfWm9uZV9DcmVhdGUiLCJDYXBhY2l0eV9ab25lX1ZpZXciLCJQcmludF9JdGVtc19TZXJpYWxzIiwiUHJpbnRfQm94ZXNfU2VyaWFscyIsIlByaW50X0xpbmVfSXRlbXNfU2VyaWFscyIsIlByaW50X0xpbmVfQm94ZXNfU2VyaWFscyIsIlByaW50X0JveGVzX1NlcmlhbHNfVmlldyIsIlByaW50X0l0ZW1zX1NlcmlhbHNfVmlldyIsIkluYm91bmRfTW92ZVRvSW5zcGVjdGlvbiIsIkluYm91bmRfU3VibWl0IiwiSW5ib3VuZF9TY2FuIiwiTW92ZV9JdGVtX1NjYW4iLCJNb3ZlX0l0ZW1fU3VibWl0IiwiQ2F0ZWdvcnlfQ3JlYXRlIiwiQ2F0ZWdvcnlfRGVsZXRlIiwiQ2F0ZWdvcnlfVXBkYXRlIiwiQ2F0ZWdvcnlfVmlldyIsIk93bmVyc2hpcF9JdGVtX1RyYW5zZmVyIiwiT3duZXJzaGlwX0l0ZW1fVmlldyJdLCJTZWN1cml0eVN0YW1wIjoiVzZHU0tGTklUQVFSTFJNTlZIQVpDTUlFWkpNU01SMlAiLCJVc2VySWQiOiIxMDIiLCJUZW5hbnRJZCI6IjYyODYwNDEwMDAwMTYiLCJUZW5hbnROYW1lIjoiTkxBIiwiVXNlck5hbWUiOiJOTEFBZG1pbiIsIk93bmVySWQiOiI2Mjk0MDE4MzE4NDIyIiwiZXhwIjoxNzYxNTA4NTcwLCJpc3MiOiJJZGVudGl0eVNlcnZpY2UiLCJhdWQiOiJXRVMifQ.-th0UODpIz_dmloTbLSiM3CV0m9H0fNyg3W4JsDnbbQ"
        }
      ),
    );
    setState(() {
      item = response.data;
    });
    setState(() {
      isLoading = false;
      scannerController.resumeScanner();
    });
  }
}
